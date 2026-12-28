#!/usr/bin/env python3
import json
import os
import re
import urllib.error
import urllib.parse
import urllib.request

REPO = os.environ.get("GITHUB_REPOSITORY", "i-425/NU0VA")
TOKEN = os.environ.get("GITHUB_TOKEN", "")
DRY_RUN = os.environ.get("DRY_RUN", "0") == "1"
LABEL = "watchdog:upstream"

UPSTREAM_REPO = "matei9/UN1CA_SM7125"
UPSTREAM_BRANCH = "seventeen"
# Last matei9 commit already in NU0VA seventeen-a72q history
BASE_COMMIT = "a81f0846539c303bf1f78f83ecee01d85ef83430"
CUTOFF_DATE = "2026-12-13"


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
    seen = get_reported_shas()
    url = (
        f"https://api.github.com/repos/{UPSTREAM_REPO}/commits"
        f"?sha={urllib.parse.quote(UPSTREAM_BRANCH)}&per_page=30"
    )
    commits = gh_request(url)

    found = []
    for c in commits:
        sha = c["sha"]
        if sha.startswith(BASE_COMMIT[:8]):
            break
        date = c["commit"]["committer"]["date"][:10]
        if date < CUTOFF_DATE:
            break
        short = sha[:7]
        if short in seen:
            continue
        found.append(
            {
                "sha": sha,
                "short": short,
                "date": date,
                "author": c["commit"]["author"]["name"],
                "subject": c["commit"]["message"].splitlines()[0].strip(),
                "url": c["html_url"],
            }
        )

    if not found:
        print(f"No new upstream commits on {UPSTREAM_REPO}@{UPSTREAM_BRANCH} since {BASE_COMMIT[:8]}.")
        return

    lines = [
        f"New commits were pushed to upstream [`{UPSTREAM_REPO}`](https://github.com/{UPSTREAM_REPO}/commits/{UPSTREAM_BRANCH}) (`{UPSTREAM_BRANCH}`).",
        "",
        "> **Read-only alert:** Nothing was merged or committed to `seventeen-a72q`. Inspect and cherry-pick manually only if needed.",
        "",
        "| Date | Commit | Author | Subject |",
        "|------|--------|--------|---------|",
    ]
    for item in found:
        lines.append(
            f"| {item['date']} | [`{item['short']}`]({item['url']}) | {item['author']} | {item['subject']} |"
        )

    lines.extend(
        [
            "",
            "### Manual Review Commands (Linux Mint)",
            "```bash",
            "cd ~/UN1CA_SM7125",
            "git fetch origin",
            f"git show {found[0]['short']} --stat",
            f"# If you want to apply it on a test branch:",
            f"# git cherry-pick {found[0]['short']}",
            "```",
            "",
            f"<!-- watchdog-shas: {','.join(i['short'] for i in found)} -->",
        ]
    )

    title = f"[Watchdog: matei9/SM7125] {len(found)} new upstream commit(s) ({found[0]['date']})"
    body = "\n".join(lines)

    if DRY_RUN:
        print(f"=== DRY RUN: Would open issue ===\nTitle: {title}\n\n{body}\n")
        return

    ensure_label(LABEL, "6f42c1", "Automated alerts for upstream matei9/UN1CA_SM7125 commits")
    issue = gh_request(
        f"https://api.github.com/repos/{REPO}/issues",
        method="POST",
        payload={"title": title, "body": body, "labels": [LABEL]},
    )
    print(f"Opened issue #{issue['number']}: {issue['html_url']}")


if __name__ == "__main__":
    main()
