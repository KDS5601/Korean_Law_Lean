import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지뢰의 제거 등 지뢰대응활동에 관한 법률 -/

namespace KoreanLaw.Demining

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지뢰» : LegalTerm .demining :=
  ⟨"지뢰", "제2조제1호", "\"지뢰\"란 「지뢰 등 특정 재래식무기 사용 및 이전의 규제에 관한 법률」 제2조제1호에 따른 지뢰를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«불발탄» : LegalTerm .demining :=
  ⟨"불발탄", "제2조제2호", "\"불발탄\"이란 투하, 발사 등의 형태로 사용된 것으로서 폭발하지 아니하고 불안정한 상태로 남아 있는 탄약을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부비트랩» : LegalTerm .demining :=
  ⟨"부비트랩", "제2조제3호", "\"부비트랩\"이란 「지뢰 등 특정 재래식무기 사용 및 이전의 규제에 관한 법률」 제2조제4호에 따른 부비트랩을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제거» : LegalTerm .demining :=
  ⟨"제거", "제2조제4호", "\"제거\"란 지뢰, 불발탄, 유기탄(遺棄彈), 부비트랩 및 「지뢰 등 특정 재래식무기 사용 및 이전의 규제에 관한 법률」 제2조제5호에 따른 그 밖의 장치(이하 \"지뢰등\"이라 한다)가 있는 위치에서 지뢰등을 없애는 것으로서 다음 각 목의 어느 하나에 해당하는 방법으로 처리하는 것을 말한다.\n가. 지뢰등이 폭발하지 아니하도록 안전한 상태로 만들고, 발견된 위치에서 안전한 곳으로 이동하여 보관하거나 폐기하는 것\n나. 지뢰등이 발견된 위치에서 다른 곳으로의 이동이 어려운 경우 현장에서 지뢰등을 폭파하는 것"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지뢰대응활동» : LegalTerm .demining :=
  ⟨"지뢰대응활동", "제2조제5호", "\"지뢰대응활동\"이란 지뢰등의 탐지ㆍ제거 및 그 탐지ㆍ제거를 위한 실태조사, 정보관리, 기술개발, 교육훈련 및 국제협력 등 지뢰등으로 인하여 발생할 수 있는 사회ㆍ경제ㆍ환경적 유해 영향을 줄이기 위한 모든 행위를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«지뢰대응활동위원회» : Institution .demining :=
  ⟨"지뢰대응활동위원회", "제9조제1항", .optional, "국방부장관은 지뢰대응활동에 관한 다음 각 호의 사항을 심의하기 위하여 지뢰대응활동위원회(이하 \"활동위원회\"라 한다)를 구성ㆍ운영할 수 있다.\n1. 기본계획에 관한 사항\n2. 시행계획에 관한 사항\n3. 제15조에 따른 토지개방지역의 확정에 관한 사항\n4. 제19조에 따른 지뢰대응활동표준에 관한 사항\n5. 그 밖에 이 법의 목적을 달성하기 위하여 국방부장관이 심의가 필요하다고 인정하는 사항"⟩

/-- 제9조제9항. 설치 선언. -/
def «설치».«지뢰대응활동실무위원회» : Institution .demining :=
  ⟨"지뢰대응활동실무위원회", "제9조제9항", .optional, "활동위원회의 효율적 운영과 활동위원회에서 위임한 사항을 처리하기 위하여 활동위원회에 지뢰대응활동실무위원회(이하 \"실무위원회\"라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 지뢰대응활동에 관한 기본계획의 수립 및 확정. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제9조제7항. 지뢰대응활동위원회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 지뢰대응활동에 관한 기본계획의 수립 및 확정 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 지뢰대응활동에 관한 기본계획의 수립 및 확정 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제1항. 지뢰대응활동에 관한 연도별 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 지뢰대응활동에 관한 연도별 시행계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제2항. 지뢰대응활동위원회 중 ‘5년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제9조제3항. 지뢰대응활동위원회 중 ‘15명 이내’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제7항. 지뢰대응활동위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes9p7 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제13조제4항. 지뢰등의 탐지ㆍ제거 절차 및 방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 지뢰제거자에 대한 관리 및 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 지뢰제거자 대행계약의 해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제1항제3호. 지뢰제거자 대행계약의 해지 중 ‘2회 이상’. -/
abbrev bound18p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제20조제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle20p1 (years : Nat) : Prop :=
  years = 5

/-- 제20조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제2항. 지뢰정보관리체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1호. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27i1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제27조제2호. 양벌규정 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Demining
