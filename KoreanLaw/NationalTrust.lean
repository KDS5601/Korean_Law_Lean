import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 문화유산과 자연환경자산에 관한 국민신탁법 -/

namespace KoreanLaw.NationalTrust

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국민신탁» : LegalTerm .nationalTrust :=
  ⟨"국민신탁", "제2조제1호", "“국민신탁”이라 함은 제3조에 따른 국민신탁법인 또는 제20조의2제1항에 따른 국민신탁단체가 국민ㆍ기업ㆍ단체 등으로부터 기부ㆍ증여를 받거나 위탁받은 재산 및 회비 등을 활용하여 보전가치가 있는 문화유산과 자연환경자산을 취득하고 이를 보전ㆍ관리함으로써 현세대는 물론 미래세대의 삶의 질을 높이기 위하여 민간차원에서 자발적으로 추진하는 보전 및 관리 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«문화유산» : LegalTerm .nationalTrust :=
  ⟨"문화유산", "제2조제2호", "“문화유산”이라 함은 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「문화유산의 보존 및 활용에 관한 법률」 제2조제1항의 규정에 따른 문화유산\n나. 가목의 규정에 따른 문화유산을 보존ㆍ보호하기 위한 보호물 및 「문화유산의 보존 및 활용에 관한 법률」 제2조제5항에 따른 보호구역\n다. 가목의 규정에 따른 문화유산과 나목의 규정에 따른 보호물 및 보호구역에 준하여 보전할 필요가 있는 것"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자연환경자산» : LegalTerm .nationalTrust :=
  ⟨"자연환경자산", "제2조제3호", "“자연환경자산”이라 함은 다음 각 목의 어느 하나에 해당하는 지역의 토지ㆍ습지 또는 그 지역에 서식하는 「야생생물 보호 및 관리에 관한 법률」 제2조제2호에 따른 멸종위기 야생생물을 말한다.\n가. 「자연환경보전법」 제12조제1항 각 호 및 같은 법 제23조제1항에 따른 지역\n나. 「습지보전법」 제8조제1항 각 호의 규정에 따른 지역\n다. 「야생생물 보호 및 관리에 관한 법률」 제27조제1항에 따른 멸종위기 야생생물의 보호 및 번식을 위하여 특별히 보전할 필요가 있는 지역과 같은 법 제33조제1항에 따른 야생생물 특별보호구역에 준하여 보호할 필요가 있는 지역\n라. 「자연공원법」 제2조제1호에 따른 자연공원\n마. 「백두대간 보호에 관한 법률」 제2조제2호에 따른 백두대간보호지역"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보전재산» : LegalTerm .nationalTrust :=
  ⟨"보전재산", "제2조제4호", "“보전재산”이라 함은 국민신탁법인 또는 국민신탁단체의 재산 중 문화유산 또는 자연환경자산에 해당하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«일반재산» : LegalTerm .nationalTrust :=
  ⟨"일반재산", "제2조제5호", "“일반재산”이라 함은 국민신탁법인 또는 국민신탁단체의 재산 중 보전재산을 제외한 것을 말한다."⟩

/-- 제18조의2제1항. 설치 선언. -/
def «설치».«국민신탁운동협의체» : Institution .nationalTrust :=
  ⟨"국민신탁운동협의체", "제18조의2제1항", .optional, "해당중앙행정기관의 장은 국민신탁과 관련한 경험을 공유하고 관계기관 협력 등을 통한 국민신탁의 원활한 추진을 위하여 필요한 경우 국민신탁법인, 제20조의2제1항에 따른 국민신탁단체, 관계 전문가 등으로 구성된 국민신탁운동협의체(이하 “국민신탁운동협의체”라 한다)를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제3항. 국민신탁법인의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제5조제1항. 기본계획. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

/-- 제22조의2. 국민신탁단체의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조제1항. 시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 문화유산 및 자연환경자산 목록작성 및 공고 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제5항. 회계 등 중 ‘90일 이내’. -/
abbrev bound14p5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제20조의2제4항. 국민신탁단체의 지정 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조의3제1항. 국민신탁단체의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의4제1항. 국민신탁단체의 회계 등 중 ‘90일 이내’. -/
abbrev bound20s4p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.NationalTrust
