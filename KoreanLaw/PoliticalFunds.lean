import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정치자금법 -/

namespace KoreanLaw.PoliticalFunds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제3항. 정의 선언. -/
def «정의».«사적 경비» : LegalTerm .politicalFunds :=
  ⟨"사적 경비", "제2조제3항", "정치자금은 정치활동을 위하여 소요되는 경비로만 지출하여야 하며, 사적 경비로 지출하거나 부정한 용도로 지출하여서는 아니된다. 이 경우 “사적 경비”라 함은 다음 각 호의 어느 하나의 용도로 사용하는 경비를 말한다.\n1. 가계의 지원ㆍ보조\n2. 개인적인 채무의 변제 또는 대여\n3. 향우회ㆍ동창회ㆍ종친회, 산악회 등 동호인회, 계모임 등 개인간의 사적 모임의 회비 그 밖의 지원경비\n4. 개인적인 여가 또는 취미활동에 소요되는 비용"⟩

/-- 제3조제1호. 정의 선언. -/
def «정의».«정치자금» : LegalTerm .politicalFunds :=
  ⟨"정치자금", "제3조제1호", "정치자금의 종류는 다음 각 목과 같다.\n가. 당비\n나. 후원금\n다. 기탁금\n라. 보조금\n마. 정당의 당헌ㆍ당규 등에서 정한 부대수입\n바. 정치활동을 위하여 정당(중앙당창당준비위원회를 포함한다), 「공직선거법」에 따른 후보자가 되려는 사람, 후보자 또는 당선된 사람, 후원회ㆍ정당의 간부 또는 유급사무직원, 그 밖에 정치활동을 하는 사람에게 제공되는 금전이나 유가증권 또는 그 밖의 물건\n사. 바목에 열거된 사람(정당 및 중앙당창당준비위원회를 포함한다)의 정치활동에 소요되는 비용"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«기부» : LegalTerm .politicalFunds :=
  ⟨"기부", "제3조제2호", "“기부”라 함은 정치활동을 위하여 개인 또는 후원회 그 밖의 자가 정치자금을 제공하는 일체의 행위를 말한다. 이 경우 제3자가 정치활동을 하는 자의 정치활동에 소요되는 비용을 부담하거나 지출하는 경우와 금품이나 시설의 무상대여, 채무의 면제ㆍ경감 그 밖의 이익을 제공하는 행위 등은 이를 기부로 본다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«당비» : LegalTerm .politicalFunds :=
  ⟨"당비", "제3조제3호", "“당비”라 함은 명목여하에 불구하고 정당의 당헌ㆍ당규 등에 의하여 정당의 당원이 부담하는 금전이나 유가증권 그 밖의 물건을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«후원금» : LegalTerm .politicalFunds :=
  ⟨"후원금", "제3조제4호", "“후원금”이라 함은 이 법의 규정에 의하여 후원회에 기부하는 금전이나 유가증권 그 밖의 물건을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«기탁금» : LegalTerm .politicalFunds :=
  ⟨"기탁금", "제3조제5호", "“기탁금”이라 함은 정치자금을 정당에 기부하고자 하는 개인이 이 법의 규정에 의하여 선거관리위원회에 기탁하는 금전이나 유가증권 그 밖의 물건을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«보조금» : LegalTerm .politicalFunds :=
  ⟨"보조금", "제3조제6호", "“보조금”이라 함은 정당의 보호ㆍ육성을 위하여 국가가 정당에 지급하는 금전이나 유가증권을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«후원회» : LegalTerm .politicalFunds :=
  ⟨"후원회", "제3조제7호", "“후원회”라 함은 이 법의 규정에 의하여 정치자금의 기부를 목적으로 설립ㆍ운영되는 단체로서 관할 선거관리위원회에 등록된 단체를 말한다."⟩

/-- 제3조제8호가목. 정의 선언. -/
def «정의».«공직선거» : LegalTerm .politicalFunds :=
  ⟨"공직선거", "제3조제8호가목", "“공직선거”라 함은 「공직선거법」 제2조(적용범위)의 규정에 의한 선거를 말한다."⟩

