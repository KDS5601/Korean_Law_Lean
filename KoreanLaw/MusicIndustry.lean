import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 음악산업진흥에 관한 법률 -/

namespace KoreanLaw.MusicIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«음악» : LegalTerm .musicIndustry :=
  ⟨"음악", "제2조제1호", "“음악”이라 함은 소리를 소재로 박자ㆍ선율ㆍ화성ㆍ음색 등을 일정한 법칙과 형식으로 종합하여 사상과 감정을 나타낸 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«음악산업» : LegalTerm .musicIndustry :=
  ⟨"음악산업", "제2조제2호", "“음악산업”이라 함은 음악의 창작ㆍ공연ㆍ교육, 음반ㆍ음악파일ㆍ음악영상물ㆍ음악영상파일의 제작ㆍ유통ㆍ수출ㆍ수입, 악기ㆍ음향기기 제조 및 노래연습장업 등과 이와 관련된 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«음원» : LegalTerm .musicIndustry :=
  ⟨"음원", "제2조제3호", "“음원”이라 함은 음 또는 음의 표현으로서 유형물에 고정시킬 수 있거나 전자적 형태로 수록할 수 있는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«음반» : LegalTerm .musicIndustry :=
  ⟨"음반", "제2조제4호", "“음반”이라 함은 음원이 유형물에 고정되어 재생하여 들을 수 있도록 제작된 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«음악파일» : LegalTerm .musicIndustry :=
  ⟨"음악파일", "제2조제5호", "“음악파일”이라 함은 음원이 복제ㆍ전송ㆍ송신ㆍ수신될 수 있도록 전자적 형태로 제작되거나 전자적 기기에 수록된 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«음악영상물» : LegalTerm .musicIndustry :=
  ⟨"음악영상물", "제2조제6호", "“음악영상물”이라 함은 음원의 내용을 표현하기 위하여 해당 음원에 영상이 포함되어 제작된 것을 말하며 음악의 실연(實演)에 대한 영상물을 포함한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«음악영상파일» : LegalTerm .musicIndustry :=
  ⟨"음악영상파일", "제2조제7호", "“음악영상파일”이라 함은 음악영상물이 복제ㆍ전송ㆍ송신ㆍ수신될 수 있도록 전자적 형태로 제작되거나 전자적 기기에 수록된 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«음반ㆍ음악영상물제작업» : LegalTerm .musicIndustry :=
  ⟨"음반ㆍ음악영상물제작업", "제2조제8호", "“음반ㆍ음악영상물제작업”이라 함은 음반, 음악파일, 음악영상물, 음악영상파일(이하 “음반등”이라 한다)을 기획제작하거나 복제제작하는 영업을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«음반ㆍ음악영상물배급업» : LegalTerm .musicIndustry :=
  ⟨"음반ㆍ음악영상물배급업", "제2조제9호", "“음반ㆍ음악영상물배급업”이라 함은 음반 등을 수입(원판수입을 포함한다)하거나 그 저작권을 소유ㆍ관리하여 음반ㆍ음악영상물판매업자 또는 온라인음악서비스제공업자에게 공급하는 영업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«음반ㆍ음악영상물판매업» : LegalTerm .musicIndustry :=
  ⟨"음반ㆍ음악영상물판매업", "제2조제10호", "“음반ㆍ음악영상물판매업”이라 함은 음반 및 음악영상물을 소비자에게 직접 판매하는 영업을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«온라인음악서비스제공업» : LegalTerm .musicIndustry :=
  ⟨"온라인음악서비스제공업", "제2조제11호", "“온라인음악서비스제공업”이라 함은 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호의 규정에 따른 정보통신망을 이용하여 음악파일ㆍ음악영상파일을 소비자의 이용에 제공하는 영업을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«식별표시» : LegalTerm .musicIndustry :=
  ⟨"식별표시", "제2조제12호", "“식별표시”라 함은 음반등의 유통통계ㆍ검색ㆍ검증 등에 활용하기 위하여 「콘텐츠산업 진흥법」 제23조에 따라 문화체육관광부장관이 음반 등에 부여한 식별번호ㆍ기호 등을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«노래연습장업» : LegalTerm .musicIndustry :=
  ⟨"노래연습장업", "제2조제13호", "“노래연습장업”이라 함은 연주자를 두지 아니하고 반주에 맞추어 노래를 부를 수 있도록 하는 영상 또는 무영상 반주장치 등의 시설을 갖추고 공중의 이용에 제공하는 영업을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .musicIndustry :=
  ⟨"청소년", "제2조제14호", "“청소년”이란 「청소년 보호법」 제2조제1호에 따른 청소년을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제2항. 온라인음악서비스제공업의 신고 의무와 대통령령상 예외. -/
abbrev onlineService (intendsBusiness exemptByDecree reported : Prop) : Prop :=
  intendsBusiness ∧ ¬exemptByDecree → reported

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 음악산업진흥종합계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제19조. 영업의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 영업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제3항. 영업의 승계 등 중 ‘30일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제4항. 영업의 승계 등 중 ‘7일 이내’. -/
abbrev bound23p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제24조제1항. 폐업 및 직권말소 중 ‘30일 이내’. -/
abbrev bound24p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제2항. 등록취소 등 중 ‘7일 이내’. -/
abbrev bound27p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제1항. 과징금 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과징금 부과 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제2항. 과징금 부과 중 ‘매년’의 주기. -/
abbrev annual28p2 (years : Nat) : Prop :=
  years = 1

/-- 제30조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제34조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound34p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound34p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제4항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount34p4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제34조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제36조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MusicIndustry
