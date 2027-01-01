# Junos devices jump start

EX, SRX and MX devices managed directly, not through Mist. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| Junos PyEZ guide | https://www.juniper.net/documentation/us/en/software/junos-pyez/junos-pyez-developer/topics/concept/junos-pyez-overview.html | What PyEZ does, install, authentication |
| PyEZ source | https://github.com/Juniper/py-junos-eznc | Current code and issues |
| PyEZ API reference | https://junos-pyez.readthedocs.io | Module reference |
| Junos REST API | https://www.juniper.net/documentation/us/en/software/junos/rest-api/topics/task/rest-api-configuring.html | Enabling and securing the REST API on a device |

If sources disagree, the device's own behavior in a lab wins.

## Access (used by Start Here, stage 4)

1. **Lab device:** confirm one the user may change. Never production.
2. **Is it Mist-managed?** Then use the Mist jump start instead; local changes would be overwritten.
3. **Enable access:** NETCONF over SSH for PyEZ, or the REST service, following the current guide.
4. **Credentials:** SSH keys preferred. Store anything secret in a file ignored by Git.
5. **Check:** connect and read the device facts (model, version).

## Grounding

- PyEZ covers most tasks. Use the REST API when NETCONF isn't available.
- Before writing code, confirm each RPC or config path against the device's Junos version.

## Orientation: questions to look up, not answers to trust

- How is NETCONF enabled, and on which port?
- How do commit, commit check and rollback work through PyEZ?
- How does commit confirmed protect you from locking yourself out?

## Prove it in the lab

- Does a `commit confirmed` roll back on its own when the script loses the connection?

Record results in `lessons-learned/junos.md`.
