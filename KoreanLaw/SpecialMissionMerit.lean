import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특수임무유공자 예우 및 단체설립에 관한 법률 -/

namespace KoreanLaw.SpecialMissionMerit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특수임무» : LegalTerm .specialMissionMerit :=
  ⟨"특수임무", "제2조제1호", "“특수임무”란 특별한 내용ㆍ형태의 정보 수집 등을 목적으로 하는 활동으로서 국가를 위한 특별한 희생이 요구되는 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«특수임무유공자» : LegalTerm .specialMissionMerit :=
  ⟨"특수임무유공자", "제2조제2호", "“특수임무유공자”란 「특수임무수행자 보상에 관한 법률」 제2조제1항제2호에 규정된 사람으로서 제6조에 따라 등록된 사람을 말한다."⟩

/-- 제58조의5제1항. 설치 선언. -/
def «설치».«복지사업심의위원회» : Institution .specialMissionMerit :=
  ⟨"복지사업심의위원회", "제58조의5제1항", .required, "특수임무유공자회는 수익사업의 운영에 관한 사항을 심의하기 위한 복지사업심의위원회(이하 “심의위원회”라 한다)를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제58조의6제3항. 심의위원회의 운영의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제75조의5제2항. 형사사법정보의 제공 등. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제5항. 유족 또는 가족의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조제6항. 유족 또는 가족의 범위 중 ‘60세 미만’. -/
abbrev bound4p6 (age : Nat) : Prop :=
  age < 60

/-- 제4조제6항. 유족 또는 가족의 범위 중 ‘60세 미만’. -/
abbrev bound4p6n2 (age : Nat) : Prop :=
  age < 60

/-- 제7조제1항. 신상 변동의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제7조제3항. 신상 변동의 신고 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 예우받을 권리의 발생 및 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 교육지원 대상자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조의2제1항. 외국인학교 등에 다니는 교육지원 대상자에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 학습보조비의 지급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2호. 취업지원 실시기관 중 ‘20명 이상’. -/
abbrev bound20i2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제20조제2호. 취업지원 실시기관 중 ‘200명 미만’. -/
abbrev bound20i2n2 (people : Nat) : Prop :=
  people < 200

/-- 제21조제1항. 국가기관등의 채용 의무 중 ‘5명 이상’. -/
abbrev bound21p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제21조의3제3항. 기업체 등의 우선고용 의무 등 중 ‘5명 이상’. -/
abbrev bound21s3p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제24조의2제1항. 채용 또는 고용 인원의 산정 중 ‘1명 미만’. -/
abbrev bound24s2p1 (people : Nat) : Prop :=
  people < 1

/-- 제24조의2제1항. 채용 또는 고용 인원의 산정 중 ‘1명 이상’. -/
abbrev bound24s2p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제25조제2항. 취업지원 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 취업 사실 등의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제5항. 진료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제6항. 진료 중 ‘2명 이상’. -/
abbrev bound33p6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제39조제2호. 대부 대상자 중 ‘2명 이상’. -/
abbrev bound39i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제48조제7항. 담보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조제2항. 사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조의2제3항. 수익사업의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems58s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제58조의5제3항. 복지사업심의위원회의 설치 등 중 ‘5명 이상 10명 이하’. -/
abbrev bound58s5p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제58조의6제3항. 심의위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes58s6p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제58조의8제1항. 회계감사 등 중 ‘3개월 이내’. -/
abbrev bound58s8p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제58조의8제2항. 회계감사 등 중 ‘15일 이내’. -/
abbrev bound58s8p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제58조의8제4항. 회계감사 등 중 ‘매년’의 주기. -/
abbrev annual58s8p4 (years : Nat) : Prop :=
  years = 1

/-- 제58조의9제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58s9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제58조의10제1항. 수익사업에 관한 정보ㆍ자료의 공개 중 ‘180일 이내’. -/
abbrev bound58s10p1 (days : Nat) : Prop :=
  days ≤ 180

/-- 제58조의10제2항. 수익사업에 관한 정보ㆍ자료의 공개 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제58조의11제1항. 수익사업의 정지 및 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s11p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제58조의11제1항제3호. 수익사업의 정지 및 승인 취소 중 ‘2년 이상’. -/
abbrev bound58s11p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제59조. 회원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항제3호. 임원 중 ‘10명 이내’. -/
abbrev bound61p1i3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제65조의2제3항. 국ㆍ공유 재산의 우선 매각 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation65s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제66조. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조. 해산사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem69 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조. 양로지원 중 ‘65세 이상’. -/
abbrev bound70 (age : Nat) : Prop :=
  age ≥ 65

/-- 제70조. 양로지원 중 ‘60세 이상’. -/
abbrev bound70n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제70조. 양로지원 중 ‘60세 이상’. -/
abbrev bound70n3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제70조. 양로지원 중 ‘55세 이상’. -/
abbrev bound70n4 (age : Nat) : Prop :=
  age ≥ 55

/-- 제75조의2제1항. 생계지원금 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조의2제1항. 생계지원금 중 ‘80세 이상’. -/
abbrev bound75s2p1 (age : Nat) : Prop :=
  age ≥ 80

/-- 제75조의2제2항. 생계지원금 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제75조의2제3항. 생계지원금 중 ‘2명 이상’. -/
abbrev bound75s2p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제75조의5제2항. 형사사법정보의 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation75s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제77조제1항. 학습보조비 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조제1항. 예우의 정지 중 ‘3년 이내’. -/
abbrev bound79p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제80조제1항. 이 법 적용대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제80조제1항제3호. 이 법 적용대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound80p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제80조제1항제4호. 이 법 적용대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound80p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제80조제3항. 이 법 적용대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p3 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제80조의2제1항. 자료의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation80s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제82조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제82조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound82p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제82조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제82조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem82s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound82s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제82조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount82s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제82조의3. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare82s3 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제83조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount83p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제83조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제83조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount83p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제83조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제83조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount83p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SpecialMissionMerit
