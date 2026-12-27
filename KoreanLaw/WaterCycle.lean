import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 물순환 촉진 및 지원에 관한 법률 -/

namespace KoreanLaw.WaterCycle

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«물순환» : LegalTerm .waterCycle :=
  ⟨"물순환", "제2조제1호", "“물순환”이란 「물관리기본법」 제3조제1호에 따른 물순환을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물순환 촉진» : LegalTerm .waterCycle :=
  ⟨"물순환 촉진", "제2조제2호", "“물순환 촉진”이란 물순환 과정에서 다음 각 목의 사항이 건전하게 이루어지도록 유도하는 것을 말한다.\n가. 깨끗하고 안전한 먹는 물 공급\n나. 수생태계의 보전ㆍ관리와 수질개선\n다. 가뭄ㆍ홍수 등으로 인한 재해의 예방\n라. 강수의 침투ㆍ저류 등 물순환 체계 정비\n마. 하수 재이용, 중수도 설치 등 물의 순환이용"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«물순환 시설» : LegalTerm .waterCycle :=
  ⟨"물순환 시설", "제2조제3호", "“물순환 시설”이란 물순환을 촉진하기 위하여 설치하는 다음 각 목의 시설을 말한다.\n가. 「물의 재이용 촉진 및 지원에 관한 법률」 제2조제2호에 따른 물 재이용시설\n나. 「물환경보전법」 제2조제12호에 따른 수질오염방지시설\n다. 「수도법」 제3조제5호에 따른 수도\n라. 「수자원의 조사ㆍ계획 및 관리에 관한 법률」 제2조제4호에 따른 수자원시설\n마. 「지하수법」제2조제4호에서 정하는 지하수개발ㆍ이용시설 및 같은 조 제4호의2에 따른 유출지하수 이용시설\n바. 「하수도법」 제2조제3호에 따른 하수도\n사. 「하천법」 제2조제3호에 따른 하천시설\n아. 그 밖에 물순환 촉진을 위하여 필요한 시설로서 대통령령으로 정하는 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«물순환 촉진구역» : LegalTerm .waterCycle :=
  ⟨"물순환 촉진구역", "제2조제4호", "“물순환 촉진구역”이란 물순환 촉진이 시급하거나 물순환 촉진에 따른 파급효과가 큰 지역으로 물순환 촉진 시책ㆍ사업 등을 중점적으로 시행하기 위하여 제6조에 따라 지정ㆍ고시되는 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«물순환 촉진사업» : LegalTerm .waterCycle :=
  ⟨"물순환 촉진사업", "제2조제5호", "“물순환 촉진사업”이란 물순환 촉진구역에서 물순환 시설을 설치하거나 정비하는 등 이 법에서 정한 물순환 촉진 관련 시책ㆍ계획에 따라 시행되는 사업을 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«물순환협회» : Institution .waterCycle :=
  ⟨"물순환협회", "제24조제1항", .optional, "물순환 촉진과 관련된 학계, 기업, 기관 및 단체와 이에 관한 업무에 종사하는 자는 기후에너지환경부장관의 허가를 받아 물순환협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가물순환촉진기본방침의 수립. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

/-- 제18조제3항. 물순환 촉진사업 총괄관리자. 해당 협조요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제24조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 국가물순환촉진기본방침의 수립 중 ‘10년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 10

/-- 제4조제3항. 국가물순환촉진기본방침의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조제1항. 물순환 촉진구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제6항. 물순환 촉진구역의 지정 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 물순환촉진 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제12조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 물순환 촉진사업 총괄관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제3항. 물순환 촉진사업 총괄관리자 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제2항. 국유재산ㆍ공유재산 등의 처분 등 중 ‘20일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.WaterCycle
