import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 아동수당법 -/

namespace KoreanLaw.ChildAllowance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«아동수당 수급권» : LegalTerm .childAllowance :=
  ⟨"아동수당 수급권", "제2조제1호", "“아동수당 수급권”이란 이 법에 따른 아동수당을 받을 권리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«아동수당 수급권자» : LegalTerm .childAllowance :=
  ⟨"아동수당 수급권자", "제2조제2호", "“아동수당 수급권자”란 아동수당 수급권을 가진 아동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수급아동» : LegalTerm .childAllowance :=
  ⟨"수급아동", "제2조제3호", "“수급아동”이란 제9조에 따라 아동수당의 지급이 결정되어 아동수당을 받을 예정이거나 받고 있는 아동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .childAllowance :=
  ⟨"보호자", "제2조제4호", "“보호자”란 아동의 친권자ㆍ후견인 또는 그 밖의 사람으로서 아동을 사실상 보호ㆍ양육하고 있는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 법률 제21489호 부칙 제2조제1항에 따른 2026년 이후의 연도별 연령 상한(미만). -/
def ageLimit (year : Nat) : Option Nat :=
  if year < 2026 then none else some (min 13 (year - 2017))

/-- 제10조제1항. 2026년 이후 지급월의 연령 요건만 계산한다.
생일이 있는 달은 제외하되, 법률 제21489호 부칙 제2조제2항에 따라 2017년생은
2026~2029년의 생일 이후에도 포함한다. 신청ㆍ결정 및 소급 지급 여부는 별도다. -/
def ageEligible (birthYear birthMonth year month : Nat) : Bool :=
  match ageLimit year with
  | none => false
  | some limit =>
    let born := 12 * birthYear + birthMonth
    let payment := 12 * year + month
    1 ≤ birthMonth && birthMonth ≤ 12 && 1 ≤ month && month ≤ 12 &&
      born ≤ payment && (payment < born + 12 * limit || (birthYear == 2017 && year ≤ 2029))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 아동수당의 지급 대상 및 지급액 중 ‘13세 미만’. -/
abbrev bound4p1 (age : Nat) : Prop :=
  age < 13

/-- 제4조제5항. 아동수당의 지급 대상 및 지급액 중 ‘2세 미만’. -/
abbrev bound4p5 (age : Nat) : Prop :=
  age < 2

/-- 제4조제5항. 아동수당의 지급 대상 및 지급액 중 ‘50만원 이상’(원 단위). -/
abbrev amount4p5 (won : Nat) : Prop :=
  won ≥ 500000

/-- 제5조제1항. 아동수당 관련 정보의 제공 중 ‘13세 미만’. -/
abbrev bound5p1 (age : Nat) : Prop :=
  age < 13

/-- 제5조제2항. 아동수당 관련 정보의 제공 중 ‘13세 미만’. -/
abbrev bound5p2 (age : Nat) : Prop :=
  age < 13

/-- 제7조제5항. 조사ㆍ질문 등 중 ‘13세 미만’. -/
abbrev bound7p5 (age : Nat) : Prop :=
  age < 13

/-- 제10조제2항. 아동수당의 지급 시기 및 방법 등 중 ‘60일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조제2항. 아동수당의 지급 시기 및 방법 등 중 ‘60일 이내’. -/
abbrev bound10p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조제2항. 아동수당의 지급 시기 및 방법 등 중 ‘60일 이내’. -/
abbrev bound10p2n3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조의2제1항. 첫만남이용권 지급 중 ‘200만원 이상’(원 단위). -/
abbrev amount10s2p1 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제12조제1항. 수급아동의 보호를 위한 보호자의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 아동수당의 지급 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항제1호. 아동수당의 지급 정지 중 ‘90일 이상’. -/
abbrev bound13p1i1 (days : Nat) : Prop :=
  days ≥ 90

/-- 제14조. 아동수당 수급권의 상실 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제15조제1항. 신고 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 아동수당의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제4항. 아동수당의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 이의신청 중 ‘90일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제19조제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound19p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제3항. 이의신청 중 ‘30일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조제1항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제26조제2항. 과태료 중 ‘10만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 100000

end KoreanLaw.ChildAllowance
