#import "style.typ": *

// ========== 配置选项 ==========
#let show_page_number = false
// ==============================

#show: body => style(show_page_number: show_page_number, body)

#let private_info = json("resume-private/private_info.json")
#let resume_name = private_info.name_cn
#let resume_phone = private_info.phone

= #resume_name

#fa[#phone] #resume_phone |
#fa[#envelope] your-email\@example.com |
#fa[#github] #link("https://github.com/your-username")[your-username] |
#fa[#globe] #link("https://your-blog.example.com")[your-blog.example.com]

#text(
  size: 10.5pt,
  weight: "medium",
)[在此写一句话的自我定位，例如：XX 专业本科在读，具备 XX 技术栈开发经验……]

== #fa[#graduation-cap] 教育背景

#cventry(
  tl: [学校名称],
  tr: [起止时间],
)[
  学历，专业；获奖 / 荣誉。#linebreak()
  学生工作 / 实验室经历（可选）#linebreak()
  相关课程：列出 3-5 门与求职方向最相关的课程
]

== #fa[#briefcase] 实习经历

#cventry(
  tl: [公司名称],
  bl: [部门 / 团队],
  br: [职位],
  tr: [#link("https://example.com")[example.com]  起止时间],
)[
  *技术栈：* #tech[主要技术] · #tech[次要技术] · #tech[相关工具]
  - 用 STAR 法则描述工作内容：情境 → 任务 → 行动 → 结果。
  - 优先写带了量化数据的结果（提升 X%、减少 Y 秒、从 A 到 B）。
  - 控制在 3-5 条，每条聚焦一个技术点或业务成果。
]

#cventry(
  tl: [公司名称],
  bl: [部门 / 团队],
  br: [职位],
  tr: [起止时间],
)[
  *技术栈：* #tech[主要技术] · #tech[次要技术]
  - 第二条实习经历（如果没有可以删除这个 cventry 块）。
  - 描述你在其中承担的角色和具体产出。
]

== #fa[#project-diagram] 项目经历

#cventry(
  tl: [项目名称],
  bl: [一句话项目定位 · 平台类型 · 项目性质],
  br: [你的角色],
  tr: [起止时间],
)[
  *技术栈：* #tech[主要技术] · #tech[次要技术] · #tech[相关工具]
  - 描述项目的背景和你要解决的问题。
  - 描述你的技术方案和实现细节。
  - 描述项目成果（最好有量化数据：用户数、性能指标、上线效果等）。
  - 控制在 3-5 条。
]

// 如果只有一个重点项目，可以把下面这段删掉
#cventry(
  tl: [项目名称],
  bl: [一句话项目定位 · 平台类型 · 项目性质],
  br: [你的角色],
  tr: [起止时间],
)[
  *技术栈：* #tech[主要技术] · #tech[次要技术]
  - 第二个项目描述。
]

== #fa[#laptop.code] 专业技能

#grid(
  columns: (auto, auto),
  align: (right, left),
  row-gutter: 11pt,
  gutter: 8pt,

  [*前端工程*], [React、TypeScript，具备前端工程化与性能优化实践经验],
  [*后端开发*], [Golang（Gin / Gorm）、Python（FastAPI），能够完成常见 Web 服务与 RESTful API 开发],
  [*数据存储*], [SQLite、PostgreSQL，具备基础 SQL 设计与数据处理能力],
  [*工程部署*], [Linux 服务器部署、Docker Compose、GitHub Actions，具备基础服务部署实践],
  [*数据科学*], [熟悉 R、Python（Pandas / Scikit-learn）等数据分析工具，具备基础数据分析与统计建模能力],
  [*AI 使用*], [熟练使用 AI 工具（Copilot 和 Cursor 等）辅助开发],
  [*语言能力*], [英语六级（CET-6），具备英文技术协作与文献阅读能力],
)
