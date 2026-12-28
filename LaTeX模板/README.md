# 西安交通大学试卷 LaTeX 模板

[返回仓库首页](../README.md) · [完整试卷预览](paper.pdf) · [空白试卷预览](blank.pdf)

模板参考 2023–2024 学年离散数学试卷制作，供个人排版练习使用。完整示例共三页，空白模板共一页。

## 字体安装

从 [Releases](https://github.com/IonProduct/XJTU_exam_paper_remake/releases) 下载 `XJTU_Fonts.zip`，解压到本目录。确认 [fonts/](fonts/) 下有 `NotoSerifCJKsc-Regular.otf` 和 `NotoSerifCJKsc-Bold.otf`。数学字体使用 STIX Two Math。

## 编译与预览

使用完整 TeX Live 的 XeLaTeX：

```sh
latexmk -xelatex paper.tex
latexmk -xelatex blank.tex
```

或使用 Tectonic（首次运行联网获取依赖）：

```sh
tectonic -X compile paper.tex
tectonic -X compile blank.tex
```

在 Overleaf 上传整个目录，选择 XeLaTeX 和所需主文件。保留 fonts/ 和 figures/ 相对路径。
若手动使用 xelatex，至少编译两遍以更新总页数。

## 试卷编写指南

1. 先修改 metadata.tex，再复制 blank.tex 开始新卷。完整示例用于对照版式。
2. 用 `\ExamSection{完整大题标题}` 创建题型标题；分值写在标题内。
3. 小题使用 questions 环境及 `\item`；小问使用 subquestions 环境。
4. 独立大题用 `\MajorQuestion{三}{8}` 后接题干。序号显式填写，便于按原卷保留结构。
5. 填空使用 `\Blank` 或 `\Blank[40bp]`。
6. 图示用 `\ExamFigure{265bp}{figures/name.pdf}`，与前文一起核验分页。
7. 源码中的 `\newpage` 是完整示例为匹配原卷分布设置的分页点；新卷根据题量重新安排。
8. 保留原题题意和分值；排版模板不负责修订内容。若需勘误，另行说明。
9. 不添加考点、解题提示、答案或无依据的作答留白。
10. 正文过长时先调整合理分页，避免通过缩小字体塞入页面。每次改题后编译并逐页检查。
11. 输出文件名推荐“2023-2024_离散数学_A卷_试题_个人重排版.pdf”。

## 参考卷内容处理
本示例保留原题及图示。原卷“环积”“幺关系”“可数集”等用语照录，未作学术勘误。
题目内容通过 LaTeX 重新排版；仅三幅图示从原卷提取为矢量 PDF，并非把整页截图嵌入模板。

## 文件与版式

- xjtu-exam.cls：统一版式。
- metadata.tex：课程、卷别、日期和答题提示。未知日期置空。
- paper.tex + questions.tex：按参考卷录入的完整三页示例。
- blank.tex：供新试卷填写的简短模板入口。
- figures/：从参考 PDF 单独提取的三幅矢量图，示例保留原图连接和标注。
- fonts/：Noto Serif CJK SC 字体安装目录及许可证。

以《2023-2024_离散数学_试卷.pdf》为视觉基准。
A4；每页外框左上角为 (75,35) bp，宽 470 bp、高 745 bp；正文左边 85 bp，右边约 535 bp。
首页包含 22 bp 加粗主标题、成绩框、课程、学院、专业班号、姓名、学号、考试日期、期中与期末方框，以及答题纸提示。
续页不重复首页信息。右下角自动显示“第 n 页 / 共 N 页”。
正文 12.6 bp，基线间距 24.5 bp；大题标题 13.4 bp 加粗；小题采用“1、”，续行悬挂缩进。
题目集中排列，不预留大块作答空间，不在右侧逐题追加分值。
页面边框与页码以本次参考卷为准。
