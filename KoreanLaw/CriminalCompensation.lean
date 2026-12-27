import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 형사보상 및 명예회복에 관한 법률 -/

namespace KoreanLaw.CriminalCompensation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제27조제3항. 설치 선언. -/
def «설치».«피의자보상심의회» : Institution .criminalCompensation :=
  ⟨"피의자보상심의회", "제27조제3항", .required, "피의자보상에 관한 사항을 심의ㆍ결정하기 위하여 지방공소청에 피의자보상심의회(이하 “심의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제32조제3항. 제2항제1호의 서면 확인과 확인 불가능 시 민법상 가족 1명으로 대체. -/
abbrev writtenConfirmation (claimantSigned impossible familyMemberSigned : Prop) : Prop :=
  claimantSigned ∨ (impossible ∧ familyMemberSigned)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 보상하지 아니할 수 있는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제3항. 보상의 내용 중 ‘3천만원 이내’(원 단위). -/
abbrev amount5p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제8조. 보상청구의 기간 중 ‘5년 이내’. -/
abbrev bound8 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제3항. 보상청구에 대한 재판 중 ‘6개월 이내’. -/
abbrev bound14p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조. 보상청구 각하의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 보상청구의 중단과 승계 중 ‘2개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제21조제3항. 보상금 지급청구 중 ‘2년 이내’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조의2제1항. 보상금 지급기한 등 중 ‘3개월 이내’. -/
abbrev bound21s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제1항. 보상결정의 공시 중 ‘30일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 면소 등의 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 피의자에 대한 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 피의자보상의 청구 등 중 ‘3년 이내’. -/
abbrev bound28p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제5항. 피의자보상의 청구 등 중 ‘2년 이내’. -/
abbrev bound28p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제2항. 준용규정 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 무죄재판서 게재 청구 중 ‘3년 이내’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제1항. 청구에 대한 조치 중 ‘1개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조제1항. 청구에 대한 조치 중 ‘1개월 이내’. -/
abbrev bound32p1n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조제2항. 청구에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 준용규정 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.CriminalCompensation
