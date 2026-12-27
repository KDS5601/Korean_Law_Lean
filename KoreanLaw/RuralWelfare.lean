import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어촌주민의 보건복지 증진을 위한 특별법 -/

namespace KoreanLaw.RuralWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농어촌» : LegalTerm .ruralWelfare :=
  ⟨"농어촌", "제2조제1호", "\"농어촌\"이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌과 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농어촌주민» : LegalTerm .ruralWelfare :=
  ⟨"농어촌주민", "제2조제2호", "\"농어촌주민\"이란 농어촌에 거주하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농어업인» : LegalTerm .ruralWelfare :=
  ⟨"농어업인", "제2조제3호", "\"농어업인\"이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인과 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조제2항. 보험료 납기 연기의 신청 원칙과 공단이 신청 곤란을 인정한 경우의 직권 연기. -/
abbrev deferral (applied difficultyRecognized exOfficio : Prop) : Prop :=
  applied ∨ (difficultyRecognized ∧ exOfficio)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 실태조사의 실시 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제1항. 농어촌보건복지 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 농어촌보건복지 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 추진계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 추진계획 등의 수립 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제27조제1항. 「국민건강보험법」에 따른 보험료 지원 중 ‘100분의 50 이내’. -/
abbrev ratio27p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제31조. 국민연금보험료의 지원 중 ‘100분의 50 이내’. -/
abbrev ratio31 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제33조. 준농어촌에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

end KoreanLaw.RuralWelfare
