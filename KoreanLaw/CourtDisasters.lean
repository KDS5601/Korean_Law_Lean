import KoreanLaw.Core

/-! 법원재난에 기인한 민형사사건 임시조치법 -/

namespace KoreanLaw.CourtDisasters

/-- 제4조. 법원장의 소명자료 및 제출일 공고. -/
abbrev publication (disaster evidenceAndDate localDaily : Prop) (times : Nat) : Prop :=
  disaster → evidenceAndDate ∧ localDaily ∧ 2 ≤ times

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 조치의 절차 중 ‘6개월 이내’. -/
abbrev bound2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조. 공고 중 ‘2회 이상’. -/
abbrev bound4 (times : Nat) : Prop :=
  times ≥ 2

end KoreanLaw.CourtDisasters
