import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노사관계 발전 지원에 관한 법률 -/

namespace KoreanLaw.LaborRelationsSupport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조제1항. 설치 선언. -/
def «설치».«노사관계발전위원회» : Institution .laborRelationsSupport :=
  ⟨"노사관계발전위원회", "제5조제1항", .required, "제2조 각 호에 따른 노사관계 발전을 위한 시책을 심의하기 위하여 노동부장관 소속으로 노사관계발전위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 재단 명칭 및 유사 명칭의 사용 제한. -/
abbrev reservedName (statutoryFoundation exactName similarName : Prop) : Prop :=
  (exactName ∨ similarName) → statutoryFoundation

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제3항. 재단 이사회 등 중 ‘4명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 4

end KoreanLaw.LaborRelationsSupport
