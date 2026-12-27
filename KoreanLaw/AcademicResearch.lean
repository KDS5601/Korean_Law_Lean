import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학술진흥법 -/

namespace KoreanLaw.AcademicResearch

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학술» : LegalTerm .academicResearch :=
  ⟨"학술", "제2조제1호", "\"학술\"이란 학문의 이론과 방법을 탐구하여 지식을 생산ㆍ발전시키고, 그 생산ㆍ발전된 지식을 발표하며 전달하는 학문의 모든 분야 및 과정을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대학» : LegalTerm .academicResearch :=
  ⟨"대학", "제2조제2호", "\"대학\"이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 「고등교육법」 제2조 각 호에 따른 학교, 이와 같은 수준 이상의 학교로서 다른 법령에 따라 설치된 학교 및 그 부설연구소\n나. 「평생교육법」 제31조제4항에 따라 전문대학 졸업자와 같은 수준의 학력ㆍ학위가 인정되는 평생교육시설\n다. 그 밖에 다른 법률에 따라 법인으로 설치된 대학병원 또는 대학치과병원 및 그 부설연구소"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연구기관» : LegalTerm .academicResearch :=
  ⟨"연구기관", "제2조제3호", "\"연구기관\"이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 국공립 연구기관\n나. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 또는 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 연구기관\n다. 「특정연구기관 육성법」 제2조에 따른 연구기관 또는 그 밖의 특별법에 따라 설립된 연구기관\n라. 그 밖에 연구 인력ㆍ시설 등이 대통령령으로 정하는 기준에 해당하는 연구기관"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«학술단체» : LegalTerm .academicResearch :=
  ⟨"학술단체", "제2조제4호", "\"학술단체\"란 다음 각 목의 어느 하나에 해당하는 법인 또는 단체를 말한다.\n가. 「공익법인의 설립ㆍ운영에 관한 법률」 또는 「민법」에 따라 설립된 법인 중 학술활동을 목적으로 하는 법인\n나. 「비영리민간단체 지원법」에 따라 등록된 단체 중 학술활동을 목적으로 하는 단체\n다. 그 밖에 학술활동을 목적으로 하는 비영리단체 중 교육부장관이 이 법에 따라 추진하는 사업의 지원 대상으로 인정한 단체"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«연구자» : LegalTerm .academicResearch :=
  ⟨"연구자", "제2조제5호", "\"연구자\"란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「고등교육법」 제14조제2항에 따른 교원 및 같은 법 제17조에 따른 겸임교원\n나. 「평생교육법」 제31조에 따른 학교형태의 평생교육시설 교원, 같은 법 제32조에 따른 사내대학(社內大學)형태의 평생교육시설 교원 및 같은 법 제33조에 따른 원격대학형태의 평생교육시설 교원\n다. 제2호가목 및 다목의 부설연구소 및 제3호의 연구기관에 소속된 연구원\n라. 「대한민국학술원법」 제13조 및 「대한민국예술원법」 제12조에 따라 학술활동 또는 예술창작활동의 지원을 받는 과학자 및 예술가\n마. 국내외의 대학ㆍ연구기관에 소속되어 연수 중인 박사학위를 소지한 사람\n바. 대학ㆍ연구기관에 상응하는 외국의 대학ㆍ연구기관에 소속된 교원 및 연구원\n사. 그 밖에 교육부장관이 이 법에 따라 추진하는 사업의 지원 대상으로 특별히 인정한 사람"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제1항. 학술실태조사 중 ‘5년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조제2항. 학술실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제2항. 연구윤리 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의2제3항. 학술지원사업 성과의 소유ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 사업비의 지급 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항. 사업비의 지급 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 학술지원 대상자 선정 제외 중 ‘1년 이상 10년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제20조제2항. 학술지원 대상자 선정 제외 중 ‘15일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제20조의2제1항. 제재부가금의 부과ㆍ징수 중 ‘5배 이내’. -/
abbrev bound20s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제20조의2제2항. 제재부가금의 부과ㆍ징수 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.AcademicResearch
