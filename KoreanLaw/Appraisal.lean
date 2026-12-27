import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 감정평가 및 감정평가사에 관한 법률 -/

namespace KoreanLaw.Appraisal

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«토지등» : LegalTerm .appraisal :=
  ⟨"토지등", "제2조제1호", "\"토지등\"이란 토지 및 그 정착물, 동산, 그 밖에 대통령령으로 정하는 재산과 이들에 관한 소유권 외의 권리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«감정평가» : LegalTerm .appraisal :=
  ⟨"감정평가", "제2조제2호", "\"감정평가\"란 토지등의 경제적 가치를 판정하여 그 결과를 가액(價額)으로 표시하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«감정평가업» : LegalTerm .appraisal :=
  ⟨"감정평가업", "제2조제3호", "\"감정평가업\"이란 타인의 의뢰에 따라 일정한 보수를 받고 토지등의 감정평가를 업(業)으로 행하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«감정평가법인등» : LegalTerm .appraisal :=
  ⟨"감정평가법인등", "제2조제4호", "\"감정평가법인등\"이란 제21조에 따라 사무소를 개설한 감정평가사와 제29조에 따라 인가를 받은 감정평가법인을 말한다."⟩

/-- 제33조제1항. 설치 선언. -/
def «설치».«한국감정평가사협회» : Institution .appraisal :=
  ⟨"한국감정평가사협회", "제33조제1항", .required, "감정평가사의 품위 유지와 직무의 개선ㆍ발전을 도모하고, 회원의 관리 및 지도에 관한 사무를 하도록 하기 위하여 한국감정평가사협회(이하 \"협회\"라 한다)를 둔다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«감정평가관리ㆍ징계위원회» : Institution .appraisal :=
  ⟨"감정평가관리ㆍ징계위원회", "제40조제1항", .required, "다음 각 호의 사항을 심의 또는 의결하기 위하여 국토교통부에 감정평가관리ㆍ징계위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 감정평가 관계 법령의 제정ㆍ개정에 관한 사항 중 국토교통부장관이 회의에 부치는 사항\n1의2. 제3조제5항에 따른 실무기준의 변경에 관한 사항\n2. 제14조에 따른 감정평가사시험에 관한 사항\n3. 제23조에 따른 수수료의 요율 및 실비의 범위에 관한 사항\n4. 제39조에 따른 징계에 관한 사항\n5. 그 밖에 감정평가와 관련하여 국토교통부장관이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제1항. 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 시험의 일부면제 중 ‘5년 이상’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조제1항. 부정행위자에 대한 제재 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 등록 및 갱신등록 중 ‘3년 이상’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제18조제1항. 등록 및 갱신등록의 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제2항. 사무소 개설 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제6항. 설립 등 중 ‘20일 이내’. -/
abbrev bound29p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제29조제11항. 설립 등 중 ‘3개월 이내’. -/
abbrev bound29p11 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 자본금 등 중 ‘2억원 이상’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제31조제2항. 자본금 등 중 ‘6개월 이내’. -/
abbrev bound31p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항. 인가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제32조제1항. 인가취소 등 중 ‘2년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제1항제7호. 인가취소 등 중 ‘3개월 이내’. -/
abbrev bound32p1i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제34조제2항. 회칙 중 각 호의 결합(모두). -/
abbrev allItems34p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제39조제1항. 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제39조제1항제12호. 징계 중 ‘1년 이상’. -/
abbrev bound39p1i12 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제1항제12호. 징계 중 ‘2회 이상’. -/
abbrev bound39p1i12n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제39조의2제2항. 징계의 공고 중 ‘3개월 이상’. -/
abbrev bound39s2p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제42조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound42p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제42조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound42p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제1항. 과징금 납부기한의 연장과 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항. 과징금 납부기한의 연장과 분할납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제49조. 벌칙 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조. 벌칙 중 ‘1년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item5 item7 : Prop) : Prop :=
  item5 ∨ item7

/-- 제52조제2항. 과태료 중 ‘400만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제52조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제52조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제4항. 과태료 중 ‘150만원 이하’(원 단위). -/
abbrev amount52p4 (won : Nat) : Prop :=
  won ≤ 1500000

end KoreanLaw.Appraisal
