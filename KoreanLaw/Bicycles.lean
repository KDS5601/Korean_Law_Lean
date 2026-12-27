import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자전거 이용 활성화에 관한 법률 -/

namespace KoreanLaw.Bicycles

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자전거» : LegalTerm .bicycles :=
  ⟨"자전거", "제2조제1호", "“자전거”란 사람의 힘으로 페달이나 손페달을 사용하여 움직이는 구동장치(驅動裝置)와 조향장치(操向裝置) 및 제동장치(制動裝置)가 있는 바퀴가 둘 이상인 차로서 행정안전부령으로 정하는 크기와 구조를 갖춘 것을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«전기자전거» : LegalTerm .bicycles :=
  ⟨"전기자전거", "제2조제1호의2", "“전기자전거”란 자전거로서 사람의 힘을 보충하기 위하여 전동기를 장착하고 다음 각 목의 요건을 모두 충족하는 것을 말한다.\n가. 페달(손페달을 포함한다)과 전동기의 동시 동력으로 움직이며, 전동기만으로는 움직이지 아니할 것\n나. 시속 25킬로미터 이상으로 움직일 경우 전동기가 작동하지 아니할 것\n다. 부착된 장치의 무게를 포함한 자전거의 전체 중량이 30킬로그램 미만일 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자전거이용시설» : LegalTerm .bicycles :=
  ⟨"자전거이용시설", "제2조제2호", "“자전거이용시설”이란 자전거도로, 자전거 주차장, 전기자전거 충전소와 그 밖에 자전거의 이용과 관련되는 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자전거이용시설의 정비» : LegalTerm .bicycles :=
  ⟨"자전거이용시설의 정비", "제2조제3호", "“자전거이용시설의 정비”란 자전거이용시설의 개설ㆍ확장 및 포장(鋪裝)과 유지ㆍ관리를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도로관리청» : LegalTerm .bicycles :=
  ⟨"도로관리청", "제2조제4호", "“도로관리청”이란 「도로법」에 따른 도로 관리청과 「농어촌도로 정비법」에 따라 농어촌도로의 정비를 담당하는 지방자치단체의 장, 제7조에 따른 자전거도로의 노선을 지정ㆍ고시한 지방자치단체의 장 및 중앙행정기관의 장을 말한다."⟩

/-- 제13조의2제1항. 설치 선언. -/
def «설치».«자전거 수리센터» : Institution .bicycles :=
  ⟨"자전거 수리센터", "제13조의2제1항", .optional, "특별자치시장ㆍ특별자치도지사 및 시장ㆍ군수ㆍ구청장은 주민자치센터 또는 종합사회복지관 등에 자전거 수리센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제2항. 주차장법상 해당 노외주차장의 자전거 주차장 설치 의무와 대통령령상 예외. -/
abbrev cycleParking (offStreet prescribedException installed : Prop) : Prop :=
  offStreet ∧ ¬prescribedException → installed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 자전거 이용 활성화계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 자전거 이용 활성화계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제8조. 도시ㆍ군계획 등의 반영 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 다른 법률에 따른 인허가 등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조의3제2항. 자전거 관련 통계의 작성ㆍ공표 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제3항. 자전거 타기 교육 등 중 각 호의 결합(모두). -/
abbrev allItems21p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제22조의2. 전기자전거 운행 제한 중 ‘13세 미만’. -/
abbrev bound22s2 (age : Nat) : Prop :=
  age < 13

/-- 제24조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound24 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제25조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.Bicycles
