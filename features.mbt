///|
/// Basic, transparent features extracted from a title.
/// All counts are over Unicode code points as seen by MoonBit `Char`.
#derive(Debug, Eq)
pub struct Features {
  length : Int32
  digits : Int32
  question_marks : Int32
  exclamations : Int32
  commas : Int32
}

///|
pub fn extract_features(title : String) -> Features {
  let mut digits = 0
  let mut question_marks = 0
  let mut exclamations = 0
  let mut commas = 0
  for c in title {
    if c >= '0' && c <= '9' {
      digits += 1
    } else if c == '?' || c == '？' {
      question_marks += 1
    } else if c == '!' || c == '！' {
      exclamations += 1
    } else if c == ',' || c == '，' || c == '、' {
      commas += 1
    }
  }
  { length: title.length(), digits, question_marks, exclamations, commas, }
}

///|
/// Ideal length band for Chinese feed titles: long enough to carry a hook,
/// short enough to survive truncation in a feed card.
pub fn length_score(length : Int32) -> Int32 {
  if length >= 12 && length <= 28 {
    100
  } else if length >= 8 && length <= 34 {
    70
  } else if length == 0 {
    0
  } else {
    40
  }
}
