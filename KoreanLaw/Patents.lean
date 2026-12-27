import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특허법 -/

namespace KoreanLaw.Patents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«발명» : LegalTerm .patents :=
  ⟨"발명", "제2조제1호", "“발명”이란 자연법칙을 이용한 기술적 사상의 창작으로서 고도(高度)한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«특허발명» : LegalTerm .patents :=
  ⟨"특허발명", "제2조제2호", "“특허발명”이란 특허를 받은 발명을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«실시» : LegalTerm .patents :=
  ⟨"실시", "제2조제3호", "“실시”란 다음 각 목의 구분에 따른 행위를 말한다.\n가. 물건의 발명인 경우: 그 물건을 생산ㆍ사용ㆍ양도ㆍ대여ㆍ수출 또는 수입하거나 그 물건의 양도 또는 대여의 청약(양도 또는 대여를 위한 전시를 포함한다. 이하 같다)을 하는 행위\n나. 방법의 발명인 경우: 그 방법을 사용하는 행위 또는 그 방법의 사용을 청약하는 행위\n다. 물건을 생산하는 방법의 발명인 경우: 나목의 행위 외에 그 방법에 의하여 생산한 물건을 사용ㆍ양도ㆍ대여ㆍ수출 또는 수입하거나 그 물건의 양도 또는 대여의 청약을 하는 행위"⟩

/-- 제132조의16제1항. 설치 선언. -/
def «설치».«특허심판원» : Institution .patents :=
  ⟨"특허심판원", "제132조의16제1항", .required, "특허ㆍ실용신안에 관한 취소신청, 특허ㆍ실용신안ㆍ디자인ㆍ상표에 관한 심판과 재심 및 이에 관한 조사ㆍ연구 사무를 관장하게 하기 위하여 지식재산처장 소속으로 특허심판원을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제1항. 제30조 등 적용 후의 출원 전 공지·공용·간행물·통신망 공개를 입력받아 산업상 이용 가능성과 신규성만 검사한다. -/
abbrev novel (industriallyApplicable known usedPublicly published accessible : Prop) : Prop :=
  industriallyApplicable ∧ ¬(known ∨ usedPublicly ∨ published ∨ accessible)

/-- 제29조제2항. 출원 전 통상의 기술자가 제1항의 선행기술로 쉽게 발명할 수 있는 경우의 제한. -/
abbrev inventiveStep (obviousFromPrior patentable : Prop) : Prop :=
  obviousFromPrior → ¬patentable

/-- 제30조제1항. 공지 예외의 사유와 12개월 기한. 제2항의 주장·서류 요건은 따로 확인한다. -/
abbrev grace (holderDisclosure officialPublication againstWill : Prop) (months : Nat) : Prop :=
  months ≤ 12 ∧ ((holderDisclosure ∧ ¬officialPublication) ∨ againstWill)

/-- 제88조제1항. 설정등록일부터 출원일 후 20년이 되는 날까지의 기본 존속기간. 날짜는 같은 척도이며 연장은 별도다. -/
abbrev ordinaryTerm (registered filingPlusTwenty day : Nat) : Prop :=
  registered ≤ day ∧ day ≤ filingPlusTwenty

/-- 제90조제2항. 허가일부터 3개월 이내이고 존속기간 만료 전 6개월의 출원 제한에 걸리지 않을 것. -/
abbrev extensionWindow (withinThreeOfPermit inLastSix : Prop) : Prop :=
  withinThreeOfPermit ∧ ¬inLastSix

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 대리권의 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제8조. 대리권의 불소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조. 개별대리 중 ‘2인 이상’. -/
abbrev bound9 (people : Nat) : Prop :=
  people ≥ 2

/-- 제11조제1항. 복수당사자의 대표 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조제1항. 복수당사자의 대표 중 ‘2인 이상’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조제1항. 기간의 연장 등 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제2항. 절차의 무효 중 ‘2개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제17조. 절차의 추후보완 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조. 절차의 추후보완 중 ‘2개월 이내’. -/
abbrev bound17 (months : Nat) : Prop :=
  months ≤ 2

/-- 제20조. 절차의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조. 외국인의 권리능력 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항. 특허요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제3항. 특허요건 중 각 호의 결합(모두). -/
abbrev allItems29p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제29조제4항. 특허요건 중 각 호의 결합(모두). -/
abbrev allItems29p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제30조제1항. 공지 등이 되지 아니한 발명으로 보는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 공지 등이 되지 아니한 발명으로 보는 경우 중 ‘12개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 12

