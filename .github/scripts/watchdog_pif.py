#!/usr/bin/env python3
import datetime
import json
import os
import re
import struct
import urllib.error
import urllib.parse
import urllib.request
import zlib

REPO = os.environ.get("GITHUB_REPOSITORY", "i-425/NU0VA")
TOKEN = os.environ.get("GITHUB_TOKEN", "")
DRY_RUN = os.environ.get("DRY_RUN", "0") == "1"
LABEL = "watchdog:pif"
PIF_PATH = "pif/pif.json"

# Preferred Pixel beta devices (ordered) and their stock launch API level
DEVICE_FIRST_API = [
    ("tokay_beta", "34"),
    ("caiman_beta", "34"),
    ("komodo_beta", "34"),
    ("tegu_beta", "35"),
    ("frankel_beta", "36"),
    ("blazer_beta", "36"),
    ("mustang_beta", "36"),
    ("akita_beta", "34"),
    ("husky_beta", "34"),
    ("shiba_beta", "34"),
    ("cheetah_beta", "33"),
    ("panther_beta", "33"),
    ("tangorpro_beta", "33"),
]
DEVICE_API_MAP = dict(DEVICE_FIRST_API)


def http_get(url, headers=None, timeout=20):
    hdrs = {"User-Agent": "Mozilla/5.0 (X11; Linux x86_64) NU0VA-Watchdog/1.0"}
    if headers:
        hdrs.update(headers)
    req = urllib.request.Request(url, headers=hdrs)
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read(), resp.headers


def gh_request(url, method="GET", payload=None):
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "NU0VA-Watchdog/1.0",
    }
    if TOKEN:
        headers["Authorization"] = f"Bearer {TOKEN}"
    data = json.dumps(payload).encode("utf-8") if payload is not None else None
    if data is not None:
        headers["Content-Type"] = "application/json"
    req = urllib.request.Request(url, data=data, headers=headers, method=method)
    with urllib.request.urlopen(req, timeout=25) as resp:
        return json.loads(resp.read().decode("utf-8"))


def ensure_label(name, color, desc):
    if DRY_RUN:
        return
    try:
        gh_request(
            f"https://api.github.com/repos/{REPO}/labels",
            method="POST",
            payload={"name": name, "color": color, "description": desc},
        )
    except urllib.error.HTTPError as e:
        if e.code != 422:
            raise


def get_reported_fingerprints():
    seen = set()
    url = (
        f"https://api.github.com/repos/{REPO}/issues"
        f"?state=all&labels={urllib.parse.quote(LABEL)}&per_page=100"
    )
    try:
        issues = gh_request(url)
    except Exception:
        return seen
    for issue in issues:
        body = issue.get("body") or ""
        for fp in re.findall(r"<!--\s*watchdog-pif-fp:\s*([^>]+?)-->", body):
            seen.add(fp.strip())
    return seen


