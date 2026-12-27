import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 석면피해구제법 -/

namespace KoreanLaw.AsbestosRelief

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«석면» : LegalTerm .asbestosRelief :=
  ⟨"석면", "제2조제1호", "“석면”(石綿)이란 자연적으로 생성되며 섬유상 형태를 갖는 규산염(硅酸鹽) 광물류로서 기후에너지환경부령으로 정하는 물질을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«석면질병» : LegalTerm .asbestosRelief :=
  ⟨"석면질병", "제2조제2호", "“석면질병”이란 석면을 흡입함으로써 발생하는 것으로 원발성(原發性) 악성중피종, 원발성 폐암, 석면폐증 및 그 밖에 대통령령으로 정하는 질병을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .asbestosRelief :=
  ⟨"유족", "제2조제3호", "“유족”이란 사망한 사람의 배우자(사실상 혼인 관계에 있는 사람을 포함한다)ㆍ자녀ㆍ부모ㆍ손자녀ㆍ조부모 또는 형제자매를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .asbestosRelief :=
  ⟨"근로자", "제2조제4호", "“근로자”란 「근로기준법」 제2조에 따른 근로자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보수» : LegalTerm .asbestosRelief :=
  ⟨"보수", "제2조제5호", "“보수”란 「소득세법」 제20조에 따른 근로소득에서 대통령령으로 정하는 금품을 뺀 금액으로 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제35조제2항. 결정등을 안 날부터 불가항력으로 청구할 수 없었던 기간을 뺀 재심사청구기간. -/
abbrev review (daysFromKnowledge forceMajeureDays : Nat) : Prop :=
  forceMajeureDays ≤ daysFromKnowledge ∧ daysFromKnowledge - forceMajeureDays ≤ 90

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제4항. 석면피해인정신청 등 중 ‘60일 이내’. -/
abbrev bound6p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제4항. 석면피해인정신청 등 중 ‘60일 이내’. -/
abbrev bound6p4n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제12조제1항. 특별유족조위금 및 특별장례비 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 구제급여의 지급요청 및 지급결정 요청 등 중 ‘14일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조제2항. 구제급여의 지급요청 및 지급결정 요청 등 중 ‘14일 이내’. -/
abbrev bound16p2n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조제1항. 구제급여의 지급 중 ‘30일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제3항. 미지급 요양급여등 중 ‘2명 이상’. -/
abbrev bound18p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조제1항. 부당이득의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항제1호. 석면피해구제분담금 중 ‘20명 미만’. -/
abbrev bound31p2i1 (people : Nat) : Prop :=
  people < 20

/-- 제32조제2항. 분담금의 산정 등 중 ‘매년’의 주기. -/
abbrev annual32p2 (years : Nat) : Prop :=
  years = 1

/-- 제35조제1항. 재심사청구의 제기 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 재심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound35p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제37조제1항. 재심사청구에 대한 심리ㆍ결정 중 ‘30일 이내’. -/
abbrev bound37p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제4항. 보고 등 중 ‘1개월 이내’. -/
abbrev bound43p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제45조제1항. 구제급여의 일시 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제3항. 조사 및 연구 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조의4제1항. 석면환경보건센터의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조의4제1항. 석면환경보건센터의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound47s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조. 벌칙 중 ‘2년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 2

/-- 제53조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AsbestosRelief
