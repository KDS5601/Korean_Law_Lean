import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 포항지진의 진상조사 및 피해구제 등을 위한 특별법 -/

namespace KoreanLaw.Pohang

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«포항지진» : LegalTerm .pohang :=
  ⟨"포항지진", "제2조제1호", "“포항지진”이란 2017년 11월 15일과 2018년 2월 11일 경상북도 포항시에서 발생한 지열발전사업으로 촉발된 지진을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .pohang :=
  ⟨"피해자", "제2조제2호", "“피해자”란 다음 각 목의 어느 하나에 해당하는 자 중 제16조에 따라 포항지진으로 인하여 피해를 입었다고 인정받은 자를 말한다.\n가. 포항지진 당시 포항시에 거주하고 있던 자\n나. 포항지진 당시 포항시에서 사업장을 운영했거나 근로 활동, 학업 수행 등을 하고 있던 자\n다. 포항지진 당시 포항시에 동산ㆍ부동산을 소유했던 자\n라. 그 밖에 포항지진으로 인하여 피해를 입었다고 판단할 상당한 이유가 있는 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지열발전사업» : LegalTerm .pohang :=
  ⟨"지열발전사업", "제2조제3호", "“지열발전사업”이란 2010년부터 포항시 흥해읍에서 시행된 메가와트(MW)급 지열발전 상용화 기술개발사업을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«포항지진진상조사위원회» : Institution .pohang :=
  ⟨"포항지진진상조사위원회", "제5조제1항", .required, "포항지진의 발생원인과 책임소재 등에 관한 진상을 규명하기 위하여 국무총리 소속으로 포항지진진상조사위원회(이하 “진상조사위원회”라 한다)를 둔다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«포항지진피해구제심의위원회» : Institution .pohang :=
  ⟨"포항지진피해구제심의위원회", "제13조제1항", .optional, "국무총리는 포항지진의 피해자 구제 및 지원에 관한 업무를 수행하기 위하여 필요한 경우 포항지진피해구제심의위원회(이하 “심의위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«포항트라우마센터» : Institution .pohang :=
  ⟨"포항트라우마센터", "제22조제1항", .optional, "국가는 피해자와 포항지역 공동체의 특수성을 고려하여 피해자의 종합적인 정신건강관리를 위한 포항트라우마센터를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제1항. 심의위원회 위원장 호선과 인원. -/
abbrev panel (electedFromMembers : Prop) (seats chairs : Nat) : Prop :=
  seats = 9 ∧ chairs = 1 ∧ electedFromMembers

/-- 제36조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
진상조사위원회 및 심의위원회의 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 진상조사위원회의 구성 및 운영 중 ‘1년 이내’. -/
abbrev bound6p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조제3항. 진상조사위원회의 구성 및 운영 중 ‘3개월 이내’. -/
abbrev bound6p3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제1항. 각하결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 조사의 개시 중 ‘30일 이내’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제1항. 조사의 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제2항. 피해자 인정 신청 등 중 ‘1년 이내’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제2항. 피해자 인정 신청 등 중 ‘6개월 이내’. -/
abbrev bound16p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제3항. 피해자 인정 신청 등 중 ‘6개월 이내’. -/
abbrev bound16p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제5항. 피해자 인정 신청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의2제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound16s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조의2제2항. 재심의 중 ‘2개월 이내’. -/
abbrev bound16s2p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제33조제1항. 보고서의 작성과 제출 등 중 ‘1개월 이내’. -/
abbrev bound33p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제34조의2제2항. 소멸시효에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 부당이득의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제37조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound37p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Pohang
