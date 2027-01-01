///|
/// Risk warnings: exaggeration words and structural problems that can
/// hurt distribution or trigger platform review.
pub fn warnings(title : String) -> Array[String] {
  let result : Array[String] = []
  let f = extract_features(title)
  for word in matched_words(title, exaggeration_words()) {
    result.push(
      "夸大词风险：「" +
      word +
      "」可能触发标题党审核，建议删改",
    )
  }
  if f.length == 0 {
    result.push("标题为空")
  } else if f.length < 8 {
    result.push("标题过短，信息量不足，信息流里容易被划过")
  } else if f.length > 34 {
    result.push(
      "标题过长，信息流卡片里会被截断，钩子要放前面",
    )
  }
  if f.exclamations >= 2 {
    result.push("感叹号过多，情绪过载，建议最多保留一个")
  }
  result
}

///|
/// Actionable suggestions derived from the weakest dimensions.
pub fn suggestions(title : String) -> Array[String] {
  let result : Array[String] = []
  let f = extract_features(title)
  let s = score_title(title)
  if s.curiosity < 40 {
    result.push(
      "好奇感偏弱：试着用「为什么/到底/居然」开场，或以问号收尾",
    )
  }
  if s.controversy < 40 {
    result.push(
      "争议感偏弱：可以明确站队，如「别再…」「放弃吧」引出不同意见",
    )
  }
  if s.revelation < 40 {
    result.push(
      "揭秘感偏弱：加「原来/答案是/关键在于」，承诺一个具体结论",
    )
  }
  if f.digits == 0 {
    result.push(
      "没有数字：具体数字（如「3件事」「800年」）通常更抓眼",
    )
  }
  if result.length() == 0 {
    result.push(
      "三维均衡，可以直接发布；发布后用真实点击率复盘",
    )
  }
  result
}
