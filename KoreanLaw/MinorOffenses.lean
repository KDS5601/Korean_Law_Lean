import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경범죄 처벌법 -/

namespace KoreanLaw.MinorOffenses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제1항. 정의 선언. -/
def «정의».«범칙행위» : LegalTerm .minorOffenses :=
  ⟨"범칙행위", "제6조제1항", "이 장에서 \"범칙행위\"란 제3조제1항 각 호 및 제2항 각 호의 어느 하나에 해당하는 위반행위를 말하며, 그 구체적인 범위는 대통령령으로 정한다."⟩

/-- 제6조제2항. 정의 선언. -/
def «정의».«범칙자» : LegalTerm .minorOffenses :=
  ⟨"범칙자", "제6조제2항", "이 장에서 \"범칙자\"란 범칙행위를 한 사람으로서 다음 각 호의 어느 하나에 해당하지 아니하는 사람을 말한다.\n1. 범칙행위를 상습적으로 하는 사람\n2. 죄를 지은 동기나 수단 및 결과를 헤아려볼 때 구류처분을 하는 것이 적절하다고 인정되는 사람\n3. 피해자가 있는 행위를 한 사람\n4. 18세 미만인 사람"⟩

/-- 제6조제3항. 정의 선언. -/
def «정의».«범칙금» : LegalTerm .minorOffenses :=
  ⟨"범칙금", "제6조제3항", "이 장에서 \"범칙금\"이란 범칙자가 제7조에 따른 통고처분에 따라 국고 또는 제주특별자치도의 금고에 납부하여야 할 금전을 말한다."⟩

/-- 제8조의2제1항. 정의 선언. -/
def «정의».«범칙금 납부대행기관» : LegalTerm .minorOffenses :=
  ⟨"범칙금 납부대행기관", "제8조의2제1항", "범칙금은 제8조에 따른 납부 방법 외에 대통령령으로 정하는 범칙금 납부대행기관을 통하여 신용카드, 직불카드 등(이하 \"신용카드등\"이라 한다)으로 낼 수 있다. 이 경우 \"범칙금 납부대행기관\"이란 정보통신망을 이용하여 신용카드등에 의한 결제를 수행하는 기관으로서 대통령령으로 정하는 바에 따라 범칙금 납부대행기관으로 지정받은 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 경범죄의 종류 중 ‘10만원 이하’(원 단위). -/
abbrev amount3p1 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제3조제2항. 경범죄의 종류 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조제2항. 경범죄의 종류 중 ‘20만원 이하’(원 단위). -/
abbrev amount3p2 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제3조제3항. 경범죄의 종류 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제3항. 경범죄의 종류 중 ‘60만원 이하’(원 단위). -/
abbrev amount3p3 (won : Nat) : Prop :=
  won ≤ 600000

/-- 제6조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 범칙금의 납부 중 ‘10일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조제1항. 범칙금의 납부 중 ‘5일 이내’. -/
abbrev bound8p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제8조제2항. 범칙금의 납부 중 ‘20일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조제1항. 통고처분 불이행자 등의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.MinorOffenses
