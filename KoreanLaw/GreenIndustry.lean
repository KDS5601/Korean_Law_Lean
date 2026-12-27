import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경친화적 산업구조로의 전환촉진에 관한 법률 -/

namespace KoreanLaw.GreenIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«청정생산기술» : LegalTerm .greenIndustry :=
  ⟨"청정생산기술", "제2조제1호", "“청정생산기술”이란 제품의 설계ㆍ생산공정 등 생산과정에서 환경오염을 제거하거나 줄이기 위한 기술과 녹색제품을 생산하기 위한 기술을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«재생자원» : LegalTerm .greenIndustry :=
  ⟨"재생자원", "제2조제1호의2", "“재생자원”이란 「폐기물관리법」 제2조제7호에 따라 재활용 과정의 일부 또는 전부를 거쳐 원재료 및 부품 등으로 이용할 수 있는 유용한 물질을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«환경설비» : LegalTerm .greenIndustry :=
  ⟨"환경설비", "제2조제2호", "“환경설비”란 환경오염을 제거하고 줄이기 위한 기기(器機)와 장치를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재제조» : LegalTerm .greenIndustry :=
  ⟨"재제조", "제2조제3호", "“재제조(再製造)”란 「자원의 절약과 재활용촉진에 관한 법률」 제2조제2호에 따른 재활용가능자원을 「폐기물관리법」 제2조제7호에 따른 재사용ㆍ재생이용할 수 있는 상태로 만드는 활동 중에서 분해ㆍ세척ㆍ검사ㆍ보수ㆍ조정ㆍ재조립 등의 공정을 거쳐 원래의 성능 또는 그 이상의 성능을 가진 상태로 만드는 산업활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제품서비스화» : LegalTerm .greenIndustry :=
  ⟨"제품서비스화", "제2조제4호", "“제품서비스화”란 제품의 사용으로 발생하는 환경오염을 줄이고, 제품의 이용 효율성을 높이기 위하여 제품의 품질ㆍ기능 등을 서비스 형태로 제공하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«녹색경영» : LegalTerm .greenIndustry :=
  ⟨"녹색경영", "제2조제5호", "“녹색경영”이란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제55조에 따른 녹색경영을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«생태산업단지» : LegalTerm .greenIndustry :=
  ⟨"생태산업단지", "제2조제6호", "“생태산업단지”란 「산업입지 및 개발에 관한 법률」 제2조제8호에 따른 산업단지 중 제품의 생산과정에서 발생되는 부산물 등의 잔재물과 폐기물을 원료 또는 에너지로 재자원화함으로써 환경에 대한 부담을 최소화하고 자원 효율성을 극대화하기 위하여 제21조에 따라 지정된 산업단지를 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«생태산업개발» : LegalTerm .greenIndustry :=
  ⟨"생태산업개발", "제2조제6호의2", "“생태산업개발”이란 제품의 생산과정에서 발생하는 부산물 등의 잔재물과 폐기물을 「순환경제사회 전환 촉진법」 제2조제3호에 따른 순환이용 또는 「폐기물관리법」 제2조제7호에 따른 재활용의 방법으로 기업 또는 지역사회 간 원료 및 에너지로 재자원화하는 활동을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«녹색경영체제» : LegalTerm .greenIndustry :=
  ⟨"녹색경영체제", "제2조제7호", "“녹색경영체제”란 기업등이 녹색경영을 도입하여 실행함으로써 환경요인을 효율적으로 관리하기 적합하도록 구축한 체제를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«녹색제품» : LegalTerm .greenIndustry :=
  ⟨"녹색제품", "제2조제10호", "“녹색제품”이란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제66조제4항에 따른 녹색제품을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«청정생산사업장» : LegalTerm .greenIndustry :=
  ⟨"청정생산사업장", "제2조제11호", "“청정생산사업장”이란 제조공정에서 청정생산기술 및 환경설비를 활용하여 환경오염물질의 배출을 저감하는 사업장을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«순환경제» : LegalTerm .greenIndustry :=
  ⟨"순환경제", "제2조제12호", "“순환경제”란 원료조달, 설계, 생산, 유통, 사용, 재자원화 등 제품의 전과정 단계에서 자원의 이용 가치를 극대화하여 자원순환사회를 실현하고 지속가능한 발전을 추구하는 친환경 경제를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«금속자원 재자원화» : LegalTerm .greenIndustry :=
  ⟨"금속자원 재자원화", "제2조제13호", "“금속자원 재자원화”란 재생자원으로부터 재생이용할 수 있는 상태로 만들어진 물질에서 금속자원을 회수하여 산업의 원료로 공급할 수 있도록 하는 활동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 종합시책. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제31조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제22조제7항에 따른 업무에 종사하는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 종합시책 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 종합시책 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item6s2 item6s3 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item6s3 ∧ item7

/-- 제3조제4항. 종합시책 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의2제2항. 산업환경 통계 등 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 기술개발사업에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제8조의2제5항. 제조사업장의 청정생산 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제5항. 제조사업장의 청정생산 촉진 중 ‘1년 이내’. -/
abbrev bound8s2p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조의2제5항제2호. 제조사업장의 청정생산 촉진 중 ‘1년 이상’. -/
abbrev bound8s2p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조의2제3항. 생태산업개발의 촉진 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의2제3항. 생태산업개발의 촉진 중 ‘1년 이내’. -/
abbrev bound20s2p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조의2제3항제2호. 생태산업개발의 촉진 중 ‘1년 이상’. -/
abbrev bound20s2p3i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제21조제7항. 생태산업단지의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제8항. 환경설비 및 재제조 제품의 품질인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제8항. 환경설비 및 재제조 제품의 품질인증 등 중 ‘1년 이내’. -/
abbrev bound22p8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제8항제2호. 환경설비 및 재제조 제품의 품질인증 등 중 ‘3개월 이상’. -/
abbrev bound22p8i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제22조의2제1항. 품질인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 청정생산지원센터 등의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 청정생산지원센터 등의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound27p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제1항제2호. 청정생산지원센터 등의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound27p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제28조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 벌칙 중 ‘2년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제32조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.GreenIndustry
