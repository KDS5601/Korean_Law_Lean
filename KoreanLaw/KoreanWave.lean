import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한류산업진흥 기본법 -/

namespace KoreanLaw.KoreanWave

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«한류» : LegalTerm .koreanWave :=
  ⟨"한류", "제3조제1호", "\"한류\"란 우리나라의 문화가 해외에서 널리 퍼지거나 이로 인하여 문화상품 또는 이와 연관된 상품이 소비되는 현상을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«한류산업» : LegalTerm .koreanWave :=
  ⟨"한류산업", "제3조제2호", "\"한류산업\"이란 「문화산업진흥 기본법」 제2조제2호에 따른 문화상품이 해외에서 널리 퍼지거나 소비되도록 이를 제작ㆍ유통하거나 관련 서비스를 제공하는 등의 산업을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«한류연관산업» : LegalTerm .koreanWave :=
  ⟨"한류연관산업", "제3조제3호", "\"한류연관산업\"이란 한류와 연관된 상품으로서 대통령령으로 정하는 상품이 해외에서 널리 퍼지거나 소비되도록 이를 제작ㆍ유통하거나 관련 서비스를 제공하는 등의 산업을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«한류사업자» : LegalTerm .koreanWave :=
  ⟨"한류사업자", "제3조제4호", "\"한류사업자\"란 한류산업 또는 한류연관산업과 관련된 경제활동을 영위하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가 등의 책무. -/
abbrev promotion (state policyAdopted implemented : Prop) : Prop :=
  state → policyAdopted ∧ implemented

/-- 제5조. 다른 법률과의 관계. -/
abbrev applicability (promotionMatter specialRule thisActApplies : Prop) : Prop :=
  promotionMatter ∧ ¬ specialRule → thisActApplies

/-- 제6조제1항. 한류산업등의 진흥에 관한 중ㆍ장기 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound6p1 (years : Nat) : Prop := years = 5

/-- 제7조제1항. 한류산업등의 진흥에 관한 시행계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears7p1 : Nat := 1

/-- 제8조제1항. 실태조사 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제9조제1항. 연차보고서 중 주기 ‘매년’. -/
def intervalYears9p1 : Nat := 1

/-- 제19조제1항. 전담기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev items19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound25p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

end KoreanLaw.KoreanWave
