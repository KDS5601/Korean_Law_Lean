import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농업생산기반시설 및 주변지역 활용에 관한 특별법 -/

namespace KoreanLaw.FarmInfrastructure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농업생산기반시설» : LegalTerm .farmInfrastructure :=
  ⟨"농업생산기반시설", "제2조제1호", "“농업생산기반시설”이란 「농어촌정비법」 제2조제6호에 따른 시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농업생산기반시설관리자» : LegalTerm .farmInfrastructure :=
  ⟨"농업생산기반시설관리자", "제2조제2호", "“농업생산기반시설관리자”란 「농어촌정비법」 제16조에 따라 농업생산기반시설을 관리하는 자 중 국가, 지방자치단체, 「한국농어촌공사 및 농지관리기금법」에 따른 한국농어촌공사를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«주변지역» : LegalTerm .farmInfrastructure :=
  ⟨"주변지역", "제2조제3호", "“주변지역”이란 농업생산기반시설에 인접한 토지로서 제5호에 따른 농업생산기반시설 및 주변지역 활용사업을 위하여 대통령령으로 정하는 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농업생산기반시설 및 주변지역 활용구역» : LegalTerm .farmInfrastructure :=
  ⟨"농업생산기반시설 및 주변지역 활용구역", "제2조제4호", "“농업생산기반시설 및 주변지역 활용구역”이란 제5호에 따른 농업생산기반시설 및 주변지역 활용사업을 시행하기 위하여 제7조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농업생산기반시설 및 주변지역 활용사업» : LegalTerm .farmInfrastructure :=
  ⟨"농업생산기반시설 및 주변지역 활용사업", "제2조제5호", "“농업생산기반시설 및 주변지역 활용사업”이란 농업생산기반시설과 「농어촌정비법」 제24조제1항에 따라 폐지된 시설 및 주변지역을 활용하여 유지관리재원 확보와 농어촌 지역경제 활성화를 위한 다음 각 목의 사업을 말한다.\n가. 「농어촌정비법」 제68조에 따른 농어촌주택의 분양ㆍ임대사업, 같은 법 제82조에 따른 농어촌 관광휴양단지개발사업\n나. 「농수산물유통 및 가격안정에 관한 법률」 제43조 및 제50조에 따른 농수산물 공판장, 집하장 설치사업\n다. 「도시와 농어촌 간의 교류촉진에 관한 법률」에 따른 관광농원사업, 농어촌체험ㆍ휴양마을사업의 기반정비\n라. 「관광진흥법」 제2조제6호 및 제7호에 따른 관광지 및 관광단지개발사업\n마. 「국토의 계획 및 이용에 관한 법률」 제2조제6호 및 제11호에 따른 기반시설의 설치사업과 도시ㆍ군계획사업\n바. 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」에 따른 재생에너지 설비설치사업 및 재생에너지 발전사업\n사. 「수소경제 육성 및 수소 안전관리에 관한 법률」에 따른 수소에너지 설비설치사업 및 수소발전사업\n아. 「주택법」에 따른 주택건설사업 및 대지조성사업\n자. 「체육시설의 설치ㆍ이용에 관한 법률」 제10조에 따른 체육시설업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제30조 및 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 사업계획의 수립 및 승인신청 중 ‘3분의 2 이상’. -/
abbrev ratio4p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제4조제1항. 사업계획의 수립 및 승인신청 중 ‘2분의 1 이상’. -/
abbrev ratio4p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제4조제3항. 사업계획의 수립 및 승인신청 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제5조제2항. 사업계획의 승인 등 중 ‘60일 이내’. -/
abbrev bound5p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제8조제1항. 농업생산기반시설등활용구역의 지정 해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항제1호. 농업생산기반시설등활용구역의 지정 해제 등 중 ‘2년 이내’. -/
abbrev bound8p1i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조제1항제2호. 농업생산기반시설등활용구역의 지정 해제 등 중 ‘2년 이내’. -/
abbrev bound8p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제3항. 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 토지등의 수용 또는 사용 중 ‘3분의 2 이상’. -/
abbrev ratio18p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제2항. 토지등의 수용 또는 사용 중 ‘2분의 1 이상’. -/
abbrev ratio18p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제22조제3항. 국ㆍ공유지의 처분제한 등 중 ‘30일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제1항제4호. 행정처분 중 ‘2년 이내’. -/
abbrev bound27p1i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제27조제1항제5호. 행정처분 중 ‘2년 이내’. -/
abbrev bound27p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조. 벌칙 중 ‘3년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조. 벌칙 중 ‘1년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.FarmInfrastructure
