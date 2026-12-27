import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 댐 주변지역 친환경 보전 및 활용에 관한 특별법 -/

namespace KoreanLaw.DamConservation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«댐» : LegalTerm .damConservation :=
  ⟨"댐", "제2조제1호", "“댐”이란 「댐건설ㆍ관리 및 주변지역지원 등에 관한 법률」 또는 「발전소주변지역 지원에 관한 법률」의 적용대상이 되는 댐을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«댐수탁관리자» : LegalTerm .damConservation :=
  ⟨"댐수탁관리자", "제2조제2호", "“댐수탁관리자”란 「댐건설ㆍ관리 및 주변지역지원 등에 관한 법률」 제5조에 따라 댐의 관리를 위탁받은 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«댐 주변지역» : LegalTerm .damConservation :=
  ⟨"댐 주변지역", "제2조제3호", "“댐 주변지역”이란 「댐건설ㆍ관리 및 주변지역지원 등에 관한 법률」 또는 「발전소주변지역 지원에 관한 법률」의 적용을 받는 댐의 주변지역(댐 건설 및 운영ㆍ유지 등으로 인하여 경제적ㆍ환경적 영향을 받는 지역을 포함한다) 중 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«댐 및 주변지역 친환경 활용 계획» : LegalTerm .damConservation :=
  ⟨"댐 및 주변지역 친환경 활용 계획", "제2조제4호", "“댐 및 주변지역 친환경 활용 계획”이란 댐 및 댐 주변지역의 자연환경을 보전ㆍ관리하고 댐 주변지역을 활성화하기 위하여 제4조에 따라 수립되고 확정된 계획을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«댐 및 주변지역 친환경 활용 구역» : LegalTerm .damConservation :=
  ⟨"댐 및 주변지역 친환경 활용 구역", "제2조제5호", "“댐 및 주변지역 친환경 활용 구역”이란 댐 및 주변지역 친환경 활용 계획에 반영된 사업의 시행을 위하여 제7조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«댐 및 주변지역 친환경 활용 사업» : LegalTerm .damConservation :=
  ⟨"댐 및 주변지역 친환경 활용 사업", "제2조제6호", "“댐 및 주변지역 친환경 활용 사업”이란 지속가능발전에 입각하여 댐 및 댐 주변지역의 자연환경을 보전ㆍ관리하고 댐 주변지역을 활성화하기 위한 다음 각 목의 사업을 말한다.\n가. 「댐건설ㆍ관리 및 주변지역지원 등에 관한 법률」 제9조제2호에 따른 댐의 효용증진을 위한 사업, 같은 법 제41조의 댐주변지역정비사업 및 같은 법 제43조에 따른 댐주변지역지원사업\n나. 「자연환경보전법」 제38조에 따른 자연환경보전ㆍ이용시설의 설치ㆍ운영\n다. 「산림문화ㆍ휴양에 관한 법률」 제14조에 따른 자연휴양림의 조성, 같은 법 제23조에 따른 숲길의 조성 등\n라. 「발전소주변지역 지원에 관한 법률」에 따른 지원사업\n마. 「관광진흥법」에 따른 관광지 및 관광단지 개발사업\n바. 「친환경농어업 육성 및 유기식품 등의 관리ㆍ지원에 관한 법률」 제16조에 따른 친환경농수산물 등의 생산ㆍ유통ㆍ수출 지원"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제2항. 손실보상 협의 당사자. -/
abbrev consultation (coveredLoss operatorConsultsWithInjuredParty : Prop) : Prop :=
  coveredLoss → operatorConsultsWithInjuredParty

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 댐 및 주변지역 친환경 활용 계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제5조제2항. 댐 친환경 활용 계획의 승인 등 중 ‘60일 이내’. -/
abbrev bound5p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제7조제2항. 댐 및 주변지역 친환경 활용 구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항제1호. 댐 및 주변지역 친환경 활용 구역의 지정 등 중 ‘3년 이내’. -/
abbrev bound7p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제2항제2호. 댐 및 주변지역 친환경 활용 구역의 지정 등 중 ‘3년 이내’. -/
abbrev bound7p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조제3항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항제4호. 행정처분 중 ‘3년 이내’. -/
abbrev bound25p1i4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제1항제5호. 행정처분 중 ‘3년 이내’. -/
abbrev bound25p1i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 벌칙 중 ‘3년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.DamConservation
