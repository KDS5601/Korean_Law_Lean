import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박관리산업발전법 -/

namespace KoreanLaw.ShipManagement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박관리산업» : LegalTerm .shipManagement :=
  ⟨"선박관리산업", "제2조제1호", "“선박관리산업”이란 국내외의 해상운송인, 선박대여업을 경영하는 자, 관공선 운항자, 조선소, 해상구조물 운영자, 그 밖의 「선원법」상의 선박소유자(이하 “선박소유자등”이라 한다)로부터 기술적ㆍ상업적 선박관리, 해상구조물관리 또는 선박시운전 등의 업무의 전부 또는 일부를 수탁(국외의 선박관리사업자로부터 그 업무의 전부 또는 일부를 수탁하여 행하는 사업을 포함한다)하여 관리활동을 영위하는 것을 업(業)으로 하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박관리사업자» : LegalTerm .shipManagement :=
  ⟨"선박관리사업자", "제2조제2호", "“선박관리사업자”란 「해운법」 제33조에 따라 선박관리업의 등록을 한 자를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«한국선박관리산업협회» : Institution .shipManagement :=
  ⟨"한국선박관리산업협회", "제15조제1항", .optional, "선박관리사업자는 선박관리산업의 건전한 발전과 공동이익을 도모하기 위하여 한국선박관리산업협회(이하 이 조에서 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 선박관리산업육성 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제22조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제21조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 선박관리산업육성 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 선박관리산업육성 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제4조제3항. 선박관리산업육성 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조제5항. 선박관리산업육성 기본계획의 수립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조제5항. 선박관리산업육성 기본계획의 수립 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation4p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항제2호. 인증의 취소 등 중 ‘3회 이상’. -/
abbrev bound9p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제10조제2항. 인증센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제3항. 인증센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 교육훈련기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제21조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare22 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.ShipManagement
