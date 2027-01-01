///|
test "matched words keep lexicon order" {
  let hits = matched_words("原来答案在这里", revelation_words())
  assert_eq(hits.length(), 2)
  assert_eq(hits[0], "原来")
}
