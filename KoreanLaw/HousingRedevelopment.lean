import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시 및 주거환경정비법 -/

namespace KoreanLaw.HousingRedevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«정비구역» : LegalTerm .housingRedevelopment :=
  ⟨"정비구역", "제2조제1호", "“정비구역”이란 정비사업을 계획적으로 시행하기 위하여 제16조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정비사업» : LegalTerm .housingRedevelopment :=
  ⟨"정비사업", "제2조제2호", "“정비사업”이란 이 법에서 정한 절차에 따라 도시기능을 회복하기 위하여 정비구역에서 정비기반시설을 정비하거나 주택 등 건축물을 개량 또는 건설하는 다음 각 목의 사업을 말한다.\n가. 주거환경개선사업: 도시저소득 주민이 집단거주하는 지역으로서 정비기반시설이 극히 열악하고 노후ㆍ불량건축물이 과도하게 밀집한 지역의 주거환경을 개선하거나 단독주택 및 다세대주택이 밀집한 지역에서 정비기반시설과 공동이용시설 확충을 통하여 주거환경을 보전ㆍ정비ㆍ개량하기 위한 사업\n나. 재개발사업: 정비기반시설이 열악하고 노후ㆍ불량건축물이 밀집한 지역에서 주거환경을 개선하거나 상업지역ㆍ공업지역 등에서 도시기능의 회복 및 상권활성화 등을 위하여 도시환경을 개선하기 위한 사업. 이 경우 다음 요건을 모두 갖추어 시행하는 재개발사업을 “공공재개발사업”이라 한다.\n1) 특별자치시장, 특별자치도지사, 시장, 군수, 자치구의 구청장(이하 “시장ㆍ군수등”이라 한다) 또는 제10호에 따른 토지주택공사등(조합과 공동으로 시행하는 경우를 포함한다)이 제24조에 따른 주거환경개선사업의 시행자, 제25조제1항 또는 제26조제1항에 따른 재개발사업의 시행자나 제28조에 따른 재개발사업의 대행자(이하 “공공재개발사업 시행자”라 한다)일 것\n2) 건설ㆍ공급되는 주택의 전체 세대수 또는 전체 연면적 중 토지등소유자 대상 분양분(제80조에 따른 지분형주택은 제외한다)을 제외한 나머지 주택의 세대수 또는 연면적의 100분의 20 이상 100분의 50 이하의 범위에서 대통령령으로 정하는 기준에 따라 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도 또는 「지방자치법」 제198조제1항에 따른 인구 50만 이상 대도시(이하 “대도시”라 한다)의 조례(이하 “시ㆍ도조례”라 한다)로 정하는 비율 이상을 제80조에 따른 지분형주택, 「공공주택 특별법」에 따른 공공임대주택(이하 “공공임대주택”이라 한다) 또는 「민간임대주택에 관한 특별법」 제2조제4호에 따른 공공지원민간임대주택(이하 “공공지원민간임대주택”이라 한다)으로 건설ㆍ공급할 것. 이 경우 주택 수 산정방법 및 주택 유형별 건설비율은 대통령령으로 정한다.\n다. 재건축사업: 정비기반시설은 양호하나 노후ㆍ불량건축물에 해당하는 공동주택이 밀집한 지역에서 주거환경을 개선하기 위한 사업. 이 경우 다음 요건을 모두 갖추어 시행하는 재건축사업을 “공공재건축사업”이라 한다.\n1) 시장ㆍ군수등 또는 토지주택공사등(조합과 공동으로 시행하는 경우를 포함한다)이 제25조제2항 또는 제26조제1항에 따른 재건축사업의 시행자나 제28조제1항에 따른 재건축사업의 대행자(이하 “공공재건축사업 시행자”라 한다)일 것\n2) 종전의 용적률, 토지면적, 기반시설 현황 등을 고려하여 대통령령으로 정하는 세대수 이상을 건설ㆍ공급할 것. 다만, 제8조제1항에 따른 정비구역의 지정권자가 「국토의 계획 및 이용에 관한 법률」 제18조에 따른 도시ㆍ군기본계획, 토지이용 현황 등 대통령령으로 정하는 불가피한 사유로 해당하는 세대수를 충족할 수 없다고 인정하는 경우에는 그러하지 아니하다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«노후ㆍ불량건축물» : LegalTerm .housingRedevelopment :=
  ⟨"노후ㆍ불량건축물", "제2조제3호", "“노후ㆍ불량건축물”이란 다음 각 목의 어느 하나에 해당하는 건축물을 말한다.\n가. 건축물이 훼손되거나 일부가 멸실되어 붕괴, 그 밖의 안전사고의 우려가 있는 건축물\n나. 내진성능이 확보되지 아니한 건축물 중 중대한 기능적 결함 또는 부실 설계ㆍ시공으로 구조적 결함 등이 있는 건축물로서 대통령령으로 정하는 건축물\n다. 다음의 요건을 모두 충족하는 건축물로서 대통령령으로 정하는 바에 따라 시ㆍ도조례로 정하는 건축물\n1) 주변 토지의 이용 상황 등에 비추어 주거환경이 불량한 곳에 위치할 것\n2) 건축물을 철거하고 새로운 건축물을 건설하는 경우 건설에 드는 비용과 비교하여 효용의 현저한 증가가 예상될 것\n라. 도시미관을 저해하거나 노후화된 건축물로서 대통령령으로 정하는 바에 따라 시ㆍ도조례로 정하는 건축물"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«정비기반시설» : LegalTerm .housingRedevelopment :=
  ⟨"정비기반시설", "제2조제4호", "“정비기반시설”이란 도로ㆍ상하수도ㆍ구거(溝渠: 도랑)ㆍ공원ㆍ공용주차장ㆍ공동구(「국토의 계획 및 이용에 관한 법률」 제2조제9호에 따른 공동구를 말한다. 이하 같다), 그 밖에 주민의 생활에 필요한 열ㆍ가스 등의 공급시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공동이용시설» : LegalTerm .housingRedevelopment :=
  ⟨"공동이용시설", "제2조제5호", "“공동이용시설”이란 주민이 공동으로 사용하는 놀이터ㆍ마을회관ㆍ공동작업장, 그 밖에 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«대지» : LegalTerm .housingRedevelopment :=
  ⟨"대지", "제2조제6호", "“대지”란 정비사업으로 조성된 토지를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«주택단지» : LegalTerm .housingRedevelopment :=
  ⟨"주택단지", "제2조제7호", "“주택단지”란 주택 및 부대시설ㆍ복리시설을 건설하거나 대지로 조성되는 일단의 토지로서 다음 각 목의 어느 하나에 해당하는 일단의 토지를 말한다.\n가. 「주택법」 제15조에 따른 사업계획승인을 받아 주택 및 부대시설ㆍ복리시설을 건설한 일단의 토지\n나. 가목에 따른 일단의 토지 중 「국토의 계획 및 이용에 관한 법률」 제2조제7호에 따른 도시ㆍ군계획시설(이하 “도시ㆍ군계획시설”이라 한다)인 도로나 그 밖에 이와 유사한 시설로 분리되어 따로 관리되고 있는 각각의 토지\n다. 가목에 따른 일단의 토지 둘 이상이 공동으로 관리되고 있는 경우 그 전체 토지\n라. 제67조에 따라 분할된 토지 또는 분할되어 나가는 토지\n마. 「건축법」 제11조에 따라 건축허가를 받아 아파트 또는 연립주택을 건설한 일단의 토지"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«사업시행자» : LegalTerm .housingRedevelopment :=
  ⟨"사업시행자", "제2조제8호", "“사업시행자”란 정비사업을 시행하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«토지등소유자» : LegalTerm .housingRedevelopment :=
  ⟨"토지등소유자", "제2조제9호", "“토지등소유자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다. 다만, 제27조제1항에 따라 「자본시장과 금융투자업에 관한 법률」 제8조제7항에 따른 신탁업자(이하 “신탁업자”라 한다)가 사업시행자로 지정된 경우 토지등소유자가 정비사업을 목적으로 신탁업자에게 신탁한 토지 또는 건축물에 대하여는 위탁자를 토지등소유자로 본다.\n가. 주거환경개선사업 및 재개발사업의 경우에는 정비구역에 위치한 토지 또는 건축물의 소유자 또는 그 지상권자\n나. 재건축사업의 경우에는 정비구역에 위치한 건축물 및 그 부속토지의 소유자"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«토지주택공사등» : LegalTerm .housingRedevelopment :=
  ⟨"토지주택공사등", "제2조제10호", "“토지주택공사등”이란 「한국토지주택공사법」에 따라 설립된 한국토지주택공사 또는 「지방공기업법」에 따라 주택사업을 수행하기 위하여 설립된 지방공사를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«정관등» : LegalTerm .housingRedevelopment :=
  ⟨"정관등", "제2조제11호", "“정관등”이란 다음 각 목의 것을 말한다.\n가. 제40조에 따른 조합의 정관\n나. 사업시행자인 토지등소유자가 자치적으로 정한 규약\n다. 시장ㆍ군수등, 토지주택공사등 또는 신탁업자가 제53조에 따라 작성한 시행규정"⟩

