import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가유공자 등 단체 설립에 관한 법률 -/

namespace KoreanLaw.VeteransGroups

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제19조제1항. 설치 선언. -/
def «설치».«복지사업심의위원회» : Institution .veteransGroups :=
  ⟨"복지사업심의위원회", "제19조제1항", .required, "수익사업을 운영하는 국가유공자등단체(수익사업을 운영하려는 국가유공자등단체를 포함한다. 이하 이 조에서 같다)는 수익사업의 운영에 관한 사항을 심의하기 위한 복지사업심의위원회(이하 “심의위원회”라 한다)를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제3항. 심의위원회의 운영의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제29조. 각 국가유공자등단체 이외의 자가 각 국가유공자등단체의 명칭 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2호. 회원 중 ‘2명 이상’. -/
abbrev bound3i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제3조제6호. 회원 중 ‘2명 이상’. -/
abbrev bound3i6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제7조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제10조제1항. 총회 중 ‘300명 미만’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people < 300

/-- 제13조의2제3항. 국유ㆍ공유 재산의 우선 매각 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제3항. 수익사업의 승인 중 각 호의 결합(모두). -/
abbrev allItems18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제19조제3항. 복지사업심의위원회의 설치 등 중 ‘5명 이상 10명 이하’. -/
abbrev bound19p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제20조제3항. 심의위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes20p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제22조제1항. 회계감사 등 중 ‘3개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제2항. 회계감사 등 중 ‘15일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조제4항. 회계감사 등 중 ‘매년’의 주기. -/
abbrev annual22p4 (years : Nat) : Prop :=
  years = 1

/-- 제22조의2제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의3제1항. 수익사업에 관한 정보ㆍ자료의 공개 중 ‘180일 이내’. -/
abbrev bound22s3p1 (days : Nat) : Prop :=
  days ≤ 180

/-- 제22조의3제2항. 수익사업에 관한 정보ㆍ자료의 공개 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 수익사업의 정지 및 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제23조제1항제3호. 수익사업의 정지 및 승인 취소 중 ‘2년 이상’. -/
abbrev bound23p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제25조. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 해산 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare31 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제32조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제32조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.VeteransGroups
