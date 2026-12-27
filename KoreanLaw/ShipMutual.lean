import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선주상호보험조합법 -/

namespace KoreanLaw.ShipMutual

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«선주상호보험조합» : LegalTerm .shipMutual :=
  ⟨"선주상호보험조합", "제2조", "이 법에서 “선주상호보험조합”이란 선박소유자, 용선자(정기용선자 및 선체용선자를 말한다. 이하 같다), 그 밖의 선박운항업자(이하 “선주등”이라 한다)가 선박을 운항함으로써 발생하는 책임 및 비용에 관한 상호보험인 손해보험사업을 하기 위하여 이 법에 따라 설립된 조합을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제51조제3항. 제2항 검사계획 사전 통지와 긴급·검사 목적 달성 불가 예외. -/
abbrev inspectionNotice (urgent purposeDefeated planNotified : Prop) (daysBefore : Nat) : Prop :=
  ¬urgent ∧ ¬purposeDefeated → planNotified ∧ daysBefore ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 사업의 내용 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조. 사업기금 중 ‘10억원 이상’(원 단위). -/
abbrev amount5 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제10조제1항. 발기인 및 조합원 중 ‘7인 이상’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≥ 7

/-- 제10조제2항. 발기인 및 조합원 중 ‘30인 이상’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≥ 30

/-- 제13조제3항. 창립총회 중 ‘4분의 3 이상’. -/
abbrev ratio13p3 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제15조제2항. 설립인가 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항. 설립인가 중 ‘6개월 이내’. -/
abbrev bound15p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제5항. 설립인가 중 ‘2개월 이내’. -/
abbrev bound15p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제19조의2. 준조합원 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 조합 성립 후의 가입 중 각 호의 결합(모두). -/
abbrev allItems22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제28조제2항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조제4항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 조합원명부 중 각 호의 결합(모두). -/
abbrev allItems31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제31조의2. 준조합원명부 중 각 호의 결합(모두). -/
abbrev allItems31s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제35조. 총회의 의사 중 ‘4분의 3 이상’. -/
abbrev ratio35 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제36조제1항. 총회소집 청구권 중 ‘10분의 1 이상’. -/
abbrev ratio36p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제37조제1항. 임원 중 ‘10명 이상 25명 이하’. -/
abbrev bound37p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 25

/-- 제37조제2항. 임원 중 ‘2명 이내’. -/
abbrev bound37p2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제40조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8

/-- 제40조제1항제6호의2. 임원의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount40p1i6s2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제41조제1항. 이사에 대한 소 중 ‘10분의 1 이상’. -/
abbrev ratio41p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제44조. 계산서류의 제출 중 ‘매년’의 주기. -/
abbrev annual44 (years : Nat) : Prop :=
  years = 1

/-- 제46조제1항. 해산 중 ‘3개월 이내’. -/
abbrev bound46p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제49조제1항. 「상법」 등의 준용 중 ‘100분의 5 이상’. -/
abbrev ratio49p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제49조제1항. 「상법」 등의 준용 중 ‘100분의 5 이상’. -/
abbrev ratio49p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제49조제1항. 「상법」 등의 준용 중 ‘10분의 1 이상’. -/
abbrev ratio49p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제51조제1항. 보고와 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제1항. 설립인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 임원 등의 배임 중 ‘1년 이상 10년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제56조제1항. 임원 등의 배임 중 ‘1억원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제58조. 조합의 재산을 위태롭게 하는 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조. 조합의 재산을 위태롭게 하는 행위 중 ‘7년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 7

/-- 제58조. 조합의 재산을 위태롭게 하는 행위 중 ‘7천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제59조제1항. 직무 관련 부정행위 중 ‘5년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조제1항. 직무 관련 부정행위 중 ‘5천만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조제1항. 의결권의 부정행사 등 중 ‘1년 이하’. -/
abbrev bound60p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제60조제1항. 의결권의 부정행사 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제1항제2호. 의결권의 부정행사 등 중 ‘10분의 1 이상’. -/
abbrev ratio60p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제65조제1항. 과태료를 부과할 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제65조제1항. 과태료를 부과할 행위 중 ‘500만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제65조제2항. 과태료를 부과할 행위 중 ‘500만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제65조제3항. 과태료를 부과할 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조제3항. 과태료를 부과할 행위 중 ‘300만원 이하’(원 단위). -/
abbrev amount65p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ShipMutual