/-- 제101조의4제1항. 설치 선언. -/
def «설치».«분과위원회_제101조의4제1항» : Institution .housingRedevelopment :=
  ⟨"분과위원회", "제101조의4제1항", .optional, "지방도시계획위원회 또는 도시재정비위원회는 공공재개발사업 예정구역 또는 공공재개발사업ㆍ공공재건축사업을 위한 정비구역의 지정에 필요한 사항을 심의하기 위하여 분과위원회를 둘 수 있다. 이 경우 분과위원회의 심의는 지방도시계획위원회 또는 도시재정비위원회의 심의로 본다."⟩

/-- 제116조제1항. 설치 선언. -/
def «설치».«도시분쟁조정위원회» : Institution .housingRedevelopment :=
  ⟨"도시분쟁조정위원회", "제116조제1항", .qualified, "정비사업의 시행으로 발생한 분쟁을 조정하기 위하여 정비구역이 지정된 특별자치시, 특별자치도, 또는 시ㆍ군ㆍ구(자치구를 말한다. 이하 이 조에서 같다)에 도시분쟁조정위원회(이하 “조정위원회”라 한다)를 둔다. 다만, 시장ㆍ군수등을 당사자로 하여 발생한 정비사업의 시행과 관련된 분쟁 등의 조정을 위하여 필요한 경우에는 시ㆍ도에 조정위원회를 둘 수 있다."⟩

/-- 제116조제1항. 설치 선언. -/
def «설치».«조정위원회» : Institution .housingRedevelopment :=
  ⟨"조정위원회", "제116조제1항", .qualified, "정비사업의 시행으로 발생한 분쟁을 조정하기 위하여 정비구역이 지정된 특별자치시, 특별자치도, 또는 시ㆍ군ㆍ구(자치구를 말한다. 이하 이 조에서 같다)에 도시분쟁조정위원회(이하 “조정위원회”라 한다)를 둔다. 다만, 시장ㆍ군수등을 당사자로 하여 발생한 정비사업의 시행과 관련된 분쟁 등의 조정을 위하여 필요한 경우에는 시ㆍ도에 조정위원회를 둘 수 있다."⟩

/-- 제116조제4항. 설치 선언. -/
def «설치».«분과위원회_제116조제4항» : Institution .housingRedevelopment :=
  ⟨"분과위원회", "제116조제4항", .required, "조정위원회에는 위원 3명으로 구성된 분과위원회(이하 “분과위원회”라 한다)를 두며, 분과위원회에는 제3항제1호 및 제3호에 해당하는 사람이 각 1명 이상 포함되어야 한다."⟩

/-- 제132조제3항. 설치 선언. -/
def «설치».«신고센터» : Institution .housingRedevelopment :=
  ⟨"신고센터", "제132조제3항", .optional, "시ㆍ도지사, 시장, 군수 또는 구청장은 제1항 각 호 또는 제2항 각 호의 행위에 대한 신고의 접수ㆍ처리 등의 업무를 수행하기 위하여 신고센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제45조제4항. 제1항제9ㆍ10호 의결. 물가상승ㆍ손실보상을 뺀 증가율 10퍼센트 이상이면 조합원 3분의 2 이상. -/
abbrev approval (members yes baseCost adjustedIncrease : Nat) : Prop :=
  0 < members ∧ yes ≤ members ∧ 0 < baseCost ∧
    (if baseCost ≤ 10 * adjustedIncrease then 2 * members ≤ 3 * yes else members < 2 * yes)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 도시ㆍ주거환경정비 기본방침 중 ‘10년마다’. -/
abbrev cycle3 (years : Nat) : Prop :=
  years = 10

/-- 제3조. 도시ㆍ주거환경정비 기본방침 중 ‘5년마다’. -/
abbrev cycle3n2 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 도시ㆍ주거환경정비기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p2 (years : Nat) : Prop :=
  years = 5

/-- 제5조제1항. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제6조제1항. 기본계획 수립을 위한 주민의견청취 등 중 ‘14일 이상’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≥ 14

/-- 제6조제2항. 기본계획 수립을 위한 주민의견청취 등 중 ‘60일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제9조제1항. 정비계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item2s2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제9조제1항제10호. 정비계획의 내용 중 ‘8년 이상’. -/
abbrev bound9p1i10 (years : Nat) : Prop :=
  years ≥ 8

/-- 제9조제1항제10호. 정비계획의 내용 중 ‘100분의 20 이상’. -/
abbrev ratio9p1i10 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제10조제1항제1호. 임대주택 및 주택규모별 건설비율 중 ‘100분의 90 이하’. -/
abbrev ratio10p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 90 * base

/-- 제10조제1항제2호. 임대주택 및 주택규모별 건설비율 중 ‘100분의 30 이하’. -/
abbrev ratio10p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제12조제2항. 재건축사업을 위한 재건축진단 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제2항제1호. 재건축사업을 위한 재건축진단 중 ‘10분의 1 이상’. -/
abbrev ratio12p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제12조제2항제2호. 재건축사업을 위한 재건축진단 중 ‘10분의 1 이상’. -/
abbrev ratio12p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제12조제2항제3호. 재건축사업을 위한 재건축진단 중 ‘10분의 1 이상’. -/
abbrev ratio12p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제12조제2항제4호. 재건축사업을 위한 재건축진단 중 ‘10분의 1 이상’. -/
abbrev ratio12p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제12조제2항제5호. 재건축사업을 위한 재건축진단 중 ‘10분의 1 이상’. -/
abbrev ratio12p2i5 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제13조의2제1항. 정비구역의 지정을 위한 정비계획의 입안 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의2제2항. 정비구역의 지정을 위한 정비계획의 입안 요청 등 중 ‘4개월 이내’. -/
abbrev bound13s2p2 (months : Nat) : Prop :=
  months ≤ 4

