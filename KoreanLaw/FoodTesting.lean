import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식품ㆍ의약품분야 시험ㆍ검사 등에 관한 법률 -/

namespace KoreanLaw.FoodTesting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식품ㆍ의약품분야» : LegalTerm .foodTesting :=
  ⟨"식품ㆍ의약품분야", "제2조제1호", "“식품ㆍ의약품분야”란 다음 각 목의 어느 하나와 관련된 분야를 말한다.\n가. 「식품위생법」에 따른 식품(「건강기능식품에 관한 법률」 에 따른 건강기능식품을 포함한다), 식품첨가물, 기구 또는 용기ㆍ포장\n나. 「축산물 위생관리법」에 따른 축산물\n다. 「약사법」에 따른 의약품, 의약외품, 한약 및 한약제제\n라. 「의료기기법」에 따른 의료기기\n마. 「화장품법」에 따른 화장품 및 화장품에 사용하는 원료\n바. 「위생용품 관리법」 제2조제1호에 따른 위생용품"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«시험» : LegalTerm .foodTesting :=
  ⟨"시험", "제2조제2호", "“시험”이란 대상물에 대하여 물리적ㆍ화학적ㆍ전기적ㆍ기계적ㆍ위생학적ㆍ제제(製劑)학적ㆍ생물학적ㆍ미생물학적 등의 방법으로 분석 또는 측정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«검사» : LegalTerm .foodTesting :=
  ⟨"검사", "제2조제3호", "“검사”란 대상물이 성분이나 규격, 그 밖의 검사기준에 부합하는지에 대한 조사를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«실험실정보관리시스템» : LegalTerm .foodTesting :=
  ⟨"실험실정보관리시스템", "제2조제4호", "“실험실정보관리시스템”이란 실험실에서 생성되는 데이터를 수집하여 전자적인 형태로 저장하고 데이터 송수신 및 분석 관리를 수행하는 정보시스템을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«시험ㆍ검사발전심의위원회» : Institution .foodTesting :=
  ⟨"시험ㆍ검사발전심의위원회", "제5조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 식품의약품안전처장 소속으로 식품ㆍ의약품분야 시험ㆍ검사발전심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획에 관한 사항\n2. 시험ㆍ검사의 운영체계 및 관련 정책에 관한 사항\n3. 그 밖에 시험ㆍ검사에 관한 사항으로서 식품의약품안전처장이 심의에 부치는 사항"⟩

/-- 제5조제3항. 설치 선언. -/
def «설치».«실무위원회» : Institution .foodTesting :=
  ⟨"실무위원회", "제5조제3항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 분야별로 실무위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 시험ㆍ검사발전기본계획. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제23조제2항. 관계 기관의 협조. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 시험ㆍ검사발전기본계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 시험ㆍ검사발전기본계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제5조제2항. 시험ㆍ검사발전심의위원회 중 ‘10명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제6조제5항. 시험ㆍ검사기관의 지정 등 중 ‘1개월 이내’. -/
abbrev bound6p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제6항. 시험ㆍ검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항제1호. 시험ㆍ검사기관 지정의 유효기간 등 중 ‘1년 이상’. -/
abbrev bound7p3i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제7조제3항제2호. 시험ㆍ검사기관 지정의 유효기간 등 중 ‘3회 이상’. -/
abbrev bound7p3i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제7조제3항제3호. 시험ㆍ검사기관 지정의 유효기간 등 중 ‘3회 이상’. -/
abbrev bound7p3i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제8조제1항. 국외시험ㆍ검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 시험ㆍ검사기관의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제3항. 시험ㆍ검사기관의 승계 중 ‘1개월 이내’. -/
abbrev bound9p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제1항. 시험ㆍ검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item12s2 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14

/-- 제10조제1항. 시험ㆍ검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제1항제6호. 시험ㆍ검사기관의 지정취소 등 중 ‘1개월 이내’. -/
abbrev bound10p1i6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제1항제10호. 시험ㆍ검사기관의 지정취소 등 중 ‘매년’의 주기. -/
abbrev annual10p1i10 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 시험ㆍ검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제2항. 시험ㆍ검사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제3항. 시험ㆍ검사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제3항제2호. 시험ㆍ검사기관의 지정취소 등 중 ‘2년 이내’. -/
abbrev bound10p3i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제1항. 시험ㆍ검사기관의 준수사항 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제3항. 우수시험ㆍ검사기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제4항. 우수시험ㆍ검사기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 교육 중 ‘매년’의 주기. -/
abbrev annual17p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제2항. 교육기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 과징금 중 ‘10억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제23조제2항. 관계 기관의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제28조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제28조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제30조제1항제1호. 과태료 중 ‘1개월 이내’. -/
abbrev bound30p1i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제30조제1항제2호. 과태료 중 ‘1개월 이내’. -/
abbrev bound30p1i2 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.FoodTesting
