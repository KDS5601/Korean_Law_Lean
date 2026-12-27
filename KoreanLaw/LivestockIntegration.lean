import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 축산계열화사업에 관한 법률 -/

namespace KoreanLaw.LivestockIntegration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가축» : LegalTerm .livestockIntegration :=
  ⟨"가축", "제2조제1호", "“가축”이란 「축산법」 제2조제1호에 따른 짐승ㆍ가금(家禽) 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«종축» : LegalTerm .livestockIntegration :=
  ⟨"종축", "제2조제2호", "“종축”이란 「축산법」 제2조제2호에 따른 번식용 가축(번식용 씨알을 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«축산물» : LegalTerm .livestockIntegration :=
  ⟨"축산물", "제2조제3호", "“축산물”이란 「축산법」 제2조제3호에 따른 가축 생산물 등을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«축산계열화사업» : LegalTerm .livestockIntegration :=
  ⟨"축산계열화사업", "제2조제4호", "“축산계열화사업”(이하 “계열화사업”이라 한다)이란 제5호에 따른 축산계열화사업자가 제6호에 따른 계약사육농가에게 가축, 사료 등 사육자재 등을 공급하여 가축을 사육하게 하고, 사육된 가축 또는 그 가축으로부터 생산된 축산물을 계약사육농가로부터 다시 출하받는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«축산계열화사업자» : LegalTerm .livestockIntegration :=
  ⟨"축산계열화사업자", "제2조제5호", "“축산계열화사업자”(이하 “계열화사업자”라 한다)란 제6호에 따른 계약사육농가와 계약을 체결하여 계열화사업을 하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«계약사육농가» : LegalTerm .livestockIntegration :=
  ⟨"계약사육농가", "제2조제6호", "“계약사육농가”(이하 “계약농가”라 한다)란 계열화사업자와 계약을 체결하고 가축을 사육하여 계열화사업자에게 가축 또는 가축으로부터 생산된 축산물을 출하하는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«농가지급금» : LegalTerm .livestockIntegration :=
  ⟨"농가지급금", "제2조제7호", "“농가지급금”이란 명목이나 지급형태와 관계없이 다음 각 목의 어느 하나에 해당하는 대가를 말한다.\n가. 가축비(부대비용을 포함한다), 사육비(사육수수료를 포함한다), 사료 등 사육자재비, 가축 또는 축산물의 생산장려금 등으로 계약농가가 사육ㆍ출하하는 가축 또는 축산물에 대하여 계열화사업자가 계약농가에 지급하는 대가\n나. 계열화사업자가 계약농가와의 계약에 의하여 계열화사업에 관한 지원ㆍ교육, 보상금 및 그 밖의 사항에 대하여 계약농가에 정기적 또는 비정기적으로 지급하는 대가로서 농림축산식품부령으로 정하는 것"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«농가부담금» : LegalTerm .livestockIntegration :=
  ⟨"농가부담금", "제2조제8호", "“농가부담금”이란 명목이나 지급형태와 관계없이 다음 각 목의 어느 하나에 해당하는 대가를 말한다.\n가. 계약농가가 계열화사업자로부터 공급받는 가축(부대비용을 포함한다), 사료 등 사육자재에 대하여 계열화사업자에 지급하는 대가\n나. 계약농가가 계열화사업자와의 계약에 의하여 보상금, 그 밖의 사항에 대하여 계열화사업자에게 정기적 또는 비정기적으로 지급하는 대가로서 농림축산식품부령으로 정하는 것"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«정보공개서» : LegalTerm .livestockIntegration :=
  ⟨"정보공개서", "제2조제9호", "“정보공개서”란 계열화사업자의 계열화사업 현황, 계약사육에 관한 조건과 제한 등에 관한 사항을 수록한 문서를 말한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«계약사육농가협의회» : Institution .livestockIntegration :=
  ⟨"계약사육농가협의회", "제14조제1항", .optional, "계약농가는 계열화사업자와 상호 대등한 계약관계 형성과 신뢰기반 조성 등을 위하여 자발적으로 계약사육농가협의회(이하 “농가협의회”라 한다)를 설치할 수 있다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«축산계열화사업분쟁조정위원회» : Institution .livestockIntegration :=
  ⟨"축산계열화사업분쟁조정위원회", "제16조제1항", .required, "계열화사업자와 계약농가 간에 발생하는 분쟁을 조정하기 위하여 농림축산식품부에 축산계열화사업분쟁조정위원회(이하 “조정위원회”라 한다)를 설치한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본계획 및 시행계획의 수립ㆍ시행. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제5조의6제2항. 영업의 등록을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제5조의9제3항. 정보시스템의 구축ㆍ운영. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제34조의3. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
조정위원회의 위원 중 공무원이 아닌 위원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기본계획 및 시행계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 기본계획 및 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제3항. 기본계획 및 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 수급조절 등 중 ‘3분의 2 이상’. -/
abbrev ratio5p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제5조제2항. 수급조절 등 중 ‘3분의 2 이상’. -/
abbrev ratio5p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제5조의3제1항. 계열화사업의 등록 중 각 호의 결합(모두). -/
abbrev allItems5s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제5조의4제1항. 변경신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의4제1항. 변경신고 중 ‘30일 이내’. -/
abbrev bound5s4p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의5. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의6제1항. 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s6p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제5조의6제1항. 등록 취소 등 중 ‘1년 이내’. -/
abbrev bound5s6p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조의6제1항제5호. 등록 취소 등 중 ‘6개월 이상’. -/
abbrev bound5s6p1i5 (months : Nat) : Prop :=
  months ≥ 6

/-- 제5조의6제1항제6호. 등록 취소 등 중 ‘3회 이상’. -/
abbrev bound5s6p1i6 (times : Nat) : Prop :=
  times ≥ 3

/-- 제5조의7제1항. 영업정지 처분에 갈음하여 부과하는 과징금 처분 중 ‘5억원 이하’(원 단위). -/
abbrev amount5s7p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제7조제2항. 계약서의 작성 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제7조의3제1항. 계약농가 손해배상보험계약 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제4항. 비용의 지급 등 중 ‘20일 이내’. -/
abbrev bound8p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제9조제1항. 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의3. 정보공개서 등록의 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의4제1항. 정보공개서 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의6제2항. 허위ㆍ과장된 정보제공 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 조정위원회의 구성 등 중 ‘7명 이내’. -/
abbrev bound19p1 (people : Nat) : Prop :=
  people ≤ 7

/-- 제19조제2항. 조정위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제2항제3호. 조정위원회의 구성 등 중 ‘7년 이상’. -/
abbrev bound19p2i3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제19조제5항. 조정위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 분쟁조정의 신청 등 중 ‘10일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제25조제3항. 분쟁조정의 신청 등 중 ‘20일 이내’. -/
abbrev bound25p3n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제25조제7항. 분쟁조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의2제2항. 분쟁의 조정 등 중 ‘15일 이내’. -/
abbrev bound25s2p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조의2제2항. 분쟁의 조정 등 중 ‘15일 이내’. -/
abbrev bound25s2p2n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조의2제5항. 분쟁의 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제2항. 위반행위의 시정권고 중 ‘10일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제34조. 비밀유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제35조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound35p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제37조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제37조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.LivestockIntegration
