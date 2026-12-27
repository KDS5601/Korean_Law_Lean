import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국방반도체 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.DefenseChips

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국방반도체» : LegalTerm .defenseChips :=
  ⟨"국방반도체", "제2조제1호", "“국방반도체”란 「방위사업법」 제3조제2호에 따른 군수품으로서 무기체계 및 전력지원체계(이하 “군수품”이라 한다)에 적용되거나 적용될 가능성이 있는 반도체를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국방반도체산업» : LegalTerm .defenseChips :=
  ⟨"국방반도체산업", "제2조제2호", "“국방반도체산업”이란 국방반도체의 연구개발, 설계 또는 생산(제조ㆍ수리ㆍ가공ㆍ조립ㆍ시험ㆍ정비ㆍ재생ㆍ개량 또는 개조를 말한다. 이하 같다) 등과 관련된 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국방반도체산업 관련자» : LegalTerm .defenseChips :=
  ⟨"국방반도체산업 관련자", "제2조제3호", "“국방반도체산업 관련자”란 국방반도체산업과 관련한 기업, 법인, 연구기관, 조직 및 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«설계자산» : LegalTerm .defenseChips :=
  ⟨"설계자산", "제2조제4호", "“설계자산”이란 국방반도체 생산에 필요한 설계와 관련된 지식재산권을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«국방반도체 전략기술» : LegalTerm .defenseChips :=
  ⟨"국방반도체 전략기술", "제2조제5호", "“국방반도체 전략기술”이란 국방반도체 관련 기술 중 국가안보 등을 위하여 보호되어야 하는 기술로서 제15조에 따라 지정된 기술을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«국방반도체추진위원회» : Institution .defenseChips :=
  ⟨"국방반도체추진위원회", "제6조제1항", .required, "국방반도체에 관한 다음 각 호의 사항을 심의하기 위하여 국방부장관 소속으로 국방반도체추진위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획 및 시행계획의 수립ㆍ시행에 관한 사항\n2. 국방반도체 발전에 관한 주요 정책 및 계획에 관한 사항\n3. 제14조의 국방반도체사업자 지정ㆍ변경 및 지정 취소에 관한 사항\n4. 국방반도체 전략기술의 지정ㆍ변경 및 지정 해제에 관한 사항\n5. 그 밖에 국방반도체 발전을 위하여 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제6조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .defenseChips :=
  ⟨"실무위원회", "제6조제4항", .required, "국방반도체 발전에 관한 다음 각 호의 사항을 지원하기 위하여 위원회에 실무위원회를 둔다.\n1. 위원회의 심의사항에 대한 사전검토\n2. 그 밖에 국방반도체 발전을 위하여 필요한 실무적 사항으로서 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제4항. 방위사업청장의 제2항 자료 제3자 유출·공개 금지와 대통령령상 예외. -/
abbrev submittedData (received prescribedException leaked disclosed : Prop) : Prop :=
  received ∧ ¬prescribedException → ¬leaked ∧ ¬disclosed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국방반도체 발전 기본계획 및 시행계획의 수립ㆍ시행 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 국방반도체 발전 기본계획 및 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제3항. 국방반도체 발전 기본계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 국방반도체 발전 기본계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 국방반도체추진위원회 중 ‘20명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제2항. 국방반도체추진위원회 중 ‘5명 이상’. -/
abbrev bound6p2n2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제10조제3항. 국방반도체 연구개발사업의 실시 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제5항. 국방반도체 연구개발사업의 실시 중 ‘10년 이내’. -/
abbrev bound10p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제13조제2항. 계약 또는 협약의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제3항. 계약 또는 협약의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제5항. 국방반도체사업자 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제25조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제25조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.DefenseChips
