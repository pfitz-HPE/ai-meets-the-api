"""Hello Central: proves your GreenLake API client reaches new Aruba Central. Read only.

Needs a central_token.yaml file in this folder (see central_token.example.yaml).
Run:  python3 hello_central.py        (Windows: py hello_central.py)
"""
import os
import sys

from pycentral import NewCentralBase

TOKEN_FILE = "central_token.yaml"
if not os.path.exists(TOKEN_FILE):
    sys.exit(f"FAIL: {TOKEN_FILE} not found. Copy central_token.example.yaml and fill it in.")

with NewCentralBase(token_info=TOKEN_FILE) as conn:
    resp = conn.command(api_method="GET", api_path="network-config/v1/sites")

if resp["code"] != 200:
    print(f"FAIL: HTTP {resp['code']}: {resp['msg']}")
    print("Check the client ID and secret, the workspace ID, and the base URL or cluster name.")
    sys.exit(1)

body = resp["msg"]
sites = body.get("items", body) if isinstance(body, dict) else body
print(f"PASS: connected to Central. Sites found: {len(sites) if isinstance(sites, list) else 'see response'}")
