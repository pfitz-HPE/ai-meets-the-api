"""Hello Mist: proves your token, your cloud and what you can reach. Read only.

Needs a .env file in this folder:
    MIST_HOST=api.mist.com        (your cloud's API host)
    MIST_APITOKEN=<your token>
Run:  python3 hello_mist.py        (Windows: py hello_mist.py)
"""
import sys

import mistapi

session = mistapi.APISession(env_file=".env", show_cli_notif=False)
resp = mistapi.api.v1.self.self.getSelf(session)

if resp.status_code != 200:
    print(f"FAIL: HTTP {resp.status_code}: {resp.data}")
    print("Check MIST_HOST matches your org's cloud, and that the token is valid.")
    sys.exit(1)

me = resp.data
print(f"PASS: connected as {me.get('email') or me.get('name') or 'token'}")
for p in me.get("privileges", []):
    print(f"  {p.get('scope')}: {p.get('name', p.get('org_id'))} ({p.get('role')})")
