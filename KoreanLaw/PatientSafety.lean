import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환자안전법 -/

namespace KoreanLaw.PatientSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«환자안전사고» : LegalTerm .patientSafety :=
  ⟨"환자안전사고", "제2조제1호", "“환자안전사고”란 「보건의료기본법」 제3조제3호의 보건의료인(이하 “보건의료인”이라 한다)이 환자에게 보건의료서비스를 제공하는 과정에서 환자안전에 보건복지부령으로 정하는 위해(危害)가 발생하였거나 발생할 우려가 있는 사고를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«환자안전활동» : LegalTerm .patientSafety :=
  ⟨"환자안전활동", "제2조제2호", "“환자안전활동”이란 국가, 지방자치단체, 「보건의료기본법」 제3조제4호의 보건의료기관(이하 “보건의료기관”이라 한다), 보건의료인, 환자, 환자의 보호자 및 관련 기관ㆍ법인ㆍ단체가 환자안전사고의 예방 및 재발 방지를 위하여 행하는 모든 활동을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«국가환자안전위원회» : Institution .patientSafety :=
  ⟨"국가환자안전위원회", "제8조제1항", .required, "환자안전에 관한 다음 각 호의 사항을 심의하기 위하여 보건복지부에 국가환자안전위원회(이하 이 조에서 “위원회”라 한다)를 둔다.\n1. 환자안전 및 의료 질 향상을 위한 주요 시책\n2. 환자안전사고 예방 및 재발 방지에 관한 사업계획 및 추진방법\n3. 제14조제1항 및 제2항에 따른 환자안전사고 보고내용의 분석 결과 활용 및 공개\n4. 그 밖에 환자안전에 관한 중요사항으로 위원장이 심의가 필요하다고 판단한 사항"⟩

/-- 제8조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .patientSafety :=
  ⟨"분과위원회", "제8조제5항", .optional, "위원회의 효율적인 운영을 위하여 분과위원회를 둘 수 있다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«환자안전위원회» : Institution .patientSafety :=
  ⟨"환자안전위원회", "제11조제1항", .required, "보건복지부령으로 정하는 일정 규모 이상의 병원급 의료기관은 환자안전 및 의료 질 향상을 위하여 환자안전위원회(이하 이 조에서 “위원회”라 한다)를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제4항. 소속 보고자에 대한 환자안전사고 보고를 이유로 한 불이익 금지. -/
abbrev noRetaliation (becauseOfReport dismissed transferred otherDisadvantage : Prop) : Prop :=
  becauseOfReport → ¬dismissed ∧ ¬transferred ∧ ¬otherDisadvantage

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 환자안전종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 환자안전종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제5항. 환자안전종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p5 (years : Nat) : Prop :=
  years = 5

/-- 제7조의2제1항. 환자안전사고 실태조사 중 ‘5년마다’. -/
abbrev cycle7s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 국가환자안전위원회 중 ‘17명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 17

/-- 제8조제4항. 국가환자안전위원회 중 ‘1회 이상’. -/
abbrev bound8p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제8조제4항. 국가환자안전위원회 중 ‘매년’의 주기. -/
abbrev annual8p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조의3제4항. 지역환자안전센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의3제4항제2호. 지역환자안전센터 중 ‘6개월 이상’. -/
abbrev bound8s3p4i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제11조제2항. 환자안전위원회 중 ‘매년’의 주기. -/
abbrev annual11p2 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 전담인력 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 전담인력 중 ‘매년’의 주기. -/
abbrev annual12p2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 환자안전사고의 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제2항. 환자안전지표 개발을 위한 자료의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제2항. 환자안전사고 관련 자료 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제18조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제19조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PatientSafety
