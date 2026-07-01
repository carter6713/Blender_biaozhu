# Blender 标注插件交付仓库

这是 Blender 标注插件的内部交付仓库，面向标注员分发使用。仓库默认只放编译后的插件安装包、安装说明和版本记录，不存放完整源码。

## 插件下载

| 插件 | 安装包 | 适用 Blender | 状态 |
| --- | --- | --- | --- |
| AIGC 展馆标注工具 v9.0 | [`dist/aigc_pavilion_annotation_v9_compiled.zip`](dist/aigc_pavilion_annotation_v9_compiled.zip) | 5.0.1 | 已测试 |
| 3D 资产标注工具 v2.1.1 | [`dist/asset_annotation_tool_compiled.zip`](dist/asset_annotation_tool_compiled.zip) | 5.0.1 | 已测试 |
| 展馆平面图生成器 v1.2.0 | [`dist/floorplan_generator-1.2.0_compiled.zip`](dist/floorplan_generator-1.2.0_compiled.zip) | 5.0.1 | 已测试 |

## 安装方式

1. 下载需要的 `zip` 安装包。
2. 打开 Blender `编辑 > 偏好设置 > 插件/扩展`。
3. 点击 `从磁盘安装`，选择对应的 `zip`。
4. 勾选启用插件。
5. 如果之前安装过同名 `.py` 源码版插件，请先禁用或删除旧版本，避免重复注册。

详细说明见 [`docs/INSTALL.md`](docs/INSTALL.md)。

## 仓库结构

```text
.
├─ dist/                 # 给标注员安装的编译版 zip
├─ docs/                 # 安装、发布、测试说明
├─ scripts/              # 校验脚本
├─ CHANGELOG.md          # 版本记录
├─ RELEASES.json         # 安装包清单与 SHA256
└─ README.md
```

## 交付原则

- `dist/` 中的 zip 是给标注员使用的交付物。
- 源码文件保留在本地私有目录，不默认提交到本仓库。
- 每次更新 zip 后，请同步更新 `RELEASES.json` 和 `CHANGELOG.md`。
- 标注员使用 Blender 5.0.1 时，编译版与对应源码版功能一致。

## 已知说明

`.pyc` 编译包可以避免直接暴露明文源码，但不是绝对不可逆保护。如果后续需要更强保护，可以升级为 PyArmor 混淆或 `.pyd` 扩展模块。
