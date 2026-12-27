import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항공ㆍ철도 사고조사에 관한 법률 -/

namespace KoreanLaw.AccidentInvestigation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«항공사고» : LegalTerm .accidentInvestigation :=
  ⟨"항공사고", "제2조제1항제1호", "“항공사고”란 「항공안전법」 제2조제6호에 따른 항공기사고, 같은 조 제7호에 따른 경량항공기사고 및 같은 조 제8호에 따른 초경량비행장치사고를 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«항공기준사고» : LegalTerm .accidentInvestigation :=
  ⟨"항공기준사고", "제2조제1항제2호", "“항공기준사고”란 「항공안전법」 제2조제9호에 따른 항공기준사고를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«항공사고등» : LegalTerm .accidentInvestigation :=
  ⟨"항공사고등", "제2조제1항제3호", "“항공사고등”이라 함은 제1호에 따른 항공사고 및 제2호에 따른 항공기준사고를 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«철도사고» : LegalTerm .accidentInvestigation :=
  ⟨"철도사고", "제2조제1항제6호", "“철도사고”란 철도(도시철도를 포함한다. 이하 같다)에서 철도차량 또는 열차의 운행 중에 사람의 사상이나 물자의 파손이 발생한 사고로서 다음 각 호의 어느 하나에 해당하는 사고를 말한다.\n가. 열차의 충돌 또는 탈선사고\n나. 철도차량 또는 열차에서 화재가 발생하여 운행을 중지시킨 사고\n다. 철도차량 또는 열차의 운행과 관련하여 3명 이상의 사상자가 발생한 사고\n라. 철도차량 또는 열차의 운행과 관련하여 5천만원 이상의 재산피해가 발생한 사고"⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«사고조사» : LegalTerm .accidentInvestigation :=
  ⟨"사고조사", "제2조제1항제7호", "“사고조사”란 항공사고등 및 철도사고(이하 “항공ㆍ철도사고등”이라 한다)와 관련된 정보ㆍ자료 등의 수집ㆍ분석 및 원인규명과 항공ㆍ철도안전에 관한 안전권고 등 항공ㆍ철도사고등의 예방을 목적으로 제4조에 따른 항공ㆍ철도사고조사위원회가 수행하는 과정 및 활동을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«항공ㆍ철도사고조사위원회» : Institution .accidentInvestigation :=
  ⟨"항공ㆍ철도사고조사위원회", "제4조제1항", .required, "항공ㆍ철도사고등의 원인규명과 예방을 위한 사고조사를 독립적으로 수행하기 위하여 국무총리 소속으로 항공ㆍ철도사고조사위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .accidentInvestigation :=
  ⟨"분과위원회", "제13조제1항", .optional, "위원회는 사고조사 내용을 효율적으로 심의하기 위하여 분과위원회를 둘 수 있다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«전문위원회» : Institution .accidentInvestigation :=
  ⟨"전문위원회", "제14조제1항", .optional, "위원회는 그 소관 사무의 실무적인 자문이나 심의ㆍ의결 사항에 관한 사전검토를 위하여 필요한 경우 위원회 소속으로 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조의2제2항. 보고서 공표 의무에 대한 비공개 예외는 상당한 이유와 위원회 의결을 모두 요구한다. -/
abbrev publication (published substantialReason resolution : Prop) : Prop :=
  published ∨ (substantialReason ∧ resolution)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용범위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제2항. 적용범위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 위원회의 구성 중 ‘11인 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제7조. 위원의 자격요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제7조제1호. 위원의 자격요건 중 ‘10년 이상’. -/
abbrev bound7i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제2호. 위원의 자격요건 중 ‘5년 이상’. -/
abbrev bound7i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제3호. 위원의 자격요건 중 ‘2년 이상’. -/
abbrev bound7i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제7조제4호. 위원의 자격요건 중 ‘10년 이상’. -/
abbrev bound7i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제5호. 위원의 자격요건 중 ‘10년 이상’. -/
abbrev bound7i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제6호. 위원의 자격요건 중 ‘10년 이상’. -/
abbrev bound7i6 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제7호. 위원의 자격요건 중 ‘10년 이상’. -/
abbrev bound7i7 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item3s2 item4 item4s2 item4s3 item4s4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item6 ∨ item7

/-- 제8조제1항제4호의2. 위원의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount8p1i4s2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제8조제1항제7호. 위원의 결격사유 중 ‘3년 이내’. -/
abbrev bound8p1i7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제8조제1항제7호. 위원의 결격사유 중 ‘1천만원 이상’(원 단위). -/
abbrev amount8p1i7 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제8조제3항. 위원의 결격사유 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제1항제6호. 위원의 제척ㆍ기피ㆍ회피 중 ‘3년 이내’. -/
abbrev bound15p1i6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제2항. 안전권고 등 중 ‘90일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제29조의2제1항. 연차보고서 중 ‘3개월 이내’. -/
abbrev bound29s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제34조. 벌칙적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 사고조사방해의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조. 사고조사방해의 죄 중 ‘3년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조. 사고조사방해의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조. 비밀누설의 죄 중 ‘2년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조. 비밀누설의 죄 중 ‘5년 이하’. -/
abbrev bound36n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조. 비밀누설의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조의2. 사고발생 통보 위반의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount36s2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount38p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.AccidentInvestigation
