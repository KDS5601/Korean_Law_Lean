import KoreanLaw.Core

/-! 지진ㆍ화산재해대책법 -/

namespace KoreanLaw.EarthquakeDisasters

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 지진ㆍ지진해일 또는 화산활동의 관측시설 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조제3항. 지진ㆍ지진해일 또는 화산활동의 관측시설 설치 등 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조의4제1항. 성능검사기관의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조의4제1항. 성능검사기관의 지정 취소 중 ‘1년 이내’. -/
abbrev bound6s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제2항. 지진가속도계측과 관리 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조의2제1항. 지진방재종합계획의 수립ㆍ추진 등 중 ‘5년마다’. -/
abbrev cycle9s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조의3제3항. 지진ㆍ화산방재정책위원회 및 전문위원회 중 ‘20명 이내’. -/
abbrev bound9s3p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조의2제3항. 지진해일 대비 주민대피계획 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 국가지진위험지도의 제작ㆍ활용 등 중 ‘5년마다’. -/
abbrev cycle12p2 (years : Nat) : Prop :=
  years = 5

/-- 제13조제2항. 지질ㆍ지반조사 자료 축적ㆍ관리 등 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조제1항. 기존 시설물의 내진보강기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle15p1 (years : Nat) : Prop :=
  years = 5

/-- 제15조제2항. 기존 시설물의 내진보강기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제16조의3제5항. 지진안전 시설물의 인증 및 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의4제2항. 지진안전 시설물의 인증기관의 지정 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조의4제2항제3호. 지진안전 시설물의 인증기관의 지정 및 지정취소 중 ‘2년 이상’. -/
abbrev bound16s4p2i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제19조. 긴급지원체계의 구축 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 토지에의 출입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제29조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EarthquakeDisasters
