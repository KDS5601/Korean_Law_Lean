import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국군조직법 -/

namespace KoreanLaw.ArmedForces

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 설치 선언. -/
def «설치».«해병대» : Institution .armedForces :=
  ⟨"해병대", "제2조제1항", .required, "국군은 육군, 해군 및 공군(이하 “각군”이라 한다)으로 조직하며, 해군에 해병대를 둔다."⟩

/-- 제2조제2항. 설치 선언. -/
def «설치».«합동참모본부» : Institution .armedForces :=
  ⟨"합동참모본부", "제2조제2항", .required, "각군의 전투를 주임무로 하는 작전부대에 대한 작전지휘·감독 및 합동작전·연합작전을 수행하기 위하여 국방부에 합동참모본부를 둔다."⟩

/-- 제4조제1항. 정의 선언. -/
def «정의».«군인» : LegalTerm .armedForces :=
  ⟨"군인", "제4조제1항", "“군인”이란 전시와 평시를 막론하고 군에 복무하는 사람을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«합동참모회의» : Institution .armedForces :=
  ⟨"합동참모회의", "제13조제1항", .required, "군령에 관하여 국방부장관을 보좌하며, 주요 군사사항과 그 밖에 법령에서 정하는 사항을 심의하기 위하여 합동참모본부에 합동참모회의를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«공군본부» : Institution .armedForces :=
  ⟨"공군본부", "제14조제1항", .required, "육군에 육군본부, 해군에 해군본부, 공군에 공군본부를 두고, 해병대에 해병대사령부를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«해병대사령부» : Institution .armedForces :=
  ⟨"해병대사령부", "제14조제1항", .required, "육군에 육군본부, 해군에 해군본부, 공군에 공군본부를 두고, 해병대에 해병대사령부를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«육군본부» : Institution .armedForces :=
  ⟨"육군본부", "제14조제1항", .required, "육군에 육군본부, 해군에 해군본부, 공군에 공군본부를 두고, 해병대에 해병대사령부를 둔다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«해군본부» : Institution .armedForces :=
  ⟨"해군본부", "제14조제1항", .required, "육군에 육군본부, 해군에 해군본부, 공군에 공군본부를 두고, 해병대에 해병대사령부를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제2항. 각군 참모총장이 장관의 명에 따라 지휘할 범위에서 작전부대 작전지휘를 제외한다. -/
abbrev commandScope (ownService combatUnit operational : Prop) : Prop :=
  ownService ∧ ¬(combatUnit ∧ operational)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항. 합동참모본부 중 ‘3명 이내’. -/
abbrev bound12p1 (people : Nat) : Prop :=
  people ≤ 3

/-- 제13조제4항. 합동참모회의 중 ‘1회 이상’. -/
abbrev bound13p4 (times : Nat) : Prop :=
  times ≥ 1

end KoreanLaw.ArmedForces
