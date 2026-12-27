import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방자치단체 보조금 관리에 관한 법률 -/

namespace KoreanLaw.LocalSubsidies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지방보조금» : LegalTerm .localSubsidies :=
  ⟨"지방보조금", "제2조제1호", "\"지방보조금\"이란 지방자치단체가 법령 또는 조례에 따라 다른 지방자치단체, 법인ㆍ단체 또는 개인 등이 수행하는 사무 또는 사업 등을 조성하거나 이를 지원하기 위하여 교부하는 보조금 등을 말한다. 다만, 출자금 및 출연금과 국고보조재원에 의한 것으로서 지방자치단체가 교부하는 보조금은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지방보조사업» : LegalTerm .localSubsidies :=
  ⟨"지방보조사업", "제2조제2호", "\"지방보조사업\"이란 지방보조금이 지출되거나 교부되는 사업 또는 사무를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지방보조사업자» : LegalTerm .localSubsidies :=
  ⟨"지방보조사업자", "제2조제3호", "\"지방보조사업자\"란 지방보조사업을 수행하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지방보조금수령자» : LegalTerm .localSubsidies :=
  ⟨"지방보조금수령자", "제2조제4호", "\"지방보조금수령자\"란 지방자치단체 및 지방보조사업자로부터 지방보조금을 지급받은 자를 말한다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«지방보조금관리위원회» : Institution .localSubsidies :=
  ⟨"지방보조금관리위원회", "제26조제1항", .required, "지방보조금에 관한 사항을 전문적으로 심의하기 위하여 지방자치단체의 장 소속으로 지방보조금관리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 시ㆍ도비 기준보조율 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 지방보조사업을 수행하려는 자의 예산 계상 신청 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 법령 위반 등에 따른 교부 결정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 지방보조사업의 실적 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 지방보조사업의 실적 보고 중 ‘3억원 이상’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제17조제3항. 지방보조사업의 실적 보고 중 ‘100분의 50 이내’. -/
abbrev ratio17p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제18조제1항. 특정지방보조사업자에 대한 회계감사 중 ‘2년 이상’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제18조제1항. 특정지방보조사업자에 대한 회계감사 중 ‘10억원 이상’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제20조의2제2항. 지방보조사업자의 정보 공시 중 ‘100분의 50 이내’. -/
abbrev ratio20s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제21조제4항. 재산 처분의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제4항. 중요재산의 부기등기 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 지방보조금관리위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제26조제3항. 지방보조금관리위원회 중 ‘15명 이내’. -/
abbrev bound26p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제26조제6항. 지방보조금관리위원회 중 ‘3년 이내’. -/
abbrev bound26p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제7항. 지방보조금관리위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제10항. 지방보조금관리위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제11항. 지방보조금관리위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes26p11 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제27조제1항. 지방보조사업의 운용평가 중 ‘매년’의 주기. -/
abbrev annual27p1 (years : Nat) : Prop :=
  years = 1

/-- 제27조제2항. 지방보조사업의 운용평가 중 ‘3년마다’. -/
abbrev cycle27p2 (years : Nat) : Prop :=
  years = 3

/-- 제28조제3항. 지방보조금통합관리망의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조의4제2항. 지방보조금관리정보 등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의4제3항. 지방보조금관리정보 등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 명단 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 명단 등의 공표 중 ‘매년’의 주기. -/
abbrev annual30p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제1항제1호. 명단 등의 공표 중 ‘3회 이상’. -/
abbrev bound30p1i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제32조제1항. 지방보조사업 수행 배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 지방보조사업 수행 배제 등 중 ‘5년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제1항제1호. 지방보조사업 수행 배제 등 중 ‘1회 이상’. -/
abbrev bound32p1i1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제32조제1항제2호. 지방보조사업 수행 배제 등 중 ‘2회 이상’. -/
abbrev bound32p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제32조제1항제3호. 지방보조사업 수행 배제 등 중 ‘3회 이상’. -/
abbrev bound32p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제32조제3항. 지방보조사업 수행 배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제3항. 지방보조사업 수행 배제 등 중 ‘5년 이내’. -/
abbrev bound32p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제3항제1호. 지방보조사업 수행 배제 등 중 ‘1회 이상’. -/
abbrev bound32p3i1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제32조제3항제2호. 지방보조사업 수행 배제 등 중 ‘2회 이상’. -/
abbrev bound32p3i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제32조제3항제3호. 지방보조사업 수행 배제 등 중 ‘3회 이상’. -/
abbrev bound32p3i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제32조제4항. 지방보조사업 수행 배제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제5항. 지방보조사업 수행 배제 등 중 ‘5년 이내’. -/
abbrev bound32p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조제1항. 지방보조금수령자에 대한 지방보조금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 제재부가금 및 가산금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 제재부가금 및 가산금의 부과ㆍ징수 중 ‘5배 이내’. -/
abbrev bound35p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제35조제3항. 제재부가금 및 가산금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제36조의2제1항. 이의신청 등 중 ‘20일 이내’. -/
abbrev bound36s2p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제36조의2제2항. 이의신청 등 중 ‘20일 이내’. -/
abbrev bound36s2p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제36조의2제3항. 이의신청 등 중 ‘20일 이내’. -/
abbrev bound36s2p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제36조의3제1항. 신고포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 ‘10년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 10

/-- 제37조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 벌칙 중 ‘5년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제39조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.LocalSubsidies
