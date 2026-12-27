import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 어선안전조업 및 어선원의 안전ㆍ보건 증진 등에 관한 법률 -/

namespace KoreanLaw.FishingSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«어선» : LegalTerm .fishingSafety :=
  ⟨"어선", "제2조제1호", "“어선”이란 「어선법」 제2조제1호 각 목의 어느 하나에 해당하는 선박을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«어선원» : LegalTerm .fishingSafety :=
  ⟨"어선원", "제2조제1호의2", "“어선원”이란 어선에서 근로를 제공하기 위하여 고용된 사람을 말한다."⟩

/-- 제2조제1호의3. 정의 선언. -/
def «정의».«어선원재해» : LegalTerm .fishingSafety :=
  ⟨"어선원재해", "제2조제1호의3", "“어선원재해”란 어선원이 어로 작업 또는 그 밖의 업무로 인하여 사망 또는 부상하거나 질병에 걸리는 것을 말한다."⟩

/-- 제2조제1호의4. 정의 선언. -/
def «정의».«어선원중대재해» : LegalTerm .fishingSafety :=
  ⟨"어선원중대재해", "제2조제1호의4", "“어선원중대재해”란 어선원재해 중 사망 등 재해 정도가 심하거나 다수의 재해어선원이 발생한 경우로서 해양수산부령으로 정하는 어선원재해를 말한다."⟩

/-- 제2조제1호의5. 정의 선언. -/
def «정의».«어선소유자» : LegalTerm .fishingSafety :=
  ⟨"어선소유자", "제2조제1호의5", "“어선소유자”란 어선을 사용하여 실질적으로 어업을 경영하는 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«조업» : LegalTerm .fishingSafety :=
  ⟨"조업", "제2조제2호", "“조업”이란 해상에서 어선ㆍ어구를 사용하여 수산동식물을 포획ㆍ채취하는 행위와 이를 목적으로 어구 등 시설물을 설치하는 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«조업한계선» : LegalTerm .fishingSafety :=
  ⟨"조업한계선", "제2조제3호", "“조업한계선”이란 조업을 할 수 있는 동해 및 서해의 북쪽한계선으로서 대통령령으로 정하는 선을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«특정해역» : LegalTerm .fishingSafety :=
  ⟨"특정해역", "제2조제4호", "“특정해역”이란 동해 및 서해의 조업한계선 이남(以南)해역 중 어선의 조업과 항행이 제한된 해역으로서 대통령령으로 정하는 범위의 해역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«조업자제선» : LegalTerm .fishingSafety :=
  ⟨"조업자제선", "제2조제5호", "“조업자제선”이란 조업자제해역의 동해 및 서해의 북쪽한계선으로서 대통령령으로 정하는 선을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«조업자제해역» : LegalTerm .fishingSafety :=
  ⟨"조업자제해역", "제2조제6호", "“조업자제해역”이란 북한 및 러시아 등의 배타적 경제수역(EEZ)과 인접한 동해특정해역의 이동(以東)해역 및 서해특정해역의 이서(以西)해역 중 어선의 조업과 항행이 제한된 해역으로서 대통령령으로 정하는 범위의 해역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«일반해역» : LegalTerm .fishingSafety :=
  ⟨"일반해역", "제2조제7호", "“일반해역”이란 「원양산업발전법」 제2조제10호에 따른 해외수역을 제외한 해역 중 특정해역 및 조업자제해역을 제외한 모든 해역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«항포구» : LegalTerm .fishingSafety :=
  ⟨"항포구", "제2조제8호", "“항포구”란 어선이 조업 또는 항행 등을 위하여 출항 또는 입항(이하 “출입항”이라 한다)하는 항구 또는 포구를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«신고기관» : LegalTerm .fishingSafety :=
  ⟨"신고기관", "제2조제9호", "“신고기관”이란 어선의 출입항 신고업무를 담당하는 해양경찰서 소속 파출소, 출장소 및 해양경찰서장이 민간인으로 하여금 출입항 신고업무를 대행하게 하는 대행신고소를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«교신가입» : LegalTerm .fishingSafety :=
  ⟨"교신가입", "제2조제10호", "“교신가입”이란 무선설비가 설치된 어선의 선주가 「전파법」 제19조에 따라 무선국 개설허가를 받고 어선안전조업본부에 가입하는 것을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«조업보호본부» : Institution .fishingSafety :=
  ⟨"조업보호본부", "제18조제1항", .optional, "해양경찰청장은 특정해역의 조업보호에 관한 다음 각 호의 사무를 처리하기 위하여 해양경찰관서에 조업보호본부를 설치ㆍ운영할 수 있다.\n1. 조업보호를 위한 경비 및 단속\n2. 어선의 출입항 및 출어등록의 현황 파악과 출어선(出漁船)의 동태 파악\n3. 해양사고 구조\n4. 조업을 하는 자의 위법행위의 적발ㆍ처리 및 관계 기관 통보\n5. 특정해역에 출입하는 어획물운반선의 통제"⟩

/-- 제19조제3항. 설치 선언. -/
def «설치».«어선안전조업본부» : Institution .fishingSafety :=
  ⟨"어선안전조업본부", "제19조제3항", .optional, "중앙회는 제2항에 따른 위탁 사무를 수행하기 위해 어선안전조업본부(이하 “안전본부”라 한다)을 설치ㆍ운영할 수 있다."⟩

/-- 제36조제1항. 설치 선언. -/
def «설치».«어선안전보건위원회» : Institution .fishingSafety :=
  ⟨"어선안전보건위원회", "제36조제1항", .required, "어선소유자는 어선원의 안전 및 보건에 관한 중요 사항을 심의ㆍ의결하기 위하여 어선안전보건위원회를 구성ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 어선안전 등에 관한 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 어선안전 등에 관한 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 어선안전 등에 관한 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제31조제1항. 안전조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 보건조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 어선안전보건개선계획의 수립ㆍ시행 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제49조제1항. 행정처분 중 ‘3개월 이내’. -/
abbrev bound49p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제49조제2항. 행정처분 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation49p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제52조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제52조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제52조제2항. 벌칙 중 ‘5년 이내’. -/
abbrev bound52p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제53조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제53조. 벌칙 중 ‘5년 이하’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 5

/-- 제53조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount53 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제54조. 벌칙 중 ‘3년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제55조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제55조. 벌칙 중 ‘1년 이하’. -/
abbrev bound55 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount55 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제56조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제57조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare57 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제57조제1호. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount57i1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제58조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제58조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제58조제4항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount58p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제58조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제58조제5항. 과태료 중 ‘3백만원 이하’(원 단위). -/
abbrev amount58p5 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제58조제6항. 과태료 중 ‘2백만원 이하’(원 단위). -/
abbrev amount58p6 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.FishingSafety
