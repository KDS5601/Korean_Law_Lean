import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 효행 장려 및 지원에 관한 법률 -/

namespace KoreanLaw.FilialPiety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«효» : LegalTerm .filialPiety :=
  ⟨"효", "제2조제1호", "“효”란 자녀가 부모 등을 성실하게 부양하고 이에 수반되는 봉사를 하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«효행» : LegalTerm .filialPiety :=
  ⟨"효행", "제2조제2호", "“효행”이란 효를 실천하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부모 등» : LegalTerm .filialPiety :=
  ⟨"부모 등", "제2조제3호", "“부모 등”이란 「민법」 제777조의 친족에 해당하는 존속을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«경로» : LegalTerm .filialPiety :=
  ⟨"경로", "제2조제4호", "“경로”란 노인을 공경하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«효문화» : LegalTerm .filialPiety :=
  ⟨"효문화", "제2조제5호", "“효문화”란 효 및 경로와 관련된 교육, 문학, 미술, 음악, 연극, 영화, 국악 등을 통하여 형성되는 효 및 경로에 대한 사회적 가치를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«효문화진흥원» : Institution .filialPiety :=
  ⟨"효문화진흥원", "제7조제1항", .optional, "효문화 진흥과 관련된 사업과 활동을 지원하고 장려하기 위하여 효문화진흥원을 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 부양 가정의 생활실태·수요 등 조사 주기와 결과 발표. -/
abbrev survey (years : Nat) (livingConditions needs published : Prop) : Prop :=
  years = 3 ∧ livingConditions ∧ needs ∧ published

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 효행장려기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제1항. 부모 등 부양가정 실태조사 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제15조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FilialPiety
