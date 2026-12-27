import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 청년고용촉진 특별법 -/

namespace KoreanLaw.YouthEmployment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«청년» : LegalTerm .youthEmployment :=
  ⟨"청년", "제2조제1호", "\"청년\"이란 취업을 원하는 사람으로서 15세 이상 34세 이하인 사람을 말한다. 다만, 다른 법령과 조례에서 청년에 대한 연령을 다르게 적용하는 경우에는 그에 따를 수 있다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중소기업체» : LegalTerm .youthEmployment :=
  ⟨"중소기업체", "제2조제2호", "\"중소기업체\"란 「중소기업기본법」 제2조에 따른 중소기업을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«청년고용촉진특별위원회» : Institution .youthEmployment :=
  ⟨"청년고용촉진특별위원회", "제4조제1항", .required, "청년고용촉진에 관한 주요 사항을 심의ㆍ평가하기 위하여 고용노동부에 청년고용촉진특별위원회(이하 \"특별위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘청년’의 정의 중 ‘15세 이상 34세 이하’. -/
abbrev bound2i1 (age : Nat) : Prop :=
  age ≥ 15 ∧ age ≤ 34

/-- 제5조제1항. 공공기관의 청년 미취업자 고용 의무 중 ‘100분의 3 이상’. -/
abbrev ratio5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제5조제1항. 공공기관의 청년 미취업자 고용 의무 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제1항. 청년 미취업자의 취업실태 및 지원계획 공표 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.YouthEmployment
