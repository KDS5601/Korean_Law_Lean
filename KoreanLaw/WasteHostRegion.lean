import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중ㆍ저준위 방사성폐기물 처분시설의 유치지역지원에 관한 특별법 -/

namespace KoreanLaw.WasteHostRegion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중ㆍ저준위 방사성폐기물» : LegalTerm .wasteHostRegion :=
  ⟨"중ㆍ저준위 방사성폐기물", "제2조제1호", "“중ㆍ저준위 방사성폐기물”이란 「원자력안전법」 제2조제18호에 따른 방사성폐기물 중 방사능 농도 및 열 발생률을 고려하여 대통령령으로 정하는 방사성폐기물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중ㆍ저준위 방사성폐기물 처분시설» : LegalTerm .wasteHostRegion :=
  ⟨"중ㆍ저준위 방사성폐기물 처분시설", "제2조제2호", "“중ㆍ저준위 방사성폐기물 처분시설”이란 중ㆍ저준위 방사성폐기물(이하 “방사성폐기물”이라 한다)을 영구적으로 처분하기 위한 시설 및 관련 부대시설(이하 “처분시설”이라 한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«설치지역» : LegalTerm .wasteHostRegion :=
  ⟨"설치지역", "제2조제3호", "“설치지역”이란 처분시설이 설치될 지역으로서 「전원개발촉진법」 제11조에 따라 기후에너지환경부장관이 전원개발사업 예정구역으로 지정ㆍ고시한 지역이나 처분시설이 설치되어 있는 지역을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«유치지역지원위원회» : Institution .wasteHostRegion :=
  ⟨"유치지역지원위원회", "제3조제1항", .required, "설치지역을 관할하는 특별자치도ㆍ시ㆍ군 또는 자치구(이하 “관할지방자치단체”라 한다)의 지역(이하 “유치지역”이라 한다)에 대한 지원에 관한 중요 사항을 심의하기 위하여 국무총리 소속으로 유치지역지원위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제3조제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .wasteHostRegion :=
  ⟨"실무위원회", "제3조제6항", .required, "위원회를 효율적으로 운영하기 위하여 위원회에 실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 위원장 포함 인원 및 위원 유형. -/
abbrev membership (exOfficioAndAppointed : Prop) (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 20 ∧ exOfficioAndAppointed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 유치지역지원위원회의 설치 중 ‘20명 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조. 계약방법의 특례 중 ‘50억원 미만’(원 단위). -/
abbrev amount13 (won : Nat) : Prop :=
  won < 5000000000

/-- 제17조제1항. 원자력발전사업자의 본사 이전 중 ‘1년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항. 원자력발전사업자의 본사 이전 중 ‘3년 이내’. -/
abbrev bound17p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.WasteHostRegion
