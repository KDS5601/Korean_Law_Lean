import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 과학기술인공제회법 -/

namespace KoreanLaw.ScientistsMutual

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조의2제1항. 설치 선언. -/
def «설치».«회원자격심사위원회» : Institution .scientistsMutual :=
  ⟨"회원자격심사위원회", "제6조의2제1항", .required, "공제회에 다음 각 호의 사항을 심사하기 위하여 회원자격심사위원회(이하 “심사위원회”라 한다)를 둔다.\n1. 제6조에 따른 회원의 자격 판정기준 정립에 관한 사항\n2. 회원 가입신청서를 제출한 사람이 제6조제2항제8호 또는 제10호에 해당하는지 여부(제6조제2항제8호 또는 제10호에 해당하다가 퇴직 등의 사유로 그에 해당하지 아니하게 된 경우를 포함한다)의 판정에 관한 사항\n3. 그 밖에 심사위원회의 위원장(이하 “심사위원장”이라 한다)이 회원자격과 관련하여 심사할 필요가 있다고 인정한 사항"⟩

/-- 제16조의2제1항. 정의 선언. -/
def «정의».«퇴직연금급여» : LegalTerm .scientistsMutual :=
  ⟨"퇴직연금급여", "제16조의2제1항", "제16조제1항제1호에서 “퇴직연금급여”란 회원의 사용자(이하 “사용자”라 한다)가 퇴직하는 회원에게 급여를 지급하기 위하여 일정 금액 이상을 부담하여 공제회에 적립하고 회원이 퇴직할 때 연금 또는 일시금으로 지급하는 급여를 말한다."⟩

/-- 제16조의7제1항. 설치 선언. -/
def «설치».«연금심의위원회» : Institution .scientistsMutual :=
  ⟨"연금심의위원회", "제16조의7제1항", .required, "공제회에 다음 각 호의 사항을 심의하기 위하여 연금심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 퇴직연금급여사업의 적립금 운용 등에 관한 주요 사항\n2. 과학기술발전장려금 적립기준 등 적립 및 지급에 관한 주요 사항\n3. 그 밖에 위원회의 위원장이 퇴직연금급여사업 및 과학기술발전장려금과 관련하여 위원회에서 심의할 필요가 있다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조의3. 퇴직연금급여 수급권 양도·담보 금지와 부령상 사유·요건 충족 시 담보만 허용. -/
abbrev pensionSecurity (assigned pledged reasons requirements mayPledge : Prop) : Prop :=
  (¬assigned ∧ (¬(reasons ∧ requirements) → ¬pledged)) ∧ (reasons ∧ requirements → mayPledge)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제6조제2항. 회원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제6조의2제2항. 회원자격심사위원회 중 ‘9명 이내’. -/
abbrev bound6s2p2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제6조의2제2항제1호. 회원자격심사위원회 중 ‘3명 이내’. -/
abbrev bound6s2p2i1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제6조의2제2항제2호. 회원자격심사위원회 중 ‘3명 이내’. -/
abbrev bound6s2p2i2 (people : Nat) : Prop :=
  people ≤ 3

/-- 제6조의2제2항제3호. 회원자격심사위원회 중 ‘3명 이내’. -/
abbrev bound6s2p2i3 (people : Nat) : Prop :=
  people ≤ 3

/-- 제6조의2제4항. 회원자격심사위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes6s2p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제10조제3항. 대의원회 중 ‘매년’의 주기. -/
abbrev annual10p3 (years : Nat) : Prop :=
  years = 1

/-- 제10조제4항. 대의원회 중 ‘10일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제4항제1호. 대의원회 중 ‘3분의 1 이상’. -/
abbrev ratio10p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제12조. 임원의 정원 중 ‘10명 이내’. -/
abbrev bound12 (people : Nat) : Prop :=
  people ≤ 10

/-- 제12조. 임원의 정원 중 ‘2명 이내’. -/
abbrev bound12n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제16조의2제2항. 퇴직연금급여사업의 운영 등 중 ‘1회 이상’. -/
abbrev bound16s2p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제16조의2제2항. 퇴직연금급여사업의 운영 등 중 ‘매년’의 주기. -/
abbrev annual16s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조의4. 퇴직연금급여사업 운영 상황 등의 통보 중 ‘1회 이상’. -/
abbrev bound16s4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제16조의4. 퇴직연금급여사업 운영 상황 등의 통보 중 ‘매년’의 주기. -/
abbrev annual16s4 (years : Nat) : Prop :=
  years = 1

/-- 제16조의5. 퇴직연금급여사업의 운영 실적 등의 제출 중 ‘3개월 이내’. -/
abbrev bound16s5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제16조의6제4항. 과학기술발전장려금 중 ‘매년’의 주기. -/
abbrev annual16s6p4 (years : Nat) : Prop :=
  years = 1

/-- 제16조의6제6항. 과학기술발전장려금 중 ‘3개월 이내’. -/
abbrev bound16s6p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제16조의7제2항. 연금심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의7제2항. 연금심의위원회 중 ‘20명 이내’. -/
abbrev bound16s7p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제16조의7제2항제1호. 연금심의위원회 중 ‘5명 이내’. -/
abbrev bound16s7p2i1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제16조의7제2항제2호. 연금심의위원회 중 ‘5명 이내’. -/
abbrev bound16s7p2i2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제16조의7제2항제3호. 연금심의위원회 중 ‘3명 이내’. -/
abbrev bound16s7p2i3 (people : Nat) : Prop :=
  people ≤ 3

/-- 제16조의7제2항제4호. 연금심의위원회 중 ‘6명 이내’. -/
abbrev bound16s7p2i4 (people : Nat) : Prop :=
  people ≤ 6

/-- 제16조의7제6항. 연금심의위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes16s7p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제19조제2항. 예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조. 행정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ScientistsMutual
