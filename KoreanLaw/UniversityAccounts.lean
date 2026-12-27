import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국립대학의 회계 설치 및 재정 운영에 관한 법률 -/

namespace KoreanLaw.UniversityAccounts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제8조제1항. 설치 선언. -/
def «설치».«재정위원회» : Institution .universityAccounts :=
  ⟨"재정위원회", "제8조제1항", .required, "국립대학에 재정 및 회계의 운영에 관한 주요 사항을 심의ㆍ의결하기 위하여 재정위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 재정위원회 회의록의 전원 자필서명과 두 장 이상일 때의 간서명·간인. -/
abbrev minutes (pages elected : Nat) (signedByAll joinedByAll representativesSignedOrStamped : Prop)
    : Prop :=
  signedByAll ∧ (2 ≤ pages → joinedByAll ∨ (elected = 3 ∧ representativesSignedOrStamped))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 국가 및 지방자치단체의 지원 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 재정위원회의 설치ㆍ운영 중 ‘11명 이상 15명 이하’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≥ 11 ∧ people ≤ 15

/-- 제8조제3항. 재정위원회의 설치ㆍ운영 중 ‘2명 이상’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조제1항. 예비비 중 ‘100분의 1 이내’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

/-- 제16조제2항. 계속비 중 ‘5년 이내’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제2항. 세출예산의 이월 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 결산 중 ‘2개월 이내’. -/
abbrev bound21p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조제1항. 재무보고서의 작성 및 제출 중 ‘2개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제24조제1항. 예산ㆍ결산의 공개 등 중 ‘1개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.UniversityAccounts
