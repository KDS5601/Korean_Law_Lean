import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대한적십자사 조직법 -/

namespace KoreanLaw.RedCross

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제11조제1항. 설치 선언. -/
def «설치».«중앙위원회» : Institution .redCross :=
  ⟨"중앙위원회", "제11조제1항", .required, "적십자사에 다음 각 호의 사항을 심의ㆍ의결하기 위하여 중앙위원회를 둔다.\n1. 정관의 변경에 관한 사항\n2. 제12조에 따른 운영위원회 위원의 선출에 관한 사항\n3. 임원의 선출에 관한 사항\n4. 회원 모집 및 회비 수납에 관한 사항\n5. 적십자사의 기구(機構)에 관한 사항\n6. 사업계획 및 예산에 관한 사항\n7. 사업 실적 및 결산에 관한 사항\n8. 부동산의 취득ㆍ처분 및 자금의 차입(借入)에 관한 사항\n9. 그 밖에 회장이 회의에 부치는 사항"⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .redCross :=
  ⟨"운영위원회", "제12조제1항", .required, "적십자사에 다음 각 호의 업무를 처리하기 위하여 운영위원회를 둔다.\n1. 중앙위원회가 위임한 사항과 긴급한 사항이어서 중앙위원회의 의결을 거치기 어려운 사항의 심의ㆍ의결\n2. 중앙위원회의 심의ㆍ의결 사항 중 사업계획 및 예산에 관한 사항과 사업 실적 및 결산에 관한 사항의 사전 심의"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제4항. 대한적십자사 중앙위원회 회장의 연간 소집과 위원 3분의 1 이상 요구 시 소집 의무. -/
abbrev convene (annual total requesting : Nat) (calledOnRequest : Prop) : Prop :=
  annual ≥ 1 ∧ 0 < total ∧ requesting ≤ total ∧ (total ≤ 3 * requesting → calledOnRequest)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제10조제4항. 전국대의원총회 중 ‘1회 이상’. -/
abbrev bound10p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조제4항. 전국대의원총회 중 ‘3분의 1 이상’. -/
abbrev ratio10p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제10조제4항. 전국대의원총회 중 ‘매년’의 주기. -/
abbrev annual10p4 (years : Nat) : Prop :=
  years = 1

/-- 제11조제4항. 중앙위원회 중 ‘1회 이상’. -/
abbrev bound11p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제4항. 중앙위원회 중 ‘3분의 1 이상’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제11조제4항. 중앙위원회 중 ‘매년’의 주기. -/
abbrev annual11p4 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 의결정족수 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes13p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제18조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제21조제3항. 사업계획의 제출 등 중 ‘3개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제28조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RedCross
