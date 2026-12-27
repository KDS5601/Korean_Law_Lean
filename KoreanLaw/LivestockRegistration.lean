import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 축사의 부동산등기에 관한 특례법 -/

namespace KoreanLaw.LivestockRegistration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«개방형 축사» : LegalTerm .livestockRegistration :=
  ⟨"개방형 축사", "제2조", "이 법에서 “개방형 축사”란 소(牛)의 질병을 예방하고 통기성(通氣性)을 확보할 수 있도록 둘레에 벽을 갖추지 아니하고 소를 사육하는 용도로 사용할 수 있는 건축물을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조. 시행에 필요한 사항의 대법원규칙 위임. -/
abbrev implementation (necessaryForImplementation prescribedBySupremeCourtRule : Prop) : Prop :=
  necessaryForImplementation → prescribedBySupremeCourtRule

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 등기 요건 중 각 호의 결합(모두). -/
abbrev allItems3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

end KoreanLaw.LivestockRegistration
