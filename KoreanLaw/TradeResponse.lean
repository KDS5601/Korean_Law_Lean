import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 통상환경변화 대응 및 지원 등에 관한 법률 -/

namespace KoreanLaw.TradeResponse

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«통상조약 등» : LegalTerm .tradeResponse :=
  ⟨"통상조약 등", "제2조제1호", "\"통상조약 등\"이란 「통상조약의 체결절차 및 이행에 관한 법률」 제2조제1호에 따른 통상조약 등 무역ㆍ통상에 관하여 우리나라가 다른 국가와 체결한 조약ㆍ협약ㆍ협정ㆍ각서 등의 국제적 합의로서 산업통상부장관이 외교부장관 및 고용노동부장관과 협의하여 고시하는 것을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«외국통상조치» : LegalTerm .tradeResponse :=
  ⟨"외국통상조치", "제2조제1호의2", "\"외국통상조치\"란 다른 국가가 자국의 법령에 따라 행한 무역ㆍ통상 관련 조치로서 산업통상부장관이 외교부장관 및 고용노동부장관과 협의하여 고시하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«통상변화대응» : LegalTerm .tradeResponse :=
  ⟨"통상변화대응", "제2조제2호", "\"통상변화대응\"이란 제조업이나 대통령령으로 정하는 서비스업(이하 \"통상대응지원업종\"이라 한다)을 경영하는 기업 또는 그 소속 근로자 등이 통상조약 등의 이행이나 외국통상조치로 인하여 받았거나 받을 것으로 우려되는 부정적 영향(이하 \"통상영향\"이라 한다)을 예방하거나 그 영향을 극복 또는 최소화하는 데에 필요한 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«통상피해대응» : LegalTerm .tradeResponse :=
  ⟨"통상피해대응", "제2조제3호", "\"통상피해대응\"이란 통상대응지원업종을 경영하는 기업 또는 그 소속 근로자 등이 국제적 공급망 붕괴 등 통상환경의 급격한 변화 등으로 인하여 입었거나 입을 것이 확실한 피해(이하 \"통상피해\"라 한다)를 최소화하거나 그 피해를 극복하는 데에 필요한 활동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제5항. 통상변화대응계획 미실행 시 융자지원 중단 재량. -/
abbrev suspension (supportedEnterprise decreePeriod noImplementation mayStopLoanSupport : Prop)
    (months : Nat) : Prop :=
  supportedEnterprise ∧ decreePeriod ∧ months ≤ 6 ∧ noImplementation → mayStopLoanSupport

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 통상변화대응지원종합대책의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제6조제2항. 통상변화대응지원기업의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제6조제2항제1호. 통상변화대응지원기업의 지정 등 중 ‘6개월 이상’. -/
abbrev bound6p2i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제6조제2항제1호. 통상변화대응지원기업의 지정 등 중 ‘100분의 5 이상’. -/
abbrev ratio6p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제6조제2항제1호. 통상변화대응지원기업의 지정 등 중 ‘100분의 10 이하’. -/
abbrev ratio6p2i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제6조제2항제1호. 통상변화대응지원기업의 지정 등 중 ‘100분의 5 이상’. -/
abbrev ratio6p2i1n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제6조제2항제1호. 통상변화대응지원기업의 지정 등 중 ‘100분의 10 이하’. -/
abbrev ratio6p2i1n4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제10조제1항. 기업구조개선 기관전용 사모집합투자기구에의 출자 중 ‘100분의 50 이내’. -/
abbrev ratio10p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제11조제2항. 통상변화대응지원근로자의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제11조제3항. 통상변화대응지원근로자의 지정 등 중 ‘2년 이내’. -/
abbrev bound11p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조제3항. 통상피해지원기업의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems14p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제14조제5항. 통상피해지원기업의 지정 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제8항. 통상피해지원기업의 지정 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 통상피해지원근로자의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems15p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제17조제1항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제17조제2항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.TradeResponse
