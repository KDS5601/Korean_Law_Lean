import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주식회사 등의 외부감사에 관한 법률 -/

namespace KoreanLaw.ExternalAudit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«회사» : LegalTerm .externalAudit :=
  ⟨"회사", "제2조제1호", "“회사”란 제4조제1항에 따른 외부감사의 대상이 되는 주식회사 및 유한회사를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재무제표» : LegalTerm .externalAudit :=
  ⟨"재무제표", "제2조제2호", "“재무제표”란 다음 각 목의 모든 서류를 말한다.\n가. 재무상태표(「상법」 제447조 및 제579조의 대차대조표를 말한다)\n나. 손익계산서 또는 포괄손익계산서(「상법」 제447조 및 제579조의 손익계산서를 말한다)\n다. 그 밖에 대통령령으로 정하는 서류"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연결재무제표» : LegalTerm .externalAudit :=
  ⟨"연결재무제표", "제2조제3호", "“연결재무제표”란 회사와 다른 회사(조합 등 법인격이 없는 기업을 포함한다)가 대통령령으로 정하는 지배ㆍ종속의 관계에 있는 경우 지배하는 회사(이하 “지배회사”라 한다)가 작성하는 다음 각 목의 모든 서류를 말한다.\n가. 연결재무상태표\n나. 연결손익계산서 또는 연결포괄손익계산서\n다. 그 밖에 대통령령으로 정하는 서류"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«주권상장법인» : LegalTerm .externalAudit :=
  ⟨"주권상장법인", "제2조제4호", "“주권상장법인”이란 주식회사 중 「자본시장과 금융투자업에 관한 법률」 제9조제15항제3호에 따른 주권상장법인을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대형비상장주식회사» : LegalTerm .externalAudit :=
  ⟨"대형비상장주식회사", "제2조제5호", "“대형비상장주식회사”란 주식회사 중 주권상장법인이 아닌 회사로서 직전 사업연도 말의 자산총액이 대통령령으로 정하는 금액 이상인 회사를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임원» : LegalTerm .externalAudit :=
  ⟨"임원", "제2조제6호", "“임원”이란 이사, 감사[「상법」 제415조의2 및 제542조의11에 따른 감사위원회(이하 “감사위원회”라 한다)의 위원을 포함한다], 「상법」 제408조의2에 따른 집행임원 및 같은 법 제401조의2제1항 각 호의 어느 하나에 해당하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«감사인» : LegalTerm .externalAudit :=
  ⟨"감사인", "제2조제7호", "“감사인”이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「공인회계사법」 제23조에 따른 회계법인(이하 “회계법인”이라 한다)\n나. 「공인회계사법」 제41조에 따라 설립된 한국공인회계사회(이하 “한국공인회계사회”라 한다)에 총리령으로 정하는 바에 따라 등록을 한 감사반(이하 “감사반”이라 한다)"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«감사보고서» : LegalTerm .externalAudit :=
  ⟨"감사보고서", "제2조제8호", "“감사보고서”란 감사인이 회사가 제5조제3항에 따라 작성한 재무제표(연결재무제표를 작성하는 회사의 경우에는 연결재무제표를 포함한다. 이하 같다)를 제16조의 회계감사기준에 따라 감사하고 그에 따른 감사의견을 표명(表明)한 보고서를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제35조제3항. 제26조 감리로 기간 진행이 중단되지 않은 경우 과징금 부과 금지 시점. -/
abbrev penaltyTimeBar (uninterrupted : Prop) (elapsedYears : Nat) : Prop :=
  uninterrupted ∧ 8 ≤ elapsedYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 외부감사의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제2항. 외부감사의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 재무제표의 작성 책임 및 제출 중 ‘14일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조제1항. 감사인의 자격 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제3항. 감사인의 자격 제한 등 중 ‘1명 이상’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제9조제6항. 감사인의 자격 제한 등 중 ‘3분의 2 이상’. -/
abbrev ratio9p6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제7항. 감사인의 자격 제한 등 중 ‘3분의 2 이상’. -/
abbrev ratio9p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조의2제1항. 주권상장법인 감사인의 등록 및 취소 중 각 호의 결합(모두). -/
abbrev allItems9s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제10조제1항. 감사인의 선임 중 ‘45일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 45

