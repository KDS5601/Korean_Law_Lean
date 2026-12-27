import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생명연구자원의 확보ㆍ관리 및 활용에 관한 법률 -/

namespace KoreanLaw.ResearchBioresources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생명연구자원» : LegalTerm .researchBioresources :=
  ⟨"생명연구자원", "제2조제1호", "“생명연구자원”이란 생명공학연구의 기반이 되는 자원으로서 연구 또는 산업적으로 실질적, 잠재적 가치가 있는 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 동물, 식물, 미생물, 인체유래 연구자원 등 다양한 생물체의 실물(實物, 유전자원을 포함한다)\n나. 가목을 이용하여 파악된 사실 등의 정보(생명연구데이터를 포함한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유전자원» : LegalTerm .researchBioresources :=
  ⟨"유전자원", "제2조제2호", "“유전자원”이란 유전의 기능적 단위를 포함하는 식물ㆍ동물ㆍ미생물 또는 그 밖에 유전적 기원이 되는 유전물질 중 실질적 또는 잠재적 가치를 지닌 물질을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«생명연구데이터» : LegalTerm .researchBioresources :=
  ⟨"생명연구데이터", "제2조제2호의2", "“생명연구데이터”란 생명공학연구 수행과정의 산출물로서 광(光) 또는 전자(電磁)적 방식으로 처리될 수 있는 자료 또는 정보를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가연구개발사업» : LegalTerm .researchBioresources :=
  ⟨"국가연구개발사업", "제2조제3호", "“국가연구개발사업”이란 「국가연구개발혁신법」 제2조제1호에 따른 국가연구개발사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연구기관» : LegalTerm .researchBioresources :=
  ⟨"연구기관", "제2조제4호", "“연구기관”이란 다음 각 목의 연구기관을 말한다.\n가. 국공립 연구기관\n나. 「특정연구기관 육성법」의 적용을 받는 연구기관\n다. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 연구기관\n라. 「기업부설연구소등의 연구개발 지원에 관한 법률」 제7조제1항에 따라 인정받은 기업부설연구소\n마. 「산업기술연구조합 육성법」에 따른 산업기술연구조합\n바. 「고등교육법」 제2조에 따른 학교 및 그 부설연구소"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 생명연구자원 관리 기본계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제23조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
기탁등록보존기관, 책임기관, 생명연구자원정보센터 또는 국가생명연구자원정보센터에서 생명연구자원의 확보ㆍ보존ㆍ관리ㆍ활용 및 유통 업무에 종사하는 사람으로서 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제26조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제24조 또는 제25조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 생명연구자원 관리 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 생명연구자원 관리 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조의2제2항. 생명연구자원에 대한 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의4제1항. 국외반출승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 국가생명연구자원정보센터의 지정 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제1항. 지정의 취소 등 중 ‘60일 이내’. -/
abbrev bound12p1n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제1항. 통계간행물의 발간 등 중 ‘매년’의 주기. -/
abbrev annual19p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조. 벌칙 중 ‘2년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ResearchBioresources
