import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 6ㆍ25전쟁 무공훈장 수여 등에 관한 법률 -/

namespace KoreanLaw.WarDecorations

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«6ㆍ25전쟁» : LegalTerm .warDecorations :=
  ⟨"6ㆍ25전쟁", "제2조제1호", "“6ㆍ25전쟁”이란 「참전유공자 예우 및 단체설립에 관한 법률」 제2조제1호의 6ㆍ25전쟁을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공로자» : LegalTerm .warDecorations :=
  ⟨"공로자", "제2조제2호", "“공로자”란 6ㆍ25전쟁 중 세운 공로로 인하여 「상훈법」에 따른 무공훈장(이하 “무공훈장”이라 한다) 수여 대상자로 결정되었으나 훈장을 실제 전달받지 못한 사람으로서 제5조에 따라 국방부장관이 인정하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유가족» : LegalTerm .warDecorations :=
  ⟨"유가족", "제2조제3호", "“유가족”이란 다음 각 목의 어느 하나에 해당하는 공로자의 유족 또는 가족으로서 제5조에 따라 국방부장관이 인정하는 사람을 말한다.\n가. 배우자\n나. 자녀\n다. 부모\n라. 손자녀\n마. 증손자녀\n바. 형제자매\n사. 형제자매의 자녀"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 조사단장과 군인ㆍ군무원 단원 수. -/
abbrev investigationTeam (qualifiedMembers : Prop) (chiefs members : Nat) : Prop :=
  chiefs = 1 ∧ members ≤ 15 ∧ qualifiedMembers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 6ㆍ25무공훈장찾아주기조사단 중 ‘15명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 15

end KoreanLaw.WarDecorations