/-- 제30조제2항. 공지 등이 되지 아니한 발명으로 보는 경우 중 ‘30일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제3항. 공지 등이 되지 아니한 발명으로 보는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제3항제2호. 공지 등이 되지 아니한 발명으로 보는 경우 중 ‘3개월 이내’. -/
abbrev bound30p3i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제2항. 특허를 받을 수 있는 자 중 ‘2명 이상’. -/
abbrev bound33p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제36조제4항. 선출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제3항. 특허출원 중 각 호의 결합(모두). -/
abbrev allItems42p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제42조제4항. 특허출원 중 각 호의 결합(모두). -/
abbrev allItems42p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제46조. 절차의 보정 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제3항. 특허출원의 보정 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제1항. 분할출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항제3호. 분할출원 중 ‘3개월 이내’. -/
abbrev bound52p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제52조제5항. 분할출원 중 ‘30일 이내’. -/
abbrev bound52p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조제6항. 분할출원 중 ‘3개월 이내’. -/
abbrev bound52p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제52조의2제1항. 분리출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제6항. 변경출원 중 ‘3개월 이내’. -/
abbrev bound53p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제54조제1항. 조약에 의한 우선권 주장 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제2항. 조약에 의한 우선권 주장 중 ‘1년 이내’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조제5항. 특허출원 등을 기초로 한 우선권 주장 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제6항. 특허출원 등을 기초로 한 우선권 주장 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조의2제1항. 전문기관 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound58s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제59조제2항. 특허출원심사의 청구 중 ‘3년 이내’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조제3항. 특허출원심사의 청구 중 ‘30일 이내’. -/
abbrev bound59p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제61조. 우선심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조. 특허거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제63조제1항. 거절이유통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제2항. 출원공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조제6항. 출원공개의 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조의3제1항. 특허출원의 회복 중 각 호의 결합(어느 하나). -/
abbrev anyItem67s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조의3제1항. 특허출원의 회복 중 ‘2개월 이내’. -/
abbrev bound67s3p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제79조제1항. 특허료 중 ‘매년’의 주기. -/
abbrev annual79p1 (years : Nat) : Prop :=
  years = 1

/-- 제81조제1항. 특허료의 추가납부 등 중 ‘6개월 이내’. -/
abbrev bound81p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제81조의2제2항. 특허료의 보전 중 ‘1개월 이내’. -/
abbrev bound81s2p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제81조의3제1항. 특허료의 추가납부 또는 보전에 의한 특허출원과 특허권의 회복 등 중 ‘2개월 이내’. -/
abbrev bound81s3p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제81조의3제3항. 특허료의 추가납부 또는 보전에 의한 특허출원과 특허권의 회복 등 중 ‘3개월 이내’. -/
abbrev bound81s3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제83조제1항. 특허료 또는 수수료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제2항. 특허료 또는 수수료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조제1항. 특허료 등의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제84조제1항제4호. 특허료 등의 반환 중 ‘1개월 이내’. -/
abbrev bound84p1i4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제86조제3항. 특허증의 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조제2항. 특허권의 설정등록 및 등록공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제90조제2항. 허가등에 따른 특허권의 존속기간의 연장등록출원 중 ‘3개월 이내’. -/
abbrev bound90p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제90조제8항. 허가등에 따른 특허권의 존속기간의 연장등록출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조. 허가등에 따른 특허권의 존속기간의 연장등록거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem91 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제92조의3제2항. 등록지연에 따른 특허권의 존속기간의 연장등록출원 중 ‘3개월 이내’. -/
abbrev bound92s3p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제92조의4. 등록지연에 따른 특허권의 존속기간의 연장등록거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem92s4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조제1항. 특허권의 효력이 미치지 아니하는 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제101조제1항. 특허권 및 전용실시권의 등록의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제103조의2제1항. 특허권의 이전청구에 따른 이전등록 전의 실시에 의한 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem103s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조제1항. 무효심판청구 등록 전의 실시에 의한 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제105조제2항. 디자인권의 존속기간 만료 후의 통상실시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제107조제1항. 통상실시권 설정의 재정 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제107조제1항제1호. 통상실시권 설정의 재정 중 ‘3년 이상’. -/
abbrev bound107p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제107조제1항제2호. 통상실시권 설정의 재정 중 ‘3년 이상’. -/
abbrev bound107p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제107조제8항. 통상실시권 설정의 재정 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제110조제3항. 재정의 방식 등 중 ‘6개월 이내’. -/
abbrev bound110p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제112조. 대가의 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem112 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제114조제1항. 재정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제132조의2제1항. 특허취소신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem132s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제132조의3제4항. 특허취소신청절차에서의 특허의 정정 중 각 호의 결합(어느 하나). -/
abbrev anyItem132s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제132조의3제4항제1호. 특허취소신청절차에서의 특허의 정정 중 ‘1개월 이내’. -/
abbrev bound132s3p4i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제132조의5제1항. 특허취소신청서 등의 보정ㆍ각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem132s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제132조의17. 특허거절결정 등에 대한 심판 중 ‘3개월 이내’. -/
abbrev bound132s17 (months : Nat) : Prop :=
  months ≤ 3

