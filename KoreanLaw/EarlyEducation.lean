import KoreanLaw.Core

/-! 유아교육법 -/

namespace KoreanLaw.EarlyEducation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제2항. 유아교육발전기본계획 중 ‘5년마다’. -/
abbrev cycle3s2p2 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제4항. 유아교육발전기본계획 중 ‘5년마다’. -/
abbrev cycle3s2p4 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제5항. 유아교육발전기본계획 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의2제8항. 유아교육발전기본계획 중 ‘매년’의 주기. -/
abbrev annual3s2p8 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제1항. 교육통계조사 등 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제3항. 교육통계조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의2제5항. 교육통계조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 유치원의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제8조의2제8호. 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount8s2i8 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제19조의3제5항. 유치원운영위원회의 설치 등 중 ‘5명 이상 11명 이내’. -/
abbrev bound19s3p5 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 11

/-- 제19조의3제6항. 유치원운영위원회의 설치 등 중 ‘1명 이상’. -/
abbrev bound19s3p6 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조의4제3항. 유치원운영위원회 위원의 결격사유 확인을 위한 범죄경력 등 조회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조의9제1항. 유치원회계의 운영 중 ‘매년’의 주기. -/
abbrev annual19s9p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조의9제5항. 유치원회계의 운영 중 ‘2개월 이내’. -/
abbrev bound19s9p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제20조제3항. 교직원의 구분 중 ‘매년’의 주기. -/
abbrev annual20p3 (years : Nat) : Prop :=
  years = 1

/-- 제22조제3항. 교원의 자격 중 ‘15년 이상’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제22조의2. 교사 자격 취득의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제3호. 교사 자격 취득의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount22s2i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제22조의5제1항. 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 보조금 등의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 유치원의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제32조제1항. 유치원의 폐쇄 등 중 ‘1년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제1항제2호. 유치원의 폐쇄 등 중 ‘3회 이상’. -/
abbrev bound32p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제32조제1항제3호. 유치원의 폐쇄 등 중 ‘3개월 이상’. -/
abbrev bound32p1i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제32조제3항. 유치원의 폐쇄 등 중 ‘1년 이내’. -/
abbrev bound32p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound34p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제35조제2항. 과태료 중 ‘3회 이상’. -/
abbrev bound35p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제35조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EarlyEducation