/-- 제13조의2제3항. 정비구역의 지정을 위한 정비계획의 입안 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 정비계획의 입안 제안 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제1항제6호. 정비계획의 입안 제안 중 ‘3분의 2 이상’. -/
abbrev ratio14p1i6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제1항. 정비계획 입안을 위한 주민의견청취 등 중 ‘30일 이상’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제15조제2항. 정비계획 입안을 위한 주민의견청취 등 중 ‘60일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제1항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제2항. 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제7항. 행위제한 등 중 ‘3년 이내’. -/
abbrev bound19p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 정비구역등의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제3항. 정비구역등의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제3항. 정비구역등의 해제 중 ‘30일 이상’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제20조제4항. 정비구역등의 해제 중 ‘60일 이내’. -/
abbrev bound20p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조제6항. 정비구역등의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제6항제1호. 정비구역등의 해제 중 ‘100분의 30 이상’. -/
abbrev ratio20p6i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제21조제1항. 정비구역등의 직권해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제1항제3호. 정비구역등의 직권해제 중 ‘100분의 30 이상’. -/
abbrev ratio21p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제21조제1항제4호. 정비구역등의 직권해제 중 ‘10년 이상’. -/
abbrev bound21p1i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제21조제1항제5호. 정비구역등의 직권해제 중 ‘2분의 1 이상’. -/
abbrev ratio21p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제21조제1항제5호. 정비구역등의 직권해제 중 ‘3분의 2 이하’. -/
abbrev ratio21p1i5n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 2 * base

/-- 제23조제1항. 정비사업의 시행방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제4항. 정비사업의 시행방법 중 ‘100분의 30 이하’. -/
abbrev ratio23p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제24조제3항. 주거환경개선사업의 시행자 중 ‘3개월 이상’. -/
abbrev bound24p3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제24조제3항. 주거환경개선사업의 시행자 중 ‘3분의 2 이상’. -/
abbrev ratio24p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제24조제3항. 주거환경개선사업의 시행자 중 ‘2분의 1 이하’. -/
abbrev ratio24p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제25조제1항. 재개발사업ㆍ재건축사업의 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항제2호. 재개발사업ㆍ재건축사업의 시행자 중 ‘20인 미만’. -/
abbrev bound25p1i2 (people : Nat) : Prop :=
  people < 20

/-- 제26조제1항. 재개발사업ㆍ재건축사업의 공공시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제26조제1항제2호. 재개발사업ㆍ재건축사업의 공공시행자 중 ‘2년 이내’. -/
abbrev bound26p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제1항제3호. 재개발사업ㆍ재건축사업의 공공시행자 중 ‘3년 이내’. -/
abbrev bound26p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항제3호. 재개발사업ㆍ재건축사업의 공공시행자 중 ‘3년 이내’. -/
abbrev bound26p1i3n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항제7호. 재개발사업ㆍ재건축사업의 공공시행자 중 ‘2분의 1 이상’. -/
abbrev ratio26p1i7 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제26조제1항제8호. 재개발사업ㆍ재건축사업의 공공시행자 중 ‘2분의 1 이상’. -/
abbrev ratio26p1i8 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제26조제1항제8호. 재개발사업ㆍ재건축사업의 공공시행자 중 ‘3분의 2 이상’. -/
abbrev ratio26p1i8n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제1항. 재개발사업ㆍ재건축사업의 지정개발자 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항제2호. 재개발사업ㆍ재건축사업의 지정개발자 중 ‘2년 이내’. -/
abbrev bound27p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제1항. 재개발사업ㆍ재건축사업의 사업대행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제4항. 계약의 방법 및 시공자 선정 등 중 ‘2회 이상’. -/
abbrev bound29p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제29조제7항. 계약의 방법 및 시공자 선정 등 중 ‘2회 이상’. -/
abbrev bound29p7 (times : Nat) : Prop :=
  times ≥ 2

/-- 제29조제8항. 계약의 방법 및 시공자 선정 등 중 ‘2회 이상’. -/
abbrev bound29p8 (times : Nat) : Prop :=
  times ≥ 2

/-- 제29조의2제1항. 공사비 검증 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의2제1항제1호. 공사비 검증 요청 등 중 ‘5분의 1 이상’. -/
abbrev ratio29s2p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제29조의2제1항제3호. 공사비 검증 요청 등 중 ‘100분의 3 이상’. -/
abbrev ratio29s2p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제30조제1항. 임대사업자의 선정 중 ‘2회 이상’. -/
abbrev bound30p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제31조제1항제1호. 조합설립추진위원회의 구성ㆍ승인 중 ‘5명 이상’. -/
abbrev bound31p1i1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제31조제2항. 조합설립추진위원회의 구성ㆍ승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 조합설립추진위원회의 구성ㆍ승인 중 ‘1개월 이내’. -/
abbrev bound31p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조제2항. 추진위원회의 기능 중 ‘2회 이상’. -/
abbrev bound32p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제33조제3항. 추진위원회의 조직 중 ‘6개월 이상’. -/
abbrev bound33p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제34조제4항. 추진위원회의 운영 중 ‘30일 이내’. -/
abbrev bound34p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제2항. 조합설립인가 등 중 ‘4분의 3 이상’. -/
abbrev ratio35p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제35조제2항. 조합설립인가 등 중 ‘2분의 1 이상’. -/
abbrev ratio35p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제35조제3항. 조합설립인가 등 중 ‘3분의 1 이상’. -/
abbrev ratio35p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제35조제3항. 조합설립인가 등 중 ‘100분의 70 이상’. -/
abbrev ratio35p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제35조제3항. 조합설립인가 등 중 ‘100분의 70 이상’. -/
abbrev ratio35p3n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제35조제4항. 조합설립인가 등 중 ‘4분의 3 이상’. -/
abbrev ratio35p4 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제35조제4항. 조합설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio35p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제35조제5항. 조합설립인가 등 중 ‘3분의 2 이상’. -/
abbrev ratio35p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제35조제6항. 조합설립인가 등 중 ‘20일 이내’. -/
abbrev bound35p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제36조의3제1항. 토지등소유자의 동의 인정에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 토지등소유자의 동의서 재사용의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제2항. 조합의 법인격 등 중 ‘30일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조제1항. 조합원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항제2호. 조합원의 자격 등 중 ‘19세 미만’. -/
abbrev bound39p1i2 (age : Nat) : Prop :=
  age < 19

/-- 제39조제1항제2호. 조합원의 자격 등 중 ‘19세 이상’. -/
abbrev bound39p1i2n2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제39조제2항제1호. 조합원의 자격 등 중 ‘1년 이상’. -/
abbrev bound39p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제2항제3호. 조합원의 자격 등 중 ‘2년 이상’. -/
abbrev bound39p2i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제40조제1항. 정관의 기재사항 등 중 각 호의 결합(모두). -/
abbrev allItems40p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18

/-- 제40조제3항. 정관의 기재사항 등 중 ‘3분의 2 이상’. -/
abbrev ratio40p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제40조제5항. 정관의 기재사항 등 중 ‘20일 이내’. -/
abbrev bound40p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제41조제1항. 조합의 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 조합의 임원 중 ‘2인 이상’. -/
abbrev bound41p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제41조제1항제1호. 조합의 임원 중 ‘5년 이상’. -/
abbrev bound41p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제41조제1항제2호. 조합의 임원 중 ‘1년 이상’. -/
abbrev bound41p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조제4항. 조합의 임원 중 ‘3년 이하’. -/
abbrev bound41p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제5항제1호. 조합의 임원 중 ‘6개월 이상’. -/
abbrev bound41p5i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제43조제1항. 조합임원 등의 결격사유 및 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제1항제5호. 조합임원 등의 결격사유 및 해임 중 ‘100만원 이상’(원 단위). -/
abbrev amount43p1i5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제43조제2항. 조합임원 등의 결격사유 및 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제4항. 조합임원 등의 결격사유 및 해임 중 ‘10분의 1 이상’. -/
abbrev ratio43p4 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제44조제2항. 총회의 소집 중 ‘5분의 1 이상’. -/
abbrev ratio44p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제44조제2항. 총회의 소집 중 ‘10분의 1 이상’. -/
abbrev ratio44p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제44조제2항. 총회의 소집 중 ‘3분의 2 이상’. -/
abbrev ratio44p2n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제44조제3항. 총회의 소집 중 ‘6개월 이상’. -/
abbrev bound44p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제44조의2제2항. 온라인총회 중 각 호의 결합(모두). -/
abbrev allItems44s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제45조제4항. 총회의 의결 중 ‘3분의 2 이상’. -/
abbrev ratio45p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제45조제5항. 총회의 의결 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제6항. 총회의 의결 중 각 호의 결합(모두). -/
abbrev allItems45p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제45조제10항. 총회의 의결 중 ‘100분의 10 이상’. -/
abbrev ratio45p10 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제45조제10항. 총회의 의결 중 ‘100분의 20 이상’. -/
abbrev ratio45p10n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제46조제1항. 대의원회 중 ‘100명 이상’. -/
abbrev bound46p1 (people : Nat) : Prop :=
  people ≥ 100

/-- 제46조제2항. 대의원회 중 ‘100명 이상’. -/
abbrev bound46p2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제46조제2항. 대의원회 중 ‘10분의 1 이상’. -/
abbrev ratio46p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제47조제2항. 주민대표회의 중 ‘5명 이상 25명 이하’. -/
abbrev bound47p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 25

/-- 제48조제2항. 토지등소유자 전체회의 중 ‘5분의 1 이상’. -/
abbrev ratio48p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제50조제2항. 사업시행계획인가 중 ‘20일 이내’. -/
abbrev bound50p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제50조제4항. 사업시행계획인가 중 ‘60일 이내’. -/
abbrev bound50p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제50조제6항. 사업시행계획인가 중 ‘4분의 3 이상’. -/
abbrev ratio50p6 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제50조제6항. 사업시행계획인가 중 ‘2분의 1 이상’. -/
abbrev ratio50p6n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제50조제7항. 사업시행계획인가 중 ‘2분의 1 이상’. -/
abbrev ratio50p7 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제50조의2제3항. 사업시행계획의 통합심의 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p3 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8

/-- 제54조제1항. 재건축사업 등의 용적률 완화 및 국민주택규모 주택 건설비율 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제3항. 재건축사업 등의 용적률 완화 및 국민주택규모 주택 건설비율 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제54조제4항제1호. 재건축사업 등의 용적률 완화 및 국민주택규모 주택 건설비율 중 ‘100분의 30 이상’. -/
abbrev ratio54p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제54조제4항제1호. 재건축사업 등의 용적률 완화 및 국민주택규모 주택 건설비율 중 ‘100분의 50 이하’. -/
abbrev ratio54p4i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제54조제4항제2호. 재건축사업 등의 용적률 완화 및 국민주택규모 주택 건설비율 중 ‘100분의 50 이상’. -/
abbrev ratio54p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제54조제4항제2호. 재건축사업 등의 용적률 완화 및 국민주택규모 주택 건설비율 중 ‘100분의 75 이하’. -/
abbrev ratio54p4i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 75 * base

/-- 제54조제4항제3호. 재건축사업 등의 용적률 완화 및 국민주택규모 주택 건설비율 중 ‘100분의 50 이하’. -/
abbrev ratio54p4i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제54조제4항제4호. 재건축사업 등의 용적률 완화 및 국민주택규모 주택 건설비율 중 ‘100분의 75 이하’. -/
abbrev ratio54p4i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 75 * base

/-- 제55조제5항. 국민주택규모 주택의 공급 및 인수 중 ‘100분의 50 이하’. -/
abbrev ratio55p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제56조제1항. 관계 서류의 공람과 의견청취 중 ‘14일 이상’. -/
abbrev bound56p1 (days : Nat) : Prop :=
  days ≥ 14

/-- 제57조제4항. 인ㆍ허가등의 의제 등 중 ‘30일 이내’. -/
abbrev bound57p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제57조제4항. 인ㆍ허가등의 의제 등 중 ‘30일 이내’. -/
abbrev bound57p4n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제58조제3항. 사업시행계획인가의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio58p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제58조제3항. 사업시행계획인가의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio58p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제61조제4항. 임시거주시설ㆍ임시상가의 설치 등 중 ‘30일 이내’. -/
abbrev bound61p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제64조제1항. 재건축사업에서의 매도청구 중 ‘30일 이내’. -/
abbrev bound64p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제64조제2항. 재건축사업에서의 매도청구 중 ‘2개월 이내’. -/
abbrev bound64p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제64조제4항. 재건축사업에서의 매도청구 중 ‘2개월 이내’. -/
abbrev bound64p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제66조제1항. 용적률에 관한 특례 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제1항. 용적률에 관한 특례 등 중 ‘100분의 125 이하’. -/
abbrev ratio66p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 125 * base

/-- 제66조제2항. 용적률에 관한 특례 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제3항. 용적률에 관한 특례 등 중 ‘100분의 75 이하’. -/
abbrev ratio66p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 75 * base

/-- 제66조제4항. 용적률에 관한 특례 등 중 ‘100분의 50 이상’. -/
abbrev ratio66p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제67조제1항. 재건축사업의 범위에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제4항제1호. 재건축사업의 범위에 관한 특례 중 ‘10분의 1 이하’. -/
abbrev ratio67p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 1 * base

/-- 제68조제3항. 건축규제의 완화 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조제4항. 건축규제의 완화 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p4 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제71조제1항. 소유자의 확인이 곤란한 건축물 등에 대한 처분 중 ‘2회 이상’. -/
abbrev bound71p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제71조제1항. 소유자의 확인이 곤란한 건축물 등에 대한 처분 중 ‘30일 이상’. -/
abbrev bound71p1n2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제72조제2항. 분양공고 및 분양신청 중 ‘30일 이상 60일 이내’. -/
abbrev bound72p2 (days : Nat) : Prop :=
  days ≥ 30 ∧ days ≤ 60

