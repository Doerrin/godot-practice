# Pong 笔记

## 学到的

- **场景与节点**：球、挡板、边墙各自是独立场景，靠 `Area2D` 的重叠检测互相通信，而不是互相持有引用。
- **`_physics_process` 与 `_process`**：球的位移写在 `_physics_process` 里，按帧累加 `position`。
- **分组**：球在 `_ready` 里 `add_to_group("Ball")`，边墙和挡板用 `is_in_group("Ball")` 找它，解耦了具体节点路径。
- **输入映射**：`project.godot` 里定义了 `player1_up/dw`、`player2_up/dw`，脚本用 `Input.get_action_strength()` 取按键强度。
- **Autoload**：`Point` 被注册成单例，用于计分。

## 未来可能的方向（未决定）

这些只是候选，不代表要做。等某个方向变成「这次就做它」，再开一条 issue，并写清验收标准。

- [ ] **逻辑优化** —— 待细化：具体优化什么还没定。可能是球速随回合递增、碰撞角度受击球点影响、难度曲线。
- [ ] **图片优化** —— 待细化：可能是球和挡板换成像素风 sprite，也可能只换图标与背景线条。

判断能不能转成 issue 的标准：写得出「做完之后怎么验证」才算。

## 已知未完成

- 计分逻辑尚未实现。`point_scene/point_scene.tscn` 场景已搭好，但 `point/point.gd` 和 `point/label.gd` 是空脚本。
