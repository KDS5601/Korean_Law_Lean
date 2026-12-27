import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 영농형 태양광 발전사업의 활성화 및 지원에 관한 법률 -/

namespace KoreanLaw.Agrivoltaics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농촌» : LegalTerm .agrivoltaics :=
  ⟨"농촌", "제2조제1호", "“농촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농지» : LegalTerm .agrivoltaics :=
  ⟨"농지", "제2조제2호", "“농지”란 「농지법」 제2조제1호가목에 따른 토지를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농업인» : LegalTerm .agrivoltaics :=
  ⟨"농업인", "제2조제3호", "“농업인”이란 「농지법」 제2조제2호에 따른 농업인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«영농형 태양광 발전» : LegalTerm .agrivoltaics :=
  ⟨"영농형 태양광 발전", "제2조제4호", "“영농형 태양광 발전”이란 농작물을 경작하거나 대통령령으로 정하는 다년생식물을 재배하는 농업생산활동을 하면서 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호가목에 따른 태양에너지를 생산하는 활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«영농형 태양광 발전설비» : LegalTerm .agrivoltaics :=
  ⟨"영농형 태양광 발전설비", "제2조제5호", "“영농형 태양광 발전설비”란 영농형 태양광 발전을 위하여 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제3호에 따른 재생에너지 설비 중 농지의 상부에 설치되는 태양에너지 발전설비로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«영농형 태양광 발전사업» : LegalTerm .agrivoltaics :=
  ⟨"영농형 태양광 발전사업", "제2조제6호", "“영농형 태양광 발전사업”이란 농지에서 농업생산활동을 지속하면서 영농형 태양광 발전설비를 설치ㆍ운영하여 「전기사업법」 제2조제3호에 따른 발전사업을 하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«영농형 태양광 발전사업자» : LegalTerm .agrivoltaics :=
  ⟨"영농형 태양광 발전사업자", "제2조제7호", "“영농형 태양광 발전사업자”란 제8조에 따른 허가를 받아 영농형 태양광 발전사업을 하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제4항. 승계 확정 후 준수사항 이행 점검. -/
abbrev inspection (successionConfirmed regularlyChecked : Prop) (years : Nat) : Prop :=
  successionConfirmed → years = 3 ∧ regularlyChecked

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 영농형 태양광 발전사업자 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제1항제2호. 영농형 태양광 발전사업자 중 ‘10명 이상’. -/
abbrev bound5p1i2 (people : Nat) : Prop :=
  people ≥ 10

/-- 제5조제2항. 영농형 태양광 발전사업자 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 영농형 태양광 발전사업부지 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제5항. 발전사업의 허가 중 ‘30일 이내’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제2항. 재생에너지지구 지정의 의제 중 ‘2년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제1항. 발전사업자의 지위 승계 및 사후관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제1항. 발전사업자의 준수사항 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 발전사업 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제1항. 발전사업 허가 취소 등 중 ‘1년 이내’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제1항제1호. 발전사업 허가 취소 등 중 ‘10명 미만’. -/
abbrev bound15p1i1 (people : Nat) : Prop :=
  people < 10

/-- 제15조제1항제1호. 발전사업 허가 취소 등 중 ‘1년 이내’. -/
abbrev bound15p1i1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제1항제1호. 발전사업 허가 취소 등 중 ‘10명 이상’. -/
abbrev bound15p1i1n3 (people : Nat) : Prop :=
  people ≥ 10

/-- 제15조제1항제4호. 발전사업 허가 취소 등 중 ‘1년 이상’. -/
abbrev bound15p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제18조제1항제1호. 임차인 보호 등 중 ‘2회 이상’. -/
abbrev bound18p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제19조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제2항. 감독 중 ‘2년마다’. -/
abbrev cycle26p2 (years : Nat) : Prop :=
  years = 2

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 벌칙 중 ‘5년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Agrivoltaics
