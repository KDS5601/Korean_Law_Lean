import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한부모가족지원법 -/

namespace KoreanLaw.SingleParentFamilies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조제1호. 정의 선언. -/
def «정의».«모» : LegalTerm .singleParentFamilies :=
  ⟨"모", "제4조제1호", "“모” 또는 “부”란 다음 각 목의 어느 하나에 해당하는 자로서 아동인 자녀를 양육하는 자를 말한다.\n가. 배우자와 사별 또는 이혼하거나 배우자로부터 유기(遺棄)된 자\n나. 정신이나 신체의 장애로 장기간 노동능력을 상실한 배우자를 가진 자\n다. 교정시설ㆍ치료감호시설에 입소한 배우자 또는 병역복무 중인 배우자를 가진 사람\n라. 미혼자{ 사실혼(事實婚) 관계에 있는 자는 제외한다}\n마. 가목부터 라목까지에 규정된 자에 준하는 자로서 성평등가족부령으로 정하는 자"⟩

/-- 제4조제1호. 정의 선언. -/
def «정의».«부» : LegalTerm .singleParentFamilies :=
  ⟨"부", "제4조제1호", "“모” 또는 “부”란 다음 각 목의 어느 하나에 해당하는 자로서 아동인 자녀를 양육하는 자를 말한다.\n가. 배우자와 사별 또는 이혼하거나 배우자로부터 유기(遺棄)된 자\n나. 정신이나 신체의 장애로 장기간 노동능력을 상실한 배우자를 가진 자\n다. 교정시설ㆍ치료감호시설에 입소한 배우자 또는 병역복무 중인 배우자를 가진 사람\n라. 미혼자{ 사실혼(事實婚) 관계에 있는 자는 제외한다}\n마. 가목부터 라목까지에 규정된 자에 준하는 자로서 성평등가족부령으로 정하는 자"⟩

/-- 제4조제1호의2. 정의 선언. -/
def «정의».«청소년 한부모» : LegalTerm .singleParentFamilies :=
  ⟨"청소년 한부모", "제4조제1호의2", "“청소년 한부모”란 24세 이하의 모 또는 부를 말한다."⟩

/-- 제4조제2호. 정의 선언. -/
def «정의».«한부모가족» : LegalTerm .singleParentFamilies :=
  ⟨"한부모가족", "제4조제2호", "“한부모가족”이란 모자가족 또는 부자가족을 말한다."⟩

/-- 제4조제3호. 정의 선언. -/
def «정의».«모자가족» : LegalTerm .singleParentFamilies :=
  ⟨"모자가족", "제4조제3호", "“모자가족”이란 모가 세대주{세대주가 아니더라도 세대원(世代員)을 사실상 부양하는 자를 포함한다}인 가족을 말한다."⟩

/-- 제4조제4호. 정의 선언. -/
def «정의».«부자가족» : LegalTerm .singleParentFamilies :=
  ⟨"부자가족", "제4조제4호", "“부자가족”이란 부가 세대주{세대주가 아니더라도 세대원을 사실상 부양하는 자를 포함한다}인 가족을 말한다."⟩

/-- 제4조제5호. 정의 선언. -/
def «정의».«아동» : LegalTerm .singleParentFamilies :=
  ⟨"아동", "제4조제5호", "“아동”이란 18세 미만(취학 중인 경우에는 22세 미만을 말하되, 「병역법」에 따른 병역의무를 이행하고 취학 중인 경우에는 병역의무를 이행한 기간을 가산한 연령 미만을 말한다)의 자를 말한다."⟩

/-- 제4조제6호. 정의 선언. -/
def «정의».«지원기관» : LegalTerm .singleParentFamilies :=
  ⟨"지원기관", "제4조제6호", "“지원기관”이란 이 법에 따른 지원을 행하는 국가나 지방자치단체를 말한다."⟩

/-- 제4조제7호. 정의 선언. -/
def «정의».«한부모가족복지단체» : LegalTerm .singleParentFamilies :=
  ⟨"한부모가족복지단체", "제4조제7호", "“한부모가족복지단체”란 한부모가족의 복지 증진을 목적으로 설립된 기관이나 단체를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 타 법령에 따른 지원과 겹치는 범위에서 지급 금지. 아동양육비는 지급 가능. -/
abbrev overlapBar (overlapping childSupport : Prop) : Prop :=
  overlapping ∧ ¬childSupport

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1호의2. ‘청소년 한부모’의 정의 중 ‘24세 이하’. -/
abbrev bound4i1s2 (age : Nat) : Prop :=
  age ≤ 24

/-- 제4조제5호. ‘아동’의 정의 중 ‘18세 미만’. -/
abbrev bound4i5 (age : Nat) : Prop :=
  age < 18

/-- 제4조제5호. ‘아동’의 정의 중 ‘22세 미만’. -/
abbrev bound4i5n2 (age : Nat) : Prop :=
  age < 22

/-- 제5조의2제2항. 지원대상자의 범위에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의4제1항. 한부모가족의 날 중 ‘매년’의 주기. -/
abbrev annual5s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의5제1항. 한부모가족 정책에 관한 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5s5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조의5제2항. 한부모가족 정책에 관한 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5s5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조의5제5항. 한부모가족 정책에 관한 기본계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조의6제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual5s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의6제2항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual5s6p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 실태조사 등 중 ‘3년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 3

/-- 제6조제3항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 지원대상자의 조사 등 중 ‘1회 이상’. -/
abbrev bound10p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조제1항. 지원대상자의 조사 등 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제3항. 복지 급여의 내용 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제3항. 복지 급여의 내용 중 ‘5세 이하’. -/
abbrev bound12p3 (age : Nat) : Prop :=
  age ≤ 5

/-- 제12조제3항제1호. 복지 급여의 내용 중 ‘5세 이하’. -/
abbrev bound12p3i1 (age : Nat) : Prop :=
  age ≤ 5

/-- 제12조의2제2항. 복지 급여 사유의 확인 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 복지 자금의 대여 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항제1호. 한부모가족복지시설 중 ‘3세 미만’. -/
abbrev bound19p1i1 (age : Nat) : Prop :=
  age < 3

/-- 제19조제1항제2호. 한부모가족복지시설 중 ‘6세 미만’. -/
abbrev bound19p1i2 (age : Nat) : Prop :=
  age < 6

/-- 제19조제1항제3호. 한부모가족복지시설 중 ‘18세 미만’. -/
abbrev bound19p1i3 (age : Nat) : Prop :=
  age < 18

/-- 제19조제1항제3호. 한부모가족복지시설 중 ‘22세 미만’. -/
abbrev bound19p1i3n2 (age : Nat) : Prop :=
  age < 22

/-- 제24조제1항. 시설 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 보조금 등의 반환명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 심사 청구 중 ‘90일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제28조제2항. 심사 청구 중 ‘30일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제29조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound29p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound29p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount30s2p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SingleParentFamilies
