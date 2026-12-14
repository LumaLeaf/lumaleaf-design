<img src="brand/github/lumaleaf.png" alt="LumaLeaf" width="72">

# LumaLeaf Design

[English](README.md) · 简体中文

LumaLeaf 应用共用的折叶标志、字体、颜色与基础控件。可从 [Flutter 组件库](lib/lumaleaf_design.dart)入手，也可直接[浏览组件示例](https://github.com/LumaLeaf/lumaleaf-showcase)。

## 折叶标志

[矢量标志](brand/github/lumaleaf.svg)采用石墨底色 `#202125`、珊瑚色叶面 `#FF7647` 和浅色折面 `#FFAD79`。[PNG 头像](brand/github/lumaleaf.png)适合圆形裁切。Flutter 控件与[图标路径](lib/src/leaf_icon.dart)、[主题参数](lib/src/tokens.dart)一同维护。

## 运行测试 · Flutter 3.41.8

```sh
flutter pub get
flutter analyze --no-fatal-infos
flutter test
```

[Apache-2.0](LICENSE) · [NOTICE](NOTICE)
