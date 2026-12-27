import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 위생용품 관리법 -/

namespace KoreanLaw.HygieneProducts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«위생용품» : LegalTerm .hygieneProducts :=
  ⟨"위생용품", "제2조제1호", "“위생용품”이란 인체에 직ㆍ간접적으로 접촉하는 용품으로서 보건위생 확보를 위하여 특별한 안전관리가 필요한 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 세척제로서 다음의 어느 하나에 해당하는 것\n1) 야채, 과일 등을 씻는 데 사용되는 제제(製劑)\n2) 식품의 용기나 가공기구, 조리기구 등을 씻는 데 사용되는 제제\n나. 헹굼보조제: 자동식기세척기의 최종 헹굼과정에서 식기류에 남아있는 잔류물 제거, 건조 촉진 등 보조적 역할을 위하여 사용되는 제제\n다. 위생물수건: 「식품위생법」 제36조제1항제3호에 따른 식품접객업의 영업소에서 손을 닦는 용도 등으로 사용할 수 있도록 포장된 물수건\n라. 구강관리용품: 구강위생 확보, 구강건강의 증진 및 유지 등의 목적으로 제조된 칫솔, 치실, 설태제거기(혀에 낀 이물질을 제거하기 위하여 사용하는 것을 말한다)\n마. 문신용 염료: 인체의 피부에 무늬 등을 새기기 위한 피부 착색 물질로서 대통령령으로 정하는 것\n바. 기타 위생용품\n1) 일회용 컵ㆍ숟가락ㆍ젓가락ㆍ포크ㆍ나이프ㆍ빨대\n2) 화장지, 일회용 행주ㆍ타월ㆍ종이냅킨, 「식품위생법」 제36조제1항제3호에 따른 식품접객업의 영업소에서 손을 닦는 용도 등으로 사용할 수 있도록 포장된 물티슈\n3) 일회용 이쑤시개ㆍ면봉ㆍ기저귀\n4) 그 밖에 대통령령으로 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«위생용품제조업» : LegalTerm .hygieneProducts :=
  ⟨"위생용품제조업", "제2조제2호", "“위생용품제조업”이란 판매하거나 영업에 사용할 목적으로 위생물수건을 제외한 위생용품을 제조ㆍ가공ㆍ소분[(小分): 완제품을 나누어 유통을 목적으로 재포장하는 것을 말한다. 이하 같다]하는 영업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«위생용품수입업» : LegalTerm .hygieneProducts :=
  ⟨"위생용품수입업", "제2조제3호", "“위생용품수입업”이란 판매하거나 영업에 사용할 목적으로 위생물수건을 제외한 위생용품을 수입하는 영업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«위생물수건처리업» : LegalTerm .hygieneProducts :=
  ⟨"위생물수건처리업", "제2조제4호", "“위생물수건처리업”이란 위생물수건을 세척ㆍ살균ㆍ소독 등의 방법으로 처리(이하 “위생처리”라 한다)하여 포장ㆍ대여하는 영업을 말한다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«영업자단체» : Institution .hygieneProducts :=
  ⟨"영업자단체", "제24조제1항", .optional, "영업자는 해당 영업의 건전한 발전과 국민보건 향상을 위하여 영업자단체(이하 “단체”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제3항. 위생용품 등 검사일부터 기록 보존기간. -/
abbrev records (coveredOperator inspected recordsKept : Prop) (years : Nat) : Prop :=
  coveredOperator ∧ inspected → recordsKept ∧ years = 2

/-- 제31조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제29조제2항에 따라 위탁받은 업무에 종사하는 자. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조. 영업신고의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제1항. 영업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제2항. 영업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제3항. 영업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 위생교육 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제3항. 위생교육 중 ‘6개월 이내’. -/
abbrev bound9p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제4항. 위생교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 허위표시 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 폐기처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제17조제1항. 영업정지 또는 영업소 폐쇄 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item11 item11s2 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12

/-- 제17조제1항. 영업정지 또는 영업소 폐쇄 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항. 품목 등 제조정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제18조제1항. 품목 등 제조정지 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제2항. 폐쇄조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 영업정지 등의 처분에 갈음하여 부과하는 과징금 처분 중 ‘2억원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제23조. 위반사실 등의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 국고 보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의3제2항. 위생용품수입정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item11 item12 item12s2 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14

/-- 제32조. 벌칙 중 ‘1년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.HygieneProducts
