///|
#derive(Debug)
pub struct Report {
  title : String
  scores : Scores
  features : Features
  curiosity_hits : Array[String]
  controversy_hits : Array[String]
  revelation_hits : Array[String]
  warnings : Array[String]
  suggestions : Array[String]
}

///|
pub fn analyze(title : String) -> Report {
  {
    title,
    scores: score_title(title),
    features: extract_features(title),
    curiosity_hits: matched_words(title, curiosity_words()),
    controversy_hits: matched_words(title, controversy_words()),
    revelation_hits: matched_words(title, revelation_words()),
    warnings: warnings(title),
    suggestions: suggestions(title),
  }
}

///|
fn join_words(words : Array[String]) -> String {
  if words.length() == 0 {
    "无"
  } else {
    let mut out = ""
    for i, word in words {
      if i > 0 {
        out += "、"
      }
      out += word
    }
    out
  }
}

///|
/// Human-readable report. The CLI prints exactly this text.
pub fn format_report(r : Report) -> String {
  let mut out = "标题：" + r.title + "\n"
  out += "总分 " +
    r.scores.total.to_string() +
    "（好奇 " +
    r.scores.curiosity.to_string() +
    " / 争议 " +
    r.scores.controversy.to_string() +
    " / 揭秘 " +
    r.scores.revelation.to_string() +
    "）\n"
  out += "长度 " +
    r.features.length.to_string() +
    " 字，数字 " +
    r.features.digits.to_string() +
    " 个，问号 " +
    r.features.question_marks.to_string() +
    " 个\n"
  out += "命中词 好奇[" +
    join_words(r.curiosity_hits) +
    "] 争议[" +
    join_words(r.controversy_hits) +
    "] 揭秘[" +
    join_words(r.revelation_hits) +
    "]\n"
  for w in r.warnings {
    out += "⚠ " + w + "\n"
  }
  for s in r.suggestions {
    out += "→ " + s + "\n"
  }
  out
}

///|
/// Analyze several candidate titles and rank them by total score,
/// best first. Ties keep the original order as far as the sort allows.
pub fn rank(titles : Array[String]) -> Array[Report] {
  let reports : Array[Report] = []
  for title in titles {
    reports.push(analyze(title))
  }
  reports.sort_by(fn(a, b) { b.scores.total - a.scores.total })
  reports
}
