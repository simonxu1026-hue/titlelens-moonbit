///|
/// Transparent keyword lexicons. Every point in a score can be traced back
/// to a word in one of these lists; there is no black-box model.

///|
pub fn curiosity_words() -> Array[String] {
  [
    "为什么", "怎么", "居然", "竟然", "到底", "谁能想到", "没想到", "藏着",
    "秘密", "背后", "看这", "哪", "吗", "呢",
  ]
}

///|
pub fn controversy_words() -> Array[String] {
  [
    "别再", "不要", "放弃", "错了", "骗局", "凭什么", "懂不懂", "不服",
    "停止", "警惕", "骂", "反对", "别买", "别信", "坑",
  ]
}

///|
pub fn revelation_words() -> Array[String] {
  [
    "原来", "答案", "揭秘", "真相", "原因", "关键", "在于", "终于",
    "明白", "懂了", "其实", "说白了", "一句话",
  ]
}

///|
/// Words that commonly trigger platform exaggeration / clickbait review.
pub fn exaggeration_words() -> Array[String] {
  [
    "震惊", "惊天", "绝对", "保证", "必看", "速看", "删前", "神器",
    "一夜暴富", "包治", "100%", "极致", "史上最", "全网最", "秒杀一切",
    "不看后悔",
  ]
}

///|
/// Return the lexicon entries that occur in `title`, in lexicon order.
pub fn matched_words(title : String, lexicon : Array[String]) -> Array[String] {
  let hits : Array[String] = []
  for word in lexicon {
    if title.contains(word) {
      hits.push(word)
    }
  }
  hits
}
