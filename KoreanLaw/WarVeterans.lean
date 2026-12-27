import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 참전유공자 예우 및 단체설립에 관한 법률 -/

namespace KoreanLaw.WarVeterans

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«6ㆍ25전쟁» : LegalTerm .warVeterans :=
  ⟨"6ㆍ25전쟁", "제2조제1호", "“6ㆍ25전쟁”이란 1950년 6월 25일부터 1953년 7월 27일 사이에 발생한 전투 및 1948년 8월 15일부터 1955년 6월 30일 사이에 발생한 전투 중 별표의 전투를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«참전유공자» : LegalTerm .warVeterans :=
  ⟨"참전유공자", "제2조제2호", "“참전유공자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다. 다만, 6ㆍ25전쟁이나 1964년 7월 18일부터 1973년 3월 23일까지 월남전쟁 참전 중 범죄행위로 인하여 금고 이상의 형을 선고받고 불명예스러운 제대를 하거나 파면된 사실이 있는 사람은 제외한다.\n가. 6ㆍ25전쟁에 참전하고 전역(퇴역 또는 면역을 포함한다. 이하 같다)한 군인\n나. 「병역법」 또는 「군인사법」에 따른 현역복무 중 1964년 7월 18일부터 1973년 3월 23일 사이에 월남전쟁에 참전하고 전역한 군인\n다. 6ㆍ25전쟁에 참전하고 퇴직한 경찰공무원\n라. 6ㆍ25전쟁에 참전(병역의무 없이 참전한 소년지원병을 포함한다)한 사실 또는 월남전쟁에 참전한 사실이 있다고 국방부장관이 인정한 사람\n마. 경찰서장 등 경찰관서장의 지휘ㆍ통제를 받아 6ㆍ25전쟁에 참전한 사실이 있다고 경찰청장이 인정한 사람"⟩

/-- 제24조의6제1항. 설치 선언. -/
def «설치».«복지사업심의위원회» : Institution .warVeterans :=
  ⟨"복지사업심의위원회", "제24조의6제1항", .required, "6ㆍ25참전유공자회는 수익사업의 운영에 관한 사항을 심의하기 위한 복지사업심의위원회(이하 “심의위원회”라 한다)를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조의5제5항. 금융정보 등의 요청과 제공 시 정보통신망 사용 및 불가피한 사유. -/
abbrev network (unavoidable requestOnline provisionOnline : Prop) : Prop :=
  ¬unavoidable → requestOnline ∧ provisionOnline

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2제1항. 신상 변동의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제5조의2제3항. 신상 변동의 신고 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 참전명예수당 중 ‘65세 이상’. -/
abbrev bound6p1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제6조의3제1항. 생계지원금 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조의3제2항. 생계지원금 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제1항. 양로지원 중 ‘65세 이상’. -/
abbrev bound8p1 (age : Nat) : Prop :=
  age ≥ 65

/-- 제8조의6제1항. 보훈재가복지서비스 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의10제2항. 형사사법정보의 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 묘지에의 안장 중 ‘100분의 50 이상’. -/
abbrev ratio9p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제21조제1항제2호. 임원 등 중 ‘5명 이내’. -/
abbrev bound21p1i2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제21조제1항제3호. 임원 등 중 ‘10명 이내’. -/
abbrev bound21p1i3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제24조의3제3항. 수익사업의 승인 등 중 각 호의 결합(모두). -/
abbrev allItems24s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제24조의6제3항. 복지사업심의위원회의 설치 등 중 ‘5명 이상 10명 이하’. -/
abbrev bound24s6p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제24조의7제3항. 심의위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes24s7p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조의9제1항. 회계감사 등 중 ‘3개월 이내’. -/
abbrev bound24s9p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조의9제2항. 회계감사 등 중 ‘15일 이내’. -/
abbrev bound24s9p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제24조의9제4항. 회계감사 등 중 ‘매년’의 주기. -/
abbrev annual24s9p4 (years : Nat) : Prop :=
  years = 1

/-- 제24조의10제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조의11제1항. 수익사업에 관한 정보ㆍ자료의 공개 중 ‘180일 이내’. -/
abbrev bound24s11p1 (days : Nat) : Prop :=
  days ≤ 180

/-- 제24조의11제2항. 수익사업에 관한 정보ㆍ자료의 공개 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24s11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조의12제1항. 수익사업의 정지 및 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제24조의12제1항제3호. 수익사업의 정지 및 승인 취소 중 ‘2년 이상’. -/
abbrev bound24s12p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제28조제3항. 국ㆍ공유재산의 우선 매각 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 해산사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제1항. 참전명예수당 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 예우의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항제3호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound39p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제1항제4호. 이 법 적용 대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound39p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제3항. 이 법 적용 대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의2제1항. 자료의 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item1s2 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3

/-- 제41조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound41s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조의3. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41s3 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제42조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.WarVeterans
