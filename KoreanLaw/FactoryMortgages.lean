import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공장 및 광업재단 저당법 -/

namespace KoreanLaw.FactoryMortgages

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공장» : LegalTerm .factoryMortgages :=
  ⟨"공장", "제2조제1호", "“공장”이란 영업을 하기 위하여 물품의 제조ㆍ가공, 인쇄, 촬영, 방송 또는 전기나 가스의 공급 목적에 사용하는 장소를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공장재단» : LegalTerm .factoryMortgages :=
  ⟨"공장재단", "제2조제2호", "“공장재단”이란 공장에 속하는 일정한 기업용 재산으로 구성되는 일단(一團)의 기업재산으로서 이 법에 따라 소유권과 저당권의 목적이 되는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«광업재단» : LegalTerm .factoryMortgages :=
  ⟨"광업재단", "제2조제3호", "“광업재단”이란 광업권(鑛業權)과 광업권에 기하여 광물(鑛物)을 채굴(採掘)ㆍ취득하기 위한 각종 설비 및 이에 부속하는 사업의 설비로 구성되는 일단의 기업재산으로서 이 법에 따라 소유권과 저당권의 목적이 되는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제58조제2항. 법인 설립일부터 1주 내 매수인의 매각대금 지급액. 채권자인 때에는 채권액을 공제한다. -/
abbrev payment (creditor : Bool) (price credit paid days : Nat) : Prop :=
  days ≤ 7 ∧ paid = (if creditor then price - credit else price)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제21조. 공장재단의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 이해관계인의 권리신고 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound33p1 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제34조제1항. 소유권보존등기 신청의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조제2항. 미설립법인이 매수인인 경우의 절차 중 ‘1주 이내’. -/
abbrev bound58p2 (weeks : Nat) : Prop :=
  weeks ≤ 1

/-- 제60조제1항. 목적물 처분에 대한 벌칙 중 ‘3년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조제1항. 목적물 처분에 대한 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.FactoryMortgages
