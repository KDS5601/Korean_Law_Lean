import KoreanLaw.Core

/-! 학생맞춤통합지원법 -/

namespace KoreanLaw.StudentSupport

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제4항. 시ㆍ도학생맞춤통합지원위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제4항. 지역학생맞춤통합지원위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 중앙학생맞춤통합지원센터의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 시ㆍ도학생맞춤통합지원센터 및 지역학생맞춤통합지원센터의 설치ㆍ지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 학생맞춤통합지원을 위한 실태조사 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 학생맞춤통합지원을 위한 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제5항. 학생별 지원ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 학교 밖 청소년에 대한 학업복귀 지원 중 ‘매년’의 주기. -/
abbrev annual16p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 학생맞춤통합지원정보시스템의 구축ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제17조제2항. 학생맞춤통합지원정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 정보의 요청 및 활용 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.StudentSupport
