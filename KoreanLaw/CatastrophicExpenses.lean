import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재난적의료비 지원에 관한 법률 -/

namespace KoreanLaw.CatastrophicExpenses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«의료비» : LegalTerm .catastrophicExpenses :=
  ⟨"의료비", "제2조제1호", "\"의료비\"란 질병ㆍ부상 등으로 인한 치료ㆍ재활 과정에서 발생한 다음 각 목의 비용 중 대통령령으로 정하는 범위에 해당하는 비용을 말한다.\n가. 「국민건강보험법」 제41조제2항에 따른 요양급여대상에서 제외되는 사항에 대한 비용 또는 같은 법 제44조에 따라 요양급여를 받은 자가 부담하는 비용\n나. 「의료급여법」 제7조제1항에 따른 의료급여 대상에서 제외되는 사항에 대한 비용 또는 같은 법 제10조에 따라 수급자 본인이 부담하는 비용"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재난적 의료상황» : LegalTerm .catastrophicExpenses :=
  ⟨"재난적 의료상황", "제2조제2호", "\"재난적 의료상황\"이란 질병ㆍ부상 등으로 인한 치료ㆍ재활 과정에서 소득ㆍ재산 수준 등에 비추어 과도한 의료비가 발생하여 경제적 어려움을 겪게 되는 상황을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재난적의료비» : LegalTerm .catastrophicExpenses :=
  ⟨"재난적의료비", "제2조제3호", "\"재난적의료비\"란 이 법에 따른 지원대상자가 속한 가구의 소득ㆍ재산 수준에 비추어 볼 때 지원대상자가 부담하기에 과도한 의료비로서 대통령령으로 정하는 기준에 따라 산정된 비용을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 제1항 기준 충족 또는 장관의 필요성 인정에 따른 충족 간주. -/
abbrev meetsCriteria (ordinaryCriteria ministerRecognizesNeed : Prop) : Prop :=
  ordinaryCriteria ∨ ministerRecognizesNeed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제2항. 지급결정 등 중 ‘30일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제2항. 지급결정 등 중 ‘60일 이내’. -/
abbrev bound12p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조. 지급제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 부당이득의 징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 이의신청 중 ‘90일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제28조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제28조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CatastrophicExpenses
