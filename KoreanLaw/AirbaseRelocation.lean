import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군 공항 이전 및 지원에 관한 특별법 -/

namespace KoreanLaw.AirbaseRelocation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군 공항» : LegalTerm .airbaseRelocation :=
  ⟨"군 공항", "제2조제1호", "“군 공항”이란 「군사기지 및 군사시설 보호법」 제2조제4호가목의 전술항공작전기지 중 소음피해 정도, 재원조달 및 작전운용 측면 등을 고려하여 대통령령으로 정하는 군 공항을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군 공항 이전사업» : LegalTerm .airbaseRelocation :=
  ⟨"군 공항 이전사업", "제2조제2호", "“군 공항 이전사업”(이하 “이전사업”이라 한다)이란 기존에 설치되어 있는 군 공항을 이전부지로 이전하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«종전부지» : LegalTerm .airbaseRelocation :=
  ⟨"종전부지", "제2조제3호", "“종전부지”란 군 공항이 설치되어 있는 기존의 부지를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«이전부지» : LegalTerm .airbaseRelocation :=
  ⟨"이전부지", "제2조제4호", "“이전부지”란 군 공항이 이전되어 설치될 부지를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이전부지 주변지역» : LegalTerm .airbaseRelocation :=
  ⟨"이전부지 주변지역", "제2조제5호", "“이전부지 주변지역”(이하 “이전주변지역”이라 한다)이란 이전부지가 소재한 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다) 및 이와 연접한 소음피해지역 시ㆍ군ㆍ구 중 제20조의 군 공항 이전사업 지원위원회가 대통령령으로 정하는 바에 따라 결정하고 국방부장관이 이를 고시한 지역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«종전부지 지방자치단체» : LegalTerm .airbaseRelocation :=
  ⟨"종전부지 지방자치단체", "제2조제6호", "“종전부지 지방자치단체”란 종전부지를 관할하는 시ㆍ군ㆍ구 또는 특별시ㆍ광역시ㆍ도를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«이전주변지역 지방자치단체» : LegalTerm .airbaseRelocation :=
  ⟨"이전주변지역 지방자치단체", "제2조제7호", "“이전주변지역 지방자치단체”란 제5호에 따라 고시한 시ㆍ군ㆍ구를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«이전주변지역 지원사업» : LegalTerm .airbaseRelocation :=
  ⟨"이전주변지역 지원사업", "제2조제8호", "“이전주변지역 지원사업”(이하 “지원사업”이라 한다)이란 이전주변지역에 대한 지원을 목적으로 시행하는 사업을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«군 공항 이전부지 선정위원회» : Institution .airbaseRelocation :=
  ⟨"군 공항 이전부지 선정위원회", "제6조제1항", .required, "군 공항 이전후보지 및 이전부지의 선정과 이전주변지역의 지원 방안 등을 심의하기 위하여 국방부에 군 공항 이전부지 선정위원회(이하 “선정위원회”라 한다)를 둔다."⟩

/-- 제6조제4항. 설치 선언. -/
def «설치».«선정실무위원회» : Institution .airbaseRelocation :=
  ⟨"선정실무위원회", "제6조제4항", .required, "선정위원회를 효율적으로 운영하기 위하여 선정위원회에 군 공항 이전부지 선정실무위원회(이하 “선정실무위원회”라 한다)를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«군 공항 이전사업 지원위원회» : Institution .airbaseRelocation :=
  ⟨"군 공항 이전사업 지원위원회", "제20조제1항", .required, "이전주변지역에 대한 지원에 관한 중요 사항을 심의하기 위하여 국무총리 소속으로 군 공항 이전사업 지원위원회(이하 “지원위원회”라 한다)를 둔다."⟩

/-- 제20조제6항. 설치 선언. -/
def «설치».«지원실무위원회» : Institution .airbaseRelocation :=
  ⟨"지원실무위원회", "제20조제6항", .required, "지원위원회를 효율적으로 운영하기 위하여 지원위원회에 군 공항 이전사업 지원실무위원회(이하 “지원실무위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제2항. 군 공항 이전사업 지원위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 이전부지 선정계획의 수립ㆍ공고 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제13조제6항. 지원사업의 시행승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제6항제1호. 지원사업의 시행승인 등 중 ‘2년 이내’. -/
abbrev bound13p6i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제18조제1항. 계약방법의 특례 중 ‘50억원 미만’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won < 5000000000

/-- 제18조제2항. 계약방법의 특례 중 ‘50억원 미만’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제20조제2항. 군 공항 이전사업 지원위원회 중 ‘30명 이내’. -/
abbrev bound20p2 (people : Nat) : Prop :=
  people ≤ 30

end KoreanLaw.AirbaseRelocation
