import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 의료법 -/

namespace KoreanLaw.MedicalService

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«의료인» : LegalTerm .medicalService :=
  ⟨"의료인", "제2조제1항", "이 법에서 “의료인”이란 보건복지부장관의 면허를 받은 의사ㆍ치과의사ㆍ한의사ㆍ조산사 및 「간호법」에 따른 간호사(이하 “간호사”라 한다)를 말한다."⟩

/-- 제3조제1항. 정의 선언. -/
def «정의».«의료기관» : LegalTerm .medicalService :=
  ⟨"의료기관", "제3조제1항", "이 법에서 “의료기관”이란 의료인이 공중(公衆) 또는 특정 다수인을 위하여 의료ㆍ조산의 업(이하 “의료업”이라 한다)을 하는 곳을 말한다."⟩

/-- 제28조제7항. 설치 선언. -/
def «설치».«윤리위원회» : Institution .medicalService :=
  ⟨"윤리위원회", "제28조제7항", .required, "각 중앙회는 제66조의2에 따른 자격정지 처분 요구에 관한 사항 등을 심의ㆍ의결하기 위하여 윤리위원회를 둔다."⟩

/-- 제33조의2제1항. 설치 선언. -/
def «설치».«의료기관개설위원회» : Institution .medicalService :=
  ⟨"의료기관개설위원회", "제33조의2제1항", .required, "제33조제4항에 따른 의료기관 개설 허가에 관한 사항을 심의하기 위하여 시ㆍ도지사 소속으로 의료기관개설위원회를 둔다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«신의료기술평가위원회» : Institution .medicalService :=
  ⟨"신의료기술평가위원회", "제54조제1항", .required, "보건복지부장관은 신의료기술평가에 관한 사항을 심의하기 위하여 보건복지부에 신의료기술평가위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제54조제6항. 설치 선언. -/
def «설치».«전문평가위원회» : Institution .medicalService :=
  ⟨"전문평가위원회", "제54조제6항", .required, "위원회의 심의사항을 전문적으로 검토하기 위하여 위원회에 분야별 전문평가위원회를 둔다."⟩

/-- 제57조의2제1항. 설치 선언. -/
def «설치».«심의위원회» : Institution .medicalService :=
  ⟨"심의위원회", "제57조의2제1항", .required, "자율심의기구는 의료광고를 심의하기 위하여 제2항 각 호의 구분에 따른 심의위원회(이하 이 조에서 “심의위원회”라 한다)를 설치ㆍ운영하여야 한다."⟩

/-- 제58조의2제1항. 설치 선언. -/
def «설치».«의료기관인증위원회» : Institution .medicalService :=
  ⟨"의료기관인증위원회", "제58조의2제1항", .required, "보건복지부장관은 의료기관 인증에 관한 주요 정책을 심의하기 위하여 보건복지부장관 소속으로 의료기관인증위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제54조제4항. 신의료기술평가위원회 한 임기. 제3항제5호의 공무원은 재임기간. -/
abbrev memberTerm (specifiedOfficial : Bool) (office months : Nat) : Prop :=
  months = (if specifiedOfficial then office else 36)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의4제3항. 상급종합병원 지정 중 ‘3년마다’. -/
abbrev cycle3s4p3 (years : Nat) : Prop :=
  years = 3

/-- 제3조의5제2항제3호. 전문병원 지정 중 ‘3개월 이상’. -/
abbrev bound3s5p2i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제3조의5제4항. 전문병원 지정 중 ‘3년마다’. -/
abbrev cycle3s5p4 (years : Nat) : Prop :=
  years = 3

/-- 제3조의5제5항. 전문병원 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s5p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제3조의5제5항제4호. 전문병원 지정 중 ‘3개월 이상’. -/
abbrev bound3s5p5i4 (months : Nat) : Prop :=
  months ≥ 3

/-- 제5조제1항. 의사ㆍ치과의사 및 한의사 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 의사ㆍ치과의사 및 한의사 면허 중 ‘6개월 이내’. -/
abbrev bound5p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조. 조산사 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조제1항. 국가시험 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 면허 조건과 등록 중 ‘3년 이내’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제4항. 세탁물 처리 중 ‘1개월 이상’. -/
abbrev bound16p4 (months : Nat) : Prop :=
  months ≥ 1

/-- 제17조제1항. 진단서 등 중 ‘48시간 이내’. -/
abbrev bound17p1 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제17조의2제2항. 처방전 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제3항. 기록 열람 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 item14 item14s2 item14s3 item14s4 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item14s2 ∨ item14s3 ∨ item14s4 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제21조의2제6항. 진료기록의 송부 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s2p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조의2제4항. 전자의무기록의 표준화 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 신고 중 ‘3년마다’. -/
abbrev cycle25p1 (years : Nat) : Prop :=
  years = 3

/-- 제33조제1항. 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제2항. 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제4항. 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제7항. 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조의3제2항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation33s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조의2제2항. 비대면진료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의4. 비상상황 시 비대면진료 기준 완화 중 ‘1년 이내’. -/
abbrev bound34s4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조의5제1항. 비대면진료 시 의약품의 인도 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조의7제5항. 비대면진료지원시스템 및 전자처방전전달시스템 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s7p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조제3항. 진단용 방사선 발생장치 중 ‘1년 이내’. -/
abbrev bound37p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조의2제2항. 수술실 내 폐쇄회로 텔레비전의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의2제5항. 수술실 내 폐쇄회로 텔레비전의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의2제9항. 수술실 내 폐쇄회로 텔레비전의 설치ㆍ운영 중 ‘30일 이상’. -/
abbrev bound38s2p9 (days : Nat) : Prop :=
  days ≥ 30

