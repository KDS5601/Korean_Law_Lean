import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공인회계사법 -/

namespace KoreanLaw.PublicAccountants

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조의2제1항. 설치 선언. -/
def «설치».«공인회계사자격ㆍ징계위원회» : Institution .publicAccountants :=
  ⟨"공인회계사자격ㆍ징계위원회", "제6조의2제1항", .required, "공인회계사자격의 취득과 공인회계사의 징계에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 금융위원회에 공인회계사자격ㆍ징계위원회를 둔다.\n1. 공인회계사자격의 취득에 관한 사항\n가. 공인회계사의 시험과목 등 시험에 관한 사항\n나. 시험선발인원의 결정에 관한 사항\n다. 그 밖에 공인회계사자격의 취득에 관한 중요사항\n2. 공인회계사의 징계에 관한 사항"⟩

/-- 제40조의2제1호. 정의 선언. -/
def «정의».«외국공인회계사» : LegalTerm .publicAccountants :=
  ⟨"외국공인회계사", "제40조의2제1호", "\"외국공인회계사\"란 대한민국 외의 국가에서 그 나라의 법령에 따라 업무를 수행하는 데에 필요한 모든 요건을 갖추고 등록한 공인회계사 중 제40조의4제1항에 따라 금융위원회에 등록한 자를 말한다."⟩

/-- 제40조의2제2호. 정의 선언. -/
def «정의».«외국회계법인» : LegalTerm .publicAccountants :=
  ⟨"외국회계법인", "제40조의2제2호", "\"외국회계법인\"이란 대한민국 외의 국가에서 그 나라의 법령에 따라 설립되고 그 본점 사무소가 그 나라에 있는 회계법인 또는 이에 준하는 단체 중 제40조의7제1항에 따라 등록한 법인 또는 단체를 말한다."⟩

/-- 제40조의2제3호. 정의 선언. -/
def «정의».«외국회계사무소» : LegalTerm .publicAccountants :=
  ⟨"외국회계사무소", "제40조의2제3호", "\"외국회계사무소\"란 외국공인회계사 또는 외국회계법인이 제40조의3에 따른 직무를 수행하기 위하여 국내에 개설하는 사무소를 말한다."⟩

/-- 제40조의2제4호. 정의 선언. -/
def «정의».«원자격국» : LegalTerm .publicAccountants :=
  ⟨"원자격국", "제40조의2제4호", "\"원(原)자격국\"이란 외국의 공인회계사 또는 외국회계법인이 적법하게 업무를 수행하는 데에 필요한 모든 절차를 마친 국가(외국회계법인의 경우에는 본점 사무소가 설치된 국가를 말한다)를 말한다. 다만, 한 국가 내에서 지역적으로 한정된 자격을 부여하는 여러 개의 주, 성(省), 자치구 등이 있는 경우에는 그 국가의 법률에 따라 그 자격이 통용되는 주, 성, 자치구 등의 전부를 원자격국으로 본다."⟩

/-- 제40조의2제5호. 정의 선언. -/
def «정의».«조약 등» : LegalTerm .publicAccountants :=
  ⟨"조약 등", "제40조의2제5호", "\"조약 등\"이란 자유무역협정 등 그 밖의 명칭 여하를 불문하고 대한민국이 외국(국가연합, 경제공동체 등 국가의 연합체를 포함한다)과 각 당사국에서의 공인회계사 사무에 관한 협약을 체결하고 효력이 발생한 일체의 합의를 말한다."⟩

/-- 제45조제2항. 설치 선언. -/
def «설치».«분쟁조정위원회» : Institution .publicAccountants :=
  ⟨"분쟁조정위원회", "제45조제2항", .required, "제1항의 규정에 의한 분쟁의 조정을 위하여 공인회계사회에 분쟁조정위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조의2제2항. 제1항 처분일부터 5년간 공인회계사시험 응시 금지. -/
abbrev barred (sanctioned fiveYearsElapsed : Prop) : Prop :=
  sanctioned ∧ ¬fiveYearsElapsed

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조의2제1항. 부정행위자에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항제1호. 시험의 일부면제 중 ‘3년이상’. -/
abbrev bound6p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제1항제2호. 시험의 일부면제 중 ‘3년이상’. -/
abbrev bound6p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제1항제3호. 시험의 일부면제 중 ‘5년이상’. -/
abbrev bound6p1i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제1항제4호. 시험의 일부면제 중 ‘5년이상’. -/
abbrev bound6p1i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제3항. 시험의 일부면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 등록 중 ‘1년 이상’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제7조제4항. 등록 중 ‘3년이상’. -/
abbrev bound7p4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제21조제1항제1호. 직무제한 중 ‘1년 이내’. -/
abbrev bound21p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제1항제2호. 직무제한 중 ‘1년 이내’. -/
abbrev bound21p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제2항. 직무제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제23조제2항. 설립 중 각 호의 결합(모두). -/
abbrev allItems23p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제26조제1항. 이사 등 중 ‘3명 이상’. -/
abbrev bound26p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제26조제2항. 이사 등 중 ‘7명 이상’. -/
abbrev bound26p2 (people : Nat) : Prop :=
  people ≥ 7

/-- 제26조제5항. 이사 등 중 ‘3명 이상’. -/
abbrev bound26p5 (people : Nat) : Prop :=
  people ≥ 3

/-- 제27조제1항. 자본금등 중 ‘5억원 이상’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제33조제1항제3호. 직무제한 중 ‘1년 이내’. -/
abbrev bound33p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제1항. 등록취소 등 중 ‘1년이내’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조의5. 외국공인회계사의 등록거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조의6. 외국공인회계사의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조의8. 외국회계법인의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s8 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제40조의8. 외국회계법인의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound40s8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조의8제13호. 외국회계법인의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound40s8i13 (months : Nat) : Prop :=
  months ≤ 3

/-- 제40조의9제1항. 외국공인회계사의 업무수행 방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의12. 회계법인에 대한 출자 중 ‘100분의 50 미만’. -/
abbrev ratio40s12 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제40조의12. 회계법인에 대한 출자 중 ‘100분의 10 미만’. -/
abbrev ratio40s12n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 10 * base

/-- 제40조의13제1항. 영업보고서 등 제출 중 ‘3개월 이내’. -/
abbrev bound40s13p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제40조의14제1항. 체류 의무 중 ‘180일 이상’. -/
abbrev bound40s14p1 (days : Nat) : Prop :=
  days ≥ 180

/-- 제40조의17제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제40조의17제1항제10호. 징계 중 ‘100분의 10 이상’. -/
abbrev ratio40s17p1i10 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제40조의17제1항제11호. 징계 중 ‘180일 미만’. -/
abbrev bound40s17p1i11 (days : Nat) : Prop :=
  days < 180

/-- 제48조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의2제2항. 조치 등의 통보 및 공고 등 중 ‘3개월 이상’. -/
abbrev bound48s2p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제52조의2제1항. 과징금의 부과 중 ‘5억원 이하’(원 단위). -/
abbrev amount52s2p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제52조의2제1항. 과징금의 부과 중 ‘1억원 이하’(원 단위). -/
abbrev amount52s2p1n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제52조의3제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound52s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조의3제1항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound52s3p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조의4제3항. 과징금의 납부기한 연기 및 분할 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s4p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound53p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제53조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제53조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound53p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제53조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제53조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제53조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound53p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound53p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조제5항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount53p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제53조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제6항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount53p6 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제54조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound54p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제54조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제54조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.PublicAccountants
