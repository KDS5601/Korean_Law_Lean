import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농업생명자원의 보존ㆍ관리 및 이용에 관한 법률 -/

namespace KoreanLaw.AgriculturalBioresources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농업생명자원» : LegalTerm .agriculturalBioresources :=
  ⟨"농업생명자원", "제2조제1호", "“농업생명자원”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업에 실제적이거나 잠재적인 가치가 있는 동물, 식물, 미생물 등 생물체의 실물(實物)과 그 실물을 이용하여 파악된 유용한 사실 등의 정보를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농업생물자원» : LegalTerm .agriculturalBioresources :=
  ⟨"농업생물자원", "제2조제2호", "“농업생물자원”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업에 실제적이거나 잠재적인 가치가 있는 유전자원, 생물체, 생물체의 부분, 개체군 또는 생물의 구성요소를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농업생물다양성» : LegalTerm .agriculturalBioresources :=
  ⟨"농업생물다양성", "제2조제3호", "“농업생물다양성”이란 다음 각 목의 다양성을 말하며, 종내(種內)ㆍ종간(種間) 및 생태계의 다양성을 포함한다.\n가. 육상생태계와 이의 복합생태계를 포함하는 모든 원천에서 발생한 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업에 실제적이거나 잠재적인 가치가 있는 생물체의 다양성\n나. 삭제"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«유전물질» : LegalTerm .agriculturalBioresources :=
  ⟨"유전물질", "제2조제4호", "“유전물질”이란 유전의 기능적 단위를 포함하는 식물, 동물, 미생물 및 그 밖의 기원(起源) 물질을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농업유전자원» : LegalTerm .agriculturalBioresources :=
  ⟨"농업유전자원", "제2조제5호", "“농업유전자원”이란 농업생물자원이 포함하고 있는 것으로서 실제적이거나 잠재적인 가치를 지닌 유전물질을 말한다. 이 중에서 종자ㆍ영양체(營養體)ㆍ화분(花粉)ㆍ세포주ㆍ유전자ㆍ잠종(蠶種)ㆍ종축(種畜)ㆍ난자(卵子)ㆍ수정란(受精卵)ㆍ포자(胞子)ㆍ정액(精液)ㆍ세균(細菌)ㆍ진균(眞菌) 및 바이러스 등은 다음 각 목에 따라 구분한다.\n가. 야생종: 산ㆍ들 또는 강(하천ㆍ댐ㆍ호소ㆍ저수지를 포함한다)이나 바다 등 자연 상태에서 서식하거나 자생하는 종\n나. 재래종: 한 지역 및 수역(이하 “지역”이라 한다)에서 재배ㆍ사육ㆍ양식되어 다른 지역의 품종과 교배되지 아니하고 그 지역의 기후ㆍ풍토 및 수중환경에 적응된 종\n다. 육성종: 인간의 필요를 충족시키기 위하여 진화과정에서 인위적인 영향을 받은 종\n라. 도입종: 우리나라의 야생종, 재래종 및 육성종에 속하지 아니하는 종으로서 외국으로부터 도입된 종"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«현지내보존» : LegalTerm .agriculturalBioresources :=
  ⟨"현지내보존", "제2조제6호", "“현지내보존”이란 농업생물자원을 그 자연서식지 내에서 보존하는 것을 말한다. 이 경우 육성종은 그들의 고유한 특성을 발전시킨 환경에서 보존하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«현지외보존» : LegalTerm .agriculturalBioresources :=
  ⟨"현지외보존", "제2조제7호", "“현지외보존”이란 농업생물자원을 그 자연서식지 외에서 보존하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«지속가능한 이용» : LegalTerm .agriculturalBioresources :=
  ⟨"지속가능한 이용", "제2조제8호", "“지속가능한 이용”이란 현세대와 미래세대의 필요와 욕구를 충족시키기 위하여 생물다양성의 잠재성을 유지함으로써 장기간에 걸쳐 생물다양성의 감소를 초래하지 아니하는 방법과 정도로 생물다양성 요소들을 사용하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제28조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
관리기관에서 농업생명자원의 보존ㆍ관리 업무에 종사하는 임원이나 직원으로서 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제32조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제31조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제3항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제6항. 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 농업생명자원 관리기관의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제5항. 농업생명자원 관리기관의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제5항. 농업생명자원 관리기관의 지정ㆍ운영 등 중 ‘60일 이내’. -/
abbrev bound15p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제16조제2항. 분양승인 및 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 분양승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 국외반출승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 통계 및 간행물의 발간 등 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제31조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound31p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제31조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound31p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AgriculturalBioresources
