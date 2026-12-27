import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한민국재향군인회법 -/

namespace KoreanLaw.VeteransAssociation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제16조의6제1항. 설치 선언. -/
def «설치».«복지사업심의위원회» : Institution .veteransAssociation :=
  ⟨"복지사업심의위원회", "제16조의6제1항", .required, "재향군인회는 수익사업의 운영에 관한 사항을 심의하기 위한 복지사업심의위원회(이하 \"심의위원회\"라 한다)를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제5항. 이사회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 정관 중 각 호의 결합(모두). -/
abbrev allItems4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조. 회원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 총회의 소집 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 총회의 소집 중 ‘3분의 1 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제9조. 회의 및 의사 중 ‘3분의 2 이상’. -/
abbrev ratio9 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조의4제3항. 수익사업의 승인 중 각 호의 결합(모두). -/
abbrev allItems16s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제16조의6제3항. 복지사업심의위원회의 설치 등 중 ‘5명 이상 10명 이하’. -/
abbrev bound16s6p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제16조의7제3항. 심의위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes16s7p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제16조의9제2항. 회계감사 등 중 ‘15일 이내’. -/
abbrev bound16s9p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제16조의9제5항. 회계감사 등 중 ‘매년’의 주기. -/
abbrev annual16s9p5 (years : Nat) : Prop :=
  years = 1

/-- 제16조의10제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의11제1항. 수익사업에 관한 정보ㆍ자료의 공개 중 ‘180일 이내’. -/
abbrev bound16s11p1 (days : Nat) : Prop :=
  days ≤ 180

/-- 제16조의11제2항. 수익사업에 관한 정보ㆍ자료의 공개 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의12제1항. 수익사업의 정지 및 승인 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s12p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제16조의12제1항제3호. 수익사업의 정지 및 승인 취소 중 ‘2년 이상’. -/
abbrev bound16s12p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제17조. 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 임원의 해임 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 임원의 해임 요구 중 ‘60일 이내’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조의2제1항. 임원의 직무집행정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 벌칙 중 ‘1년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare21 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제22조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제22조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.VeteransAssociation
