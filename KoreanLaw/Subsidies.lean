import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보조금 관리에 관한 법률 -/

namespace KoreanLaw.Subsidies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«보조금» : LegalTerm .subsidies :=
  ⟨"보조금", "제2조제1호", "\"보조금\"이란 국가 외의 자가 수행하는 사무 또는 사업에 대하여 국가(「국가재정법」 별표 2에 규정된 법률에 따라 설치된 기금을 관리ㆍ운용하는 자를 포함한다)가 이를 조성하거나 재정상의 원조를 하기 위하여 교부하는 보조금(지방자치단체에 교부하는 것과 그 밖에 법인ㆍ단체 또는 개인의 시설자금이나 운영자금으로 교부하는 것만 해당한다), 부담금(국제조약에 따른 부담금은 제외한다), 그 밖에 상당한 반대급부를 받지 아니하고 교부하는 급부금으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«보조사업» : LegalTerm .subsidies :=
  ⟨"보조사업", "제2조제2호", "\"보조사업\"이란 보조금의 교부 대상이 되는 사무 또는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보조사업자» : LegalTerm .subsidies :=
  ⟨"보조사업자", "제2조제3호", "\"보조사업자\"란 보조사업을 수행하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«간접보조금» : LegalTerm .subsidies :=
  ⟨"간접보조금", "제2조제4호", "\"간접보조금\"이란 국가 외의 자가 보조금을 재원(財源)의 전부 또는 일부로 하여 상당한 반대급부를 받지 아니하고 그 보조금의 교부 목적에 따라 다시 교부하는 급부금을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«간접보조사업» : LegalTerm .subsidies :=
  ⟨"간접보조사업", "제2조제5호", "\"간접보조사업\"이란 간접보조금의 교부 대상이 되는 사무 또는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«간접보조사업자» : LegalTerm .subsidies :=
  ⟨"간접보조사업자", "제2조제6호", "\"간접보조사업자\"란 간접보조사업을 수행하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«중앙관서의 장» : LegalTerm .subsidies :=
  ⟨"중앙관서의 장", "제2조제7호", "\"중앙관서의 장\"이란 「국가재정법」 제6조제2항에 따른 중앙관서의 장을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«보조금수령자» : LegalTerm .subsidies :=
  ⟨"보조금수령자", "제2조제8호", "\"보조금수령자\"란 보조사업자 또는 간접보조사업자로부터 보조금 또는 간접보조금을 지급받은 자를 말한다."⟩

/-- 제15조의2제1항. 설치 선언. -/
def «설치».«보조금관리위원회» : Institution .subsidies :=
  ⟨"보조금관리위원회", "제15조의2제1항", .required, "보조금 예산의 편성ㆍ집행ㆍ관리 등에 관한 주요사항을 심의하기 위하여 기획예산처장관 소속으로 보조금관리위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제36조의2제2항. 설치 선언. -/
def «설치».«보조금부정수급자명단 공표심의위원회» : Institution .subsidies :=
  ⟨"보조금부정수급자명단 공표심의위원회", "제36조의2제2항", .required, "제1항에 따른 보조금 부정수급자 명단의 공표 여부를 심의하기 위하여 각 중앙관서에 보조금부정수급자명단 공표심의위원회(이하 이 조에서 \"심의위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 보조사업을 수행하려는 자의 예산 계상 신청 등 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 보조금의 대상 사업 및 기준보조율 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 차등보조율의 적용 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 보조사업의 존속기간과 연장평가 중 ‘3년 이내’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제2항. 보조사업의 존속기간과 연장평가 중 ‘3년 이내’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조의3제2항. 자료 또는 정보의 제공 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조의6제1항. 보조금관리정보 등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의8제1항. 다른 정보시스템과의 연계 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s8p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조제3항. 보조사업 또는 간접보조사업의 실적 보고 중 ‘100분의 50 이내’. -/
abbrev ratio27p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제27조의2제1항. 특정사업자에 대한 회계감사 중 ‘2년 이상’. -/
abbrev bound27s2p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제27조의2제1항. 특정사업자에 대한 회계감사 중 ‘10억원 이상’(원 단위). -/
abbrev amount27s2p1 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제30조제1항. 법령 위반 등에 따른 교부 결정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 법령 위반 등에 따른 교부 결정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제4항. 보조금의 반환 중 ‘1개월 이내’. -/
abbrev bound31p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제31조의2제1항. 보조사업 수행 배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2제1항. 보조사업 수행 배제 등 중 ‘5년 이내’. -/
abbrev bound31s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조의2제1항제1호. 보조사업 수행 배제 등 중 ‘1회 이상’. -/
abbrev bound31s2p1i1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제31조의2제1항제2호. 보조사업 수행 배제 등 중 ‘2회 이상’. -/
abbrev bound31s2p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제31조의2제1항제3호. 보조사업 수행 배제 등 중 ‘3회 이상’. -/
abbrev bound31s2p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제31조의2제2항. 보조사업 수행 배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2제2항. 보조사업 수행 배제 등 중 ‘5년 이내’. -/
abbrev bound31s2p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조의2제2항제1호. 보조사업 수행 배제 등 중 ‘1회 이상’. -/
abbrev bound31s2p2i1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제31조의2제2항제2호. 보조사업 수행 배제 등 중 ‘2회 이상’. -/
abbrev bound31s2p2i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제31조의2제2항제3호. 보조사업 수행 배제 등 중 ‘3회 이상’. -/
abbrev bound31s2p2i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제31조의2제3항. 보조사업 수행 배제 등 중 ‘5년 이내’. -/
abbrev bound31s2p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조의2제5항. 보조사업 수행 배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항. 보조금수령자에 대한 보조금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의2제1항. 제재부가금 및 가산금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의2제1항. 제재부가금 및 가산금의 부과ㆍ징수 중 ‘5배 이내’. -/
abbrev bound33s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제33조의2제3항. 제재부가금 및 가산금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조의2제4항. 중요재산의 부기등기 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의2제1항. 명단 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조의2제1항. 명단 등의 공표 중 ‘매년’의 주기. -/
abbrev annual36s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제36조의2제1항제1호. 명단 등의 공표 중 ‘3회 이상’. -/
abbrev bound36s2p1i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제37조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound37p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제2항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound37p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제3항. 이의신청 특례 중 ‘14일 이내’. -/
abbrev bound37p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제37조제3항. 이의신청 특례 중 ‘14일 이내’. -/
abbrev bound37p3n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제37조제4항. 이의신청 특례 중 ‘20일 이내’. -/
abbrev bound37p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제39조의2제1항. 신고포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조. 벌칙 중 ‘10년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 10

/-- 제40조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조. 벌칙 중 ‘5년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제42조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Subsidies
