import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융위원회의 설치 등에 관한 법률 -/

namespace KoreanLaw.FinancialServicesCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항. 설치 선언. -/
def «설치».«금융위원회» : Institution .financialServicesCommission :=
  ⟨"금융위원회", "제3조제1항", .required, "금융정책, 외국환업무 취급기관의 건전성 감독 및 금융감독에 관한 업무를 수행하게 하기 위하여 국무총리 소속으로 금융위원회를 둔다."⟩

/-- 제19조. 설치 선언. -/
def «설치».«증권선물위원회» : Institution .financialServicesCommission :=
  ⟨"증권선물위원회", "제19조", .required, "이 법 또는 다른 법령에 따라 다음 각 호의 업무를 수행하기 위하여 금융위원회에 증권선물위원회를 둔다.\n1. 자본시장의 불공정거래 조사\n2. 기업회계의 기준 및 회계감리에 관한 업무\n3. 금융위원회 소관 사무 중 자본시장의 관리ㆍ감독 및 감시 등과 관련된 주요 사항에 대한 사전 심의\n4. 자본시장의 관리ㆍ감독 및 감시 등을 위하여 금융위원회로부터 위임받은 업무\n5. 그 밖에 다른 법령에서 증권선물위원회에 부여된 업무"⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«금융감독원» : Institution .financialServicesCommission :=
  ⟨"금융감독원", "제24조제1항", .required, "금융위원회나 증권선물위원회의 지도ㆍ감독을 받아 금융기관에 대한 검사ㆍ감독 업무 등을 수행하기 위하여 금융감독원을 설립한다."⟩

/-- 제47조제2항. 설치 선언. -/
def «설치».«분담금 관리위원회» : Institution .financialServicesCommission :=
  ⟨"분담금 관리위원회", "제47조제2항", .required, "제1항에 따른 분담금에 관련된 사항을 심의하기 위하여 금융위원회에 분담금 관리위원회를 설치한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제2항. 특별규정이 없는 금융위원회 의결의 재적ㆍ출석 과반수. -/
abbrev ordinaryDecision (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제1항. 위원의 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 회의 등 중 ‘3명 이상’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제11조제2항. 회의 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes11p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제11조제3항. 회의 등 중 ‘3명 이상’. -/
abbrev bound11p3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제11조제4항. 회의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 증권선물위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항제2호. 증권선물위원회의 구성 등 중 ‘15년 이상’. -/
abbrev bound20p2i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제21조제1항. 회의 등 중 ‘2명 이상’. -/
abbrev bound21p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조제2항. 회의 등 중 ‘3명 이상’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제26조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems26p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제29조제1항. 집행간부 등 중 ‘4명 이내’. -/
abbrev bound29p1 (people : Nat) : Prop :=
  people ≤ 4

/-- 제29조제1항. 집행간부 등 중 ‘9명 이내’. -/
abbrev bound29p1n2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제32조제1항. 원장 등의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조의2. 의원면직의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 시정명령 및 징계요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조. 영업정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제3항. 예산과 결산 중 ‘2개월 이내’. -/
abbrev bound45p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제65조. 자료협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation65 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제68조. 벌칙 중 ‘3년 이하’. -/
abbrev bound68 (years : Nat) : Prop :=
  years ≤ 3

/-- 제68조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount68 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제68조의2제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount68s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제70조제1항. 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound70p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제70조제1항. 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound70p1n2 (days : Nat) : Prop :=
  days ≤ 60

end KoreanLaw.FinancialServicesCommission
