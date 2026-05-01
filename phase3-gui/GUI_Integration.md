# Phase 3: GUI Agents 集成文档

## 资产清单

| 代 | 路径 | 文件数 | 大小 | 状态 |
|:---|:-----|:------|:-----|:-----|
| S1 | `.uos-ai/gui_agents/s1/` | 24 | 296K | ✅ 基础管道 |
| S2 | `.uos-ai/gui_agents/s2/` | 18 | 196K | ✅ 模块化重构 |
| S2.5 | `.uos-ai/gui_agents/s2_5/` | 14 | 120K | ✅ Agent S 融合 |
| S3 | `.uos-ai/gui_agents/s3/` | 35 | 388K | ✅ BBoN 增强 |

## 核心架构

```
┌─────────────────────────────────────────┐
│           GUI Task Pipeline              │
├─────────────────────────────────────────┤
│  Input → Screenshot → Analyze → Act → Verify │
│    ↓        ↓          ↓       ↓       ↓    │
│  UOS原生 截图工具   UI-TARS  ACI操作  对比  │
└─────────────────────────────────────────┘
```

## 已创建的统一接口

- `uos-ai-enhanced/src/gui-agent.js` — 统一 GUI Agent 管理
- `.uos-ai/gui_agents/unified-pipeline.md` — 管道设计文档

## 集成状态

| 组件 | 状态 | 说明 |
|:-----|:-----|:-----|
| S1 基础管道 | ✅ 可复用 | core/Manager.py + core/Worker.py |
| S2 模块化 | ✅ 可复用 | agents/manager.py + agents/grounding.py |
| S3 BBoN | ✅ 可复用 | bbon/behavior_narrator.py + comparative_judge.py |
| ACI 跨平台 | ✅ 可用 | LinuxOSACI.py (直接可用于 UOS) |
| UI-TARS 融合 | ⏳ 待集成 | 本地模型已就绪，需对接 ACI 输出 |
