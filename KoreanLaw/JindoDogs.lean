import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국진도개 보호ㆍ육성법 -/

namespace KoreanLaw.JindoDogs

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«진도개» : LegalTerm .jindoDogs :=
  ⟨"진도개", "제2조", "이 법에서 “진도개”란 진도군이 원산지인 개로서 진도군수(이하 “군수”라 한다)가 제5조제1항에 따른 진도개심의위원회의 심의를 거쳐 정하여 고시하는 혈통 및 표준체형을 갖춘 개를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«진도개심의위원회» : Institution .jindoDogs :=
  ⟨"진도개심의위원회", "제5조제1항", .required, "제3조제1항에 따른 계획의 수립, 진도개의 혈통 및 표준체형의 설정 등 진도개의 혈통을 보존하기 위한 주요 사항을 심의하기 위하여 군수 소속으로 진도개심의위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 군수의 진도개 보존ㆍ육성 계획. -/
abbrev plan (comprehensivePlan preservesLineage protectsAndPromotes increasesUse implemented : Prop)
    : Prop :=
  comprehensivePlan ∧ preservesLineage ∧ protectsAndPromotes ∧ increasesUse ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조. 증표의 제시 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제15조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.JindoDogs
