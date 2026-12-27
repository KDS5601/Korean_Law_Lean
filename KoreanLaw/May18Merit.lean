import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 5ㆍ18민주유공자예우 및 단체설립에 관한 법률 -/

namespace KoreanLaw.May18Merit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제55조제1항. 설치 선언. -/
def «설치».«5ㆍ18민주화운동부상자회» : Institution .may18Merit :=
  ⟨"5ㆍ18민주화운동부상자회", "제55조제1항", .required, "5ㆍ18민주유공자와 그 유족이 친목을 도모하고 회원의 권익을 향상하기 위하여 5ㆍ18민주화운동부상자회, 5ㆍ18민주유공자유족회, 5ㆍ18민주화운동공로자회(이하 \"각 단체\"라 한다)를 둔다."⟩

/-- 제55조제1항. 설치 선언. -/
def «설치».«5ㆍ18민주유공자유족회» : Institution .may18Merit :=
  ⟨"5ㆍ18민주유공자유족회", "제55조제1항", .required, "5ㆍ18민주유공자와 그 유족이 친목을 도모하고 회원의 권익을 향상하기 위하여 5ㆍ18민주화운동부상자회, 5ㆍ18민주유공자유족회, 5ㆍ18민주화운동공로자회(이하 \"각 단체\"라 한다)를 둔다."⟩

/-- 제55조제1항. 설치 선언. -/
def «설치».«5ㆍ18민주화운동공로자회» : Institution .may18Merit :=
  ⟨"5ㆍ18민주화운동공로자회", "제55조제1항", .required, "5ㆍ18민주유공자와 그 유족이 친목을 도모하고 회원의 권익을 향상하기 위하여 5ㆍ18민주화운동부상자회, 5ㆍ18민주유공자유족회, 5ㆍ18민주화운동공로자회(이하 \"각 단체\"라 한다)를 둔다."⟩

/-- 제70조제1항. 설치 선언. -/
def «설치».«복지사업심의위원회» : Institution .may18Merit :=
  ⟨"복지사업심의위원회", "제70조제1항", .required, "각 단체는 수익사업의 운영에 관한 사항을 심의하기 위한 복지사업심의위원회(이하 \"심의위원회\"라 한다)를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제3항. 국가보훈부장관의 취업지원 복수 추천 원칙과 추천대상자 수가 채용예정인원 이하인 경우. -/
abbrev recommendation (multiple : Prop) (candidates vacancies : Nat) : Prop :=
  (candidates > vacancies → multiple) ∧ (candidates ≤ vacancies → ¬multiple)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 적용 대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제5항. 유족 또는 가족의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제6항. 유족 또는 가족의 범위 중 ‘60세 미만’. -/
abbrev bound5p6 (age : Nat) : Prop :=
  age < 60

/-- 제5조제6항. 유족 또는 가족의 범위 중 ‘60세 미만’. -/
abbrev bound5p6n2 (age : Nat) : Prop :=
  age < 60

/-- 제8조제1항. 신상 변동의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제8조제3항. 신상 변동의 신고 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 이 법에 따른 예우를 받을 권리의 발생 및 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제3항. 교육지원 대상자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제1항. 외국인학교 등에 다니는 교육지원 대상자에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 학습보조비의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2호. 취업지원 실시기관 중 ‘20명 이상’. -/
abbrev bound21i2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제21조제2호. 취업지원 실시기관 중 ‘200명 미만’. -/
abbrev bound21i2n2 (people : Nat) : Prop :=
  people < 200

/-- 제23조제1항. 국가기관등의 채용의무 중 ‘5명 이상’. -/
abbrev bound23p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제24조의2제3항. 기업체 등의 우선고용의무 중 ‘5명 이상’. -/
abbrev bound24s2p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제26조제2항. 취업지원 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 취업사실 등의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의2제1항. 채용 또는 고용인원의 산정 중 ‘1명 미만’. -/
abbrev bound29s2p1 (people : Nat) : Prop :=
  people < 1

/-- 제29조의2제1항. 채용 또는 고용인원의 산정 중 ‘1명 이상’. -/
abbrev bound29s2p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제34조제5항. 진료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제6항. 진료 중 ‘2명 이상’. -/
abbrev bound34p6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제40조제2호. 대부 대상자 중 ‘2명 이상’. -/
abbrev bound40i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제49조제7항. 담보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조. 회원 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조제2항. 수익사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제3항. 수익사업의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems66p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제66조제4항. 수익사업의 승인 등 중 ‘1년 이내’. -/
abbrev bound66p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조제1항. 승인의 유효기간 등 중 ‘3년 이내’. -/
abbrev bound68p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제68조제3항. 승인의 유효기간 등 중 ‘3년 이내’. -/
abbrev bound68p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제69조제1항. 수익사업 승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제69조제1항. 수익사업 승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound69p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제69조제1항제2호. 수익사업 승인의 취소 등 중 ‘2년 이상’. -/
abbrev bound69p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제70조제3항. 복지사업심의위원회의 설치 등 중 ‘5명 이상 10명 이하’. -/
abbrev bound70p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제71조제3항. 심의위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes71p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제73조제1항. 회계감사 등 중 ‘3개월 이내’. -/
abbrev bound73p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제73조제2항. 회계감사 등 중 ‘15일 이내’. -/
abbrev bound73p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제73조제4항. 회계감사 등 중 ‘매년’의 주기. -/
abbrev annual73p4 (years : Nat) : Prop :=
  years = 1

/-- 제74조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제75조제1항. 정보공개 중 ‘180일 이내’. -/
abbrev bound75p1 (days : Nat) : Prop :=
  days ≤ 180

/-- 제78조제3항. 국유재산ㆍ공유재산의 우선 매각 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation78p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제79조. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조. 해산사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem83 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조. 양로지원 중 ‘65세 이상’. -/
abbrev bound84 (age : Nat) : Prop :=
  age ≥ 65

/-- 제84조. 양로지원 중 ‘60세 이상’. -/
abbrev bound84n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제84조. 양로지원 중 ‘60세 이상’. -/
abbrev bound84n3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제84조. 양로지원 중 ‘55세 이상’. -/
abbrev bound84n4 (age : Nat) : Prop :=
  age ≥ 55

/-- 제89조의2제1항. 생계지원금 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조의2제1항. 생계지원금 중 ‘80세 이상’. -/
abbrev bound89s2p1 (age : Nat) : Prop :=
  age ≥ 80

/-- 제89조의2제2항. 생계지원금 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제89조의2제3항. 생계지원금 중 ‘2명 이상’. -/
abbrev bound89s2p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제89조의5제2항. 형사사법정보의 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation89s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제92조제1항. 학습보조비 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제95조제1항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제95조제1항제3호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound95p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제95조제1항제4호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound95p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제95조제3항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p3 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제95조의2제1항. 자료의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation95s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제98조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p1 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제98조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound98p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount98p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제98조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound98p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제98조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount98p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제98조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제98조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound98p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제98조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount98p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제99조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare99 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제100조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount100p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제100조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제100조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount100p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제100조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제100조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount100p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.May18Merit
