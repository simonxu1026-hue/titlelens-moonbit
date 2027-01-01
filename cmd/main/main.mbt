///|
/// TitleLens CLI.
/// Usage:
///   moon run cmd/main -- "标题一"            analyze one title
///   moon run cmd/main -- "标题一" "标题二"    rank several titles
fn main {
  let args = @env.args()
  let titles : Array[String] = []
  for i, arg in args {
    if i > 0 {
      titles.push(arg)
    }
  }
  if titles.length() == 0 {
    println("用法: titlelens \"标题一\" [\"标题二\" ...]")
    println(
      "单个标题输出三维评分报告，多个标题按总分排序。",
    )
  } else if titles.length() == 1 {
    println(@lib.format_report(@lib.analyze(titles[0])))
  } else {
    let ranked = @lib.rank(titles)
    for i, r in ranked {
      println(
        "第" +
        (i + 1).to_string() +
        "名（总分 " +
        r.scores.total.to_string() +
        "）：" +
        r.title,
      )
    }
    println("")
    println(@lib.format_report(ranked[0]))
  }
}