/-- 제10조제1항. 감사인의 선임 중 ‘4개월 이내’. -/
abbrev bound10p1n2 (months : Nat) : Prop :=
  months ≤ 4

/-- 제10조제2항. 감사인의 선임 중 ‘4개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 4

/-- 제10조제8항. 감사인의 선임 중 ‘2개월 이내’. -/
abbrev bound10p8 (months : Nat) : Prop :=
  months ≤ 2

/-- 제11조제1항. 증권선물위원회에 의한 감사인 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제11조제1항제11호. 증권선물위원회에 의한 감사인 지정 등 중 ‘2회 이상’. -/
abbrev bound11p1i11 (times : Nat) : Prop :=
  times ≥ 2

/-- 제11조제1항제11호. 증권선물위원회에 의한 감사인 지정 등 중 ‘3회 이상’. -/
abbrev bound11p1i11n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제11조제2항. 증권선물위원회에 의한 감사인 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항제2호. 증권선물위원회에 의한 감사인 지정 등 중 ‘100분의 50 이상’. -/
abbrev ratio11p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제11조제3항. 증권선물위원회에 의한 감사인 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항제1호. 증권선물위원회에 의한 감사인 지정 등 중 ‘6년 이내’. -/
abbrev bound11p3i1 (years : Nat) : Prop :=
  years ≤ 6

/-- 제13조제1항. 감사인의 해임 중 ‘2개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조제2항. 감사인의 해임 중 ‘3개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조제2항. 감사인의 해임 중 ‘2개월 이내’. -/
abbrev bound13p2n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제15조제2항. 감사인의 감사계약 해지 중 ‘3개월 이내’. -/
abbrev bound15p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제16조의2제2항. 표준 감사시간 중 ‘3년마다’. -/
abbrev cycle16s2p2 (years : Nat) : Prop :=
  years = 3

/-- 제20조. 비밀엄수 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제4항. 감사보고서의 제출 등 중 ‘14일 이내’. -/
abbrev bound23p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제25조제1항. 회계법인의 사업보고서 제출과 비치ㆍ공시 등 중 ‘3개월 이내’. -/
abbrev bound25p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제2항. 회계법인의 사업보고서 제출과 비치ㆍ공시 등 중 ‘5억원 이상’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제27조제3항. 자료의 제출요구 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조제4항. 자료의 제출요구 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation27p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제1항. 부정행위 신고자의 보호 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제1항. 회사 및 감사인 등에 대한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제1항. 회사 및 감사인 등에 대한 조치 등 중 ‘6개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제5항. 회사 및 감사인 등에 대한 조치 등 중 ‘1년 이내’. -/
abbrev bound29p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제1항. 위반행위의 공시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 위반행위의 공시 등 중 ‘3년 이내’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제9항. 손해배상책임 중 ‘1년 이내’. -/
abbrev bound31p9 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제9항. 손해배상책임 중 ‘8년 이내’. -/
abbrev bound31p9n2 (years : Nat) : Prop :=
  years ≤ 8

/-- 제38조의2제1항. 회계의 날 중 ‘매년’의 주기. -/
abbrev annual38s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제39조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제39조제1항. 벌칙 중 ‘2배 이상 5배 이하’. -/
abbrev bound39p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제39조제1항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제39조제2항. 벌칙 중 ‘500억원 이상’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≥ 50000000000

/-- 제39조제2항제1호. 벌칙 중 ‘5년 이상’. -/
abbrev bound39p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제39조제2항제1호. 벌칙 중 ‘100분의 10 이상’. -/
abbrev ratio39p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제39조제2항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound39p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제39조제2항제2호. 벌칙 중 ‘100분의 5 이상’. -/
abbrev ratio39p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제40조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조. 벌칙 중 ‘5년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제42조. 벌칙 중 ‘3년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제43조. 벌칙 중 ‘2년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조. 벌칙 중 ‘1년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제47조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount47p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ExternalAudit
