# Hi, I'm Caprika 👋

🛠️ **Distributed systems engineer · Core maintainer of [Open Design](https://github.com/nexu-io/open-design)**

![TypeScript](https://img.shields.io/badge/-TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)
![Go](https://img.shields.io/badge/-Go-007D9C?style=flat-square&logo=go&logoColor=white)
![Rust](https://img.shields.io/badge/-Rust-A34728?style=flat-square&logo=rust&logoColor=white)
![Python](https://img.shields.io/badge/-Python-366994?style=flat-square&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/-PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/-Docker-186ACE?style=flat-square&logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/-Kubernetes-326CE5?style=flat-square&logo=kubernetes&logoColor=white)
![macOS](https://img.shields.io/badge/-macOS-262626?style=flat-square&logo=apple&logoColor=white)

> I open-source the tools I keep reaching for when I work with coding agents. Right now I’m tracing what happens between a prompt in my terminal and a kernel on the GPU.

[中文主页](./README.zh-CN.md) · [X](https://x.com/a1chzt) · [npm](https://www.npmjs.com/~caprika)

## Featured Projects

### Agent Tools

- 📚 **[Agent Atlas](https://github.com/alchemistklk/agent-atlas)** — Find a tool by task. Start with `read-x` to turn a public X thread into Markdown or JSON.
- 📦 **[Hatchra](https://github.com/alchemistklk/hatchra)** — Give parallel agents separate Linux containers, databases and previews on one Apple Silicon Mac. [Benchmarks](https://github.com/alchemistklk/hatchra/tree/v0.4.0/benchmarks)
- 🗂️ **[Agent Wiki](https://github.com/alchemistklk/agent-wiki)** — Keep decisions and fixes in a local Markdown wiki that agents can search through the CLI or MCP.
- 📐 **[Show Me MCP](https://github.com/alchemistklk/show-me-mcp)** — Catch overlapping labels and overflowing text in generated diagrams, then check the repaired layout. [npm](https://www.npmjs.com/package/show-me-mcp)
- 📅 **[Dot × Feishu](https://github.com/alchemistklk/dot-feishu-workflow)** — Turn a Feishu message into a task after checking the calendar and asking for approval.
- 🧪 **[Caprika Agent Lab](https://github.com/alchemistklk/caprika-agent-lab)** — Try small agent workflows for local files, media and human review.

### Pi Extensions

I use [Pi](https://pi.dev) in the terminal. These are the tools I’ve built or adapted for it.

- 🖼️ **[pi-image-view](https://github.com/alchemistklk/pi-image-view)** — Paste a screenshot as a clickable `[Image #1]` and reopen it from chat history. [npm](https://www.npmjs.com/package/pi-image-view) · Fork of [pi-image-preview](https://github.com/RielJ/pi-image-preview)
- 💭 **[pi-next-hint](https://www.npmjs.com/package/pi-next-hint)** — Suggest the next message in English or Chinese. Press Tab to edit it before sending.
- 🚦 **[pi-pr-state](https://www.npmjs.com/package/pi-pr-state)** — See clickable GitHub and Forgejo pull requests and CI status in the footer. Adapted from [pi-github-pr](https://github.com/narumiruna/pi-extensions)
- 🧩 **[pi-prompt-snippets](https://github.com/alchemistklk/pi-prompt-snippets)** — Combine reusable prompt fragments and preview the result in the editor. [npm](https://www.npmjs.com/package/pi-prompt-snippets)
- 📊 **[pi-show-me](https://www.npmjs.com/package/pi-show-me)** — View diagrams, pseudocode, file trees and diffs inside Pi.
- 🔌 **[pi-interop](https://github.com/alchemistklk/pi-interop/tree/feat/release-readiness)** — Experimental adapter that lets subagents wait for background tasks.
- 🎛️ **[pi-powerline-config](https://github.com/alchemistklk/pi-powerline-config)** — My footer layout, color palette and installer for [pi-powerline](https://github.com/jwu/pi-powerline).

### Models, Data & Creative Tools

- 🧠 **[Mini Inference Engine](https://github.com/alchemistklk/mini-inference-engine)** — Step through prefill and decode in a simulator and watch the KV cache grow. [Visualizer](https://github.com/alchemistklk/mini-inference-engine/blob/main/mini_engine/visualizer.html)
- 🏷️ **[APIPrice Data](https://github.com/alchemistklk/apiprice-data)** — Compare LLM API prices in USD and CNY with source links and verification dates.
- 🎞️ **[Director Frame Atlas](https://github.com/alchemistklk/director-frame-atlas)** — Study framing and lighting in film, then write prompts for original images.

### Earlier Experiments

- 🦞 **MioClaw** · *Private prototype* — I explored [OpenClaw](https://github.com/openclaw/openclaw) and built a desktop assistant for chat and everyday tasks.
- 🖥️ **[Codex HUD](https://github.com/alchemistklk/codex-hud)** — A design sketch for showing Codex session, Git and context information in Ghostty.
- 🔬 **[nanoGPT](https://github.com/alchemistklk/nanoGPT)** — GPT training experiments and PyTorch profiling notes.
- 🦙 **[llama-dev](https://github.com/alchemistklk/llama-dev)** — Experiments with LoRA fine-tuning, TensorRT-LLM inference and Gradio demos.
- ☕ **[diytomcat](https://github.com/alchemistklk/diytomcat)** — Build a small Java web container to understand servlets, JSP and filters.
- 📝 **[leetcode_summary](https://github.com/alchemistklk/leetcode_summary)** — Contest solutions and notes on dynamic programming, Fenwick trees and segment trees.

## Open Source Contributions

I maintain **[Open Design](https://github.com/nexu-io/open-design)** at [@nexu-io](https://github.com/nexu-io). My work spans the desktop runtime, streaming, media generation and billing.

🟢 [Open PRs](https://github.com/search?type=pullrequests&q=is%3Apr+is%3Aopen+is%3Apublic+author%3Aalchemistklk) · 🟣 [Merged PRs](https://github.com/search?type=pullrequests&q=is%3Apr+is%3Amerged+is%3Apublic+author%3Aalchemistklk)

<details>
<summary>Selected merged pull requests across 10 projects</summary>

- [Publish, pause and resume share links with synced comments](https://github.com/nexu-io/open-design/pull/8408) · `nexu-io/open-design#8408`
- [Inspect and edit elements in a generated design](https://github.com/nexu-io/open-design/pull/1448) · `nexu-io/open-design#1448`
- [Deliver generated videos to Feishu](https://github.com/nexu-io/nexu/pull/973) · `nexu-io/nexu#973`
- [Add the Refly CLI](https://github.com/refly-ai/refly/pull/2049) · `refly-ai/refly#2049`
- [Document skill categories and execution patterns](https://github.com/refly-ai/refly-skills/pull/49) · `refly-ai/refly-skills#49`
- [Wait for a saved design before marking annotations](https://github.com/nexu-io/opengame/pull/1306) · `nexu-io/opengame#1306`
- [Refresh the desktop balance after a web top-up](https://github.com/nexu-io/opentv/pull/240) · `nexu-io/opentv#240`
- [Support image input and tool completion in the runtime](https://github.com/powerformer/opencode/pull/1) · `powerformer/opencode#1`
- [Forward images from extensions to tool results](https://github.com/fabric-runtime/pi-fabric/pull/134) · `fabric-runtime/pi-fabric#134`
- [Skip clean incoming files after a Git conflict](https://github.com/apmantza/pi-lens/pull/2055) · `apmantza/pi-lens#2055`
- [Preserve clickable links in extension status lines](https://github.com/lmilojevicc/pi-zentui/pull/120) · `lmilojevicc/pi-zentui#120`

</details>

<details>
<summary>Forks and upstream projects</summary>

- [Hiddify-Manager](https://github.com/alchemistklk/Hiddify-Manager) ← [hiddify/Hiddify-Manager](https://github.com/hiddify/Hiddify-Manager)
- [claude-code](https://github.com/alchemistklk/claude-code) ← [ultraworkers/claw-code](https://github.com/ultraworkers/claw-code)
- [codex-computer-use-mcp](https://github.com/alchemistklk/codex-computer-use-mcp) ← [tmustier/codex-computer-use-mcp](https://github.com/tmustier/codex-computer-use-mcp)
- [hiddifypanel](https://github.com/alchemistklk/hiddifypanel) ← [hiddify/hiddifypanel](https://github.com/hiddify/hiddifypanel)
- [pi-fabric](https://github.com/alchemistklk/pi-fabric) ← [fabric-runtime/pi-fabric](https://github.com/fabric-runtime/pi-fabric)
- [pi-lens](https://github.com/alchemistklk/pi-lens) ← [apmantza/pi-lens](https://github.com/apmantza/pi-lens)
- [pi-session-name](https://github.com/alchemistklk/pi-session-name) ← [ttttmr/pi-session-name](https://github.com/ttttmr/pi-session-name)
- [pi-subagents](https://github.com/alchemistklk/pi-subagents) ← [tintinweb/pi-subagents](https://github.com/tintinweb/pi-subagents)
- [pi-subagents-nicobailon](https://github.com/alchemistklk/pi-subagents-nicobailon) ← [nicobailon/pi-subagents](https://github.com/nicobailon/pi-subagents)
- [pi-zentui](https://github.com/alchemistklk/pi-zentui) ← [lmilojevicc/pi-zentui](https://github.com/lmilojevicc/pi-zentui)

</details>

## GitHub Activity

[![GitHub contribution graph](https://ghchart.rshah.org/alchemistklk)](https://github.com/alchemistklk?tab=overview)

## Connect

[![@a1chzt](https://img.shields.io/badge/-@a1chzt-151515?style=flat-square&logo=x&logoColor=white)](https://x.com/a1chzt)
[![caprika](https://img.shields.io/badge/-caprika-CB3837?style=flat-square&logo=npm&logoColor=white)](https://www.npmjs.com/~caprika)
[![alchemistklk](https://img.shields.io/badge/-alchemistklk-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/alchemistklk)

On X I share [GPU notes](https://x.com/a1chzt/status/2137510725937721599), [rendering experiments](https://x.com/a1chzt/status/2133046369724309909) and the occasional [flying whale](https://x.com/a1chzt/status/2133486571307606030).

---

![Caprika’s pixel-art desk with a sleeping cat and mountains outside](./caprika.png)
