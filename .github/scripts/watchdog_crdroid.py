#!/usr/bin/env python3
import datetime
import json
import os
import re
import urllib.error
import urllib.parse
import urllib.request

REPO = os.environ.get("GITHUB_REPOSITORY", "i-425/NU0VA")
TOKEN = os.environ.get("GITHUB_TOKEN", "")
DRY_RUN = os.environ.get("DRY_RUN", "0") == "1"
LABEL = "watchdog:crdroid"

TARGETS = [
    ("crdroidandroid/android_frameworks_base", "17.0"),
    ("crdroidandroid/android_device_crdroid_sepolicy", "17.0"),
]

KEYWORDS = re.compile(
    r"(trickystore|keybox|\bpif\b|play\s*integrity|attest|spoof|gameprop|propimitation|keystore2|certification)",
    re.IGNORECASE,
)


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


def get_reported_shas():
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
        for m in re.findall(r"<!--\s*watchdog-shas:\s*([^>]+?)-->", body):
            for sha in m.split(","):
                sha = sha.strip()
                if sha:
                    seen.add(sha[:7])
    return seen


def main():
    since = (
        datetime.datetime.now(datetime.timezone.utc) - datetime.timedelta(days=14)
    ).strftime("%Y-%m-%dT%H:%M:%SZ")
    seen = get_reported_shas()
    found = []

    for upstream_repo, branch in TARGETS:
        url = (
            f"https://api.github.com/repos/{upstream_repo}/commits"
            f"?sha={urllib.parse.quote(branch)}&since={since}&per_page=100"
        )
        try:
            commits = gh_request(url)
        except Exception as e:
            print(f"[warn] Failed to query {upstream_repo}@{branch}: {e}")
            continue

        for c in commits:
            sha = c["sha"]
            short = sha[:7]
            if short in seen:
                continue
            msg = c["commit"]["message"]
            subject = msg.splitlines()[0].strip()
            if KEYWORDS.search(msg):
                found.append(
                    {
                        "repo": upstream_repo,
                        "branch": branch,
                        "sha": sha,
                        "short": short,
                        "subject": subject,
                        "author": c["commit"]["author"]["name"],
                        "date": c["commit"]["author"]["date"][:10],
                        "url": c["html_url"],
                    }
                )

    if not found:
        print("No new crDroid spoofing/TrickyStore/PIF commits found.")
        return

    lines = [
        "New spoofing / TrickyStore / PIF-related commits were pushed upstream on crDroid `17.0`.",
        "",
        "> **Read-only alert:** Nothing was merged into NU0VA automatically. Review the diffs below and port only what is useful.",
        "",
        "| Date | Repo | Commit | Author | Subject |",
        "|------|------|--------|--------|---------|",
    ]
    for item in found:
        repo_short = item["repo"].split("/")[-1]
        lines.append(
            f"| {item['date']} | `{repo_short}` | [`{item['short']}`]({item['url']}) | {item['author']} | {item['subject']} |"
        )
    shas_csv = ",".join(item["short"] for item in found)
    lines.append("")
    lines.append(f"<!-- watchdog-shas: {shas_csv} -->")

    title = f"[Watchdog: crDroid 17.0] {len(found)} new spoofing/TrickyStore commit(s) ({found[0]['date']})"
    body = "\n".join(lines)

    if DRY_RUN:
        print(f"=== DRY RUN: Would open issue ===\nTitle: {title}\n\n{body}\n")
        return

    ensure_label(LABEL, "1d76db", "Automated alerts for crDroid 17.0 spoofing commits")
    issue = gh_request(
        f"https://api.github.com/repos/{REPO}/issues",
        method="POST",
        payload={"title": title, "body": body, "labels": [LABEL]},
    )
    print(f"Opened issue #{issue['number']}: {issue['html_url']}")


if __name__ == "__main__":
    main()
