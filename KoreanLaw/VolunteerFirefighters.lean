import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 의용소방대 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.VolunteerFirefighters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제18조제1항. 설치 선언. -/
def «설치».«전국의용소방대연합회» : Institution .volunteerFirefighters :=
  ⟨"전국의용소방대연합회", "제18조제1항", .optional, "재난관리를 위한 자율적 봉사활동의 효율적 운영 및 상호협조 증진을 위하여 전국의용소방대연합회(이하 “전국연합회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제3항. 전국연합회 임시총회 소집 요구. -/
abbrev convene (chairRequested convened : Prop) (total requesting : Nat) : Prop :=
  0 < total ∧ requesting ≤ total ∧ (chairRequested ∨ total ≤ 3 * requesting) → convened

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제1항. 의용소방대의 날 제정과 운영 중 ‘매년’의 주기. -/
abbrev annual2s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제3조. 의용소방대원의 임명 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제1항. 의용소방대원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조. 정년 중 ‘5년 이내’. -/
abbrev bound5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제11조. 행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제3항. 회의 중 ‘3분의 1 이상’. -/
abbrev ratio20p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

end KoreanLaw.VolunteerFirefighters
