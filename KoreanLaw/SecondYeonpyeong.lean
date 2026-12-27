import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 제2연평해전 전사자 보상에 관한 특별법 -/

namespace KoreanLaw.SecondYeonpyeong

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«제2연평해전» : LegalTerm .secondYeonpyeong :=
  ⟨"제2연평해전", "제2조제1호", "“제2연평해전”이란 2002년 6월 29일 서해 연평도 인근 북방한계선 남쪽에서 발생한 해상 전투를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«제2연평해전 전사자» : LegalTerm .secondYeonpyeong :=
  ⟨"제2연평해전 전사자", "제2조제2호", "“제2연평해전 전사자”란 제2연평해전에서 사망한 6명의 군인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유족» : LegalTerm .secondYeonpyeong :=
  ⟨"유족", "제2조제3호", "“유족”이란 제2연평해전 전사자의 「민법」상 재산상속인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조. 시행일부터 보상금 지급 신청기한. -/
abbrev application (years : Nat) : Prop :=
  years ≤ 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 보상금 지급 결정 및 통보 중 ‘60일 이내’. -/
abbrev bound5p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조제1항. 보상금에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제2항. 보상금에 대한 이의신청 중 ‘30일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제2항. 비용부담 및 지급절차 중 ‘60일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제9조. 보상금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조. 보상금 지급 신청의 기간 중 ‘5년 이내’. -/
abbrev bound10 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.SecondYeonpyeong
