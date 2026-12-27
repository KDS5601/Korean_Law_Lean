import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고등ㆍ평생교육지원특별회계법 -/

namespace KoreanLaw.HigherEducationAccount

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«대학» : LegalTerm .higherEducationAccount :=
  ⟨"대학", "제2조", "이 법에서 “대학”이란 다음 각 호의 어느 하나에 해당하는 기관을 말한다.\n1. 「고등교육법」 제2조 각 호에 따른 학교, 이와 같은 수준 이상의 학교로서 다른 법령에 따라 설치된 학교 및 그 부설연구소\n2. 「평생교육법」 제31조제4항에 따라 전문대학졸업자와 같은 수준의 학력ㆍ학위가 인정되는 평생교육시설\n3. 그 밖에 다른 법률에 따라 법인으로 설치된 대학병원 또는 대학치과병원 및 그 부설연구소"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 전년도 성과에 대한 연례 보고. 해당 연도의 유효한 월일을 입력한다. -/
abbrev assessment (reviewed evaluated sentToStandingCommittee : Prop) (month day : Nat) : Prop :=
  reviewed ∧ evaluated ∧ sentToStandingCommittee ∧ (month < 5 ∨ (month = 5 ∧ day ≤ 31))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 국회에 대한 보고 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

end KoreanLaw.HigherEducationAccount
