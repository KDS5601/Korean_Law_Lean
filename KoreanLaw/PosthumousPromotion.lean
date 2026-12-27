import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전사ㆍ순직한 진급예정자의 진급에 관한 특별법 -/

namespace KoreanLaw.PosthumousPromotion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전사ㆍ순직진급예정자» : LegalTerm .posthumousPromotion :=
  ⟨"전사ㆍ순직진급예정자", "제2조제1호", "“전사ㆍ순직진급예정자”란 「군인사법」 제31조에 따라 공표된 진급예정자 중 2001년 9월 1일 이후 2011년 3월 28일 이전에 사망하여 같은 법 제54조의2에 따라 전사자 또는 순직자로 구분된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유족» : LegalTerm .posthumousPromotion :=
  ⟨"유족", "제2조제2호", "“유족”이란 전사ㆍ순직진급예정자의 배우자, 직계비속, 직계존속 또는 형제자매를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조. 진급신청 기한. 유효한 연월일 여덟 자리 기준. -/
abbrev deadline (date : Nat) : Prop :=
  date ≤ 20261231

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 진급 결정 및 통보 중 ‘60일 이내’. -/
abbrev bound5p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제1항. 진급에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제2항. 진급에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.PosthumousPromotion
