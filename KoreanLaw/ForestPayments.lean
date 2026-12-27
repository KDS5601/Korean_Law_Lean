import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 임업ㆍ산림 공익기능 증진을 위한 직접지불제도 운영에 관한 법률 -/

namespace KoreanLaw.ForestPayments

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«임업» : LegalTerm .forestPayments :=
  ⟨"임업", "제2조제1호", "“임업”이란 「임업 및 산촌 진흥촉진에 관한 법률」 제2조제1호에 따른 임업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산림» : LegalTerm .forestPayments :=
  ⟨"산림", "제2조제2호", "“산림”이란 「산림자원의 조성 및 관리에 관한 법률」 제2조제1호에 따른 산림을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«임업인등» : LegalTerm .forestPayments :=
  ⟨"임업인등", "제2조제3호", "“임업인등”이란 「임업 및 산촌 진흥촉진에 관한 법률」 제2조제2호에 따른 임업인과 「농어업경영체 육성 및 지원에 관한 법률」 제2조제2호에 따른 농업법인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«임업ㆍ산림의 공익기능» : LegalTerm .forestPayments :=
  ⟨"임업ㆍ산림의 공익기능", "제2조제4호", "“임업ㆍ산림의 공익기능”이란 수원함양(水源涵養), 대기정화, 재해방지, 휴양ㆍ치유, 산림생물다양성 보전, 산림경관 보전 및 탄소흡수 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산지» : LegalTerm .forestPayments :=
  ⟨"산지", "제2조제5호", "“산지”란 「산지관리법」 제2조제1호에 따른 토지를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임산물생산업» : LegalTerm .forestPayments :=
  ⟨"임산물생산업", "제2조제6호", "“임산물생산업”이란 산지에서 대추, 호두, 밤, 그 밖에 대통령령으로 정하는 품목을 생산하는 임업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«육림업» : LegalTerm .forestPayments :=
  ⟨"육림업", "제2조제7호", "“육림업”이란 산지에서 나무를 심거나 가꾸고 경영하는 임업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«종사» : LegalTerm .forestPayments :=
  ⟨"종사", "제2조제8호", "“종사”란 자기의 비용과 책임으로 사업을 수행하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«종합소득금액» : LegalTerm .forestPayments :=
  ⟨"종합소득금액", "제2조제9호", "“종합소득금액”이란 「소득세법」 제4조제1항제1호에 따른 금액을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제3항. 공익직접지불제도 시행 재원 조달. -/
abbrev funding (stateSecuresNecessaryFunds annually : Prop) : Prop :=
  stateSecuresNecessaryFunds ∧ annually

/-- 제24조제3항. 정보화 및 자료제공의 요청 등. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 국가와 지방자치단체의 책무 중 ‘매년’의 주기. -/
abbrev annual3p3 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 임산물생산업 직접지불금 지급대상 산지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제7조제2항제7호. 임산물생산업 직접지불금 지급대상 산지 중 ‘1년 이상’. -/
abbrev bound7p2i7 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제3항. 임산물생산업 직접지불금 지급대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제3항. 소규모임가직접지불금의 지급 중 각 호의 결합(모두). -/
abbrev allItems9p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제13조제2항. 육림업 직접지불금의 지급대상 산지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제14조제3항. 육림업 직접지불금의 지급대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 등록신청 및 공고 중 ‘매년’의 주기. -/
abbrev annual17p2 (years : Nat) : Prop :=
  years = 1

/-- 제22조제2항. 공익직접지불금의 감액지급 또는 등록제한 중 ‘8년 이내’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 8

/-- 제23조제2항. 부당이득금 및 가산금 중 ‘5배 이내’. -/
abbrev bound23p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제24조제3항. 정보화 및 자료제공의 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제1항. 공익직접지불제도 관련 정보의 공개 및 보호 중 ‘매년’의 주기. -/
abbrev annual25p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 벌칙 중 ‘1년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ForestPayments
