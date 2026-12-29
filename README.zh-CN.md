# 你好，我是 Caprika 👋

🛠️ **分布式系统工程师 · [Open Design](https://github.com/nexu-io/open-design) 核心维护者**

![TypeScript](https://img.shields.io/badge/-TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)
![Go](https://img.shields.io/badge/-Go-007D9C?style=flat-square&logo=go&logoColor=white)
![Rust](https://img.shields.io/badge/-Rust-A34728?style=flat-square&logo=rust&logoColor=white)
![Python](https://img.shields.io/badge/-Python-366994?style=flat-square&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/-PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/-Docker-186ACE?style=flat-square&logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/-Kubernetes-326CE5?style=flat-square&logo=kubernetes&logoColor=white)
![macOS](https://img.shields.io/badge/-macOS-262626?style=flat-square&logo=apple&logoColor=white)

> 我给编程 Agent 写工具，自己用顺手了就开源。最近我在追踪一条请求，想看清它从终端到 GPU 到底经历了什么。

[English profile](./README.md) · [X](https://x.com/a1chzt) · [npm](https://www.npmjs.com/~caprika)

## 精选项目

### Agent 工具

- 📚 **[Agent Atlas](https://github.com/alchemistklk/agent-atlas)** — 按任务找工具。先试试用 `read-x` 把 X 长文或串文转成 Markdown 或 JSON。
- 📦 **[Hatchra](https://github.com/alchemistklk/hatchra)** — 在一台 Apple Silicon Mac 上，为并行任务分别提供临时 Linux 容器、数据库和预览环境。 [实测数据](https://github.com/alchemistklk/hatchra/tree/v0.4.0/benchmarks)
- 🗂️ **[Agent Wiki](https://github.com/alchemistklk/agent-wiki)** — 把项目决策和修复经验记进本地 Markdown 知识库，用 CLI 或 MCP 查询。
- 📐 **[Show Me MCP](https://github.com/alchemistklk/show-me-mcp)** — 检查生成图表中的文字重叠和溢出，修复后再次验证。 [npm](https://www.npmjs.com/package/show-me-mcp)
- 📅 **[Dot × Feishu](https://github.com/alchemistklk/dot-feishu-workflow)** — 从飞书消息提取需求，检查日历，确认后创建待办。
- 🧪 **[Caprika Agent Lab](https://github.com/alchemistklk/caprika-agent-lab)** — 用可运行的小实验探索文件处理、媒体生成和人工审核。

### Pi 扩展

我在终端使用 [Pi](https://pi.dev)。下面是我为它开发或改造的工具。

- 🖼️ **[pi-image-view](https://github.com/alchemistklk/pi-image-view)** — 把截图变成可点击的 `[Image #1]`，在历史消息里也能重新打开。 [npm](https://www.npmjs.com/package/pi-image-view) · 基于 [pi-image-preview](https://github.com/RielJ/pi-image-preview)
- 💭 **[pi-next-hint](https://www.npmjs.com/package/pi-next-hint)** — 预测下一句中英文输入，按 Tab 接受为草稿，编辑后自行发送。
- 🚦 **[pi-pr-state](https://www.npmjs.com/package/pi-pr-state)** — 在状态栏查看 GitHub 与 Forgejo 的 PR 和 CI 状态，点击直达。 基于 [pi-github-pr](https://github.com/narumiruna/pi-extensions)
- 🧩 **[pi-prompt-snippets](https://github.com/alchemistklk/pi-prompt-snippets)** — 组合常用提示词片段，在编辑器里预览。 [npm](https://www.npmjs.com/package/pi-prompt-snippets)
- 📊 **[pi-show-me](https://www.npmjs.com/package/pi-show-me)** — 直接在 Pi 里查看图表、伪代码、文件树和差异。
- 🔌 **[pi-interop](https://github.com/alchemistklk/pi-interop/tree/feat/release-readiness)** — 让子代理等待后台任务完成的实验性适配器。
- 🎛️ **[pi-powerline-config](https://github.com/alchemistklk/pi-powerline-config)** — 我为 [pi-powerline](https://github.com/jwu/pi-powerline) 调整的状态栏布局、配色和安装器。

### 模型、数据与创作

- 🧠 **[Mini Inference Engine](https://github.com/alchemistklk/mini-inference-engine)** — 单步模拟预填充与解码，观察 KV 缓存如何增长。 [可视化源码](https://github.com/alchemistklk/mini-inference-engine/blob/main/mini_engine/visualizer.html)
- 🏷️ **[APIPrice Data](https://github.com/alchemistklk/apiprice-data)** — 对比大模型 API 的美元和人民币价格，保留来源与核验日期。
- 🎞️ **[Director Frame Atlas](https://github.com/alchemistklk/director-frame-atlas)** — 研究电影构图与光线，为原创画面编写提示词。

### 早期探索

- 🦞 **MioClaw** · *私有原型* — 探索 [OpenClaw](https://github.com/openclaw/openclaw) 时做的桌面助手，尝试把聊天和日常任务放在一起。
- 🖥️ **[Codex HUD](https://github.com/alchemistklk/codex-hud)** — 在 Ghostty 里展示 Codex 会话、Git 和上下文状态的设计实验。
- 🔬 **[nanoGPT](https://github.com/alchemistklk/nanoGPT)** — GPT 训练实验与 PyTorch 性能分析笔记。
- 🦙 **[llama-dev](https://github.com/alchemistklk/llama-dev)** — LoRA 微调、TensorRT-LLM 推理与 Gradio 演示。
- ☕ **[diytomcat](https://github.com/alchemistklk/diytomcat)** — 通过实现一个小型 Java Web 容器理解 Servlet、JSP 和过滤器。
- 📝 **[leetcode_summary](https://github.com/alchemistklk/leetcode_summary)** — 周赛题解与动态规划、树状数组和线段树笔记。

## 开源协作

我在 [@nexu-io](https://github.com/nexu-io) 参与维护 **[Open Design](https://github.com/nexu-io/open-design)**，负责的工作涉及桌面运行时、流式协议、媒体生成和计费。

🟢 [进行中的 PR](https://github.com/search?type=pullrequests&q=is%3Apr+is%3Aopen+is%3Apublic+author%3Aalchemistklk) · 🟣 [已合并的 PR](https://github.com/search?type=pullrequests&q=is%3Apr+is%3Amerged+is%3Apublic+author%3Aalchemistklk)

<details>
<summary>展开查看 10 个项目中的代表性合并记录</summary>

- [发布、暂停和恢复分享链接，同步评论](https://github.com/nexu-io/open-design/pull/8408) · `nexu-io/open-design#8408`
- [检查和编辑生成页面中的元素](https://github.com/nexu-io/open-design/pull/1448) · `nexu-io/open-design#1448`
- [把生成的视频送到飞书](https://github.com/nexu-io/nexu/pull/973) · `nexu-io/nexu#973`
- [加入 Refly 命令行工具](https://github.com/refly-ai/refly/pull/2049) · `refly-ai/refly#2049`
- [整理技能分类和执行方式](https://github.com/refly-ai/refly-skills/pull/49) · `refly-ai/refly-skills#49`
- [保存设计版本后再标记批注状态](https://github.com/nexu-io/opengame/pull/1306) · `nexu-io/opengame#1306`
- [网页充值后刷新桌面端余额](https://github.com/nexu-io/opentv/pull/240) · `nexu-io/opentv#240`
- [适配图片输入和工具完成事件](https://github.com/powerformer/opencode/pull/1) · `powerformer/opencode#1`
- [把扩展图片传递给工具结果](https://github.com/fabric-runtime/pi-fabric/pull/134) · `fabric-runtime/pi-fabric#134`
- [Git 冲突后跳过无冲突的传入文件](https://github.com/apmantza/pi-lens/pull/2055) · `apmantza/pi-lens#2055`
- [保留扩展状态栏中的可点击链接](https://github.com/lmilojevicc/pi-zentui/pull/120) · `lmilojevicc/pi-zentui#120`

</details>

<details>
<summary>Fork 与上游项目</summary>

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

## GitHub 动态

[![GitHub contribution graph](https://ghchart.rshah.org/alchemistklk)](https://github.com/alchemistklk?tab=overview)

## 联系我

[![@a1chzt](https://img.shields.io/badge/-@a1chzt-151515?style=flat-square&logo=x&logoColor=white)](https://x.com/a1chzt)
[![caprika](https://img.shields.io/badge/-caprika-CB3837?style=flat-square&logo=npm&logoColor=white)](https://www.npmjs.com/~caprika)
[![alchemistklk](https://img.shields.io/badge/-alchemistklk-181717?style=flat-square&logo=github&logoColor=white)](https://github.com/alchemistklk)

我在 X 上分享 [GPU 学习笔记](https://x.com/a1chzt/status/2137509765404295596)、[渲染实验](https://x.com/a1chzt/status/2133046369724309909)，偶尔也会放出[一头飞过列车的鲸鱼](https://x.com/a1chzt/status/2133486571307606030)。

---

![像素画里的书桌、睡着的猫和窗外的群山](./caprika.png)
