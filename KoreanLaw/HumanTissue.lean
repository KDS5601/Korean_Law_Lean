import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인체조직안전 및 관리 등에 관한 법률 -/

namespace KoreanLaw.HumanTissue

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«인체조직» : LegalTerm .humanTissue :=
  ⟨"인체조직", "제3조제1호", "“인체조직”이라 함은 「장기등 이식에 관한 법률」 제4조제1호에 따른 장기등에 속하지 아니하는 다음 각 목의 어느 하나에 해당하는 것(이하 “조직”이라 한다)을 말한다.\n가. 뼈ㆍ연골ㆍ근막ㆍ피부ㆍ양막ㆍ인대 및 건\n나. 심장판막ㆍ혈관\n다. 신체의 일부로서 사람의 건강, 신체회복 및 장애예방을 위하여 채취하여 이식될 수 있는 것으로 대통령령이 정하는 것"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«조직기증자» : LegalTerm .humanTissue :=
  ⟨"조직기증자", "제3조제2호", "“조직기증자”란 다른 사람의 기능회복을 위하여 대가 없이 특정한 조직을 제공하는 사람으로서 제7조의2제1항에 따라 조직기증자로 등록한 사람을 말한다."⟩

/-- 제3조제2호의2. 정의 선언. -/
def «정의».«조직기증희망자» : LegalTerm .humanTissue :=
  ⟨"조직기증희망자", "제3조제2호의2", "“조직기증희망자”란 장래에 사망할 때 조직을 기증할 의사를 가진 사람으로서 제7조의2제1항에 따라 조직기증희망자로 등록한 사람을 말한다."⟩

/-- 제3조제2호의3. 정의 선언. -/
def «정의».«잠재적 조직기증자» : LegalTerm .humanTissue :=
  ⟨"잠재적 조직기증자", "제3조제2호의3", "“잠재적 조직기증자”란 유족이 제16조의2에 따른 조직기증지원기관(이하 “조직기증지원기관”이라 한다), 「의료법」 제3조에 따른 의료기관(이하 “의료기관”이라 한다)에 조직기증에 관한 정보제공 및 상담을 요청한 사망자, 「장기등 이식에 관한 법률」 제20조에 따른 장기구득기관(이하 “장기구득기관”이라 한다)에 신고된 뇌사추정자 중 가족이 조직기증에 관한 정보 제공 및 상담을 요청하여 조직기증지원기관으로 연계된 자를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«조직이식» : LegalTerm .humanTissue :=
  ⟨"조직이식", "제3조제3호", "“조직이식”이라 함은 조직기증자로부터 기증된 안전성이 확보된 조직을 환자의 질환치료 등을 목적으로 이식하는 행위를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«조직은행» : LegalTerm .humanTissue :=
  ⟨"조직은행", "제3조제4호", "“조직은행”이라 함은 이식을 목적으로 조직의 관리를 위하여 제13조제1항의 규정에 따라 허가받는 기관을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«조직관리» : LegalTerm .humanTissue :=
  ⟨"조직관리", "제3조제5호", "“조직관리”라 함은 조직을 채취ㆍ저장ㆍ처리ㆍ보관 및 분배하는 행위를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«인체조직안전관리자문위원회» : Institution .humanTissue :=
  ⟨"인체조직안전관리자문위원회", "제6조제1항", .required, "조직의 기증ㆍ관리 및 이식 등에 관하여 보건복지부장관 및 식품의약품안전처장의 자문에 응하여 다음 각호의 사항을 심의하기 위하여 보건복지부에 인체조직안전관리자문위원회(이하 “위원회”라 한다)를 둔다.\n1. 조직의 기증ㆍ관리 및 이식 등에 관한 기본정책 수립에 관한 사항\n2. 조직은행의 허가기준 및 운영에 관한 사항\n3. 제16조의3에 따른 공공조직은행(이하 “공공조직은행”이라 한다)의 공적 운영 및 조직분배의 적정성에 관한 사항\n4. 수입 조직의 관리방안에 관한 사항\n5. 조직품질ㆍ조직검사 또는 조직관리의 정확도 평가(이하 “정도관리”라 한다)에 관한 사항\n6. 그 밖에 조직의 기증ㆍ관리 및 이식에 관한 조사ㆍ연구 등에 관하여 보건복지부장관이 부의하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조의2제1항. 뇌사 또는 사망한 조직기증자의 가족·유족 한 명이 등록을 신청할 수 있는 요건. -/
abbrev familyApplication (brainDead deceased familyOrBereaved : Prop) (applicants : Nat) : Prop :=
  (brainDead ∨ deceased) ∧ familyOrBereaved ∧ applicants = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 인체조직안전관리자문위원회 중 ‘15명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조의3제4항. 조직기증자등록기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항제2호. 조직의 채취요건 중 ‘16세 미만’. -/
abbrev bound8p1i2 (age : Nat) : Prop :=
  age < 16

/-- 제10조제6항. 조직의 안전성확보 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제1항. 의료관리자 등 중 ‘1명 이상’. -/
abbrev bound13s2p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제13조의3제2항. 지위의 승계 중 ‘1개월 이내’. -/
abbrev bound13s3p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제25조제1항. 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item1s2 item1s3 item2 item2s2 item2s3 item3 item4 item5 item5s2 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8

/-- 제25조제1항. 허가 등의 취소 등 중 ‘1년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제1항. 허가 등의 취소 등 중 ‘1년 이내’. -/
abbrev bound25p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제2항. 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제2항. 허가 등의 취소 등 중 ‘1년 이내’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제4항. 허가 등의 취소 등 중 ‘1년 이내’. -/
abbrev bound25p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제3항. 협조의무 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조. 벌칙 중 ‘2년 이상’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≥ 2

/-- 제33조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제33조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제33조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound33p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제34조. 벌칙 중 ‘2년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 10

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제37조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item1s2 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.HumanTissue
