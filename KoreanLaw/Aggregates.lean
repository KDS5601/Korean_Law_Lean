import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 골재채취법 -/

namespace KoreanLaw.Aggregates

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«골재» : LegalTerm .aggregates :=
  ⟨"골재", "제2조제1항제1호", "“골재”란 하천, 산림, 공유수면이나 그 밖의 지상ㆍ지하 등 자연상태에 부존(賦存)하는 암석[쇄석용(碎石用)에 한정한다], 모래 또는 자갈로서 콘크리트 및 아스팔트콘크리트의 재료 또는 그 밖에 건설공사의 기초재료로 쓰이는 것을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«채취» : LegalTerm .aggregates :=
  ⟨"채취", "제2조제1항제2호", "“채취”란 골재를 캐거나 들어내는 등 자연상태로부터 분리하여 내는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«골재채취업» : LegalTerm .aggregates :=
  ⟨"골재채취업", "제2조제1항제3호", "“골재채취업”이란 영리를 목적으로 골재를 채취ㆍ선별ㆍ세척 또는 파쇄(破碎)하는 사업을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«골재자원조사» : LegalTerm .aggregates :=
  ⟨"골재자원조사", "제2조제1항제4호", "“골재자원조사”란 지질조사, 물리탐사, 시추탐사 등을 통한 골재자원의 부존위치ㆍ부존량ㆍ심도(深度)ㆍ표토량(表土量)ㆍ부존구조 등에 관한 조사와 골재채취 대상지역의 토지이용 상태, 수송 여건 등 입지 및 개발 여건에 관한 조사를 말한다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«골재협회» : Institution .aggregates :=
  ⟨"골재협회", "제38조제1항", .optional, "골재채취업자는 골재채취기술의 향상과 골재채취업의 건전한 발전을 도모하기 위하여 골재협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 골재수급 기본계획. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제38조제3항. 협회의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제47조의3. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제48조제2항에 따른 위탁업무 중 제22조의3에 해당하는 업무에 종사하는 자. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제51조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제49조, 제49조의2 또는 제50조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 골재수급 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제1항. 연도별 골재수급계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 연도별 골재수급계획 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제3항. 등록 중 ‘3년 이내’. -/
abbrev bound14p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제3항. 골재채취업의 양도 중 ‘3개월 이내’. -/
abbrev bound17p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제4항. 골재채취업의 양도 중 ‘7일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제19조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item10 item11 item11s2 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12 ∨ item13

/-- 제19조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제2항. 등록의 취소 등 중 ‘3개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조의4제1항. 골재의 품질기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조의4제2항. 골재의 품질기준 중 ‘1회 이상’. -/
abbrev bound22s4p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제22조의4제2항. 골재의 품질기준 중 ‘매년’의 주기. -/
abbrev annual22s4p2 (years : Nat) : Prop :=
  years = 1

/-- 제22조의4제6항. 골재의 품질기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s4p6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제22조의4제6항. 골재의 품질기준 중 ‘6개월 이내’. -/
abbrev bound22s4p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제2항. 허가내용의 변경승인 중 ‘7일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제30조. 골재채취구역 변경 등의 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 골재채취 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 골재채취 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound31p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제4항. 골재의 선별ㆍ세척 등의 신고 등 중 ‘매년’의 주기. -/
abbrev annual32p4 (years : Nat) : Prop :=
  years = 1

/-- 제32조의2. 골재 사용자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조의2제2항. 골재채취단지의 관리 등 중 ‘6개월 이내’. -/
abbrev bound34s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조제1항. 설립인가 등 중 ‘50인 이상’. -/
abbrev bound39p1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제47조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의2. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제49조. 벌칙 중 ‘5년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제49조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound49s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조. 벌칙 중 ‘1년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Aggregates