/-- 제72조제6항. 분양공고 및 분양신청 중 ‘5년 이내’. -/
abbrev bound72p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제73조제1항. 분양신청을 하지 아니한 자 등에 대한 조치 중 ‘90일 이내’. -/
abbrev bound73p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제73조제2항. 분양신청을 하지 아니한 자 등에 대한 조치 중 ‘60일 이내’. -/
abbrev bound73p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제73조제3항. 분양신청을 하지 아니한 자 등에 대한 조치 중 ‘100분의 15 이하’. -/
abbrev ratio73p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 15 * base

/-- 제74조제2항. 관리처분계획의 인가 등 중 ‘20일 이내’. -/
abbrev bound74p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제76조제1항제6호. 관리처분계획의 수립기준 중 ‘2명 이상’. -/
abbrev bound76p1i6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제77조제1항. 주택 등 건축물을 분양받을 권리의 산정 기준일 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제78조제1항. 관리처분계획의 공람 및 인가절차 등 중 ‘30일 이상’. -/
abbrev bound78p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제78조제2항. 관리처분계획의 공람 및 인가절차 등 중 ‘30일 이내’. -/
abbrev bound78p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제78조제2항. 관리처분계획의 공람 및 인가절차 등 중 ‘60일 이내’. -/
abbrev bound78p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제78조제3항. 관리처분계획의 공람 및 인가절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제78조제3항제1호. 관리처분계획의 공람 및 인가절차 등 중 ‘100분의 10 이상’. -/
abbrev ratio78p3i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제78조제3항제2호. 관리처분계획의 공람 및 인가절차 등 중 ‘100분의 20 이상’. -/
abbrev ratio78p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제78조제3항제3호. 관리처분계획의 공람 및 인가절차 등 중 ‘15일 이내’. -/
abbrev bound78p3i3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제78조제3항제3호. 관리처분계획의 공람 및 인가절차 등 중 ‘5분의 1 이상’. -/
abbrev ratio78p3i3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제81조제3항. 건축물 등의 사용ㆍ수익의 중지 및 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조제4항. 건축물 등의 사용ㆍ수익의 중지 및 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제82조제1항. 시공보증 중 ‘100분의 50 이하’. -/
abbrev ratio82p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제85조제4항. 공사완료에 따른 관련 인ㆍ허가등의 의제 중 ‘10일 이내’. -/
abbrev bound85p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제86조의2제1항. 조합의 해산 중 ‘1년 이내’. -/
abbrev bound86s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제86조의2제2항. 조합의 해산 중 ‘5분의 1 이상’. -/
abbrev ratio86s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제95조제1항. 보조 및 융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조제5항. 보조 및 융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조제3항. 정비기반시설 및 토지 등의 귀속 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제98조제2항. 국유ㆍ공유재산의 처분 등 중 ‘20일 이내’. -/
abbrev bound98p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제98조제6항. 국유ㆍ공유재산의 처분 등 중 ‘3년 이내’. -/
abbrev bound98p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제101조제1항. 국ㆍ공유지의 무상양여 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제101조의5제2항. 공공재개발사업에서의 용적률 완화 및 주택 건설비율 등 중 ‘100분의 20 이상’. -/
abbrev ratio101s5p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제101조의5제2항. 공공재개발사업에서의 용적률 완화 및 주택 건설비율 등 중 ‘100분의 70 이하’. -/
abbrev ratio101s5p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 70 * base

/-- 제101조의6제2항. 공공재건축사업에서의 용적률 완화 및 주택 건설비율 등 중 ‘100분의 40 이상’. -/
abbrev ratio101s6p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제101조의6제2항. 공공재건축사업에서의 용적률 완화 및 주택 건설비율 등 중 ‘100분의 70 이하’. -/
abbrev ratio101s6p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 70 * base

/-- 제101조의6제5항. 공공재건축사업에서의 용적률 완화 및 주택 건설비율 등 중 ‘100분의 50 이상’. -/
abbrev ratio101s6p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제101조의9제1항. 사업시행자 지정의 특례 중 ‘2분의 1 이상’. -/
abbrev ratio101s9p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제101조의9제1항. 사업시행자 지정의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio101s9p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제105조제1항. 정비사업전문관리업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제106조제1항. 정비사업전문관리업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제106조제1항. 정비사업전문관리업의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound106p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제106조제1항제5호. 정비사업전문관리업의 등록취소 등 중 ‘3분의 1 이상’. -/
abbrev ratio106p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제106조제1항제8호. 정비사업전문관리업의 등록취소 등 중 ‘2회 이상’. -/
abbrev bound106p1i8 (times : Nat) : Prop :=
  times ≥ 2

/-- 제106조제5항. 정비사업전문관리업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제106조제5항제1호. 정비사업전문관리업의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound106p5i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제106조제5항제2호. 정비사업전문관리업의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound106p5i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제107조제1항. 정비사업전문관리업자에 대한 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제107조제4항. 정비사업전문관리업자에 대한 조사 등 중 ‘15일 이내’. -/
abbrev bound107p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제107조제5항. 정비사업전문관리업자에 대한 조사 등 중 ‘30일 이내’. -/
abbrev bound107p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제109조제4항. 협회의 설립 등 중 ‘50명 이상’. -/
abbrev bound109p4 (people : Nat) : Prop :=
  people ≥ 50