/-- 제3조제8호나목. 정의 선언. -/
def «정의».«공직선거의 후보자» : LegalTerm .politicalFunds :=
  ⟨"공직선거의 후보자", "제3조제8호나목", "“공직선거의 후보자”라 함은 「공직선거법」 제49조(후보자등록 등)의 규정에 의하여 관할 선거구선거관리위원회에 등록된 자를 말한다."⟩

/-- 제3조제8호다목. 정의 선언. -/
def «정의».«공직선거의 예비후보자» : LegalTerm .politicalFunds :=
  ⟨"공직선거의 예비후보자", "제3조제8호다목", "“공직선거의 예비후보자”라 함은 「공직선거법」 제60조의2(예비후보자등록)의 규정에 의하여 관할 선거구선거관리위원회에 등록된 자를 말한다."⟩

/-- 제3조제8호라목. 정의 선언. -/
def «정의».«비례대표지방의회의원» : LegalTerm .politicalFunds :=
  ⟨"비례대표지방의회의원", "제3조제8호라목", "“비례대표지방의회의원”이라 함은 비례대표시ㆍ도의회의원 및 비례대표자치구ㆍ시ㆍ군의회의원을 말한다."⟩

/-- 제3조제8호마목. 정의 선언. -/
def «정의».«정당선거사무소» : LegalTerm .politicalFunds :=
  ⟨"정당선거사무소", "제3조제8호마목", "“정당선거사무소”라 함은 「공직선거법」 제61조의2(정당선거사무소의 설치)의 규정에 의한 정당선거사무소를 말한다."⟩

/-- 제3조제8호바목. 정의 선언. -/
def «정의».«선거사무소» : LegalTerm .politicalFunds :=
  ⟨"선거사무소", "제3조제8호바목", "“선거사무소”ㆍ“선거연락소”라 함은 각각 「공직선거법」 제63조(선거운동기구 및 선거사무관계자의 신고)의 규정에 의한 선거사무소ㆍ선거연락소를 말한다."⟩

/-- 제3조제8호바목. 정의 선언. -/
def «정의».«선거연락소» : LegalTerm .politicalFunds :=
  ⟨"선거연락소", "제3조제8호바목", "“선거사무소”ㆍ“선거연락소”라 함은 각각 「공직선거법」 제63조(선거운동기구 및 선거사무관계자의 신고)의 규정에 의한 선거사무소ㆍ선거연락소를 말한다."⟩

/-- 제3조제8호사목. 정의 선언. -/
def «정의».«선거사무장» : LegalTerm .politicalFunds :=
  ⟨"선거사무장", "제3조제8호사목", "“선거사무장”ㆍ“선거연락소장”이라 함은 각각 「공직선거법」 제63조의 규정에 의한 선거사무장ㆍ선거연락소장을 말한다."⟩

/-- 제3조제8호사목. 정의 선언. -/
def «정의».«선거연락소장» : LegalTerm .politicalFunds :=
  ⟨"선거연락소장", "제3조제8호사목", "“선거사무장”ㆍ“선거연락소장”이라 함은 각각 「공직선거법」 제63조의 규정에 의한 선거사무장ㆍ선거연락소장을 말한다."⟩

/-- 제3조제8호아목. 정의 선언. -/
def «정의».«선거비용» : LegalTerm .politicalFunds :=
  ⟨"선거비용", "제3조제8호아목", "“선거비용”이라 함은 「공직선거법」 제119조(선거비용 등의 정의)의 규정에 의한 선거비용을 말한다."⟩

/-- 제3조제8호자목. 정의 선언. -/
def «정의».«선거비용제한액» : LegalTerm .politicalFunds :=
  ⟨"선거비용제한액", "제3조제8호자목", "“선거비용제한액”이라 함은 「공직선거법」 제122조(선거비용제한액의 공고)의 규정에 의하여 관할 선거구선거관리위원회가 공고한 당해 선거(선거구가 있는 때에는 그 선거구)의 선거비용제한액을 말한다."⟩

