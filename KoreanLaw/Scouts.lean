import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 스카우트활동 육성에 관한 법률 -/

namespace KoreanLaw.Scouts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«스카우트활동» : LegalTerm .scouts :=
  ⟨"스카우트활동", "제2조", "이 법에서 “스카우트활동”이란 스카우트교육방법에 따라 청소년의 품성을 닦아 기르고 체력을 증진시키며 유용한 기능을 익혀 사회에 헌신하는 봉사정신을 기름으로써 국가 발전에 공헌하고 나아가서는 세계 인류의 친선을 증진하는 데 이바지하게 하는 활동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 각 기구에 대한민국 스카우트활동을 대표하는 주관단체 수. -/
abbrev representation (eligibleScoutBodies : Prop) (first second : Nat) : Prop :=
  first = 1 ∧ second = 1 ∧ eligibleScoutBodies

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Scouts
