///|
test "features count digits and punctuation" {
  let f = @titlelens.extract_features("看这3点？真的！")
  assert_eq(f.digits, 1)
  assert_eq(f.question_marks, 1)
  assert_eq(f.exclamations, 1)
  assert_eq(f.length, 8)
}

///|
test "length score bands" {
  assert_eq(@titlelens.length_score(0), 0)
  assert_eq(@titlelens.length_score(20), 100)
  assert_eq(@titlelens.length_score(40), 40)
}

///|
test "curiosity words raise curiosity score" {
  let plain = @titlelens.score_title("中年人体检注意事项说明")
  let hook = @titlelens.score_title("为什么体检前要改这3件事？")
  assert_true(hook.curiosity > plain.curiosity)
}

///|
test "exaggeration words produce warnings" {
  let ws = @titlelens.warnings("震惊！这个神器保证一夜暴富")
  assert_true(ws.length() >= 3)
}

///|
test "clean title has no exaggeration warning" {
  let ws = @titlelens.warnings("绍兴八字桥为什么能站800年")
  assert_eq(ws.length(), 0)
}

///|
test "rank puts stronger title first" {
  let ranked = @titlelens.rank([
    "中年人体检注意事项", "原来答案藏在这里，为什么没人告诉你？",
  ])
  assert_eq(ranked.length(), 2)
  assert_true(ranked[0].scores.total >= ranked[1].scores.total)
}

///|
test "report mentions title and total" {
  let text = @titlelens.format_report(
    @titlelens.analyze("家里旺不旺看这3点"),
  )
  assert_true(text.contains("家里旺不旺看这3点"))
  assert_true(text.contains("总分"))
}

///|
test "empty title is warned" {
  assert_true(@titlelens.warnings("").length() > 0)
}
