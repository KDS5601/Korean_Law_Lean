import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유엔참전용사의 명예선양 등에 관한 법률 -/

namespace KoreanLaw.UnVeterans

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«6ㆍ25전쟁» : LegalTerm .unVeterans :=
  ⟨"6ㆍ25전쟁", "제2조제1호", "“6ㆍ25전쟁”이란 「참전유공자 예우 및 단체설립에 관한 법률」 제2조제1호에 따른 전쟁을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유엔참전용사» : LegalTerm .unVeterans :=
  ⟨"유엔참전용사", "제2조제2호", "“유엔참전용사”란 6ㆍ25전쟁에 참전한 국제연합(UN: United Nations)군 소속의 군인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유엔참전국» : LegalTerm .unVeterans :=
  ⟨"유엔참전국", "제2조제3호", "“유엔참전국”이란 6ㆍ25전쟁에 참전한 국제연합 회원국으로서 별표의 국가를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 매년 유엔군 참전의 날. -/
abbrev veteransDay (month day : Nat) : Prop :=
  month = 7 ∧ day = 27

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 유엔군 참전의 날 및 유엔참전용사 국제추모의 날 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 유엔군 참전의 날 및 유엔참전용사 국제추모의 날 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제7조제1항. 시행계획 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 관계 기관 등의 협조 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation14p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.UnVeterans
