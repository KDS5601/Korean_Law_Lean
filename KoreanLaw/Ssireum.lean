import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 씨름 진흥법 -/

namespace KoreanLaw.Ssireum

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«씨름지도자» : LegalTerm .ssireum :=
  ⟨"씨름지도자", "제2조제1호", "“씨름지도자”란 씨름의 교육 및 경기를 위하여 「국민체육진흥법」 제11조제2항에 따라 일정한 자격이 부여된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«씨름시설» : LegalTerm .ssireum :=
  ⟨"씨름시설", "제2조제2호", "“씨름시설”이란 씨름의 경기ㆍ연습 등 씨름 활동에 이용되는 시설과 그 부대시설물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«씨름단체» : LegalTerm .ssireum :=
  ⟨"씨름단체", "제2조제3호", "“씨름단체”란 씨름의 발전ㆍ교육ㆍ국제교류 등을 주된 목적으로 설립된 국제기구ㆍ법인 또는 단체를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 진흥기본계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 진흥기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 진흥기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 씨름의 날 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Ssireum
