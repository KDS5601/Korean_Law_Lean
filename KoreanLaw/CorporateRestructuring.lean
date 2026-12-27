import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기업구조조정 촉진법 -/

namespace KoreanLaw.CorporateRestructuring

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융채권» : LegalTerm .corporateRestructuring :=
  ⟨"금융채권", "제2조제1호", "“금융채권”이란 기업 또는 타인에 대한 신용공여로 해당 기업에 대하여 행사할 수 있는 채권을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«금융채권자» : LegalTerm .corporateRestructuring :=
  ⟨"금융채권자", "제2조제2호", "“금융채권자”란 금융채권을 보유한 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«채권금융기관» : LegalTerm .corporateRestructuring :=
  ⟨"채권금융기관", "제2조제3호", "“채권금융기관”이란 금융채권자 중 「금융위원회의 설치 등에 관한 법률」 제38조 각 호에 해당하는 기관 및 그 밖에 법률에 따라 금융업무 또는 기업구조조정 업무를 행하는 기관으로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«채권은행» : LegalTerm .corporateRestructuring :=
  ⟨"채권은행", "제2조제4호", "“채권은행”이란 금융채권자 중 은행업을 규칙적ㆍ조직적으로 영위하는 금융기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«주채권은행» : LegalTerm .corporateRestructuring :=
  ⟨"주채권은행", "제2조제5호", "“주채권은행”이란 해당 기업의 주된 채권은행(주된 채권은행이 없는 경우에는 신용공여액이 가장 많은 은행)을 말한다. 이 경우 주채권은행의 선정 및 변경 등에 관한 사항은 대통령령으로 정한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기업» : LegalTerm .corporateRestructuring :=
  ⟨"기업", "제2조제6호", "“기업”이란 「상법」에 따른 회사와 그 밖에 영리활동을 하는 자를 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 자는 제외한다.\n가. 「공공기관의 운영에 관한 법률」에 따른 공공기관\n나. 금융회사와 그 밖에 금융업무를 하는 자로서 대통령령으로 정하는 자\n다. 외국법에 따라 설립된 기업\n라. 그 밖에 제4조제4항에 따른 신용위험평가 대상에 포함되지 아니한 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«부실징후기업» : LegalTerm .corporateRestructuring :=
  ⟨"부실징후기업", "제2조제7호", "“부실징후기업”이란 주채권은행이 신용위험평가를 통하여 통상적인 자금차입 외에 외부로부터의 추가적인 자금유입 없이는 금융채권자에 대한 차입금 상환 등 정상적인 채무이행이 어려운 상태(이하 “부실징후”라 한다)에 있다고 인정한 기업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«신용공여» : LegalTerm .corporateRestructuring :=
  ⟨"신용공여", "제2조제8호", "“신용공여”란 다음 각 목의 어느 하나에 해당하는 것으로서 금융위원회가 정하는 범위의 것을 말한다.\n가. 대출\n나. 어음 및 채권 매입\n다. 시설대여\n라. 지급보증\n마. 지급보증에 따른 대지급금의 지급\n바. 기업의 지급불능 시 거래상대방에 손실을 초래할 수 있는 직접적ㆍ간접적 금융거래\n사. 가목부터 바목까지에 해당하는 거래는 아니나 실질적으로 그에 해당하는 결과를 가져올 수 있는 거래"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«채무조정» : LegalTerm .corporateRestructuring :=
  ⟨"채무조정", "제2조제9호", "“채무조정”이란 금융채권자가 보유한 금융채권에 대하여 상환기일 연장, 원리금 감면, 채권의 출자전환 및 그 밖에 이에 준하는 방법으로 채무의 내용을 변경하는 것을 말한다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«금융채권자협의회» : Institution .corporateRestructuring :=
  ⟨"금융채권자협의회", "제22조제1항", .required, "부실징후기업의 원활한 기업개선을 도모하기 위하여 해당 기업의 금융채권자로 구성된 금융채권자협의회를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«금융채권자조정위원회» : Institution .corporateRestructuring :=
  ⟨"금융채권자조정위원회", "제29조제1항", .required, "부실징후기업의 효율적이고 공정한 기업개선과 금융채권자 간의 이견조정 등을 위하여 금융채권자조정위원회(이하 “조정위원회”라 한다)를 둔다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«부실징후기업고충처리위원회» : Institution .corporateRestructuring :=
  ⟨"부실징후기업고충처리위원회", "제30조제1항", .required, "부실징후기업의 고충을 처리하기 위하여 부실징후기업고충처리위원회(이하 “고충처리위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제2항. 매수청구기간 종료일부터 찬성채권자 연대 매수 및 제5항 조정·법원 이의 예외. -/
