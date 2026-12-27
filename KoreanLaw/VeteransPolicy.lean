import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가보훈 기본법 -/

namespace KoreanLaw.VeteransPolicy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«희생ㆍ공헌자» : LegalTerm .veteransPolicy :=
  ⟨"희생ㆍ공헌자", "제3조제1호", "\"희생ㆍ공헌자\"란 다음 각 목의 어느 하나에 해당하는 목적을 위하여 특별히 희생하거나 공헌한 사람으로서 국가보훈관계 법령에서 정하는 적용대상 요건에 해당하는 사람을 말한다.\n가. 일제로부터의 조국의 자주독립\n나. 국가의 수호 또는 안전보장\n다. 대한민국 자유민주주의의 발전\n라. 국민의 생명 또는 재산의 보호 등 공무수행"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«국가보훈대상자» : LegalTerm .veteransPolicy :=
  ⟨"국가보훈대상자", "제3조제2호", "\"국가보훈대상자\"란 희생ㆍ공헌자와 그 유족 또는 가족으로서 국가보훈관계 법령의 적용대상자가 되어 예우 및 지원을 받는 사람을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«국가보훈관계 법령» : LegalTerm .veteransPolicy :=
  ⟨"국가보훈관계 법령", "제3조제3호", "\"국가보훈관계 법령\"이란 국가보훈대상자에 대한 예우 및 지원과 관련된 법령을 말한다."⟩

/-- 제11조. 설치 선언. -/
def «설치».«국가보훈위원회» : Institution .veteransPolicy :=
  ⟨"국가보훈위원회", "제11조", .optional, "국가보훈부장관은 국가보훈에 관한 주요 시책을 심의하기 위하여 필요한 경우 국가보훈위원회(이하 \"위원회\"라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제13조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .veteransPolicy :=
  ⟨"분과위원회", "제13조제5항", .optional, "위원회를 효율적으로 지원하기 위하여 위원회에 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 다른 법률과의 관계. -/
abbrev legislation (enactVeteransLaw amendVeteransLaw fitsPurpose fitsPrinciples : Prop) : Prop :=
  (enactVeteransLaw ∨ amendVeteransLaw) → fitsPurpose ∧ fitsPrinciples

/-- 제5조제1항. 국가와 지방자치단체의 책무. -/
abbrev recognition (state localGov promotionEffort recognitionEffort : Prop) : Prop :=
  (state ∨ localGov) → promotionEffort ∧ recognitionEffort

/-- 제8조제1항. 국가보훈발전 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 국가보훈발전 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제1항. 위원회의 구성 중 수치 기준 ‘35명 이내’. -/
abbrev bound13p1 (people : Nat) : Prop := people ≤ 35

/-- 제16조. 국가보훈정책 수립을 위한 조사 중 수치 기준 ‘3년마다’. -/
abbrev bound16 (years : Nat) : Prop := years = 3

/-- 제20조제3항. 예우 및 지원을 받을 권리 중 각 호의 결합(어느 하나). -/
abbrev items20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.VeteransPolicy
