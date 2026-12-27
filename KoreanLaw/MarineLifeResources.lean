import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양수산생명자원의 확보ㆍ관리 및 이용 등에 관한 법률 -/

namespace KoreanLaw.MarineLifeResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양수산생명자원» : LegalTerm .marineLifeResources :=
  ⟨"해양수산생명자원", "제2조제1호", "“해양수산생명자원”이란 생명공학연구 또는 산업을 위하여 실제적이거나 잠재적인 가치가 있는 자원으로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 해양동식물, 해양미생물 등 해양생물체의 실물(實物)과 그 실물을 이용하여 파악된 유용한 사실 등의 정보\n나. 해양수산생명유전자원\n다. 「수산자원관리법」 제2조제1항제1호에 따른 수산자원 및 수산자원에 관련된 미생물 등 생물체의 실물과 그 실물을 이용하여 파악된 유용한 사실 등의 정보"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양수산생명유전자원» : LegalTerm .marineLifeResources :=
  ⟨"해양수산생명유전자원", "제2조제2호", "“해양수산생명유전자원”이란 유전의 기능적 단위를 포함하는 해양동식물 및 해양미생물과 그 밖의 기원(起源)물질로서 실제적이거나 잠재적인 가치를 지닌 유전물질을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유전물질» : LegalTerm .marineLifeResources :=
  ⟨"유전물질", "제2조제3호", "“유전물질”이란 유전의 기능적 단위를 포함하는 식물, 동물, 미생물 및 그 밖의 기원물질을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양수산 전통지식» : LegalTerm .marineLifeResources :=
  ⟨"해양수산 전통지식", "제2조제4호", "“해양수산 전통지식”이란 개인 또는 지역사회가 해양수산생명자원과 관련된 전통적 생활양식을 유지하여 온 지식, 정보, 기술 및 관행(慣行) 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관할수역» : LegalTerm .marineLifeResources :=
  ⟨"관할수역", "제2조제5호", "“관할수역”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「영해 및 접속수역법」 제1조 및 제3조에 따른 영해(領海) 및 내수(內水)\n나. 「배타적 경제수역 및 대륙붕에 관한 법률」 제2조에 따른 배타적 경제수역\n다. 「내수면어업법」 제2조제1호에 따른 내수면"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«현지내보존» : LegalTerm .marineLifeResources :=
  ⟨"현지내보존", "제2조제6호", "“현지내보존”이란 해양수산생명자원을 그 자연서식지 내에서 보존하는 것을 말한다. 이 경우 육종(育種)ㆍ배양종은 그들의 고유한 특성을 발전시킨 환경에서 보존하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«현지외보존» : LegalTerm .marineLifeResources :=
  ⟨"현지외보존", "제2조제7호", "“현지외보존”이란 해양수산생명자원을 그 자연서식지 외에서 보존하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«해양수산생명자원의 과학적 조사» : LegalTerm .marineLifeResources :=
  ⟨"해양수산생명자원의 과학적 조사", "제2조제8호", "“해양수산생명자원의 과학적 조사”란 「해양과학조사법」 제2조제1호에 따라 해저면ㆍ하층토ㆍ상부수역 내에 서식하는 해양수산생명자원을 대상으로 하는 조사 또는 탐사 등의 행위를 말한다. 이 경우 상업적 이용을 목적으로 해양수산생명자원에 접근하는 생물탐사는 제외한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .marineLifeResources :=
  ⟨"외국인", "제2조제9호", "“외국인”이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 외국의 국적을 가진 사람\n나. 외국의 법률에 따라 설립된 법인\n다. 외국정부"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«대한민국 국민» : LegalTerm .marineLifeResources :=
  ⟨"대한민국 국민", "제2조제10호", "“대한민국 국민”이란 대한민국의 국적을 가진 사람 및 대한민국 법률에 따라 설립된 법인을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«해외 해양수산생명자원의 연구ㆍ개발» : LegalTerm .marineLifeResources :=
  ⟨"해외 해양수산생명자원의 연구ㆍ개발", "제2조제11호", "“해외 해양수산생명자원의 연구ㆍ개발”이란 대한민국 관할수역 외측에서 해양수산부령으로 정하는 바에 따라 해양수산생명자원을 확보하여 연구ㆍ개발하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«해양수산생명공학» : LegalTerm .marineLifeResources :=
  ⟨"해양수산생명공학", "제2조제12호", "“해양수산생명공학”이란 해양수산생명자원을 이용하여 산업적으로 유용한 생산물을 만들거나 생산공정을 개선할 목적으로 생물학적 시스템, 생체유전체 또는 그들로부터 유래되는 물질을 연구ㆍ활용하는 학문과 기술을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 기본계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제35조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
책임기관 또는 기탁등록보존기관 에서 해양수산생명자원의 보존ㆍ관리 등의 업무에 종사하는 사람으로서 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제43조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제40조 또는 제41조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 해양수산생명자원에 대한 조사 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제8조제6항. 기본계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p6 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 조사ㆍ등재 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 허가 등의 취소ㆍ중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항제2호. 허가 등의 취소ㆍ중지 중 ‘1년 이내’. -/
abbrev bound14p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제2항. 허가 등의 취소ㆍ중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제2항. 허가 등의 취소ㆍ중지 중 ‘1년 이내’. -/
abbrev bound14p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 지정의 취소 등 중 ‘60일 이내’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제2항. 지정의 취소 등 중 ‘15일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조제3항. 지정의 취소 등 중 ‘2년 이내’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제2항. 분양승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 분양승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제3항. 국외반출승인 등 중 ‘10일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제22조제6항. 국외반출승인 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제1항. 국외반출승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제3항. 해양수산생명자원 통합정보시스템의 구축ㆍ운영 중 ‘1년 이내’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제1항. 통계 및 간행물의 발간 등 중 ‘매년’의 주기. -/
abbrev annual33p1 (years : Nat) : Prop :=
  years = 1

/-- 제37조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 벌칙 중 ‘5년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제41조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조. 벌칙 중 ‘2년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.MarineLifeResources
