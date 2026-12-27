import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전통무예진흥법 -/

namespace KoreanLaw.MartialArts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전통무예» : LegalTerm .martialArts :=
  ⟨"전통무예", "제2조제1호", "\"전통무예\"란 국내에서 자생되어 체계화되었거나 외부에서 유입되어 국내에서 독창적으로 정형화되고 체계화된 무(武)적 공법ㆍ기법ㆍ격투체계로서 여러 세대에 걸쳐 전승되어 우리 문화의 고유성을 나타내는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전통무예지도자» : LegalTerm .martialArts :=
  ⟨"전통무예지도자", "제2조제2호", "\"전통무예지도자\"란 학교, 직장, 지역사회 등에서 전통무예를 가르치는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전통무예육성종목» : LegalTerm .martialArts :=
  ⟨"전통무예육성종목", "제2조제3호", "\"전통무예육성종목\"이란 제1호에 해당하는 무예 종목으로서 국가적 차원에서 진흥할 전통적ㆍ문화적ㆍ스포츠적 가치가 있다고 인정되는 것(「무형유산의 보전 및 진흥에 관한 법률」에 따라 국가무형유산으로 지정된 무예종목을 포함한다)으로, 제6조에 따라 문화체육관광부장관이 지정한 것을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«유네스코 국제무예센터» : Institution .martialArts :=
  ⟨"유네스코 국제무예센터", "제9조제1항", .required, "「국제연합교육과학문화기구(유네스코) 후원 청소년 발달과 참여를 위한 국제무예센터(카테고리 2)에 관한 대한민국 정부와 유네스코 간의 협정」의 이행을 장려하고, 세계 전통무예의 보존 및 진흥을 위하여 유네스코 국제무예센터(이하 \"국제무예센터\"라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 전통무예진흥의 기본계획 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 전통무예진흥의 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 전통무예진흥의 기본계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제2항. 전통무예 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 지정의 취소 또는 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.MartialArts