abbrev purchase (mediation courtChallenge jointlyPurchased : Prop) (monthsFromEnd : Nat) : Prop :=
  ¬mediation ∧ ¬courtChallenge → jointlyPurchased ∧ monthsFromEnd ≤ 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 신용위험평가결과에 대한 이의제기 중 ‘14일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제6조제2항. 신용위험평가결과에 대한 이의제기 중 ‘1개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조제1항. 공동관리절차의 개시를 위한 협의회의 소집 중 ‘14일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제5항. 공동관리절차의 개시를 위한 협의회의 소집 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제5항제2호. 공동관리절차의 개시를 위한 협의회의 소집 중 ‘100분의 1 미만’. -/
abbrev ratio9p5i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 1 * base

/-- 제11조제4항. 공동관리절차의 개시 중 ‘4분의 3 이상’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제14조제1항. 기업개선계획의 이행을 위한 약정 중 ‘1개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제14조제2항제2호. 기업개선계획의 이행을 위한 약정 중 ‘1년 이내’. -/
abbrev bound14p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제2항. 약정의 이행점검 중 ‘1회 이상’. -/
abbrev bound15p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조제3항. 약정의 이행점검 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제2항. 공동관리절차의 평가 및 공개 중 ‘7일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제2항. 채무조정 중 ‘4분의 3 이상’. -/
abbrev ratio17p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제19조. 공동관리절차의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조. 공동관리절차의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제2항. 협의회의 의결방법 중 ‘4분의 3 이상’. -/
abbrev ratio24p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제24조제2항. 협의회의 의결방법 중 ‘4분의 3 이상’. -/
abbrev ratio24p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제24조제2항. 협의회의 의결방법 중 ‘5분의 2 이상’. -/
abbrev ratio24p2n3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 2 * base

/-- 제25조제1항. 협의회 의결취소의 소 중 ‘14일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제26조제1항. 금융채권의 신고 등 중 ‘5일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제27조제1항. 반대채권자의 채권매수청구권 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 반대채권자의 채권매수청구권 중 ‘7일 이내’. -/
abbrev bound27p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제27조제2항. 반대채권자의 채권매수청구권 중 ‘6개월 이내’. -/
abbrev bound27p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제2항. 금융채권자조정위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제2항제1호. 금융채권자조정위원회 중 ‘10년 이상’. -/
abbrev bound29p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제29조제2항제3호. 금융채권자조정위원회 중 ‘10년 이상’. -/
abbrev bound29p2i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제29조제2항제4호. 금융채권자조정위원회 중 ‘3년 이상’. -/
abbrev bound29p2i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제29조제3항. 금융채권자조정위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제29조제3항제7호. 금융채권자조정위원회 중 ‘2년 이내’. -/
abbrev bound29p3i7 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조제8항. 금융채권자조정위원회 중 ‘3분의 2 이상’. -/
abbrev ratio29p8 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제30조제6항. 부실징후기업고충처리위원회 중 ‘3분의 2 이상’. -/
abbrev ratio30p6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제32조제3항. 조정결정 중 ‘1개월 이내’. -/
abbrev bound32p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제33조제2항. 출자 및 재산운용제한 등에 대한 특례 중 ‘1개월 이내’. -/
abbrev bound33p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제35조제1항. 채권금융기관에 대한 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.CorporateRestructuring
