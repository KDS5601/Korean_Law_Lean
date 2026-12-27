import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농업ㆍ농촌 공익기능 증진 직접지불제도 운영에 관한 법률 -/

namespace KoreanLaw.DirectPayments

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농업인등» : LegalTerm .directPayments :=
  ⟨"농업인등", "제2조제1호", "“농업인등”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인(같은 법 시행령 제3조제1항제4호 및 제5호를 제외한다. 이하 같다)과 「농어업경영체 육성 및 지원에 관한 법률」 제2조제2호에 따른 농업법인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농업ㆍ농촌의 공익기능» : LegalTerm .directPayments :=
  ⟨"농업ㆍ농촌의 공익기능", "제2조제2호", "“농업ㆍ농촌의 공익기능”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제9호에 따른 기능을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«논농업» : LegalTerm .directPayments :=
  ⟨"논농업", "제2조제3호", "“논농업”이란 지목(地目)과 상관없이 논으로 이용되는 농지에서 벼, 연근, 미나리, 왕골, 그 밖에 대통령령으로 정하는 식물을 재배하는 농업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«밭농업» : LegalTerm .directPayments :=
  ⟨"밭농업", "제2조제4호", "“밭농업”이란 지목과 상관없이 밭으로 이용되는 농지에서 보리, 밀, 콩, 고추, 마늘, 사료작물, 그 밖에 대통령령으로 정하는 식물을 재배하는 농업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농지» : LegalTerm .directPayments :=
  ⟨"농지", "제2조제5호", "“농지”란 「농지법」 제2조제1호에 따른 토지를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«초지» : LegalTerm .directPayments :=
  ⟨"초지", "제2조제6호", "“초지”란 「초지법」 제2조제1호에 해당하는 토지로서 같은 법 제5조에 따라 허가를 받은 토지를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«종사» : LegalTerm .directPayments :=
  ⟨"종사", "제2조제7호", "“종사”란 자기의 비용과 책임으로 농작업을 직접 수행(농작업의 일부만 위탁하는 경우를 포함한다)하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«종합소득금액» : LegalTerm .directPayments :=
  ⟨"종합소득금액", "제2조제8호", "“종합소득금액”이란 「소득세법」 제4조제1항제1호에 따른 금액을 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«농업ㆍ농촌 공익기능 증진 직접지불제도 운영 심의위원회» : Institution .directPayments :=
  ⟨"농업ㆍ농촌 공익기능 증진 직접지불제도 운영 심의위원회", "제23조제1항", .required, "공익직접지불제 운영에 관한 사항을 심의하기 위하여 농림축산식품부장관 소속으로 농업ㆍ농촌 공익기능 증진 직접지불제도 운영 심의위원회(이하 “심의위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 공익직접지불제도 기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제36조제3항. 정보화 및 자료제공의 요청 등. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 국가와 지방자치단체의 책무 중 ‘매년’의 주기. -/
abbrev annual3p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조제1항. 공익직접지불제도 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 공익직접지불제도 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제6조의2. 공익직접지불제도 지원 안내 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 기본직접지불금 지급대상 농지등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 기본직접지불금 지급대상 농지등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제2항제2호. 기본직접지불금 지급대상 농지등 중 ‘1년 이상’. -/
abbrev bound8p2i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제8조제2항제6호. 기본직접지불금 지급대상 농지등 중 ‘1년 이상’. -/
abbrev bound8p2i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제1항. 기본직접지불금 지급대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항제2호. 기본직접지불금 지급대상자 중 ‘1회 이상’. -/
abbrev bound9p1i2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제9조제3항. 기본직접지불금 지급대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제3항제1호. 기본직접지불금 지급대상자 중 ‘5년마다’. -/
abbrev cycle9p3i1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항제3호. 기본직접지불금 지급대상자 중 ‘1회 이상’. -/
abbrev bound9p3i3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조제2항. 등록신청 및 공고 중 ‘매년’의 주기. -/
abbrev annual14p2 (years : Nat) : Prop :=
  years = 1

/-- 제19조제2항. 기본직접지불금의 감액지급 또는 등록제한 중 ‘8년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 8

/-- 제20조제2항. 부당이득금 및 가산금 중 ‘5배 이내’. -/
abbrev bound20p2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제24조제1항. 심의위원회의 구성 및 운영 중 ‘21명 이내’. -/
abbrev bound24p1 (people : Nat) : Prop :=
  people ≤ 21

/-- 제24조제4항. 심의위원회의 구성 및 운영 중 ‘5명 이상’. -/
abbrev bound24p4 (people : Nat) : Prop :=
  people ≥ 5

/-- 제24조제4항. 심의위원회의 구성 및 운영 중 ‘매년’의 주기. -/
abbrev annual24p4 (years : Nat) : Prop :=
  years = 1

/-- 제29조제1항. 기금운용계획안 수립 등 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제36조제3항. 정보화 및 자료제공의 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조제1항. 공익직접지불제도 관련 정보의 공개 및 보호 중 ‘매년’의 주기. -/
abbrev annual37p1 (years : Nat) : Prop :=
  years = 1

/-- 제37조제3항. 공익직접지불제도 관련 정보의 공개 및 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조. 벌칙 중 ‘1년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.DirectPayments