/-- 제133조제1항. 특허의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem133p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제133조의2제5항. 특허무효심판절차에서의 특허의 정정 중 각 호의 결합(어느 하나). -/
abbrev anyItem133s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제133조의2제5항제1호. 특허무효심판절차에서의 특허의 정정 중 ‘1개월 이내’. -/
abbrev bound133s2p5i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제134조제1항. 특허권 존속기간의 연장등록의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem134p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제134조제2항. 특허권 존속기간의 연장등록의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem134p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제136조제1항. 정정심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem136p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제136조제2항. 정정심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem136p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제136조제6항. 정정심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem136p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제137조제1항. 정정의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem137p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제139조제1항. 공동심판의 청구 등 중 ‘2인 이상’. -/
abbrev bound139p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제141조제1항. 심판청구서 등의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem141p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제141조제5항. 심판청구서 등의 각하 중 ‘7일 이내’. -/
abbrev bound141p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제148조. 심판관의 제척 중 각 호의 결합(어느 하나). -/
abbrev anyItem148 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제151조제2항. 제척 또는 기피의 소명 중 ‘3일 이내’. -/
abbrev bound151p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제154조의2제2항. 전문심리위원 중 ‘1명 이상’. -/
abbrev bound154s2p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제162조제5항. 심결 중 ‘20일 이내’. -/
abbrev bound162p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제180조제1항. 재심청구의 기간 중 ‘30일 이내’. -/
abbrev bound180p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제181조제1항. 재심에 의하여 회복된 특허권의 효력 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem181p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제181조제2항. 재심에 의하여 회복된 특허권의 효력 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem181p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제186조제3항. 심결 등에 대한 소 중 ‘30일 이내’. -/
abbrev bound186p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제190조제2항. 보상금 또는 대가에 관한 불복의 소 중 ‘30일 이내’. -/
abbrev bound190p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제191조. 보상금 또는 대가에 관한 소송에서의 피고 중 각 호의 결합(어느 하나). -/
abbrev anyItem191 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제192조. 국제출원을 할 수 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem192 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제195조. 보정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem195 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제196조제1항. 취하된 것으로 보는 국제출원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem196p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제197조제1항. 대표자 등 중 ‘2인 이상’. -/
abbrev bound197p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제197조제2항. 대표자 등 중 ‘2인 이상’. -/
abbrev bound197p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제203조제3항. 서면의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem203p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제208조제1항. 보정의 특례 등 중 각 호의 결합(모두). -/
abbrev allItems208p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제210조. 출원심사청구시기의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem210 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제214조제1항. 결정에 의하여 특허출원으로 되는 국제출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem214p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제216조제2항. 서류의 열람 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem216p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제217조제1항. 특허출원 등에 관한 서류 등의 반출 및 감정 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem217p1 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제224조. 허위표시의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem224 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제225조제1항. 침해죄 중 ‘7년 이하’. -/
abbrev bound225p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제225조제1항. 침해죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount225p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제226조제1항. 비밀누설죄 등 중 ‘5년 이하’. -/
abbrev bound226p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제226조제1항. 비밀누설죄 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount226p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제226조제2항. 비밀누설죄 등 중 ‘2년 이하’. -/
abbrev bound226p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제226조제2항. 비밀누설죄 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount226p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제227조제1항. 위증죄 중 ‘5년 이하’. -/
abbrev bound227p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제227조제1항. 위증죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount227p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제228조. 허위표시의 죄 중 ‘3년 이하’. -/
abbrev bound228 (years : Nat) : Prop :=
  years ≤ 3

/-- 제228조. 허위표시의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount228 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제229조. 거짓행위의 죄 중 ‘3년 이하’. -/
abbrev bound229 (years : Nat) : Prop :=
  years ≤ 3

/-- 제229조. 거짓행위의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount229 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제229조의2제1항. 비밀유지명령 위반죄 중 ‘5년 이하’. -/
abbrev bound229s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제229조의2제1항. 비밀유지명령 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount229s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제229조의3. 외국에의 특허출원 금지 또는 비밀취급명령 위반죄 중 ‘5년 이하’. -/
abbrev bound229s3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제229조의3. 외국에의 특허출원 금지 또는 비밀취급명령 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount229s3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제230조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare230 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제230조제1호. 양벌규정 중 ‘3억원 이하’(원 단위). -/
abbrev amount230i1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제230조제2호. 양벌규정 중 ‘6천만원 이하’(원 단위). -/
abbrev amount230i2 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제230조제3호. 양벌규정 중 ‘1억원 이하’(원 단위). -/
abbrev amount230i3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제232조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem232p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제232조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount232p1 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.Patents
