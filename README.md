# AI Meets the API

LLM-guided jump starts for building with HPE Networking APIs. You describe the system; the AI helps you build it.

> Public information only: this repo points to vendor documentation instead of copying it, because APIs change.
>
> A personal project, not an official HPE resource. Use lab environments; you're responsible for what you run.

## Start

1. Add the files in this repo to your AI project's knowledge. Any AI assistant that reads files works: Claude, ChatGPT, Copilot and others.
2. Tell the AI: **run Start Here**.

The AI walks you through setup, one step at a time: your machine, GitHub, API access, and your project instructions. It finishes with a check that prints your org name.

## What's here

| Path | What it is |
|---|---|
| `START-HERE.md` | Setup, guided by the AI. Includes the questionnaire that writes your project instructions |
| `platforms/` | One jump start per platform: where the docs live, how to ground the AI, and what to prove in a lab |
| `lessons-learned/` | What people learned the hard way. Living, dated, open to contributions |
| `examples/` | Sample output, such as a finished set of project instructions |
| `scripts/` | Small helpers: machine setup (`setup.sh` for macOS, `setup.ps1` for Windows) and hello-API checks |
| `templates/` | Credential file templates. Your filled-in copies never get committed |

## Platforms

| Platform | Jump start |
|---|---|
| Mist | `platforms/mist.md` |
| Aruba Central (new Central) | `platforms/aruba-central.md` |
| HPE GreenLake platform | `platforms/greenlake.md` |
| Aruba CX switches | `platforms/aruba-cx.md` |
| Aruba EdgeConnect SD-WAN | `platforms/edgeconnect.md` |
| ClearPass | `platforms/clearpass.md` |
| Apstra | `platforms/apstra.md` |
| Junos devices (EX, SRX, MX) | `platforms/junos.md` |
| AOS 10 (APs and gateways, through Central) | `platforms/aos10.md` |
| AOS 8 (Mobility Conductor, controllers) | `platforms/aos8.md` |
| Fabric Composer | `platforms/fabric-composer.md` |
| User Experience Insight (UXI) | `platforms/uxi.md` |
| Routing Director | `platforms/routing-director.md` |
| Classic Aruba Central | `platforms/aruba-central-classic.md` |

To add one, copy `platforms/_template.md`. See `CONTRIBUTING.md`.

## License

MIT. See `LICENSE`. Use it, adapt it, share it; keep the notice.