def read_ota_metadata_from_zip(zip_url):
    """Fetch only META-INF/com/android/metadata from a remote OTA zip via HTTP Range."""
    _, hdrs = http_get(zip_url, headers={"Range": "bytes=0-0"})
    cr = hdrs.get("Content-Range", "")
    m = re.search(r"/(\d+)$", cr)
    if not m:
        raise RuntimeError(f"Server did not return Content-Range for {zip_url}")
    total_size = int(m.group(1))

    tail_len = min(65536, total_size)
    tail_start = total_size - tail_len
    tail, _ = http_get(zip_url, headers={"Range": f"bytes={tail_start}-{total_size - 1}"})

    eocd_pos = tail.rfind(b"PK\x05\x06")
    if eocd_pos == -1:
        raise RuntimeError("ZIP EOCD signature not found")
    _, _, _, _, _, cd_size, cd_offset, _ = struct.unpack_from("<IHHHHIIH", tail, eocd_pos)

    if cd_size == 0xFFFFFFFF or cd_offset == 0xFFFFFFFF:
        loc_pos = tail.rfind(b"PK\x06\x07", 0, eocd_pos)
        if loc_pos == -1:
            raise RuntimeError("ZIP64 EOCD locator not found")
        _, _, zip64_eocd_off, _ = struct.unpack_from("<IIQI", tail, loc_pos)
        z64, _ = http_get(zip_url, headers={"Range": f"bytes={zip64_eocd_off}-{zip64_eocd_off + 55}"})
        if not z64.startswith(b"PK\x06\x06"):
            raise RuntimeError("ZIP64 EOCD signature mismatch")
        cd_size, cd_offset = struct.unpack_from("<QQ", z64, 40)

    cd_data, _ = http_get(zip_url, headers={"Range": f"bytes={cd_offset}-{cd_offset + cd_size - 1}"})
    pos = 0
    target = b"META-INF/com/android/metadata"
    while pos + 46 <= len(cd_data):
        if cd_data[pos : pos + 4] != b"PK\x01\x02":
            break
        method, _, _, _, comp_size, uncomp_size, name_len, extra_len, comment_len, _, _, _, local_off = (
            struct.unpack_from("<HHHIIIHHHHHII", cd_data, pos + 10)
        )
        name = cd_data[pos + 46 : pos + 46 + name_len]
        extra = cd_data[pos + 46 + name_len : pos + 46 + name_len + extra_len]
        pos += 46 + name_len + extra_len + comment_len
        if name != target:
            continue

        # Resolve ZIP64 extra field if needed
        if uncomp_size == 0xFFFFFFFF or comp_size == 0xFFFFFFFF or local_off == 0xFFFFFFFF:
            ep = 0
            while ep + 4 <= len(extra):
                hid, hsz = struct.unpack_from("<HH", extra, ep)
                ep += 4
                if hid == 0x0001:
                    vals = extra[ep : ep + hsz]
                    vp = 0
                    if uncomp_size == 0xFFFFFFFF and vp + 8 <= len(vals):
                        uncomp_size = struct.unpack_from("<Q", vals, vp)[0]
                        vp += 8
                    if comp_size == 0xFFFFFFFF and vp + 8 <= len(vals):
                        comp_size = struct.unpack_from("<Q", vals, vp)[0]
                        vp += 8
                    if local_off == 0xFFFFFFFF and vp + 8 <= len(vals):
                        local_off = struct.unpack_from("<Q", vals, vp)[0]
                    break
                ep += hsz

        fetch_end = min(total_size - 1, local_off + 30 + len(target) + 512 + comp_size)
        lbuf, _ = http_get(zip_url, headers={"Range": f"bytes={local_off}-{fetch_end}"})
        if not lbuf.startswith(b"PK\x03\x04"):
            raise RuntimeError("Local file header mismatch")
        l_name_len, l_extra_len = struct.unpack_from("<HH", lbuf, 26)
        data_start = 30 + l_name_len + l_extra_len
        raw = lbuf[data_start : data_start + comp_size]
        if method == 8:
            raw = zlib.decompress(raw, -15)
        elif method != 0:
            raise RuntimeError(f"Unsupported ZIP compression method {method}")

        meta = {}
        for line in raw.decode("utf-8", errors="replace").splitlines():
            if "=" in line:
                k, v = line.split("=", 1)
                meta[k.strip()] = v.strip()
        return meta

    raise RuntimeError("META-INF/com/android/metadata not found in OTA zip")


def discover_candidate_pages():
    versions = {17, 18, 19}
    try:
        html_bytes, _ = http_get("https://developer.android.com/about/versions")
        html = html_bytes.decode("utf-8", errors="ignore")
        for m in re.findall(r"/about/versions/(\d+)", html):
            v = int(m)
            if 16 <= v <= 30:
                versions.add(v)
    except Exception:
        pass

    top_versions = sorted(versions, reverse=True)[:3]
    pages = []
    for v in top_versions:
        pages.append(f"https://developer.android.com/about/versions/{v}/download-ota")
        for q in ("qpr3", "qpr2", "qpr1"):
            pages.append(f"https://developer.android.com/about/versions/{v}/{q}/download-ota")
    return pages


def pick_best_zip(urls):
    by_dev = {}
    for u in urls:
        m = re.search(r"/([a-z0-9]+_beta)-ota-", u)
        if m:
            by_dev.setdefault(m.group(1), u)
    for dev, api in DEVICE_FIRST_API:
        if dev in by_dev:
            return dev, api, by_dev[dev]
    if by_dev:
        dev, u = next(iter(by_dev.items()))
        return dev, DEVICE_API_MAP.get(dev, "34"), u
    return None, None, None


