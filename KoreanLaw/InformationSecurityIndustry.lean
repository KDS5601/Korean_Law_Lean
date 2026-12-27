import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정보보호산업의 진흥에 관한 법률 -/

namespace KoreanLaw.InformationSecurityIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«정보보호» : LegalTerm .informationSecurityIndustry :=
  ⟨"정보보호", "제2조제1항제1호", "\"정보보호\"란 다음 각 목의 활동을 위한 관리적ㆍ기술적ㆍ물리적 수단(이하 \"정보보호시스템\"이라 한다)을 마련하는 것을 말한다.\n가. 정보의 수집, 가공, 저장, 검색, 송신, 수신 중에 발생할 수 있는 정보의 훼손, 변조, 유출 등을 방지 및 복구하는 것\n나. 암호ㆍ인증ㆍ인식ㆍ감시 등의 보안기술을 활용하여 재난ㆍ재해ㆍ범죄 등에 대응하거나 관련 장비ㆍ시설을 안전하게 운영하는 것"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«정보보호산업» : LegalTerm .informationSecurityIndustry :=
  ⟨"정보보호산업", "제2조제1항제2호", "\"정보보호산업\"이란 정보보호를 위한 기술(이하 \"정보보호기술\"이라 한다) 및 정보보호기술이 적용된 제품(이하 \"정보보호제품\"이라 한다)을 개발ㆍ생산 또는 유통하거나 이에 관련한 서비스(이하 \"정보보호서비스\"라 한다)를 제공하는 산업을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«정보보호기업» : LegalTerm .informationSecurityIndustry :=
  ⟨"정보보호기업", "제2조제1항제3호", "\"정보보호기업\"이란 정보보호산업과 관련된 경제활동(이하 \"정보보호사업\"이라 한다)을 영위하는 자를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .informationSecurityIndustry :=
  ⟨"이용자", "제2조제1항제4호", "\"이용자\"란 정보보호기업이 제공하는 정보보호기술, 정보보호제품 및 정보보호서비스(이하 \"정보보호기술등\"이라 한다)를 이용하는 자를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .informationSecurityIndustry :=
  ⟨"공공기관", "제2조제1항제5호", "\"공공기관\"이란 다음 각 목의 기관을 말한다.\n가. 「공공기관의 운영에 관한 법률」 제4조에 따른 법인ㆍ단체 또는 기관\n나. 「지방공기업법」에 따른 지방공사 및 지방공단\n다. 특별법에 따라 설립된 특수법인\n라. 그 밖에 대통령령으로 정하는 법인ㆍ단체 및 기관"⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«정보보호 준비도 평가» : LegalTerm .informationSecurityIndustry :=
  ⟨"정보보호 준비도 평가", "제2조제1항제6호", "\"정보보호 준비도 평가\"란 기업의 정보보호 준비 수준을 평가하여 일정 등급을 부여하는 것을 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«한국정보보호산업협회» : Institution .informationSecurityIndustry :=
  ⟨"한국정보보호산업협회", "제24조제1항", .optional, "정보보호산업에 관련된 사업을 경영하는 자는 정보보호산업의 건전한 발전과 국가산업 전반의 정보보호 수준의 향상을 위하여 과학기술정보통신부장관의 인가를 받아 한국정보보호산업협회(이하 이 조에서 \"협회\"라 한다)를 설립할 수 있다."⟩

/-- 제25조제1항. 설치 선언. -/
def «설치».«정보보호산업 분쟁조정위원회» : Institution .informationSecurityIndustry :=
  ⟨"정보보호산업 분쟁조정위원회", "제25조제1항", .qualified, "정보보호제품 및 정보보호서비스의 개발ㆍ이용 등에 관한 분쟁을 조정(調停)하기 위하여 정보보호산업 분쟁조정위원회(이하 \"조정위원회\"라 한다)를 둔다. 다만, 저작권과 관련한 분쟁은 「저작권법」에 따르며, 방송통신과 관련된 분쟁 중 「방송법」 제35조의3에 따른 분쟁조정의 대상이 되거나 「전기통신사업법」 제45조에 따른 재정의 대상, 「개인정보 보호법」 제40조에 따른 조정의 대상이 되는 분쟁은 각각 해당 법률의 규정에 따른다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 정보보호산업 진흥계획 수립 중 ‘5년마다’. -/
abbrev cycle5p2 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 정보보호산업 진흥계획 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 구매수요정보의 제공 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 정보보호시스템의 하자담보 책임 중 ‘1년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제2항. 정보보호시스템의 하자담보 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 정보보호제품 및 정보보호서비스의 대가 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 우수 정보보호기술등의 지정 중 ‘매년’의 주기. -/
abbrev annual18p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 자금융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조제2항. 수출 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제3항. 정보보호 전문서비스 기업의 지정ㆍ관리 중 ‘1년마다’. -/
abbrev cycle23p3 (years : Nat) : Prop :=
  years = 1

/-- 제23조제6항. 정보보호 전문서비스 기업의 지정ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제6항. 정보보호 전문서비스 기업의 지정ㆍ관리 중 ‘3개월 이내’. -/
abbrev bound23p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제2항. 분쟁조정위원회의 설치 중 ‘10명 이상 30명 이하’. -/
abbrev bound25p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 30

/-- 제25조제3항. 분쟁조정위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제6항. 분쟁조정위원회의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제2항. 분쟁의 조정 중 ‘60일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제27조제1항. 위원의 제척ㆍ기피 및 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제29조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound29p2n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InformationSecurityIndustry