/-- 제13조제2항. 정의 선언. -/
def «정의».«공직선거가 있는 연도» : LegalTerm .politicalFunds :=
  ⟨"공직선거가 있는 연도", "제13조제2항", "제1항에서 “공직선거가 있는 연도”라 함은 당해 선거의 선거일이 속하는 연도를 말한다."⟩

/-- 제37조제2항제1호. 정의 선언. -/
def «정의».«수입의 상세내역» : LegalTerm .politicalFunds :=
  ⟨"수입의 상세내역", "제37조제2항제1호", "“수입의 상세내역”이라 함은 수입의 일자ㆍ금액과 제공한 자의 성명ㆍ생년월일ㆍ주소ㆍ직업 및 전화번호 그 밖의 명세를 말한다."⟩

/-- 제37조제2항제2호. 정의 선언. -/
def «정의».«지출의 상세내역» : LegalTerm .politicalFunds :=
  ⟨"지출의 상세내역", "제37조제2항제2호", "“지출의 상세내역”이라 함은 지출의 일자ㆍ금액ㆍ목적과 지출을 받은 자의 성명ㆍ생년월일ㆍ주소ㆍ직업 및 전화번호를 말한다. 이 경우 선거운동을 위한 인쇄물ㆍ시설물 그 밖에 물품ㆍ장비 등을 시중의 통상적인 거래가격보다 현저히 싼 값 또는 무상으로 사용한 경우에는 회계책임자가 중앙선거관리위원회규칙으로 정하는 시중의 통상적인 거래가격 또는 임차가격에 상당하는 가액을 계상한 금액을 지출금액으로 처리한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제2항. 중앙선관위의 기탁금 배분·지급 시 1회 금액과 제22조제3항 후단의 비공개 조건. -/
abbrev donorDisclosure (distributing nondisclosure disclosed : Prop) (singleWon : Nat) : Prop :=
  distributing ∧ singleWon > 3_000_000 ∧ ¬nondisclosure → disclosed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3항. 기본원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제2항. 당비영수증 중 ‘1만원 이하’(원 단위). -/
abbrev amount5p2 (won : Nat) : Prop :=
  won ≤ 10000

/-- 제7조제1항. 후원회의 등록신청 등 중 ‘14일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제3항. 후원회의 등록신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항. 후원회의 등록신청 등 중 ‘14일 이내’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제4항. 후원회의 등록신청 등 중 ‘14일 이내’. -/
abbrev bound7p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제5항. 후원회의 등록신청 등 중 ‘7일 이내’. -/
abbrev bound7p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조제3항. 후원인의 기부한도 등 중 ‘10만원 이하’(원 단위). -/
abbrev amount11p3 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제11조제3항. 후원인의 기부한도 등 중 ‘120만원 이하’(원 단위). -/
abbrev amount11p3n2 (won : Nat) : Prop :=
  won ≤ 1200000

/-- 제15조제2항. 후원금 모금 등의 고지ㆍ광고 중 ‘4회 이내’. -/
abbrev bound15p2 (times : Nat) : Prop :=
  times ≤ 4

/-- 제15조제2항. 후원금 모금 등의 고지ㆍ광고 중 ‘4회 이내’. -/
abbrev bound15p2n2 (times : Nat) : Prop :=
  times ≤ 4

/-- 제16조제2항. 정치자금영수증과의 교환에 의한 모금 중 ‘30일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제3항. 정치자금영수증 중 ‘10만원 미만’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won < 100000

/-- 제17조제3항. 정치자금영수증 중 ‘10만원 미만’(원 단위). -/
abbrev amount17p3n2 (won : Nat) : Prop :=
  won < 100000

/-- 제17조제4항. 정치자금영수증 중 ‘1만원 이하’(원 단위). -/
abbrev amount17p4 (won : Nat) : Prop :=
  won ≤ 10000

/-- 제17조제5항. 정치자금영수증 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제5항제3호. 정치자금영수증 중 ‘1만원 이하’(원 단위). -/
abbrev amount17p5i3 (won : Nat) : Prop :=
  won ≤ 10000

