# AOS 8 jump start

Mobility Conductor, managed controllers and standalone controllers. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| The Conductor's own API docs | On the Mobility Conductor (see the getting-started guide) | Exact endpoints for that firmware |
| AOS 8 developer hub | https://developer.arubanetworks.com/aos8/docs | Architecture, hierarchy, examples |
| Getting started with the AOS 8 API | https://developer.arubanetworks.com/aruba-aos/docs/getting-started-aos8-restapi | Login, interface, sequential configuration |
| Example workflows | https://developer.arubanetworks.com/aos8/docs/workflows | Day 1 examples using the API |
| AOS 8 API reference (tech docs) | https://arubanetworking.hpe.com/techdocs/ArubaOS/AOS_8x_WebHelp/Content/nbapiguide/nbapi.htm | Reference for the firmware line |

Instant APs (no controller) have their own REST API guide per release: look it up for the user's version. If sources disagree, the Conductor's own API docs win.

## Access (used by Start Here, stage 4)

1. **Lab Conductor or controller:** confirm one the user may change. Never production.
2. **Account:** a management user with the least privilege that works, stored in a file ignored by Git.
3. **Check:** log in through the API, read the node hierarchy or firmware version, log out.

## Grounding

- Confirm the firmware version first, then use that version's docs.
- Every configuration call targets a node in the hierarchy (a config path). Confirm the right node before writing.
- Before writing code, find each object in the Conductor's API docs and cite it.

## Orientation: questions to look up, not answers to trust

- Which port does the API listen on, and how does login return a session?
- What is sequential configuration, and why does order matter?
- What makes a configuration change take effect and survive a reload?
- Which objects are inherited down the hierarchy, and which are local?

## Prove it in the lab

- Create an object at one node. Which managed devices see it?
- What happens to pending changes when a script stops before saving?

Record results in `lessons-learned/aos8.md`.
