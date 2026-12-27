import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기초연구진흥 및 기술개발지원에 관한 법률 -/

namespace KoreanLaw.BasicResearch

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«기초연구» : LegalTerm .basicResearch :=
  ⟨"기초연구", "제2조", "이 법에서 \"기초연구\"란 기초과학(자연현상에 대한 탐구 자체를 목적으로 하며, 공학ㆍ의학ㆍ농학 등의 밑바탕이 되는 기초 원리와 이론에 관한 학문을 말한다) 또는 기초과학과 공학ㆍ의학ㆍ농학 등과의 융합을 통하여 새로운 이론과 지식 등을 창출하는 연구활동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 종합계획 등의 수립과 시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item4s2 ∧ item5

/-- 제5조제2항제4호의2. 종합계획 등의 수립과 시행 중 ‘20년 이상’. -/
abbrev bound5p2i4s2 (years : Nat) : Prop :=
  years ≥ 20

/-- 제5조제3항. 종합계획 등의 수립과 시행 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 공공기관의 기초연구비 지원 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제22조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.BasicResearch
