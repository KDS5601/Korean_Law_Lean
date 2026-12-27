import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주한미군 공여구역주변지역 등 지원 특별법 -/

namespace KoreanLaw.UsFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공여구역» : LegalTerm .usFacilities :=
  ⟨"공여구역", "제2조제1호", "“공여구역”이라 함은 「대한민국과아메리카합중국간의상호방위조약제4조에의한시설과구역및대한민국에서의합중국군대의지위에관한협정」제2조의 규정에 의하여 대한민국이 미합중국에게 주한미군의 사용을 위하여 제공한 시설 및 구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공여구역주변지역» : LegalTerm .usFacilities :=
  ⟨"공여구역주변지역", "제2조제2호", "“공여구역주변지역”이라 함은 공여구역이 소재한 읍ㆍ면ㆍ동(행정동을 말한다. 이하 같다) 및 공여구역이 소재한 읍ㆍ면ㆍ동에 연접한 읍ㆍ면ㆍ동 지역으로서 대통령령이 정하는 지역을 말한다. 다만, 제1호의 “공여구역”은 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«반환공여구역» : LegalTerm .usFacilities :=
  ⟨"반환공여구역", "제2조제3호", "“반환공여구역”이라 함은 공여구역 중 미합중국이 대한민국에 반환한 공여구역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«반환공여구역주변지역» : LegalTerm .usFacilities :=
  ⟨"반환공여구역주변지역", "제2조제4호", "“반환공여구역주변지역”이라 함은 반환공여구역이 소재한 읍ㆍ면ㆍ동 및 반환공여구역이 소재한 읍ㆍ면ㆍ동에 연접한 읍ㆍ면ㆍ동 지역으로서 대통령령이 정하는 지역을 말한다. 다만, 제3호의 “반환공여구역”은 제외한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공여구역주변지역등발전종합계획» : LegalTerm .usFacilities :=
  ⟨"공여구역주변지역등발전종합계획", "제2조제5호", "“공여구역주변지역등발전종합계획”이라 함은 제2호부터 제4호까지에 해당하는 지역의 발전 및 주민복지 향상을 위한 사업과 각종 지원에 대한 종합적인 계획(이하 “종합계획”이라 한다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«지원도시사업구역» : LegalTerm .usFacilities :=
  ⟨"지원도시사업구역", "제2조제6호", "“지원도시사업구역”이라 함은 주한미군기지이전으로 공동화된 지역경제의 활성화와 낙후지역의 발전을 촉진하기 위하여 대통령이 정하는 바에 따라 지정ㆍ고시하는 구역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지방자치단체» : LegalTerm .usFacilities :=
  ⟨"지방자치단체", "제2조제7호", "“지방자치단체”란 제1호부터 제4호까지의 규정에 해당하는 지역을 관할하는 특별시ㆍ광역시ㆍ도ㆍ특별자치도 또는 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«시ㆍ도지사» : LegalTerm .usFacilities :=
  ⟨"시ㆍ도지사", "제2조제8호", "“시ㆍ도지사”란 제1호부터 제4호까지의 규정에 해당하는 지역을 관할하는 특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«시장ㆍ군수ㆍ구청장» : LegalTerm .usFacilities :=
  ⟨"시장ㆍ군수ㆍ구청장", "제2조제9호", "“시장ㆍ군수ㆍ구청장”이란 제1호부터 제4호까지의 규정에 해당하는 지역을 관할하는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)을 말한다."⟩

/-- 제29조제4항. 정의 선언. -/
def «정의».«사업시행을 위한 중요한 사항에 대한 협의» : LegalTerm .usFacilities :=
  ⟨"사업시행을 위한 중요한 사항에 대한 협의", "제29조제4항", "제3항에서 “사업시행을 위한 중요한 사항에 대한 협의”란 다음 각 호와 같다.\n1. 「국토의 계획 및 이용에 관한 법률」 제30조에 따른 도시ㆍ군관리계획의 결정\n2. 「도시개발법」 제4조에 따른 개발계획의 수립\n3. 「택지개발촉진법」 제3조에 따른 택지개발지구 지정\n4. 「산업입지 및 개발에 관한 법률」 제5조의2에 따른 산업입지공급계획의 수립\n5. 「물류시설의 개발 및 운영에 관한 법률」 제22조에 따른 물류단지의 지정\n6. 「관광진흥법」 제52조에 따른 관광지 및 관광단지의 지정\n7. 그 밖에 사업수행에 필요한 기본적인 요건이 협의되어 후속 행정절차를 이행하는 데 문제가 없다고 사업승인권자가 인정한 경우"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제3항. 반환공여구역 관리계획 수립과 국회 보고. -/
abbrev plan (areaReturned managementPlan reportedToAssembly withinOneYear : Prop) : Prop :=
  areaReturned → managementPlan ∧ reportedToAssembly ∧ withinOneYear

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제8조제3항. 종합계획의 확정 및 변경 중 ‘30일 이내’. -/
abbrev bound8p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 사업시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제6항. 사업의 시행승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제3항. 공여구역 등의 반환 및 처분 중 ‘1년 이내’. -/
abbrev bound12p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제1항. 지방자치단체의 반환공여구역 등 활용 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 지방자치단체의 반환공여구역 등 활용 지원 중 ‘5년 이상 20년 이하’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 20

/-- 제29조제2항. 인ㆍ허가등의 의제 중 ‘20일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제33조. 지방공사 설립의 특례 중 ‘2분의 1 이상’. -/
abbrev ratio33 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제39조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.UsFacilities
