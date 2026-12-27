import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전력기술관리법 -/

namespace KoreanLaw.PowerTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전력기술» : LegalTerm .powerTechnology :=
  ⟨"전력기술", "제2조제1호", "“전력기술”이란 「전기사업법」 제2조제16호에 따른 전기설비(이하 “전력시설물”이라 한다)의 계획ㆍ조사ㆍ설계ㆍ시공 및 감리(監理)와 완공된 전력시설물의 유지ㆍ보수ㆍ운용ㆍ관리ㆍ안전ㆍ진단 및 검사에 관한 기술을 말한다. 다만, 「건설산업기본법」에 따른 건설공사로 조성되는 시설물과 「원자력안전법」에 따른 원자로 및 그 관계 시설은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전력기술인» : LegalTerm .powerTechnology :=
  ⟨"전력기술인", "제2조제2호", "“전력기술인”이란 「국가기술자격법」에 따른 전기 분야 기술자격 취득자 및 일정한 학력 또는 경력이 있는 사람으로서 제7조의2에 따라 기후에너지환경부장관의 인정을 받은 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«설계» : LegalTerm .powerTechnology :=
  ⟨"설계", "제2조제3호", "“설계”란 전력시설물의 설치ㆍ보수 공사에 관한 계획서, 설계도면, 설계설명서, 공사비 명세서, 기술계산서 및 이와 관련된 서류[이하 “설계도서(設計圖書)”라 한다]를 작성하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공사감리» : LegalTerm .powerTechnology :=
  ⟨"공사감리", "제2조제4호", "“공사감리”란 전력시설물의 설치ㆍ보수 공사에 대하여 발주자의 위탁을 받은 공사감리업체가 설계도서나 그 밖의 관계 서류의 내용대로 시공되는지 여부를 확인하고, 품질관리ㆍ공사관리 및 안전관리 등에 대한 기술지도를 하며, 관계 법령에 따라 발주자의 권한을 대행하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«감리원» : LegalTerm .powerTechnology :=
  ⟨"감리원", "제2조제5호", "“감리원(監理員)”이란 공사감리업체에 종사하면서 전력시설물의 공사감리업무를 수행하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조제3항. 단체의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제25조. 등록을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제32조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제27조제2항에 따라 위탁받은 업무에 종사하는 단체의 임직원과 제12조와 제13조에 따라 그 업무를 수행하는 감리원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 전력기술진흥기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조. 전력기술의 연구ㆍ개발 등의 권고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제1항. 전력기술인의 인정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제2항. 전력기술인의 인정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 공사감리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제1항. 감리원의 배치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제2항. 감리원의 배치 등 중 ‘30일 이내’. -/
abbrev bound12s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조의2제3항. 감리원의 배치 등 중 ‘30일 이내’. -/
abbrev bound12s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제1항. 설계업ㆍ감리업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의2제1항. 설계ㆍ감리업자 선정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의3. 설계ㆍ공사감리 용역사업의 분리발주 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조. 등록의 취소ㆍ영업정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조. 등록의 취소ㆍ영업정지 중 ‘6개월 이내’. -/
abbrev bound16 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제4호. 등록의 취소ㆍ영업정지 중 ‘6개월 이내’. -/
abbrev bound16i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의2제1항. 설계업ㆍ감리업의 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item2 item3 item4 item5 item6 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조의2제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound27s2p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제27조의2제2항. 벌칙 중 ‘1년 이상’. -/
abbrev bound27s2p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조의2제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound27s2p2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제27조의3제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound27s3p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조의3제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27s3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제27조의3제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound27s3p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조의3제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound27s3p2n2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제27조의3제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount27s3p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제27조의3제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount27s3p2n2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조. 벌칙 중 ‘2년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제29조. 벌칙 중 ‘1년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조의2제1항. 양벌규정 중 ‘2억원 이하’(원 단위). -/
abbrev amount29s2p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제29조의2제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29s2p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제29조의2제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare29s2p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제30조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5

/-- 제30조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제30조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PowerTechnology
