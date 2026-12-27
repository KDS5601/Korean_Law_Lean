import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 댐건설ㆍ관리 및 주변지역지원 등에 관한 법률 -/

namespace KoreanLaw.Dams

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«댐» : LegalTerm .dams :=
  ⟨"댐", "제2조제1호", "“댐”이란 하천의 흐름을 막아 그 저수(貯水)를 생활용수, 공업용수, 농업용수, 환경개선용수, 발전(發電), 홍수 조절, 주운(舟運), 그 밖의 용도(이하 “특정용도”라 한다)로 이용하기 위한 높이 15미터 이상의 공작물을 말하며, 여수로(餘水路)ㆍ보조댐과 그 밖에 해당 댐과 일체가 되어 그 효용을 다하게 하는 시설이나 공작물을 포함한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«다목적댐» : LegalTerm .dams :=
  ⟨"다목적댐", "제2조제2호", "“다목적댐”이란 기후에너지환경부장관이 건설하는 댐으로서 특정용도 중 둘 이상의 용도로 이용하는 것[특정용도에 전용(專用)되는 시설이나 공작물은 제외한다]을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«댐사용권» : LegalTerm .dams :=
  ⟨"댐사용권", "제2조제3호", "“댐사용권”이란 다목적댐에 의한 일정량의 저수를 일정한 지역에 확보하고 특정용도에 사용할 수 있는 권리를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«댐관리» : LegalTerm .dams :=
  ⟨"댐관리", "제2조제4호", "“댐관리”란 이 법의 적용을 받는 댐을 총체적으로 유지ㆍ관리하는 모든 활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수몰이주민» : LegalTerm .dams :=
  ⟨"수몰이주민", "제2조제5호", "“수몰이주민”이란 댐건설사업의 시행으로 생활의 근거를 상실하게 되는 사람으로 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」 제78조제1항에 따른 이주대책대상자를 말한다."⟩

/-- 제10조제4항. 설치 선언. -/
def «설치».«사전검토협의회» : Institution .dams :=
  ⟨"사전검토협의회", "제10조제4항", .optional, "기후에너지환경부장관은 제2항에 따라 댐건설에 관한 계획의 적정성을 검토하기 위하여 다음 각 호의 사항을 검토하는 사전검토협의회를 설치할 수 있다.\n1. 댐 사업의 목적 및 필요성\n2. 댐 이외의 대안 및 그 실행가능성\n3. 댐 사업에 대한 해당 지역의 수용가능성\n4. 그 밖에 댐 사업의 추진 여부 결정에 필요하다고 인정되는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 댐관리기본계획. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

/-- 제52조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제49조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조제1항. 댐관리기본계획 중 ‘10년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 10

/-- 제4조제2항. 댐관리기본계획 중 ‘5년마다’. -/
abbrev cycle4p2 (years : Nat) : Prop :=
  years = 5

/-- 제4조제4항. 댐관리기본계획 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조제2항. 댐사용권설정의 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 댐사용권에 대한 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제1항. 부담금 등의 강제징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제43조제1항. 댐주변지역지원사업 중 ‘매년’의 주기. -/
abbrev annual43p1 (years : Nat) : Prop :=
  years = 1

/-- 제43조제4항. 댐주변지역지원사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제2항제1호. 댐주변지역지원사업의 재원 중 ‘100분의 6 이내’. -/
abbrev ratio44p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 6 * base

/-- 제44조제2항제2호. 댐주변지역지원사업의 재원 중 ‘100분의 22 이내’. -/
abbrev ratio44p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 22 * base

/-- 제44조의4제2항. 공공하수도의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조. 벌칙 중 ‘5년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제52조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare52 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제53조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Dams
