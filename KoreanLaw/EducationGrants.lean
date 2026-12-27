import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방교육재정교부금법 -/

namespace KoreanLaw.EducationGrants

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기준재정수요액» : LegalTerm .educationGrants :=
  ⟨"기준재정수요액", "제2조제1호", "“기준재정수요액”이란 지방교육 및 그 행정 운영에 관한 재정수요를 제6조에 따라 산정한 금액을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기준재정수입액» : LegalTerm .educationGrants :=
  ⟨"기준재정수입액", "제2조제2호", "“기준재정수입액”이란 교육ㆍ과학ㆍ기술ㆍ체육, 그 밖의 학예(이하 “교육ㆍ학예”라 한다)에 관한 모든 재정수입으로서 제7조에 따른 금액을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«측정단위» : LegalTerm .educationGrants :=
  ⟨"측정단위", "제2조제3호", "“측정단위”란 지방교육행정을 부문별로 설정하여 그 부문별 양(量)을 측정하기 위한 단위를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«단위비용» : LegalTerm .educationGrants :=
  ⟨"단위비용", "제2조제4호", "“단위비용”이란 기준재정수요액을 산정하기 위한 각 측정단위의 단위당 금액을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조의2제2항. 법률 제21029호 부칙 제1·2조에 따른 유효기간. 실제 연월일을 YYYYMMDD 정수로 입력. -/
abbrev effective (dateYmd : Nat) : Prop :=
  20250826 ≤ dateYmd ∧ dateYmd ≤ 20271231

/-- 제14조의2제1항. 유효기간 중 국가의 별도 증액교부와 무상교육비 대비 상한. -/
abbrev stateGrant (additionalGrant : Prop) (dateYmd costWon grantWon : Nat) : Prop :=
  effective dateYmd → additionalGrant ∧ 1000 * grantWon ≤ 475 * costWon

/-- 제14조의2제2항. 유효기간 중 고등학교 등 무상교육 비용의 교육비특별회계 전출 비율. 원 미만 처리 전 등식. -/
abbrev educationTransfer (dateYmd costWon transferWon : Nat) : Prop :=
  effective dateYmd → 1000 * transferWon = 50 * costWon

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 교부금의 종류 등 중 ‘매년’의 주기. -/
abbrev annual3p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제5항. 특별교부금의 교부 중 ‘2년 이상’. -/
abbrev bound5s2p5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제11조제4항. 지방자치단체의 부담 중 ‘100분의 90 이상’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제11조제10항. 지방자치단체의 부담 중 ‘매년’의 주기. -/
abbrev annual11p10 (years : Nat) : Prop :=
  years = 1

/-- 제12조. 교부금의 보고 중 ‘매년’의 주기. -/
abbrev annual12 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 교부금액 등에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제2항. 교부금액 등에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.EducationGrants
