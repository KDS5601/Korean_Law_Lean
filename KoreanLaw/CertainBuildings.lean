import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특정건축물 정리에 관한 특별조치법 -/

namespace KoreanLaw.CertainBuildings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«특정건축물» : LegalTerm .certainBuildings :=
  ⟨"특정건축물", "제2조제1항제1호", "“특정건축물”이란 다음 각 목의 어느 하나에 해당하는 건축물을 말한다.\n가. 「건축법」 제11조 또는 제14조에 따라 건축허가를 받거나 건축신고를 하여야 하는 건축물을 건축허가를 받지 아니하거나 건축신고를 하지 아니하고 건축하거나 대수선한 건축물\n나. 「건축법」 제11조 또는 제14조에 따라 건축허가를 받거나 건축신고를 하고 건축하거나 대수선한 건축물로서 같은 법 제22조에 따른 사용승인을 받지 못한 건축물\n다. 「건축법」 제19조에 따른 용도변경 허가를 받지 아니하거나 신고를 하지 아니하고 용도를 변경한 건축물"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«주거용 특정건축물» : LegalTerm .certainBuildings :=
  ⟨"주거용 특정건축물", "제2조제1항제2호", "“주거용 특정건축물”이란 특정건축물 중 해당 건축물의 연면적의 100분의 50 이상이 주거용인 건축물을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«특정건축물 지원센터» : Institution .certainBuildings :=
  ⟨"특정건축물 지원센터", "제5조제1항", .optional, "특별자치시장ㆍ특별자치도지사 또는 시장ㆍ군수ㆍ구청장은 이 법에 따른 업무의 효율적인 추진을 위하여 특정건축물 지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 2023년 말 사실상 완공된 주거용 특정건축물 적용 요건. -/
abbrev scope (residentialSpecificBuilding substantiallyCompleteAtEndOfTwentyTwentyThree
    listedCategory covered : Prop) : Prop :=
  residentialSpecificBuilding ∧ substantiallyCompleteAtEndOfTwentyTwentyThree ∧ listedCategory → covered

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제2호. ‘주거용 특정건축물’의 정의 중 ‘100분의 50 이상’. -/
abbrev ratio2p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제3조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제2항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제1항제4호. 사용승인 등 중 ‘1년 이내’. -/
abbrev bound6p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제2항. 과태료 중 ‘5회 미만’. -/
abbrev bound9p2 (times : Nat) : Prop :=
  times < 5

end KoreanLaw.CertainBuildings