def main():
    with open(PIF_PATH, "r", encoding="utf-8") as f:
        current = json.load(f)
    cur_fp = current.get("FINGERPRINT", "").strip()
    cur_patch = current.get("SECURITY_PATCH", "").strip()
    cur_ver = current.get("VERSION", "").strip()

    seen_fps = get_reported_fingerprints()
    candidates = []
    seen_zips = set()

    for page in discover_candidate_pages():
        try:
            html_bytes, _ = http_get(page, timeout=15)
        except Exception:
            continue
        html = html_bytes.decode("utf-8", errors="ignore")
        zips = sorted(
            set(
                re.findall(
                    r"https://dl\.google\.com/developers/android/[^\s\"'<>]+_beta-ota-[^\s\"'<>]+\.zip",
                    html,
                )
            )
        )
        if not zips:
            continue

        dev, first_api, zip_url = pick_best_zip(zips)
        if not zip_url or zip_url in seen_zips:
            continue
        seen_zips.add(zip_url)

        try:
            meta = read_ota_metadata_from_zip(zip_url)
        except Exception as e:
            print(f"[warn] Could not read metadata from {zip_url}: {e}")
            continue

        fp = meta.get("post-build", "").strip()
        patch = meta.get("post-security-patch-level", "").strip()
        ts = int(meta.get("post-timestamp", "0") or "0")
        if not fp or not patch:
            continue

        candidates.append(
            {
                "page": page,
                "device": dev,
                "first_api": first_api,
                "fingerprint": fp,
                "security_patch": patch,
                "timestamp": ts,
                "date_utc": datetime.datetime.fromtimestamp(ts, datetime.timezone.utc).strftime("%Y-%m-%d")
                if ts
                else "unknown",
            }
        )

    if not candidates:
        print("No Pixel Beta/Preview OTA metadata could be extracted.")
        return

    candidates.sort(key=lambda x: x["timestamp"], reverse=True)
    newest = candidates[0]

    print(f"Current pif/pif.json : {cur_fp} (patch {cur_patch}, ver {cur_ver})")
    for c in candidates:
        print(f"Found Google OTA     : {c['fingerprint']} (patch {c['security_patch']}, built {c['date_utc']}) [{c['page']}]")

    if newest["fingerprint"] == cur_fp:
        print("pif/pif.json is already on the newest Google Pixel Beta/Preview fingerprint.")
        return

    if newest["fingerprint"] in seen_fps:
        print(f"Already opened a watchdog issue for {newest['fingerprint']}.")
        return

    today_ver = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%d")
    suggested = {
        "VERSION": today_ver,
        "FINGERPRINT": newest["fingerprint"],
        "SECURITY_PATCH": newest["security_patch"],
        "DEVICE_INITIAL_SDK_INT": newest["first_api"],
    }
    suggested_json = json.dumps(suggested, indent=2)

    lines = [
        "A newer official Google Pixel Beta / Preview OTA fingerprint is available.",
        "",
        "> **Read-only alert:** `pif/pif.json` was **not** modified automatically. Test or review this fingerprint before pushing to `seventeen-a72q`.",
        "",
        "### Comparison",
        f"- **Current `pif/pif.json`:** `{cur_fp}` (`{cur_patch}`, version `{cur_ver}`)",
        f"- **Newest Google OTA:** `{newest['fingerprint']}` (`{newest['security_patch']}`, built `{newest['date_utc']}`)",
        f"- **Source Page:** {newest['page']}",
        "",
        "### Ready-to-Use `pif/pif.json`",
        "```json",
        suggested_json,
        "```",
        "",
        "### All Active Pixel Beta / Preview Channels Detected",
        "| Built (UTC) | Security Patch | First API | Fingerprint | Source |",
        "|-------------|----------------|-----------|-------------|--------|",
    ]
    for c in candidates:
        lines.append(
            f"| {c['date_utc']} | `{c['security_patch']}` | `{c['first_api']}` | `{c['fingerprint']}` | [OTA Page]({c['page']}) |"
        )

    lines.extend(
        [
            "",
            "### Quick Update Command (Linux Mint — Only If You Approve)",
            "```bash",
            "cd ~/UN1CA_SM7125",
            "cat <<'JSON' > pif/pif.json",
            suggested_json,
            "JSON",
            f"git add pif/pif.json && git commit -m \"pif: update fingerprint to {newest['fingerprint'].split('/')[3]}\" && git push myfork seventeen-a72q",
            "```",
            "",
            f"<!-- watchdog-pif-fp: {newest['fingerprint']} -->",
        ]
    )

    build_id = newest["fingerprint"].split("/")[3] if newest["fingerprint"].count("/") >= 3 else today_ver
    title = f"[Watchdog: PIF] Newer Pixel Beta fingerprint available ({build_id} / {newest['security_patch']})"
    body = "\n".join(lines)

    if DRY_RUN:
        print(f"\n=== DRY RUN: Would open issue ===\nTitle: {title}\n\n{body}\n")
        return

    ensure_label(LABEL, "0e8a16", "Automated alerts for newer Google Pixel Beta PIF fingerprints")
    issue = gh_request(
        f"https://api.github.com/repos/{REPO}/issues",
        method="POST",
        payload={"title": title, "body": body, "labels": [LABEL]},
    )
    print(f"Opened issue #{issue['number']}: {issue['html_url']}")


if __name__ == "__main__":
    main()
