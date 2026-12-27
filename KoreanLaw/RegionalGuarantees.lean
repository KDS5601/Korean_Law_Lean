import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역신용보증재단법 -/

namespace KoreanLaw.RegionalGuarantees

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소기업» : LegalTerm .regionalGuarantees :=
  ⟨"소기업", "제2조제1호", "“소기업”이란 「중소기업기본법」 제2조제2항에 따른 소기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소상공인» : LegalTerm .regionalGuarantees :=
  ⟨"소상공인", "제2조제2호", "“소상공인”이란 「소상공인기본법」 제2조에 따른 소상공인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개인» : LegalTerm .regionalGuarantees :=
  ⟨"개인", "제2조제3호", "“개인”이란 「부가가치세법」 제2조를 적용받는 개인사업자를 제외한 사람 중 금융거래에 필요한 신용도가 일정 수준 이하이거나 재산 및 소득이 일정한 기준에 해당하고 생활의 안정이나 생계비 등의 자금 조달을 위하여 신용보증이 필요한 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .regionalGuarantees :=
  ⟨"금융회사등", "제2조제4호", "“금융회사등”이란 다음 각 목의 자를 말한다.\n가. 「은행법」 제2조제1항제2호에 따른 은행\n나. 「한국산업은행법」에 따른 한국산업은행\n다. 「중소기업은행법」에 따른 중소기업은행\n라. 「한국수출입은행법」에 따른 한국수출입은행\n마. 「자본시장과 금융투자업에 관한 법률」에 따른 신탁업자\n바. 가목부터 마목까지의 자 외에 「중소기업기본법」 제2조에 따른 중소기업으로서 「지역중소기업 육성 및 혁신촉진 등에 관한 법률」 제6조에 따른 지역중소기업의 육성 및 혁신촉진 계획에 해당되는 중소기업, 소기업, 소상공인 및 개인(이하 “소기업등”이라 한다)에게 자금을 융통하는 것을 업(業)으로 하는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«신용보증» : LegalTerm .regionalGuarantees :=
  ⟨"신용보증", "제2조제5호", "“신용보증”이란 소기업등이 부담하는 다음 각 목의 채무에 대하여 제9조에 따른 신용보증재단(이하 “재단”이라 한다)과 제35조에 따른 신용보증재단중앙회(이하 “중앙회”라 한다)가 보증하는 것을 말한다.\n가. 소기업등이 금융회사등으로부터 자금의 대출ㆍ급부(給付) 등을 받음으로써 금융회사등에 대하여 부담하는 금전채무\n나. 소기업등의 채무를 금융회사등이 보증하는 경우 그 보증채무를 이행한 금융회사등으로부터의 구상(求償)에 응하여야 할 금전채무\n다. 그 밖에 소기업등의 채무 중 대통령령으로 정하는 금전채무"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«채권자» : LegalTerm .regionalGuarantees :=
  ⟨"채권자", "제2조제6호", "“채권자”란 재단 및 중앙회가 신용보증을 한 채무의 채권자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«기본재산» : LegalTerm .regionalGuarantees :=
  ⟨"기본재산", "제2조제7호", "“기본재산”이란 이 법의 목적을 달성하기 위하여 재단 및 중앙회가 그 재산적 기초로서 출연 또는 그 밖의 방법으로 조성한 재산을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«신용정보» : LegalTerm .regionalGuarantees :=
  ⟨"신용정보", "제2조제8호", "“신용정보”란 「신용정보의 이용 및 보호에 관한 법률」 제2조제1호에 따른 신용정보를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«재보증» : LegalTerm .regionalGuarantees :=
  ⟨"재보증", "제2조제9호", "“재보증”(再保證)이란 「신용보증기금법」에 따른 신용보증기금(이하 “신용보증기금”이라 한다), 「기술보증기금법」에 따른 기술보증기금(이하 “기술보증기금”이라 한다) 또는 이 법에 따른 중앙회가 재단의 보증채무 이행금액의 범위에서 이를 보전(補塡)하여 주는 것을 말한다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«신용보증재단중앙회» : Institution .regionalGuarantees :=
  ⟨"신용보증재단중앙회", "제35조제1항", .required, "서민의 복리 증진에 이바지하기 위하여 개인이 부담하는 채무에 대한 신용보증 업무를 수행하고, 개별 재단의 공동이익 증진과 건전한 발전을 도모하기 위하여 재단을 구성원으로 하는 신용보증재단중앙회를 둔다."⟩

/-- 제35조의5제3항. 설치 선언. -/
def «설치».«운영위원회» : Institution .regionalGuarantees :=
  ⟨"운영위원회", "제35조의5제3항", .required, "재보증 업무 및 신용보증 업무를 원활하게 수행하기 위하여 중앙회에 운영위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제40조제5항. 제3항·제4항의 수탁자 중 신용정보회사에 대한 재판상 행위 제한. -/
abbrev authority (creditAgency judicial : Prop) : Prop :=
  creditAgency → ¬judicial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 설립 중 ‘15명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems10p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제12조. 임원 중 ‘7명 이내’. -/
abbrev bound12 (people : Nat) : Prop :=
  people ≤ 7

/-- 제15조제4항. 임원의 임면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 구상권의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 채권자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의3제1항. 임원 중 ‘5명 이내’. -/
abbrev bound35s3p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제37조의2제3항. 자료 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation37s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제43조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RegionalGuarantees
