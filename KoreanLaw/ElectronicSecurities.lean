import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주식ㆍ사채 등의 전자등록에 관한 법률 -/

namespace KoreanLaw.ElectronicSecurities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«주식등» : LegalTerm .electronicSecurities :=
  ⟨"주식등", "제2조제1호", "“주식등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 주식\n나. 사채(「신탁법」에 따른 신탁사채 및 「자본시장과 금융투자업에 관한 법률」에 따른 조건부자본증권을 포함한다)\n다. 국채\n라. 지방채\n마. 법률에 따라 직접 설립된 법인이 발행하는 채무증권에 표시되어야 할 권리\n바. 신주인수권증서 또는 신주인수권증권에 표시되어야 할 권리\n사. 「신탁법」에 따른 수익자가 취득하는 수익권(受益權)\n아. 「자본시장과 금융투자업에 관한 법률」에 따른 투자신탁의 수익권\n자. 「이중상환청구권부 채권 발행에 관한 법률」에 따른 이중상환청구권부 채권\n차. 「한국주택금융공사법」에 따른 주택저당증권 또는 학자금대출증권에 표시되어야 할 권리\n카. 「자산유동화에 관한 법률」에 따른 유동화증권에 표시될 수 있거나 표시되어야 할 권리\n타. 「자본시장과 금융투자업에 관한 법률」에 따른 파생결합증권에 표시될 수 있거나 표시되어야 할 권리로서 대통령령으로 정하는 권리\n파. 「자본시장과 금융투자업에 관한 법률」에 따른 증권예탁증권에 표시될 수 있거나 표시되어야 할 권리로서 대통령령으로 정하는 권리\n하. 외국법인등(「자본시장과 금융투자업에 관한 법률」 제9조제16항에 따른 외국법인등을 말한다. 이하 같다)이 국내에서 발행하는 증권(證券) 또는 증서(證書)에 표시될 수 있거나 표시되어야 할 권리로서 가목부터 타목까지의 어느 하나에 해당하는 권리\n거. 가목부터 하목까지의 규정에 따른 권리와 비슷한 권리로서 그 권리의 발생ㆍ변경ㆍ소멸이 전자등록계좌부에 전자등록되는 데에 적합한 것으로서 대통령령으로 정하는 권리"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전자등록» : LegalTerm .electronicSecurities :=
  ⟨"전자등록", "제2조제2호", "“전자등록”이란 주식등의 종류, 종목, 금액, 권리자 및 권리 내용 등 주식등에 관한 권리의 발생ㆍ변경ㆍ소멸에 관한 정보를 전자등록계좌부에 전자적 방식으로 기재하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전자등록계좌부» : LegalTerm .electronicSecurities :=
  ⟨"전자등록계좌부", "제2조제3호", "“전자등록계좌부”란 주식등에 관한 권리의 발생ㆍ변경ㆍ소멸에 대한 정보를 전자적 방식으로 편성한 장부로서 다음 각 목의 장부를 말한다.\n가. 제22조제2항에 따라 작성되는 고객계좌부(이하 “고객계좌부”라 한다)\n나. 제23조제2항에 따라 작성되는 계좌관리기관등 자기계좌부(自己計座簿)(이하 “계좌관리기관등 자기계좌부”라 한다)"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전자등록주식등» : LegalTerm .electronicSecurities :=
  ⟨"전자등록주식등", "제2조제4호", "“전자등록주식등”이란 전자등록계좌부에 전자등록된 주식등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«권리자» : LegalTerm .electronicSecurities :=
  ⟨"권리자", "제2조제5호", "“권리자”란 전자등록주식등의 소유자 또는 질권자, 그 밖에 전자등록주식등에 이해관계가 있는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전자등록기관» : LegalTerm .electronicSecurities :=
  ⟨"전자등록기관", "제2조제6호", "“전자등록기관”이란 주식등의 전자등록에 관한 제도의 운영을 위하여 제5조제1항에 따라 허가를 받은 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«계좌관리기관» : LegalTerm .electronicSecurities :=
  ⟨"계좌관리기관", "제2조제7호", "“계좌관리기관”이란 제19조 각 호의 어느 하나에 해당하는 자로서 제22조제1항에 따른 고객계좌를 관리하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조. 전자등록기관 이외의 자가 "증권등록", "등록결제" 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 전자등록업의 허가 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제2항. 허가의 신청 및 심사 중 ‘3개월 이내’. -/
abbrev bound6p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조제5항. 허가의 신청 및 심사 중 ‘2개월 이내’. -/
abbrev bound6p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제7조제2항. 예비허가 중 ‘2개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조제4항. 임원 등 중 ‘1개월 이내’. -/
abbrev bound13p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조제4항. 임원 등 중 ‘2개월 이내’. -/
abbrev bound13p4n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조제2항. 전자등록기관의 업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항. 전자등록업무규정 중 각 호의 결합(모두). -/
abbrev allItems15p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제19조. 계좌관리기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조제1항. 발행인관리계좌의 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제3항. 발행인관리계좌의 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제4항. 주식등의 신규 전자등록 중 ‘1개월 이내’. -/
abbrev bound25p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제25조제6항. 주식등의 신규 전자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 이미 주권등이 발행된 주식등의 신규 전자등록에 따른 조치 등 중 ‘1개월 이상’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제30조제1항. 계좌간 대체의 전자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 권리의 소멸 등에 따른 변경ㆍ말소의 전자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제3항. 권리의 소멸 등에 따른 변경ㆍ말소의 전자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조. 합병등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제2항. 소유자명세 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제7항. 소유자명세 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제2항. 계좌관리기관의 자료제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제3항. 계좌관리기관의 자료제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제1항. 전자등록기관에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제53조제3항. 전자등록기관에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제53조제4항. 전자등록기관에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제53조제5항. 전자등록기관에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제54조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound56p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제56조제2항. 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound56p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제56조제2항. 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound56p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제57조제1항. 업무이전명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제2항. 업무이전명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조. 발행 절차 및 발행 한도에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems59 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제59조제1호. 발행 절차 및 발행 한도에 관한 특례 중 ‘1억원 이상’(원 단위). -/
abbrev amount59i1 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제59조제2호. 발행 절차 및 발행 한도에 관한 특례 중 ‘1년 이내’. -/
abbrev bound59i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제72조제1항. 한국은행에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제73조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound73p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제73조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제73조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound73p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제73조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount73p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제73조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제73조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound73p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제73조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount73p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제73조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound73p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제73조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount73p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제74조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare74 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제75조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제75조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount75p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제75조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제75조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount75p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ElectronicSecurities
