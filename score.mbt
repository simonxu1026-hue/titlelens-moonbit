///|
fn clamp100(x : Int32) -> Int32 {
  if x < 0 {
    0
  } else if x > 100 {
    100
  } else {
    x
  }
}

///|
/// Dimension score: 15 base points, +22 per matched keyword (capped),
/// plus small structural bonuses passed in by the caller.
fn dimension_score(hits : Int32, bonus : Int32) -> Int32 {
  clamp100(15 + hits * 22 + bonus)
}

///|
#derive(Debug, Eq)
pub struct Scores {
  curiosity : Int32
  controversy : Int32
  revelation : Int32
  total : Int32
}

///|
pub fn score_title(title : String) -> Scores {
  let f = extract_features(title)
  let curiosity_bonus = (if f.question_marks > 0 { 14 } else { 0 }) +
    (if f.digits > 0 { 8 } else { 0 })
  let controversy_bonus = if f.exclamations > 0 { 8 } else { 0 }
  let revelation_bonus = if f.commas > 0 { 6 } else { 0 }
  let curiosity = dimension_score(
    matched_words(title, curiosity_words()).length(),
    curiosity_bonus,
  )
  let controversy = dimension_score(
    matched_words(title, controversy_words()).length(),
    controversy_bonus,
  )
  let revelation = dimension_score(
    matched_words(title, revelation_words()).length(),
    revelation_bonus,
  )
  let total = clamp100(
    (curiosity + controversy + revelation) / 3 * 4 / 5 +
    length_score(f.length) / 5,
  )
  { curiosity, controversy, revelation, total, }
}
