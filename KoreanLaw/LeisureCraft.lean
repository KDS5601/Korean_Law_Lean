import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수상레저기구의 등록 및 검사에 관한 법률 -/

namespace KoreanLaw.LeisureCraft

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수상레저활동» : LegalTerm .leisureCraft :=
  ⟨"수상레저활동", "제2조제1호", "“수상레저활동”이란 「수상레저안전법」 제2조제1호에 따른 수상레저활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수상레저기구» : LegalTerm .leisureCraft :=
  ⟨"수상레저기구", "제2조제2호", "“수상레저기구”란 「수상레저안전법」 제2조제3호에 따른 수상레저기구를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«동력수상레저기구» : LegalTerm .leisureCraft :=
  ⟨"동력수상레저기구", "제2조제3호", "“동력수상레저기구”란 「수상레저안전법」 제2조제4호에 따른 동력수상레저기구를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수상» : LegalTerm .leisureCraft :=
  ⟨"수상", "제2조제4호", "“수상”이란 「수상레저안전법」 제2조제6호에 따른 수상을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해수면» : LegalTerm .leisureCraft :=
  ⟨"해수면", "제2조제5호", "“해수면”이란 「수상레저안전법」 제2조제7호에 따른 해수면을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«내수면» : LegalTerm .leisureCraft :=
  ⟨"내수면", "제2조제6호", "“내수면”이란 「수상레저안전법」 제2조제8호에 따른 내수면을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«운항구역» : LegalTerm .leisureCraft :=
  ⟨"운항구역", "제2조제7호", "“운항구역”이란 수상레저기구 운항의 안전확보를 위하여 운항할 수 있는 최대구역으로서 기구의 종류, 크기, 구조, 설비 등을 고려하여 대통령령으로 정하는 구역을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제2항. 동력수상레저기구의 사업 이용 여부별 검사 주기. -/
abbrev inspection (subjectToInspection commercialUse : Prop) (years : Nat) : Prop :=
  subjectToInspection → ((commercialUse → years = 1) ∧ (¬commercialUse → years = 5))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 등록 중 ‘1개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제2항. 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 말소등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제2항. 말소등록 중 ‘1개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제15조제2항. 안전검사 중 ‘1년마다’. -/
abbrev cycle15p2 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 안전검사 중 ‘5년마다’. -/
abbrev cycle15p2n2 (years : Nat) : Prop :=
  years = 5

/-- 제19조제1항. 검사대행자의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 과징금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조제2항. 과징금 중 ‘2년 이내’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound30 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제32조제1항제1호. 과태료 중 ‘1개월 이내’. -/
abbrev bound32p1i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제32조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.LeisureCraft