/-- 제17조제10항. 정치자금영수증 중 ‘매년’의 주기. -/
abbrev annual17p10 (years : Nat) : Prop :=
  years = 1

/-- 제18조. 불법후원금의 반환 중 ‘30일 이내’. -/
abbrev bound18 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제2항. 후원회의 해산 등 중 ‘14일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제3항. 후원회의 해산 등 중 ‘14일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제19조제4항. 후원회의 해산 등 중 ‘14일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제25조제1항. 보조금의 계상 중 ‘매년’의 주기. -/
abbrev annual25p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조제3항. 보조금의 계상 중 ‘매년’의 주기. -/
abbrev annual25p3 (years : Nat) : Prop :=
  years = 1

/-- 제25조제4항. 보조금의 계상 중 ‘2일 이내’. -/
abbrev bound25p4 (days : Nat) : Prop :=
  days ≤ 2

/-- 제25조제4항. 보조금의 계상 중 ‘매년’의 주기. -/
abbrev annual25p4 (years : Nat) : Prop :=
  years = 1

/-- 제26조제2항제1호. 공직후보자 여성추천보조금 중 ‘100분의 40 이상’. -/
abbrev ratio26p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제26조제2항제2호. 공직후보자 여성추천보조금 중 ‘100분의 30 이상’. -/
abbrev ratio26p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제26조제2항제2호. 공직후보자 여성추천보조금 중 ‘100분의 40 미만’. -/
abbrev ratio26p2i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 40 * base

/-- 제26조제2항제3호. 공직후보자 여성추천보조금 중 ‘100분의 20 이상’. -/
abbrev ratio26p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제26조제2항제3호. 공직후보자 여성추천보조금 중 ‘100분의 30 미만’. -/
abbrev ratio26p2i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 30 * base

/-- 제26조제2항제4호. 공직후보자 여성추천보조금 중 ‘100분의 10 이상’. -/
abbrev ratio26p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제26조제2항제4호. 공직후보자 여성추천보조금 중 ‘100분의 20 미만’. -/
abbrev ratio26p2i4n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 20 * base

/-- 제26조제3항. 공직후보자 여성추천보조금 중 ‘2일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제26조의2제2항제1호. 공직후보자 장애인추천보조금 중 ‘100분의 5 이상’. -/
abbrev ratio26s2p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제26조의2제2항제2호. 공직후보자 장애인추천보조금 중 ‘100분의 3 이상’. -/
abbrev ratio26s2p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제26조의2제2항제2호. 공직후보자 장애인추천보조금 중 ‘100분의 5 미만’. -/
abbrev ratio26s2p2i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 5 * base

/-- 제26조의2제2항제3호. 공직후보자 장애인추천보조금 중 ‘100분의 1 이상’. -/
abbrev ratio26s2p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제26조의2제2항제3호. 공직후보자 장애인추천보조금 중 ‘100분의 3 미만’. -/
abbrev ratio26s2p2i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 3 * base

/-- 제26조의2제3항. 공직후보자 장애인추천보조금 중 ‘2일 이내’. -/
abbrev bound26s2p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제26조의3제1항. 공직후보자 청년추천보조금 중 ‘39세 이하’. -/
abbrev bound26s3p1 (age : Nat) : Prop :=
  age ≤ 39

/-- 제26조의3제2항제1호. 공직후보자 청년추천보조금 중 ‘100분의 20 이상’. -/
abbrev ratio26s3p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제26조의3제2항제2호. 공직후보자 청년추천보조금 중 ‘100분의 15 이상’. -/
abbrev ratio26s3p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제26조의3제2항제2호. 공직후보자 청년추천보조금 중 ‘100분의 20 미만’. -/
abbrev ratio26s3p2i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 20 * base

/-- 제26조의3제2항제3호. 공직후보자 청년추천보조금 중 ‘100분의 10 이상’. -/
abbrev ratio26s3p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제26조의3제2항제3호. 공직후보자 청년추천보조금 중 ‘100분의 15 미만’. -/
abbrev ratio26s3p2i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 15 * base