/-- 제111조제2항. 자료의 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem111p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제112조제1항. 회계감사 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제112조제1항. 회계감사 중 ‘15일 이내’. -/
abbrev bound112p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제112조제1항제1호. 회계감사 중 ‘7일 이내’. -/
abbrev bound112p1i1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제112조제1항제2호. 회계감사 중 ‘20일 이내’. -/
abbrev bound112p1i2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제112조제1항제3호. 회계감사 중 ‘7일 이내’. -/
abbrev bound112p1i3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제112조제1항제4호. 회계감사 중 ‘5분의 1 이상’. -/
abbrev ratio112p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제113조의2제1항. 시공자 선정 취소 명령 또는 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem113s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제113조의2제1항. 시공자 선정 취소 명령 또는 과징금 중 ‘100분의 20 이하’. -/
abbrev ratio113s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제113조의3제1항. 건설업자 및 등록사업자의 입찰참가 제한 중 ‘2년 이내’. -/
abbrev bound113s3p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제115조제2항. 교육의 실시 중 ‘6개월 이내’. -/
abbrev bound115p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제116조제2항. 도시분쟁조정위원회의 구성 등 중 ‘10명 이내’. -/
abbrev bound116p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제116조제3항. 도시분쟁조정위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제116조제3항. 도시분쟁조정위원회의 구성 등 중 ‘2명 이상’. -/
abbrev bound116p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제116조제3항제3호. 도시분쟁조정위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound116p3i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제116조제3항제4호. 도시분쟁조정위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound116p3i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제116조제4항. 도시분쟁조정위원회의 구성 등 중 ‘1명 이상’. -/
abbrev bound116p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제117조제1항. 조정위원회의 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제117조제2항. 조정위원회의 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제117조제2항. 조정위원회의 조정 등 중 ‘60일 이내’. -/
abbrev bound117p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제117조제2항. 조정위원회의 조정 등 중 ‘30일 이내’. -/
abbrev bound117p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제117조제4항. 조정위원회의 조정 등 중 ‘15일 이내’. -/
abbrev bound117p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제118조제7항. 정비사업의 공공지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제2항. 정비사업관리시스템의 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation119p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제120조. 정비사업의 정보공개 중 ‘1회 이상’. -/
abbrev bound120 (times : Nat) : Prop :=
  times ≥ 1

/-- 제120조. 정비사업의 정보공개 중 ‘매년’의 주기. -/
abbrev annual120 (years : Nat) : Prop :=
  years = 1

/-- 제121조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem121 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제123조제1항. 재개발사업 등의 시행방식의 전환 중 ‘5분의 4 이상’. -/
abbrev ratio123p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제123조제2항. 재개발사업 등의 시행방식의 전환 중 ‘3분의 2 이상’. -/
abbrev ratio123p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제123조제2항. 재개발사업 등의 시행방식의 전환 중 ‘5분의 4 이상’. -/
abbrev ratio123p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 4 * base

/-- 제123조제5항. 재개발사업 등의 시행방식의 전환 중 ‘3분의 2 이상’. -/
abbrev ratio123p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제124조제1항. 관련 자료의 공개 등 중 ‘15일 이내’. -/
abbrev bound124p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제124조제4항. 관련 자료의 공개 등 중 ‘15일 이내’. -/
abbrev bound124p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제126조제2항. 도시ㆍ주거환경정비기금의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem126p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제126조제3항. 도시ㆍ주거환경정비기금의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem126p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제127조. 노후ㆍ불량주거지 개선계획의 수립 중 ‘5년마다’. -/
abbrev cycle127 (years : Nat) : Prop :=
  years = 5

/-- 제128조제2항. 권한의 위임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem128p2 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제132조제2항. 조합임원 등의 선임ㆍ선정 및 계약 체결 시 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제135조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem135 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제135조. 벌칙 중 ‘5년 이하’. -/
abbrev bound135 (years : Nat) : Prop :=
  years ≤ 5

/-- 제135조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount135 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제136조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem136 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제136조. 벌칙 중 ‘3년 이하’. -/
abbrev bound136 (years : Nat) : Prop :=
  years ≤ 3

/-- 제136조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount136 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제137조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem137 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제137조. 벌칙 중 ‘2년 이하’. -/
abbrev bound137 (years : Nat) : Prop :=
  years ≤ 2

/-- 제137조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount137 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제138조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem138p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제138조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound138p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제138조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount138p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제138조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount138p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제139조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare139 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제140조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem140p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제140조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount140p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제140조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem140p2 (item1 item2 item3 item3s2 item3s3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4

/-- 제140조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount140p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.HousingRedevelopment
