import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공인노무사법 -/

namespace KoreanLaw.LaborAttorneys

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2항. 정의 선언. -/
def «정의».«노무관리진단» : LegalTerm .laborAttorneys :=
  ⟨"노무관리진단", "제2조제2항", "제1항제4호에서 \"노무관리진단\"이란 사업 또는 사업장의 노사(勞使) 당사자 한쪽 또는 양쪽의 의뢰를 받아 그 사업 또는 사업장의 인사ㆍ노무관리ㆍ노사관계 등에 관한 사항을 분석ㆍ진단하고 그 결과에 대하여 합리적인 개선 방안을 제시하는 일련의 행위를 말한다."⟩

/-- 제3조의4제1항. 설치 선언. -/
def «설치».«공인노무사자격심의ㆍ징계위원회» : Institution .laborAttorneys :=
  ⟨"공인노무사자격심의ㆍ징계위원회", "제3조의4제1항", .required, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 고용노동부에 공인노무사자격심의ㆍ징계위원회(이하 \"자격심의ㆍ징계위원회\"라 한다)를 둔다.\n1. 공인노무사 자격 취득에 관한 다음 각 목의 사항\n가. 자격시험 선발인원의 결정\n나. 자격시험의 일부면제 대상자의 요건에 관한 사항\n다. 자격시험 과목에 관한 사항\n라. 자격시험 응시 수수료\n마. 그 밖에 공인노무사 자격 취득과 관련된 사항으로서 위원장이 필요하다고 인정하여 회의에 부치는 사항\n2. 공인노무사의 징계에 관한 사항"⟩

/-- 제24조의3제1항. 설치 선언. -/
def «설치».«등록심사위원회» : Institution .laborAttorneys :=
  ⟨"등록심사위원회", "제24조의3제1항", .required, "제5조제2항에 따른 등록거부와 제19조에 따른 등록취소에 관한 사항을 심사하기 위하여 공인노무사회에 등록심사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의3제1항. 시험의 일부면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의3제1항제1호. 시험의 일부면제 중 ‘10년 이상’. -/
abbrev bound3s3p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제3조의3제1항제1호. 시험의 일부면제 중 ‘5년 이상’. -/
abbrev bound3s3p1i1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제3조의3제1항제2호. 시험의 일부면제 중 ‘15년 이상’. -/
abbrev bound3s3p1i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제3조의3제1항제2호. 시험의 일부면제 중 ‘8년 이상’. -/
abbrev bound3s3p1i2n2 (years : Nat) : Prop :=
  years ≥ 8

/-- 제3조의3제2항. 시험의 일부면제 중 ‘10년 이상’. -/
abbrev bound3s3p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제3조의3제5항. 시험의 일부면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의4제2항. 공인노무사자격심의ㆍ징계위원회 중 ‘15명 이내’. -/
abbrev bound3s4p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제5조제2항. 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제5항. 등록 중 ‘3개월 이내’. -/
abbrev bound5p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제5조의2제2항. 공인노무사의 교육 중 ‘1시간 이상’. -/
abbrev bound5s2p2 (hours : Nat) : Prop :=
  hours ≥ 1

/-- 제5조의2제2항. 공인노무사의 교육 중 ‘매년’의 주기. -/
abbrev annual5s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제4항. 공인노무사의 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 합동사무소 중 ‘2명 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조의3제1항. 노무법인의 사원 등 중 ‘2명 이상’. -/
abbrev bound7s3p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조의5제1항. 노무법인의 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조의6. 노무법인 인가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s6 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제7조의6. 노무법인 인가 취소 등 중 ‘1년 이내’. -/
abbrev bound7s6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조의6제1호. 노무법인 인가 취소 등 중 ‘3개월 이내’. -/
abbrev bound7s6i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조의7제3항. 노무법인의 사무소 중 ‘1명 이상’. -/
abbrev bound7s7p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제20조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제20조제1항제13호. 징계 중 ‘2회 이상’. -/
abbrev bound20p1i13 (times : Nat) : Prop :=
  times ≥ 2

/-- 제20조제1항제14호. 징계 중 ‘2회 이상’. -/
abbrev bound20p1i14 (times : Nat) : Prop :=
  times ≥ 2

/-- 제22조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의3. 규제의 재검토 중 ‘5년마다’. -/
abbrev cycle27s3 (years : Nat) : Prop :=
  years = 5

/-- 제28조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제28조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제30조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LaborAttorneys
