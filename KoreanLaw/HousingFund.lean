import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주택도시기금법 -/

namespace KoreanLaw.HousingFund

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«주택» : LegalTerm .housingFund :=
  ⟨"주택", "제2조제1항제1호", "“주택”이란 「주택법」 제2조제1호에 따른 주택을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«준주택» : LegalTerm .housingFund :=
  ⟨"준주택", "제2조제1항제2호", "“준주택”이란 「주택법」 제2조제4호에 따른 준주택을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«국민주택» : LegalTerm .housingFund :=
  ⟨"국민주택", "제2조제1항제3호", "“국민주택”이란 「주택법」 제2조제5호에 따른 국민주택 중 이 법에 따른 주택도시기금으로부터 자금을 지원받는 국민주택을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«국민주택규모» : LegalTerm .housingFund :=
  ⟨"국민주택규모", "제2조제1항제4호", "“국민주택규모”란 「주택법」 제2조제6호에 따른 국민주택규모를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«임대주택» : LegalTerm .housingFund :=
  ⟨"임대주택", "제2조제1항제5호", "“임대주택”이란 「민간임대주택에 관한 특별법」에 따른 민간임대주택 및 「공공주택 특별법」에 따른 공공임대주택을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«도시재생» : LegalTerm .housingFund :=
  ⟨"도시재생", "제2조제1항제6호", "“도시재생”이란 「도시재생 활성화 및 지원에 관한 특별법」 제2조제1항제1호에 따른 도시재생을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«금융기관» : LegalTerm .housingFund :=
  ⟨"금융기관", "제2조제1항제7호", "“금융기관”이란 「금융실명거래 및 비밀보장에 관한 법률」 제2조제1호에 따른 금융회사등을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«유한책임대출» : LegalTerm .housingFund :=
  ⟨"유한책임대출", "제2조제1항제8호", "“유한책임대출”이란 채무자 변제 책임을 담보물로 한정하는 대출(채무자의 거짓이나 그 밖의 부정한 방법 등에 의한 대출은 제외한다)을 말한다."⟩

/-- 제16조. 설치 선언. -/
def «설치».«주택도시보증공사» : Institution .housingFund :=
  ⟨"주택도시보증공사", "제16조", .required, "이 법의 목적을 달성하기 위한 각종 보증업무 및 정책사업 수행과 기금의 효율적 운용ㆍ관리를 위하여 주택도시보증공사를 설립한다."⟩

/-- 제34조의5제4항. 설치 선언. -/
def «설치».«임대인정보공개심의위원회» : Institution .housingFund :=
  ⟨"임대인정보공개심의위원회", "제34조의5제4항", .required, "제1항에 따른 상습 채무불이행자의 성명 등의 공개 여부를 심의하기 위하여 국토교통부 또는 공사에 임대인정보공개심의위원회(이하 이 조에서 “정보공개심의위원회”라 한다)를 둔다. 이 경우 정보공개심의위원회의 구성ㆍ운영 등에 필요한 사항은 대통령령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조의2제5항. 금융정보등 요청·제공 시 정보통신망 이용과 불가피한 사유 예외. -/
abbrev financialData (request provision unavoidable networkUsed : Prop) : Prop :=
  (request ∨ provision) ∧ ¬unavoidable → networkUsed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 국민주택채권의 매입 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제5항. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 자본금 등 중 ‘2분의 1 이상’. -/
abbrev ratio19p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제19조제4항. 자본금 등 중 ‘10일 이상’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≥ 10

/-- 제22조제1항. 임원 및 직원 중 ‘5명 이내’. -/
abbrev bound22p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제22조제1항. 임원 및 직원 중 ‘8명 이내’. -/
abbrev bound22p1n2 (people : Nat) : Prop :=
  people ≤ 8

/-- 제23조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio23p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제29조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio29p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제29조제1항제3호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio29p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제33조제4항. 자료제공의 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation33p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조의5제1항. 상습 채무불이행자의 성명 등 공개 중 각 호의 결합(모두). -/
abbrev allItems34s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제34조의5제1항제2호. 상습 채무불이행자의 성명 등 공개 중 ‘3년 이내’. -/
abbrev bound34s5p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조의5제1항제3호. 상습 채무불이행자의 성명 등 공개 중 ‘2억원 이상’(원 단위). -/
abbrev amount34s5p1i3 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제35조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.HousingFund
