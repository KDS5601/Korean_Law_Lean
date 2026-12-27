import KoreanLaw.Core

/-! 수표법 -/

namespace KoreanLaw.Checks

/-- 제29조제3항. 유럽주와 지중해 연안국 사이 수표에 동일한 주 간주 적용. -/
abbrev sameContinent (geographical europeToMediterranean mediterraneanToEurope : Prop) : Prop :=
  geographical ∨ europeToMediterranean ∨ mediterraneanToEurope

/-- 제29조제2항. 국가가 다른 발행지·지급지의 동일 주 여부와 제3항 간주를 반영한 제시기간. -/
abbrev presentation (foreignIssued geographical europeToMediterranean mediterraneanToEurope : Prop)
    (days : Nat) : Prop :=
  foreignIssued → ((sameContinent geographical europeToMediterranean mediterraneanToEurope →
    days ≤ 20) ∧ (¬sameContinent geographical europeToMediterranean mediterraneanToEurope →
    days ≤ 70))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 수취인의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조. 수표채무의 독립성 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 추심위임배서 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조. 상환청구의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 지급거절의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제1항. 거절증서 등의 작성 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Checks
