import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 축산자조금의 조성 및 운용에 관한 법률 -/

namespace KoreanLaw.LivestockCheckoff

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«축산물» : LegalTerm .livestockCheckoff :=
  ⟨"축산물", "제2조제1호", "“축산물”이란 소, 돼지, 닭 등에서 생산된 식육, 젖, 알과 그 밖에 농림축산식품부령으로 정하는 가축의 생산물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«축산업자» : LegalTerm .livestockCheckoff :=
  ⟨"축산업자", "제2조제2호", "“축산업자”란 국내에서 축산물을 생산하거나 그 축산물을 생산하기 위한 가축을 사육하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«축산단체» : LegalTerm .livestockCheckoff :=
  ⟨"축산단체", "제2조제3호", "“축산단체”란 「민법」 제32조에 따라 설립된 비영리법인으로서 축산업자의 전부 또는 일부를 회원으로 하는 전국단위의 단체와 「농업협동조합법」 제121조에 따라 설립된 농업협동조합중앙회(농협경제지주회사를 포함한다. 이하 같다)를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«축산자조금» : LegalTerm .livestockCheckoff :=
  ⟨"축산자조금", "제2조제4호", "“축산자조금(畜産自助金)”이란 축산물의 안전성을 제고하고 소비를 촉진하는 등 축산업의 발전을 도모하기 위하여 축산업자가 납부하는 금액을 주요 재원으로 하여 조성ㆍ운용되는 자금을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«의무축산자조금» : LegalTerm .livestockCheckoff :=
  ⟨"의무축산자조금", "제2조제5호", "“의무축산자조금”이란 축산업자가 의무적으로 납부하는 자금(이하 “의무거출금”이라 한다)을 주요 재원으로 설치된 축산자조금을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임의축산자조금» : LegalTerm .livestockCheckoff :=
  ⟨"임의축산자조금", "제2조제6호", "“임의축산자조금”이란 축산업자가 자발적으로 납부하는 자금(이하 “임의거출금”이라 한다)을 주요 재원으로 설치된 축산자조금을 말한다."⟩

/-- 제14조. 설치 선언. -/
def «설치».«의무자조금관리위원회» : Institution .livestockCheckoff :=
  ⟨"의무자조금관리위원회", "제14조", .required, "의무자조금을 설치한 축산단체는 의무자조금의 효과적인 운용을 위하여 의무자조금관리위원회(이하 “관리위원회”라 한다)를 둔다."⟩

/-- 제26조. 설치 선언. -/
def «설치».«임의자조금위원회» : Institution .livestockCheckoff :=
  ⟨"임의자조금위원회", "제26조", .required, "임의자조금을 설치한 축산단체는 다음 각 호의 사항을 심의하기 위하여 임의자조금위원회(이하 “위원회”라 한다)를 둔다.\n1. 임의거출금의 금액\n2. 임의자조금의 폐지\n3. 임의자조금의 운용계획 수립ㆍ변경과 결산\n4. 그 밖에 위원장이 중요하다고 인정하여 위원회의 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제7항. 관리위원회의 구성 등의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 의무자조금의 설치 중 ‘3분의 2 이상’. -/
abbrev ratio5p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제5조제1항. 의무자조금의 설치 중 ‘3분의 2 이상’. -/
abbrev ratio5p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제5조제2항. 의무자조금의 설치 중 ‘10일 이내’. -/
abbrev bound5p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조제3항. 대의원의 선출 등 중 ‘30명 이상 250명 이하’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≥ 30 ∧ people ≤ 250

/-- 제8조제4항. 대의원의 선출 등 중 ‘3분의 2 이상’. -/
abbrev ratio8p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제8조제5항제2호. 대의원의 선출 등 중 ‘2명 이상’. -/
abbrev bound8p5i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제8조제6항. 대의원의 선출 등 중 ‘1년 이내’. -/
abbrev bound8p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제1항. 대의원의 보궐선거 중 ‘1년 미만’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years < 1

/-- 제11조제1항. 대의원회의 구성 중 ‘2명 이상 5명 이하’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≥ 2 ∧ people ≤ 5

/-- 제12조제2항. 대의원회의 운영 중 ‘1개월 이내’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조제2항. 대의원회의 운영 중 ‘4분의 1 이상’. -/
abbrev ratio12p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제12조제3항. 대의원회의 운영 중 ‘3분의 2 이상’. -/
abbrev ratio12p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조제3항. 대의원회의 운영 중 ‘3분의 2 이상’. -/
abbrev ratio12p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제13조제4호. 대의원회의 직무 중 ‘10분의 2 이하’. -/
abbrev ratio13i4 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 2 * base

/-- 제15조제1항. 관리위원회의 구성 등 중 ‘17명 이상 25명 이하’. -/
abbrev bound15p1 (people : Nat) : Prop :=
  people ≥ 17 ∧ people ≤ 25

/-- 제15조제7항. 관리위원회의 구성 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes15p7 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제18조제1항. 의무거출금의 납부 중 ‘30일 이내’. -/
abbrev bound18p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제5항. 의무자조금의 운용 및 관리 중 ‘10분의 2 이하’. -/
abbrev ratio21p5 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 2 * base

/-- 제22조제1항. 관리위원회 위원장의 해임 중 ‘4분의 1 이상’. -/
abbrev ratio22p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제23조제1항. 의무자조금의 폐지 중 ‘10분의 1 이상’. -/
abbrev ratio23p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제23조제1항. 의무자조금의 폐지 중 ‘4분의 1 이상’. -/
abbrev ratio23p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제23조제2항. 의무자조금의 폐지 중 ‘60일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제23조제3항. 의무자조금의 폐지 중 ‘2분의 1 이상’. -/
abbrev ratio23p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제23조제5항. 의무자조금의 폐지 중 ‘10일 이내’. -/
abbrev bound23p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조제6항. 의무자조금의 폐지 중 ‘10일 이내’. -/
abbrev bound23p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제24조. 임의자조금의 설치 중 ‘100분의 5 이상’. -/
abbrev ratio24 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제27조제1항. 위원회의 구성 및 운영 중 ‘15명 이하’. -/
abbrev bound27p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제27조제5항. 위원회의 구성 및 운영 중 ‘3분의 2 이상’. -/
abbrev ratio27p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제5항. 위원회의 구성 및 운영 중 ‘3분의 2 이상’. -/
abbrev ratio27p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제5항. 위원회의 구성 및 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes27p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제29조제1항. 임의자조금의 폐지 중 ‘100분의 5 이상’. -/
abbrev ratio29p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제33조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제34조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare34 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제35조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제35조제2항제1호. 과태료 중 ‘30일 이내’. -/
abbrev bound35p2i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제2항제2호. 과태료 중 ‘30일 이내’. -/
abbrev bound35p2i2 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.LivestockCheckoff
