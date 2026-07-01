# Changelog

## 2026-07-01

### Changed

- 更新 3D 资产标注工具至 v2.1.1，资产名称下拉列表新增 `陶瓷`。

### Verified

- 使用 Blender 5.0.1 自带 Python 3.11.13 重新编译 `asset_annotation_tool_compiled.zip`，并更新发布清单 SHA256。
- 使用 Blender 5.0.1 `--factory-startup` 后台加载新 zip，确认 `ceramic / 陶瓷` 选项存在且插件可正常 register/unregister。

## 2026-05-27

### Changed

- 更新 AIGC 展馆标注工具至 v9.0 编译交付包。
- 更新 3D 资产标注工具至 v2.1 编译交付包。
- 保持 展馆平面图生成器 v1.2.0 编译交付包不变。

### Verified

- AIGC 展馆标注工具 v9.0：同步 2026-05-27 本地编译安装包。
- 3D 资产标注工具 v2.1：同步 2026-05-08 本地编译安装包。
- RELEASES.json 已更新安装包大小和 SHA256。

## 2026-04-29

### Added

- 新增 AIGC 展馆标注工具 v8.0 编译交付包。
- 新增 3D 资产标注工具 v1.6 编译交付包。
- 新增 展馆平面图生成器 v1.2.0 编译交付包。
- 新增安装说明、发布检查清单和构建说明。

### Verified

- AIGC 展馆标注工具：Blender 5.0.1 干净环境中完成结构创建、对象绑定、面积计算、JSON 导出测试。
- 3D 资产标注工具：Blender 5.0.1 干净环境中完成资产标注、自动值同步、JSON 导出测试。
- 展馆平面图生成器：Blender 5.0.1 干净环境中完成 SVG/CSV 导出测试。
