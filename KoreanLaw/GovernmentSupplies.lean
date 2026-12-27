import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 물품관리법 -/

namespace KoreanLaw.GovernmentSupplies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«물품» : LegalTerm .governmentSupplies :=
  ⟨"물품", "제2조제1항", "이 법에서 \"물품\"이란 국가가 소유하는 동산(動産)과 국가가 사용하기 위하여 보관하는 동산(「국유재산법」에 따라 관리하고 있는 국유재산에서 개별적으로 분리된 동산을 포함한다)을 말한다. 다만, 다음 각 호의 동산은 제외한다.\n1. 현금\n2. 법령에 따라 한국은행에 기탁(寄託)하여야 할 유가증권\n3. 「국유재산법」 제5조제1항제1호부터 제3호까지와 같은 조 제2항에 따른 국유재산"⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«중앙관서의 장» : LegalTerm .governmentSupplies :=
  ⟨"중앙관서의 장", "제2조제2항", "이 법에서 \"중앙관서의 장\"이란 「국가재정법」 제6조에 따른 중앙관서의 장을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제1항. 물품관리 공무원이 취급하는 물품의 국가로부터의 양수 금지와 지정 물품 예외. -/
abbrev acquisition (handlesItem designatedByDecree acquiredFromState : Prop) : Prop :=
  handlesItem ∧ ¬designatedByDecree → ¬acquiredFromState

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제15조제1항. 물품수급관리계획 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조제2항. 물품수급관리계획 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.GovernmentSupplies
