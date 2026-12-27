import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 징발법 -/

namespace KoreanLaw.Requisition

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«징발관» : LegalTerm .requisition :=
  ⟨"징발관", "제2조제1호", "“징발관”이란 징발영장을 발부하여 이를 집행하게 할 수 있는 권한이 있는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«징발집행관» : LegalTerm .requisition :=
  ⟨"징발집행관", "제2조제2호", "“징발집행관”이란 징발영장에 의하여 징발을 집행하는 사람을 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«징발보상심의회» : Institution .requisition :=
  ⟨"징발보상심의회", "제24조제1항", .required, "보상요율의 사정(査定)과 그 조정을 하기 위하여 국방부에 징발보상심의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조. 공고기간 종료일부터 보상청구권 소멸시효. -/
abbrev limitation (unexercisedSinceNoticeEnded limitationComplete : Prop) (years : Nat) : Prop :=
  unexercisedSinceNoticeEnded ∧ 5 ≤ years → limitationComplete

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 징발목적물 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제5항. 보상 중 ‘2년 이내’. -/
abbrev bound19p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조제1항. 보상시행 공고 등 중 ‘10일 이상’. -/
abbrev bound22p1 (days : Nat) : Prop :=
  days ≥ 10

/-- 제24조제3항. 징발보상심의회 중 ‘60일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제24조의4. 재판상 화해 성립의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제26조제3항. 벌칙 중 ‘3배 이내’. -/
abbrev bound26p3 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제27조. 벌칙 중 ‘3년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.Requisition
