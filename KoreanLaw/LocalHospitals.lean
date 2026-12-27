import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방의료원의 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.LocalHospitals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«지방의료원» : LegalTerm .localHospitals :=
  ⟨"지방의료원", "제2조", "이 법에서 “지방의료원”이란 지역주민에 대한 의료사업을 수행할 목적으로 이 법에 따라 설립된 의료기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 설립 및 등기 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item11s2 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item11s2 ∧ item12

/-- 제8조제1항제2호. 임원 중 ‘8명 이상 12명 이하’. -/
abbrev bound8p1i2 (people : Nat) : Prop :=
  people ≥ 8 ∧ people ≤ 12

/-- 제8조제4항제1호. 임원 중 ‘2명 이상’. -/
abbrev bound8p4i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제8조제4항제2호. 임원 중 ‘1명 이상’. -/
abbrev bound8p4i2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제8조제4항제3호. 임원 중 ‘1명 이상’. -/
abbrev bound8p4i3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제8조제4항제4호. 임원 중 ‘1명 이상’. -/
abbrev bound8p4i4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제8조제4항제5호. 임원 중 ‘1명 이상’. -/
abbrev bound8p4i5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조의2제2항제2호. 원장과의 계약 등 중 ‘1개월 이내’. -/
abbrev bound10s2p2i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제11조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제3항. 사업계획서 등의 제출 중 ‘7일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조제3항. 운영평가 및 지도 중 ‘1개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제22조제1항. 운영진단 및 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제3항. 운영진단 및 시정조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.LocalHospitals
