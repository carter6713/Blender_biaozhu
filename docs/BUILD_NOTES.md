# 编译说明

本仓库的 zip 是编译交付包，不是源码包。

## 当前编译环境

- Blender: 5.0.1
- Blender Python: 3.11.13
- 平台: Windows 64 位

## 交付包形式

普通源码插件：

```text
plugin_name/
  __init__.py      # 完整源码
```

当前编译交付插件：

```text
plugin_name/
  __init__.py      # 薄加载壳
  *_core.pyc       # 编译后的核心逻辑
```

平面图插件是 Blender Extension 格式，因此保留：

```text
floorplan_generator/
  blender_manifest.toml
  README.md
  __init__.py
  floorplan_generator_core.pyc
```

## 注意

`.pyc` 需要和 Blender 内置 Python 版本匹配。当前 zip 面向 Blender 5.0.1。跨大版本 Blender 使用前需要重新测试。
