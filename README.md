![Caprika · A pixel-art desk with a terminal, a sleeping cat and mountains outside the window](./caprika.png)

# 你好，我是 Caprika 👋

我给 Agent 写工具，自己用顺手了就开源。最近在研究 GPU 推理，也在试着让 Agent 接手 3D 场景的搭建、预览和渲染。

I build open-source tools for AI agents and maintain [Open Design](https://github.com/nexu-io/open-design). I share experiments in GPU inference and 3D rendering on [X · @a1chzt](https://x.com/a1chzt).

## 从一个问题开始 · Start with a project

### [Agent Atlas](https://github.com/alchemistklk/agent-atlas)　让 Agent 读完一篇 X 长文

把公开链接交给 `read-x`，拿到 Markdown 或 JSON。支持长文、串文和一页回复。通过 FxTwitter 读取，无需 X API Key。

Read public X posts and threads from the CLI or install the skill for your agent.

[安装与示例 · Quick start](https://github.com/alchemistklk/agent-atlas#001--read-x) · [使用限制 · Limits](https://github.com/alchemistklk/agent-atlas/blob/main/docs/read-x.md)

### [Hatchra](https://github.com/alchemistklk/hatchra)　多个 Agent 并行跑测试，数据库怎么分？

在 Apple Silicon Mac 上，让每个任务独享一套临时 PostgreSQL 和 Redis。任务结束自动清理。

Run offline checks in disposable Linux containers that share a single Colima VM.

[安装与自检 · Install](https://github.com/alchemistklk/hatchra#install) · [测试脚本与原始数据 · Benchmarks](https://github.com/alchemistklk/hatchra/tree/v0.4.0/benchmarks)

### [Mini Inference Engine](https://github.com/alchemistklk/mini-inference-engine)　下一个 token 是怎么出来的？

下载仓库，在浏览器里打开 `mini_engine/visualizer.html`。单步跑一次模拟请求，看 KV Cache 何时写入、增长和释放。

Step through prefill and decode in an interactive simulation.

[可视化源码 · Visualizer](https://github.com/alchemistklk/mini-inference-engine/blob/main/mini_engine/visualizer.html) · [GPU 计时实验 · Timing experiment](https://x.com/a1chzt/status/2134904448623525929)

## 我想试的事 · What I’m exploring

我对递归自我改进（RSI）的兴趣，来自一个很具体的问题。如果两个 Agent 在并行测试时写乱了同一张表，它们能不能自己找到冲突、改进工具，再用同一组测试证明问题解决了？

I’m exploring how agents can turn a recurring failure into a tool improvement and a regression test. In 3D rendering, I’m interested in how an agent can tell which shots need another render after a scene changes.

[图表布局检查 · show-me-mcp](https://github.com/alchemistklk/show-me-mcp) · [分镜与提示词 · Director Frame Atlas](https://github.com/alchemistklk/director-frame-atlas)

## 开源维护 · Maintenance

I’m a core maintainer of [Open Design](https://github.com/nexu-io/open-design) at [@nexu-io](https://github.com/nexu-io). I work on the desktop runtime, streaming protocol, CLI, image and video generation, accounts, and billing. [Browse my merged pull requests](https://github.com/nexu-io/open-design/pulls?q=is%3Apr+author%3Aalchemistklk+is%3Amerged).

I also ship releases of two [Pi](https://pi.dev) extensions, [pi-lens](https://github.com/alchemistklk/pi-lens) and [pi-image-view](https://github.com/alchemistklk/pi-image-view), forked from [apmantza/pi-lens](https://github.com/apmantza/pi-lens) and [RielJ/pi-image-preview](https://github.com/RielJ/pi-image-preview).

[@nexu-io](https://github.com/nexu-io) · [@refly-ai](https://github.com/refly-ai) · [来聊聊你的项目 · Show me what you’re building](https://x.com/a1chzt/status/2135321753387954197)
