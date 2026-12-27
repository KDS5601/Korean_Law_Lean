import KoreanLaw.Core

/-! 주민조례발안에 관한 법률 -/

namespace KoreanLaw.LocalInitiatives

/-- 제2조. 주민조례청구권의 연령ㆍ등록ㆍ영주 기간 요건과 선거권 결격. -/
abbrev eligible (age : Nat) (resident locallyRegistered foreignResident permanentThreeYears
    locallyListed disqualified : Prop) : Prop :=
  18 ≤ age ∧ resident ∧ ¬disqualified ∧
    (locallyRegistered ∨ (foreignResident ∧ permanentThreeYears ∧ locallyListed))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 주민조례청구권자 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제2조. 주민조례청구권자 중 ‘18세 이상’. -/
abbrev bound2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제5조제3항. 주민조례청구 요건 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 서명요청 기간 등 중 ‘6개월 이내’. -/
abbrev bound8p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제1항. 서명요청 기간 등 중 ‘3개월 이내’. -/
abbrev bound8p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제1항. 청구인명부의 제출 등 중 ‘10일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제1항. 청구인명부의 제출 등 중 ‘5일 이내’. -/
abbrev bound10p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제10조제2항. 청구인명부의 제출 등 중 ‘5일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제11조제1항. 이의신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제3항. 이의신청 등 중 ‘14일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제11조제4항제1호. 이의신청 등 중 ‘15일 이상’. -/
abbrev bound11p4i1 (days : Nat) : Prop :=
  days ≥ 15

/-- 제11조제4항제2호. 이의신청 등 중 ‘10일 이상’. -/
abbrev bound11p4i2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제12조제1항. 청구의 수리 및 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항제1호. 청구의 수리 및 각하 중 ‘3개월 이내’. -/
abbrev bound12p2i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제2항제2호. 청구의 수리 및 각하 중 ‘3개월 이내’. -/
abbrev bound12p2i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제4항. 청구의 수리 및 각하 중 ‘30일 이내’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제1항. 주민청구조례안의 심사 절차 중 ‘1년 이내’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제1항. 주민청구조례안의 심사 절차 중 ‘1년 이내’. -/
abbrev bound13p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조. 사무 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.LocalInitiatives