/-- 제26조의3제3항. 공직후보자 청년추천보조금 중 ‘2일 이내’. -/
abbrev bound26s3p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제27조제2항. 보조금의 배분 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항제1호. 보조금의 배분 중 ‘100분의 2 이상’. -/
abbrev ratio27p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 2 * base

/-- 제27조제2항제3호. 보조금의 배분 중 ‘100분의 2 이상’. -/
abbrev ratio27p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 2 * base

/-- 제28조제2항. 보조금의 용도제한 등 중 ‘100분의 30 이상’. -/
abbrev ratio28p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제28조제2항. 보조금의 용도제한 등 중 ‘100분의 10 이상’. -/
abbrev ratio28p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제28조제2항. 보조금의 용도제한 등 중 ‘100분의 10 이상’. -/
abbrev ratio28p2n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제28조제2항. 보조금의 용도제한 등 중 ‘100분의 5 이상’. -/
abbrev ratio28p2n4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제32조. 특정행위와 관련한 기부의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제1항. 회계책임자의 변경신고 등 중 ‘14일 이내’. -/
abbrev bound35p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제38조제2항. 정당의 회계처리 중 각 호의 결합(모두). -/
abbrev allItems38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제40조제1항제4호. 회계보고 중 ‘매년’의 주기. -/
abbrev annual40p1i4 (years : Nat) : Prop :=
  years = 1

/-- 제40조제2항. 회계보고 중 ‘14일 이내’. -/
abbrev bound40p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제42조제1항. 회계보고서 등의 열람 및 사본교부 중 ‘7일 이내’. -/
abbrev bound42p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제42조제7항. 회계보고서 등의 열람 및 사본교부 중 ‘60일 이내’. -/
abbrev bound42p7 (days : Nat) : Prop :=
  days ≤ 60

/-- 제42조제8항. 회계보고서 등의 열람 및 사본교부 중 ‘7일 이내’. -/
abbrev bound42p8 (days : Nat) : Prop :=
  days ≤ 7

/-- 제45조제1항. 정치자금부정수수죄 중 ‘5년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조제1항. 정치자금부정수수죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제2항. 정치자금부정수수죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제45조제2항. 정치자금부정수수죄 중 ‘5년 이하’. -/
abbrev bound45p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조제2항. 정치자금부정수수죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조. 각종 제한규정위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조. 각종 제한규정위반죄 중 ‘3년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조. 각종 제한규정위반죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제47조제1항. 각종 의무규정위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제47조제1항. 각종 의무규정위반죄 중 ‘2년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제47조제1항. 각종 의무규정위반죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제47조제2항. 각종 의무규정위반죄 중 ‘1년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조제2항. 각종 의무규정위반죄 중 ‘200만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제48조. 감독의무해태죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조. 감독의무해태죄 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제49조제1항. 선거비용관련 위반행위에 관한 벌칙 중 ‘5년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조제1항. 선거비용관련 위반행위에 관한 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조제2항. 선거비용관련 위반행위에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제49조제2항. 선거비용관련 위반행위에 관한 벌칙 중 ‘2년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조제2항. 선거비용관련 위반행위에 관한 벌칙 중 ‘400만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제49조제3항. 선거비용관련 위반행위에 관한 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제3항. 선거비용관련 위반행위에 관한 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount49p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제50조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제51조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제51조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제51조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제54조제2항. 정치자금범죄 신고자에 대한 포상금 지급 중 ‘30일 이내’. -/
abbrev bound54p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제58조제1항. 후보자의 반환기탁금 및 보전비용의 처리 중 ‘20일 이내’. -/
abbrev bound58p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제59조제2항. 조세의 감면 중 ‘120만원 이하’(원 단위). -/
abbrev amount59p2 (won : Nat) : Prop :=
  won ≤ 1200000

/-- 제61조제2항. 정치자금 모금을 위한 방송광고 중 ‘1회 이상’. -/
abbrev bound61p2 (times : Nat) : Prop :=
  times ≥ 1

end KoreanLaw.PoliticalFunds
