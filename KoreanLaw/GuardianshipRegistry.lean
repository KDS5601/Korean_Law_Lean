import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 후견등기에 관한 법률 -/

namespace KoreanLaw.GuardianshipRegistry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«후견등기부» : LegalTerm .guardianshipRegistry :=
  ⟨"후견등기부", "제2조제1호", "\"후견등기부\"란 전산정보처리조직에 의하여 입력ㆍ처리된 다음 각 목의 등기(이하 \"후견등기\"라 한다)에 관한 정보자료를 대법원규칙으로 정하는 바에 따라 편성한 것을 말한다.\n가. 성년후견에 관한 등기\n나. 한정후견에 관한 등기\n다. 특정후견에 관한 등기\n라. 후견계약에 관한 등기"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«후견등기부 부본자료» : LegalTerm .guardianshipRegistry :=
  ⟨"후견등기부 부본자료", "제2조제2호", "\"후견등기부 부본자료\"란 후견등기부와 같은 내용으로 보조기억장치에 기록된 자료를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«후견등기기록» : LegalTerm .guardianshipRegistry :=
  ⟨"후견등기기록", "제2조제3호", "\"후견등기기록\"이란 한 사람의 피성년후견인, 피한정후견인, 피특정후견인(이하 \"피성년후견인등\"이라 한다) 또는 후견계약의 위임인(이하 \"후견계약의 본인\"이라 한다)에 관한 등기정보자료를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«후견등기관» : LegalTerm .guardianshipRegistry :=
  ⟨"후견등기관", "제2조제4호", "\"후견등기관\"이란 후견등기사무를 처리하는 사람으로서, 가정법원에 근무하는 법원서기관, 법원사무관, 법원주사 또는 법원주사보 중에서 가정법원장이 지정하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 후견등기관의 업무처리의 제한 중 ‘2명 이상’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제22조. 신청의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제28조제1항. 변경등기의 신청 중 ‘3개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조제1항. 종료등기의 신청 중 ‘3개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제31조제1항. 등기의 말소 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항. 등기의 말소 중 ‘1개월 이내’. -/
abbrev bound31p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제35조제2항. 후견등기관의 조치 중 ‘3일 이내’. -/
abbrev bound35p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제35조제3항. 후견등기관의 조치 중 ‘3일 이내’. -/
abbrev bound35p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조. 벌칙 중 ‘3년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.GuardianshipRegistry
