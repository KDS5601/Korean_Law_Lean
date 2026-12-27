import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박직원법 -/

namespace KoreanLaw.ShipOfficers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박» : LegalTerm .shipOfficers :=
  ⟨"선박", "제2조제1호", "“선박”이란 「선박안전법」 제2조제1호에 따른 선박과 「어선법」 제2조제1호에 따른 어선을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 선박은 제외한다.\n가. 총톤수 5톤 미만의 선박. 다만, 총톤수 5톤 미만의 선박이라 하더라도 다음의 어느 하나에 해당하는 선박에 대하여는 이 법을 적용한다.\n1) 여객 정원이 13명 이상인 선박\n2) 「낚시 관리 및 육성법」 제25조에 따라 낚시어선업을 하기 위하여 신고된 어선\n3) 「유선 및 도선사업법」 제3조에 따라 영업구역을 바다로 하여 면허를 받거나 신고된 유선ㆍ도선\n4) 수면비행선박\n나. 주로 노와 삿대로 운전하는 선박\n다. 그 밖에 대통령령으로 정하는 선박"⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«한국선박» : LegalTerm .shipOfficers :=
  ⟨"한국선박", "제2조제1호의2", "“한국선박”이란 선박 중 다음 각 목의 어느 하나에 해당하는 선박을 말한다.\n가. 국유 또는 공유의 선박\n나. 대한민국 국민이 소유하는 선박\n다. 대한민국의 법률에 따라 설립된 상사법인(商事法人)이 소유한 선박\n라. 대한민국에 주된 사무소를 둔 다목의 상사법인 외의 법인으로서 그 대표자(공동대표자인 경우에는 그 전원)가 대한민국 국민인 경우 그 법인이 소유하는 선박"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«외국선박» : LegalTerm .shipOfficers :=
  ⟨"외국선박", "제2조제2호", "“외국선박”이란 한국선박 외의 선박을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«선박직원» : LegalTerm .shipOfficers :=
  ⟨"선박직원", "제2조제3호", "“선박직원”이란 해기사(제10조의2에 따라 승무자격인정을 받은 외국의 해기사를 포함한다)로서 선박에서 선장ㆍ항해사ㆍ기관장ㆍ기관사ㆍ전자기관사ㆍ통신장ㆍ통신사ㆍ운항장 및 운항사의 직무를 수행하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해기사» : LegalTerm .shipOfficers :=
  ⟨"해기사", "제2조제4호", "“해기사”(海技士)란 제4조에 따른 면허를 받은 사람을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«해기사 실습생» : LegalTerm .shipOfficers :=
  ⟨"해기사 실습생", "제2조제4호의2", "“해기사 실습생”이란 해기사 면허를 취득할 목적으로 선박에 승선하여 실습하는 사람을 말한다."⟩

/-- 제2조제4호의3. 정의 선언. -/
def «정의».«지정교육기관» : LegalTerm .shipOfficers :=
  ⟨"지정교육기관", "제2조제4호의3", "“지정교육기관”이란 해양수산부령으로 정하는 바에 따라 해양수산부장관의 지정을 받아 선원이 되고자 하는 자 또는 선원에게 교육을 실시하는 대학ㆍ전문대학 또는 고등학교(이들에 준하는 각종 학교를 포함한다), 해양경비안전교육원, 「한국해양수산연수원법」에 따른 한국해양수산연수원과 그 밖의 교육기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자동화선박» : LegalTerm .shipOfficers :=
  ⟨"자동화선박", "제2조제5호", "“자동화선박”이란 대통령령으로 정하는 자동운항설비를 갖춘 선박을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«승무경력» : LegalTerm .shipOfficers :=
  ⟨"승무경력", "제2조제6호", "“승무경력”이란 선박에 승선하여 복무한 경력을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조의2제5항. 승무자격인정 유효기간과 해당 체약국·당사국 자격 상실 시 즉시 실효. -/
abbrev recognition (lossOfQualification immediatelyInvalid : Prop) (years : Nat) : Prop :=
  years = 5 ∧ (lossOfQualification → immediatelyInvalid)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2. 국가 간 협력 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조제4항. 면허의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의3제1항. 부정행위자에 대한 제재 중 ‘2년 이내’. -/
abbrev bound5s3p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제3항. 면허의 유효기간 및 갱신 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제7조제3항제1호. 면허의 유효기간 및 갱신 등 중 ‘5년 이내’. -/
abbrev bound7p3i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제7조제3항제1호. 면허의 유효기간 및 갱신 등 중 ‘1년 이상’. -/
abbrev bound7p3i1n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제7조제3항제1호의2. 면허의 유효기간 및 갱신 등 중 ‘6개월 이내’. -/
abbrev bound7p3i1s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제3항제1호의2. 면허의 유효기간 및 갱신 등 중 ‘3개월 이상’. -/
abbrev bound7p3i1s2n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제8조. 면허의 실효 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8

/-- 제9조제1항. 면허의 취소 등 중 ‘1년 이내’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제2항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제6항. 면허의 취소 등 중 ‘30일 이내’. -/
abbrev bound9p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 결원이 생긴 경우의 승무기준의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 허가에 의한 승무기준의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제4항. 현장승선실습 계약 체결 등 중 각 호의 결합(모두). -/
abbrev allItems21s2p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제21조의3제4항. 지정교육기관의 현장승선실습 관리 등 중 각 호의 결합(모두). -/
abbrev allItems21s3p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제23조제2항. 권한의 위임ㆍ위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제27조. 벌칙 중 ‘1년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제29조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제31조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ShipOfficers
