# Typst 中文简历模板

基于 [ice1000/resume](https://github.com/ice1000/resume) 改写的 Typst 中文简历模板。

## 快速开始

0. 克隆仓库

点击右上角「Use this template」 创建你自己的仓库，然后克隆到本地。或者直接克隆本仓库。

1. 环境安装与初始化
   
   安装 [Typst](https://typst.com)（≥ 0.11）

   推荐搭配 VS Code 插件 [Tinymist](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist)，提供语法高亮、实时预览、自动补全和内联错误提示，写 Typst 体验接近写 Markdown。

   使用 `make init` 初始化项目结构：

   ```bash
   make init
   ```

2. 编辑个人信息

   修改 `resume-private/private_info.json`：

   ```json
   {
       "name_cn": "你的姓名",
       "phone": "+86 你的手机号"
   }
   ```

3. 填写简历内容

   编辑 `resume-cn.typ`，按照模板中的占位提示替换为你的真实经历。

4. 编译

   ```bash
   make
   ```

   生成的 PDF 为 `resume-cn.pdf`。

## 文件说明

| 文件 | 用途 |
|------|------|
| `resume-cn.typ` | 简历主文件，填写你的经历 |
| `style.typ` | 样式定义（字体、布局、辅助函数） |
| `fontawesome.typ` | Font Awesome 图标库 |
| `fonts/` | 字体文件（Font Awesome 6 + Palatino Linotype） |
| `resume-private/private_info.json` | 个人信息（不进入版本控制） |

## 自定义

- **字体**：修改 `style.typ` 中的 `fonts` 列表
- **颜色**：修改 `style.typ` 中 `tech` 函数的 `fill` 颜色
- **边距**：修改 `style.typ` 中 `set page(margin: ...)`
- **页码**：修改 `resume-cn.typ` 中的 `show_page_number` 为 `true`

## 辅助函数

模板提供了几个辅助函数，在 `resume-cn.typ` 中可直接使用：

- `#tech[技术名]` — 技术栈高亮（深蓝色加粗）
- `#res[内容]` — 成果/数据高亮（黑色加粗）
- `#note[内容]` — 灰色辅助说明
- `#ghrepo("用户名/仓库名")` — GitHub 仓库链接（带图标）
- `#fa[#图标名]` — Font Awesome 图标
- `#cventry(tl: .., tr: .., bl: .., br: ..)[详细描述]` — 条目块（标题行 + 副标题行 + 内容）