# Pong

经典乒乓练习：左右两块挡板对打，球撞到挡板后反向，撞到上下边墙后回到初始位置，并给对方计分。

## 玩法

| 玩家 | 按键 |
|------|------|
| 玩家 1（左） | `↑` / `↓` |
| 玩家 2（右） | `W` / `S` |

## 结构

| 目录 | 内容 |
|------|------|
| `Pong/` | 球的移动与复位，复位时按出界方向给一方计分 |
| `player/` | 两块挡板，检测与球重叠后改变球的水平方向 |
| `wall/` | 上下边墙，球越界时调用球的复位 |
| `point/` | 计分数据（`Point` 单例）与两块分数字牌 |
| `point_scene/` | 计分场景，左右各一个 `Label` |
| `bin/` | 导出产物，**不进仓库**，发布在 Releases |

## 当前状态

双人对打正常，双方计分正常。最新发布 [v1.0.0](https://github.com/Doerrin/godot-practice/releases/tag/pong-v1.0.0)。

## 下载

[Windows 版 v1.0.0](https://github.com/Doerrin/godot-practice/releases/download/pong-v1.0.0/Pong-win64-v1.0.0.zip) · [全部版本](https://github.com/Doerrin/godot-practice/releases)

## 导出

`export_presets.cfg` 里配了 Windows Desktop 预设，输出目录是 `bin/`（已被 `.gitignore` 忽略）。

注意 `binary_format/embed_pck=false`：`Pong.exe` 必须和 `Pong.pck` 放在同一目录才能运行，发布时要一起打包。

## AI 辅助说明

| 方面 | 程度 | 说明 |
|------|------|------|
| 文档 | 部分 | 本 README 与 NOTES 由 AI 起草，本人补充与确认 |
| 管理 | 部分 | 仓库结构、`.gitignore`、提交整理、版本标签与 Release 发布 |
| 代码 | 人工 | 游戏逻辑、场景搭建、输入映射全部本人完成 |
| 美术 | 开源 | 图标为 Godot 引擎默认图标，随引擎以 MIT 分发 |

- **工具**：DeepSeek Harness（2026-12）
- **人工核对**：AI 产出的文档与配置均已逐条确认，游戏代码未由 AI 修改
