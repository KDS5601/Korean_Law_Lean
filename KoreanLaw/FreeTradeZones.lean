import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자유무역지역의 지정 및 운영에 관한 법률 -/

namespace KoreanLaw.FreeTradeZones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자유무역지역» : LegalTerm .freeTradeZones :=
  ⟨"자유무역지역", "제2조제1호", "“자유무역지역”이란 「관세법」, 「대외무역법」 등 관계 법률에 대한 특례와 지원을 통하여 자유로운 제조ㆍ물류ㆍ유통 및 무역활동 등을 보장하기 위한 지역으로서 제4조에 따라 지정된 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«입주기업체» : LegalTerm .freeTradeZones :=
  ⟨"입주기업체", "제2조제2호", "“입주기업체”란 제10조제1항제1호부터 제5호까지 및 같은 조 제2항에 따른 입주 자격을 갖춘 자로서 제11조에 따라 입주계약을 체결한 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지원업체» : LegalTerm .freeTradeZones :=
  ⟨"지원업체", "제2조제3호", "“지원업체”란 제10조제1항제6호에 따른 입주 자격을 갖춘 자로서 제11조에 따라 입주계약을 체결한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국인투자기업» : LegalTerm .freeTradeZones :=
  ⟨"외국인투자기업", "제2조제4호", "“외국인투자기업”이란 「외국인투자 촉진법」 제2조제1항제6호에 따른 기업으로서 같은 법 제4조제3항 또는 제4항에 따라 외국인투자가 제한되는 업종에 해당하지 아니하는 업종을 경영하는 기업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공장» : LegalTerm .freeTradeZones :=
  ⟨"공장", "제2조제5호", "“공장”이란 「산업집적활성화 및 공장설립에 관한 법률」 제2조제1호에 따른 공장을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«관세등» : LegalTerm .freeTradeZones :=
  ⟨"관세등", "제2조제6호", "“관세등”이란 관세, 부가가치세, 임시수입부가세, 주세, 개별소비세, 교통ㆍ에너지ㆍ환경세, 농어촌특별세 또는 교육세를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«관세영역» : LegalTerm .freeTradeZones :=
  ⟨"관세영역", "제2조제7호", "“관세영역”이란 자유무역지역 외의 국내지역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«수입» : LegalTerm .freeTradeZones :=
  ⟨"수입", "제2조제8호", "“수입”이란 「관세법」 제2조제1호에 따른 수입을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«수출» : LegalTerm .freeTradeZones :=
  ⟨"수출", "제2조제9호", "“수출”이란 「관세법」 제2조제2호에 따른 수출을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«외국물품» : LegalTerm .freeTradeZones :=
  ⟨"외국물품", "제2조제10호", "“외국물품”이란 「관세법」 제2조제4호에 따른 외국물품을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«내국물품» : LegalTerm .freeTradeZones :=
  ⟨"내국물품", "제2조제11호", "“내국물품”이란 「관세법」 제2조제5호에 따른 내국물품을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«지식서비스산업» : LegalTerm .freeTradeZones :=
  ⟨"지식서비스산업", "제2조제12호", "“지식서비스산업”이란 「산업발전법」 제8조제2항에 따른 지식서비스산업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제27조제4항. 통제시설의 설치 등. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제55조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제55조제3항에 따라 관리권자로부터 위탁받은 업무에 종사하는 법인의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 자유무역지역의 지정 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조제5항. 자유무역지역의 지정 등 중 ‘14일 이상’. -/
abbrev bound4p5 (days : Nat) : Prop :=
  days ≥ 14

/-- 제5조. 자유무역지역의 지정 요건 중 각 호의 결합(모두). -/
abbrev allItems5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제7조제3항. 자유무역지역 예정지역의 지정 등 중 ‘3년 이내’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제1항. 입주 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제11조제2항. 입주계약 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제15조제2항. 입주계약의 해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6

/-- 제15조제2항제4호. 입주계약의 해지 등 중 ‘3개월 이내’. -/
abbrev bound15p2i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제6항. 입주계약의 해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제3항. 국유의 토지 또는 공장등의 임대 및 매각 중 ‘50년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 50

/-- 제17조제4항. 국유의 토지 또는 공장등의 임대 및 매각 중 ‘10년 이내’. -/
abbrev bound17p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조제3항. 공유의 토지 또는 공장등의 임대 및 매각 중 ‘50년 이내’. -/
abbrev bound18p3 (years : Nat) : Prop :=
  years ≤ 50

/-- 제18조제4항. 공유의 토지 또는 공장등의 임대 및 매각 중 ‘10년 이내’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제22조제1항. 영구시설물등의 축조 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제7항. 토지 또는 공장등의 처분제한 중 ‘3년 이내’. -/
abbrev bound25p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제1항. 물품의 반입 또는 수입 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제4항. 물품의 반입 또는 수입 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제5항. 물품의 반입 또는 수입 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제3항. 내국물품의 반출 확인 중 ‘5년 이내’. -/
abbrev bound31p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제3항. 물품의 반출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조제3항. 물품의 반출 등 중 ‘1년 이내’. -/
abbrev bound37p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제1항. 물품의 폐기 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조의2제1항. 반입정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40s2p1 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제40조의2제2항. 반입정지 등 중 ‘100분의 3 이하’. -/
abbrev ratio40s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 3 * base

/-- 제41조의2제1항. 지식재산권 등의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s2p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조의2제2항. 자유무역지역 경쟁력강화사업 추진계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems49s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제56조. 벌칙 중 ‘7년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 7

/-- 제56조. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제57조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound57p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조. 벌칙 중 ‘3년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제59조. 벌칙 중 ‘1년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제60조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제60조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제61조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3s2 item4 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3s2 ∨ item4 ∨ item6 ∨ item7

/-- 제61조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제61조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount61n2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제63조. 밀수 전용 운반기구의 몰수 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제1항. 밀수품의 취득죄 등 중 ‘3년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제68조제1항. 양벌 규정 및 「형법」 규정의 배제 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare68p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제70조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제70조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제70조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p3 (item1 item2 item4 item5 item6 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제70조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount70p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제70조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p4 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제70조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount70p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FreeTradeZones
