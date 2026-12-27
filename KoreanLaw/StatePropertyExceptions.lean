import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국유재산특례제한법 -/

namespace KoreanLaw.StatePropertyExceptions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«국유재산특례» : LegalTerm .statePropertyExceptions :=
  ⟨"국유재산특례", "제2조", "이 법에서 “국유재산특례”란 다음 각 호의 어느 하나에 해당하는 것을 뜻한다.\n1. 「국유재산법」 제32조제1항, 제34조제1항 또는 제47조제1항에 따르지 아니한 국유재산의 사용료, 대부료, 그 밖의 사용 또는 수익에 대한 대가(이하 “사용료등”이라 한다)의 감면\n2. 「국유재산법」 제35조제1항 또는 제46조제1항에서 정하는 기간을 초과하는 국유재산의 사용허가 또는 대부(이하 “장기 사용허가등”이라 한다)\n3. 「국유재산법」 제55조제1항에 따르지 아니한 국유재산의 양여"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제1항. 국유재산 양여일부터 지정 용도 사용기간. -/
abbrev use (grantReceived designatedUse : Prop) (years : Nat) : Prop :=
  grantReceived → designatedUse ∧ 10 ≤ years

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 국유재산특례 종합계획의 수립 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 국유재산특례 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제11조. 국유재산의 양여 협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 양여의 용도 제한 중 ‘10년 이상’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제12조제2항. 양여의 용도 제한 중 ‘10년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 10

end KoreanLaw.StatePropertyExceptions
