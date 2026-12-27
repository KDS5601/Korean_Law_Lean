import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 등대유산 보존 및 활용에 관한 법률 -/

namespace KoreanLaw.Lighthouses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«등대유산» : LegalTerm .lighthouses :=
  ⟨"등대유산", "제2조제1호", "“등대유산”이란 역사적ㆍ예술적 또는 학문적 가치가 있거나 주변경관이 수려하여 보존ㆍ활용을 위한 조치가 특별히 필요하여 제6조에 따라 지정한 등대, 등대 부속시설, 등대 장비ㆍ물품 및 등대 관련 기록물 등[「항로표지법」 제9조제6항에 따라 설치한 사설항로표지를 포함하고, 「문화유산의 보존 및 활용에 관한 법률」 제2조제3항에 따른 등대 관련 지정문화유산, 「자연유산의 보존 및 활용에 관한 법률」 제2조제5호에 따른 등대 관련 천연기념물등, 「근현대문화유산의 보존 및 활용에 관한 법률」 제2조제2호에 따른 등대 관련 등록문화유산(이하 “지정문화유산등”이라 한다)은 제외한다]을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등대해양문화공간» : LegalTerm .lighthouses :=
  ⟨"등대해양문화공간", "제2조제2호", "“등대해양문화공간”이란 국민의 해양사상을 고취하고 해양 문화ㆍ예술 발전 및 해양 체험ㆍ교육 진흥을 위하여 제8조제1항에 따라 해양수산부장관이 지정한 등대해양문화공간 조성구역에 등대 및 등대 부속시설을 활용하여 다음 각 목의 시설물(이하 “해양문화시설”이라 한다)을 조성한 공간을 말한다.\n가. 문화시설: 야외공연장, 역사관, 전시실, 예술작업실, 전시물, 조형물\n나. 교육시설: 도서실, 영상관, 세미나실, 홍보관, 교육실\n다. 체험ㆍ편의시설: 전망대, 체험숙소, 정자(亭子), 쉼터, 기념품ㆍ지역특산물 판매시설, 간이음식 판매시설, 공원\n라. 그 밖에 등대 및 등대 부속시설 활용에 필요하다고 해양수산부장관이 정하는 시설"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 등대유산 보존ㆍ활용기본계획 수립 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제21조. 국립등대박물관 이외의 자가 국립등대박물관 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 등대유산 보존ㆍ활용기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 등대유산 보존ㆍ활용기본계획 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 등대유산 보존ㆍ활용기본계획 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 등대유산의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제3항. 등대해양문화공간 조성구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제3항제1호. 등대해양문화공간 조성구역의 지정 등 중 ‘3년 이내’. -/
abbrev bound8p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조제5항. 등대해양문화공간 조성구역의 지정 등 중 ‘14일 이상’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제9조제4항. 조성계획의 수립 및 변경 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 사업계획의 수립ㆍ승인 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제11조제6항. 사업계획의 수립ㆍ승인 중 ‘2년 이내’. -/
abbrev bound11p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Lighthouses
