# OpenClaw 113扩展 → UOS AI 移植优先级矩阵

## 🔴 高优先级 (可直接用, 无需额外API Key)
| 扩展 | 文件数 | 用途 | 移植难度 |
|:-----|:------|:-----|:--------|
| browser | 281 | 浏览器控制 | ⭐ 已有browser-master技能 |
| memory-core | 120 | 本地记忆存储 | ⭐⭐ 需对接记忆系统 |
| memory-lancedb | 12 | 向量数据库 | ⭐⭐ |
| memory-wiki | 62 | Wiki知识库 | ⭐⭐ |
| speech-core | 6 | 语音核心 | ⭐ 轻量 |
| image-generation-core | 6 | 图像生成核心 | ⭐ |
| video-generation-core | 6 | 视频生成核心 | ⭐ |
| media-understanding-core | 4 | 媒体理解核心 | ⭐ |

## 🟡 中优先级 (需API Key, 但生态价值高)
| 扩展 | 用途 |
|:-----|:-----|
| openai | OpenAI API桥接 |
| anthropic | Claude API桥接 |
| deepseek | DeepSeek API |
| ollama | 本地Ollama模型 |
| google | Google服务集成 |
| tavily | 网络搜索 |

## 🔵 低优先级 (纯OpenClaw内部用)
| 扩展 | 用途 |
|:-----|:-----|
| thread-ownership | 线程管理 (OpenClaw内部) |
| device-pair | 设备配对 (OpenClaw内部) |
| diagnostics-otel | 遥测诊断 |
| synthetic | 合成测试 |
| shared | 共享工具 |

## ⚫ 不适合移植 (即时通讯/平台绑定)
| 扩展 | 文件数 | 说明 |
|:-----|:------|:-----|
| discord | 336 | Discord机器人 |
| slack | 227 | Slack集成 |
| telegram | 272 | Telegram Bot |
| whatsapp | 207 | WhatsApp |
| ... | ... | 共19个IM扩展 |

## 总结
- 可移植: ~40个 (核心功能类)
- 需API Key: ~30个 (模型提供商)
- 不适合: ~19个 (IM类)
- OpenClaw内部: ~24个
