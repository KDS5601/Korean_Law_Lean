import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방위산업기술 보호법 -/

namespace KoreanLaw.DefenseTechnologyProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«방위산업기술» : LegalTerm .defenseTechnologyProtection :=
  ⟨"방위산업기술", "제2조제1호", "\"방위산업기술\"이란 방위산업과 관련한 국방과학기술 중 국가안보 등을 위하여 보호되어야 하는 기술로서 방위사업청장이 제7조에 따라 지정하고 고시한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대상기관» : LegalTerm .defenseTechnologyProtection :=
  ⟨"대상기관", "제2조제2호", "\"대상기관\"이란 방위산업기술을 보유하거나 방위산업기술과 관련된 연구개발사업을 수행하고 있는 기관으로서 다음 각 호의 어느 하나에 해당하는 기관을 말한다.\n가. 「국방과학연구소법」에 따른 국방과학연구소\n나. 「방위사업법」에 따른 방위사업청ㆍ각군ㆍ국방기술품질원ㆍ방위산업체 및 전문연구기관\n다. 그 밖에 기업ㆍ연구기관ㆍ전문기관 및 대학 등"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«방위산업기술 보호체계» : LegalTerm .defenseTechnologyProtection :=
  ⟨"방위산업기술 보호체계", "제2조제3호", "\"방위산업기술 보호체계\"란 대상기관이 방위산업기술을 보호하기 위하여 대통령령으로 정하는 다음 각 목의 체계를 말한다.\n가. 보호대상 기술의 식별 및 관리 체계: 대상기관이 체계적으로 보호대상 기술을 식별하고 관리하는 체계\n나. 인원통제 및 시설보호 체계: 허가받지 않은 사람의 출입ㆍ접근ㆍ열람 등을 통제하고, 방위산업기술과 관련된 시설을 탐지 및 침해 등으로부터 보호하기 위한 체계\n다. 정보보호체계: 방위산업기술과 관련된 정보를 안전하게 보호하고, 이에 대한 불법적인 접근을 탐지 및 차단하기 위한 체계"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«방위산업기술보호위원회» : Institution .defenseTechnologyProtection :=
  ⟨"방위산업기술보호위원회", "제6조제1항", .required, "방위산업기술의 보호에 관한 다음 각 호의 사항을 심의하기 위하여 국방부장관 소속으로 방위산업기술보호위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 종합계획 및 시행계획의 수립ㆍ시행에 관한 사항\n2. 방위산업기술의 보호에 관한 주요 정책 및 계획에 관한 사항\n3. 제7조에 따른 방위산업기술의 지정ㆍ변경 및 해제에 관한 사항\n4. 그 밖에 방위산업기술의 보호를 위하여 필요한 것으로서 대통령령으로 정하는 사항"⟩

/-- 제6조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .defenseTechnologyProtection :=
  ⟨"실무위원회", "제6조제4항", .required, "방위산업기술의 보호에 관한 다음 각 호의 사항을 지원하기 위하여 위원회에 실무위원회를 둔다.\n1. 위원회의 심의사항에 대한 사전검토\n2. 그 밖에 방위산업기술 보호를 위하여 필요한 실무적 사항으로서 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 종합계획의 수립ㆍ시행. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 종합계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 방위산업기술보호위원회 중 ‘28명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 28

/-- 제6조제2항. 방위산업기술보호위원회 중 ‘5명 이상’. -/
abbrev bound6p2n2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제10조. 방위산업기술의 유출 및 침해 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조의2제12항. 조사 중 ‘7일 이내’. -/
abbrev bound11s2p12 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조의3제2항. 외국인 및 복수국적자에 의한 방위산업기술 유출방지를 위한 관리 계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems13s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제16조의2제3항. 방위산업기술 보호지원 전담기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의2제3항제2호. 방위산업기술 보호지원 전담기관 중 ‘1개월 이상’. -/
abbrev bound16s2p3i2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제18조. 자료요구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의2. 방위산업기술 유출 현황 등 국회 보고 중 ‘매년’의 주기. -/
abbrev annual18s2 (years : Nat) : Prop :=
  years = 1

/-- 제19조. 비밀 유지의 의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제21조제1항. 벌칙 중 ‘65억원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 6500000000

/-- 제21조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제21조제2항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제21조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제3항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount21p3 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제21조제4항. 벌칙 중 ‘7년 이하’. -/
abbrev bound21p4 (years : Nat) : Prop :=
  years ≤ 7

/-- 제21조제4항. 벌칙 중 ‘10년 이하’. -/
abbrev bound21p4n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제21조제4항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount21p4 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제22조제1항. 예비ㆍ음모 중 ‘5년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제22조제1항. 예비ㆍ음모 중 ‘5천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제22조제2항. 예비ㆍ음모 중 ‘3년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제2항. 예비ㆍ음모 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare23 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제24조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.DefenseTechnologyProtection
