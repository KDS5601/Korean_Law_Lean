import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농업인등의 농외소득 활동 지원에 관한 법률 -/

namespace KoreanLaw.OffFarmIncome

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농업인등» : LegalTerm .offFarmIncome :=
  ⟨"농업인등", "제2조제1호", "“농업인등”이란 다음 각 목에 해당하는 자를 말한다.\n가. 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호의 농업인 중 대통령령으로 정하는 농업인\n나. 「농어업경영체 육성 및 지원에 관한 법률」 제2조제2호의 농업법인 중 대통령령으로 정하는 법인"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농외소득» : LegalTerm .offFarmIncome :=
  ⟨"농외소득", "제2조제2호", "“농외소득”이란 「지방세법」 제197조에 따른 농업소득과 「소득세법」 제19조에 따른 농업 및 임업에서 발생하는 사업소득 외의 소득을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농외소득 활동» : LegalTerm .offFarmIncome :=
  ⟨"농외소득 활동", "제2조제3호", "“농외소득 활동”이란 농외소득을 창출하기 위하여 농업인등이 생산하는 자원과 용역을 활용한 제품 생산, 유통 및 홍보 등의 행위로서 대통령령으로 정하는 일정 규모 이하를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«농산물가공기술활용센터» : Institution .offFarmIncome :=
  ⟨"농산물가공기술활용센터", "제7조제1항", .optional, "지방자치단체는 농업인등의 농외소득원 개발 및 농외소득 활동 지원을 위하여 「농촌진흥법」 제3조에 따른 지방농촌진흥기관에 농산물가공기술활용센터를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 농외소득 활동의 지원에 관한 종합계획 등의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제5조제3항. 실태조사. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 농외소득 활동의 지원에 관한 종합계획 등의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제5항. 농외소득 활동의 지원에 관한 종합계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual4p5 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 사업계획 승인 중 ‘30일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제2항. 사업계획 승인 중 ‘30일 이내’. -/
abbrev bound9p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 사업계획 승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.OffFarmIncome
