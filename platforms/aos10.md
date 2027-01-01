# AOS 10 jump start

APs and gateways running AOS 10. Instructions for the AI. Pointers, not copies: read the sources fresh each session, and cite what you use.

## First: AOS 10 is automated through Central

AOS 10 devices are managed by Central, so their API is Central's API. There is no Mobility Conductor to call, as there is in AOS 8.

- Account on **new Central**: use `aruba-central.md`.
- Account on **Classic Central**: use `aruba-central-classic.md`.
- Still on a Mobility Conductor: that's AOS 8, so use `aos8.md`.

Confirm which Central the account uses before anything else, then follow that jump start for sources, access and grounding.

## Sources (in order of trust)

| Source | Link | Use it for |
|---|---|---|
| AOS 10 overview | https://arubanetworking.hpe.com/techdocs/new-central/content/aos10x/aos-10-overview.htm | What AOS 10 is and how Central manages it |
| AOS 10 technical docs | https://arubanetworking.hpe.com/techdocs/aos/aos10/components/overview/ | Components, network roles, groups |
| Migrating to AOS 10 | https://arubanetworking.hpe.com/techdocs/aos/aos10/migrate/overview/ | Moving from AOS 8 or Instant |

Endpoints come from the Central jump start's sources, not from these pages.

## Orientation: questions to look up, not answers to trust

- Which Central group or scope holds the AP and gateway configuration?
- Which settings are only in the API, and which only in the UI?
- What still works on the devices when Central can't be reached, and what doesn't?

## Prove it in the lab

- Change one WLAN setting through the Central API. How long before the AP shows it?

Record results in `lessons-learned/aos10.md`.