/-- 제40조제1항. 폐업ㆍ휴업의 신고 중 ‘1개월 이상’. -/
abbrev bound40p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제40조제1항. 폐업ㆍ휴업의 신고 중 ‘1개월 미만’. -/
abbrev bound40p1n2 (months : Nat) : Prop :=
  months < 1

/-- 제48조의2제1항. 임원 중 ‘5명 이상 15명 이하’. -/
abbrev bound48s2p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 15

/-- 제48조의2제4항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조. 설립 허가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제2항. 신의료기술평가위원회의 설치 등 중 ‘20명 이내’. -/
abbrev bound54p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제54조제3항제4호. 신의료기술평가위원회의 설치 등 중 ‘5년 이상’. -/
abbrev bound54p3i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제56조제2항. 의료광고의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제57조제1항. 의료광고의 심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제57조의2제4항. 의료광고에 관한 심의위원회 중 ‘15명 이상 25명 이하’. -/
abbrev bound57s2p4 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 25

/-- 제57조의2제4항제1호. 의료광고에 관한 심의위원회 중 ‘1명 이상’. -/
abbrev bound57s2p4i1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제57조의2제4항제1호. 의료광고에 관한 심의위원회 중 ‘3분의 1 이상’. -/
abbrev ratio57s2p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제57조의2제4항제2호. 의료광고에 관한 심의위원회 중 ‘1명 이상’. -/
abbrev bound57s2p4i2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제57조의2제4항제2호. 의료광고에 관한 심의위원회 중 ‘3분의 1 이상’. -/
abbrev ratio57s2p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제57조의2제4항제3호. 의료광고에 관한 심의위원회 중 ‘1명 이상’. -/
abbrev bound57s2p4i3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제57조의2제4항제3호. 의료광고에 관한 심의위원회 중 ‘3분의 1 이상’. -/
abbrev ratio57s2p4i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제57조의2제5항. 의료광고에 관한 심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제58조의2제2항. 의료기관인증위원회 중 ‘15인 이내’. -/
abbrev bound58s2p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제58조의3제1항. 의료기관 인증기준 및 방법 등 중 각 호의 결합(모두). -/
abbrev allItems58s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제58조의5제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound58s5p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제58조의10제1항. 의료기관 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조의10제2항. 의료기관 인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound58s10p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조의12제2항. 의료평가통합정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58s12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제60조제1항. 병상 수급계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle60p1 (years : Nat) : Prop :=
  years = 5

/-- 제61조의2제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation61s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제64조제1항. 개설 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item1s2 item2 item3 item4 item4s2 item4s3 item5 item5s2 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제64조제1항제1호. 개설 허가 취소 등 중 ‘3개월 이내’. -/
abbrev bound64p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제64조제1항제5호의2. 개설 허가 취소 등 중 ‘6개월 이상’. -/
abbrev bound64p1i5s2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제64조제2항. 개설 허가 취소 등 중 ‘6개월 이내’. -/
abbrev bound64p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제64조제4항. 개설 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제1항. 면허 취소와 재교부 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item2s2 item3 item4 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8

/-- 제65조제1항제2호. 면허 취소와 재교부 중 ‘3회 이상’. -/
abbrev bound65p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제65조제2항. 면허 취소와 재교부 중 ‘1년 이내’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제2항. 면허 취소와 재교부 중 ‘2년 이내’. -/
abbrev bound65p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제65조제2항. 면허 취소와 재교부 중 ‘3년 이내’. -/
abbrev bound65p2n3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제65조제2항. 면허 취소와 재교부 중 ‘10년 이내’. -/
abbrev bound65p2n4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제66조제1항. 자격정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item2s2 item3 item4 item6 item7 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item9 ∨ item10

/-- 제67조제1항. 과징금 처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제79조제4항. 한지 의료인 중 ‘10년 이상’. -/
abbrev bound79p4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제79조제4항. 한지 의료인 중 ‘5년 이상’. -/
abbrev bound79p4n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제82조제1항. 안마사 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제1항제2호. 안마사 중 ‘2년 이상’. -/
abbrev bound82p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제84조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제87조. 벌칙 중 ‘10년 이하’. -/
abbrev bound87 (years : Nat) : Prop :=
  years ≤ 10

/-- 제87조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount87 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제87조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem87s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조의2제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound87s2p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제87조의2제1항. 벌칙 중 ‘3년 이상 10년 이하’. -/
abbrev bound87s2p1n2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제87조의2제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound87s2p1n3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제87조의2제1항. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount87s2p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제87조의2제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount87s2p1n2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제87조의2제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem87s2p2 (item1 item1s2 item2 item3 item3s2 item3s3 item3s4 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item5

/-- 제87조의2제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound87s2p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제87조의2제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount87s2p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제88조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem88 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제88조. 벌칙 중 ‘3년 이하’. -/
abbrev bound88 (years : Nat) : Prop :=
  years ≤ 3

/-- 제88조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount88 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제88조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem88s2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제88조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound88s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제88조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount88s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제89조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem89 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제89조. 벌칙 중 ‘1년 이하’. -/
abbrev bound89 (years : Nat) : Prop :=
  years ≤ 1

/-- 제89조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount89 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제90조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount90 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제91조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare91 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제92조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item1s2 item1s3 item1s4 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item5

/-- 제92조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount92p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제92조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p2 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제92조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount92p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제92조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p3 (item1 item1s2 item1s3 item2 item2s2 item3 item3s2 item3s3 item3s4 item3s5 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제92조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount92p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MedicalService
