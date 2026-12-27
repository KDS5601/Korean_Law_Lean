import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회적기업 육성법 -/

namespace KoreanLaw.SocialEnterprises

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사회적기업» : LegalTerm .socialEnterprises :=
  ⟨"사회적기업", "제2조제1호", "“사회적기업”이란 취약계층에게 사회서비스 또는 일자리를 제공하거나 지역사회에 공헌함으로써 지역주민의 삶의 질을 높이는 등의 사회적 목적을 추구하면서 재화 및 서비스의 생산ㆍ판매 등 영업활동을 하는 기업으로서 제7조에 따라 인증받은 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«취약계층» : LegalTerm .socialEnterprises :=
  ⟨"취약계층", "제2조제2호", "“취약계층”이란 자신에게 필요한 사회서비스를 시장가격으로 구매하는 데에 어려움이 있거나 노동시장의 통상적인 조건에서 취업이 특히 곤란한 계층을 말하며, 그 구체적인 기준은 대통령령으로 정한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사회서비스» : LegalTerm .socialEnterprises :=
  ⟨"사회서비스", "제2조제3호", "“사회서비스”란 교육, 보건, 사회복지, 환경 및 문화 분야의 서비스, 그 밖에 이에 준하는 서비스로서 대통령령으로 정하는 분야의 서비스를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연계기업» : LegalTerm .socialEnterprises :=
  ⟨"연계기업", "제2조제4호", "“연계기업”이란 특정한 사회적기업에 대하여 재정 지원, 경영 자문 등 다양한 지원을 하는 기업으로서 그 사회적기업과 인적ㆍ물적ㆍ법적으로 독립되어 있는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«연계지방자치단체» : LegalTerm .socialEnterprises :=
  ⟨"연계지방자치단체", "제2조제5호", "“연계지방자치단체”란 지역주민을 위한 사회서비스 확충 및 일자리 창출을 위하여 특정한 사회적기업을 행정적ㆍ재정적으로 지원하는 지방자치단체를 말한다."⟩

/-- 제16조의3제1항. 설치 선언. -/
def «설치».«사회적기업협회» : Institution .socialEnterprises :=
  ⟨"사회적기업협회", "제16조의3제1항", .optional, "사회적기업은 제1조의 목적 달성을 위한 사회적기업의 건전한 발전과 공동 사업 수행 등을 위하여 대통령령으로 정하는 바에 따라 고용노동부장관의 인가를 받아 사회적기업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«한국사회적기업진흥원» : Institution .socialEnterprises :=
  ⟨"한국사회적기업진흥원", "제20조제1항", .required, "고용노동부장관은 사회적기업의 육성 및 진흥에 관한 업무를 효율적으로 수행하기 위하여 한국사회적기업진흥원(이하 “진흥원”이라 한다)을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 사회적기업 육성 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 사회적기업 육성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조제3항. 사회적기업 육성 기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조. 실태조사 중 ‘5년마다’. -/
abbrev cycle6 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 사회적기업의 인증 요건 및 인증 절차 중 각 호의 결합(모두). -/
abbrev allItems8p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제1항제7호. 사회적기업의 인증 요건 및 인증 절차 중 ‘3분의 2 이상’. -/
abbrev ratio8p1i7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제1항제9호. 정관등 중 ‘3분의 2 이상’. -/
abbrev ratio9p1i9 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제2항. 정관등 중 ‘14일 이내’. -/
abbrev bound9p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조의2제1항. 사회적기업의 날 중 ‘매년’의 주기. -/
abbrev annual16s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의4제3항. 사회적기업 공제사업 중 각 호의 결합(모두). -/
abbrev allItems16s4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제18조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조. 벌칙 중 ‘3년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SocialEnterprises
