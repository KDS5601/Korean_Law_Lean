import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제항공 탄소 배출량 관리에 관한 법률 -/

namespace KoreanLaw.AviationCarbon

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항공기» : LegalTerm .aviationCarbon :=
  ⟨"항공기", "제2조제1호", "“항공기”란 「항공안전법」 제2조제1호가목에 따른 비행기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국제운항» : LegalTerm .aviationCarbon :=
  ⟨"국제운항", "제2조제2호", "“국제운항”이란 한 국가의 영토에서 이륙하여 다른 국가의 영토에 착륙하는 항공기의 운항을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«항공연료» : LegalTerm .aviationCarbon :=
  ⟨"항공연료", "제2조제3호", "“항공연료”란 항공기에 사용할 수 있는 연료로서 다음 각 호의 연료를 말한다.\n가. 「석유 및 석유대체연료 사업법」 제2조제2호가목의 항공유\n나. 「석유 및 석유대체연료 사업법」 제2조제11호에 따른 석유대체연료 중 항공기에 사용할 수 있는 연료\n다. 가목 및 나목을 혼합한 연료"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«항공기운영자» : LegalTerm .aviationCarbon :=
  ⟨"항공기운영자", "제2조제4호", "“항공기운영자”란 국제운항에 사용되는 항공기를 운영하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«국제항공 탄소» : LegalTerm .aviationCarbon :=
  ⟨"국제항공 탄소", "제2조제5호", "“국제항공 탄소”란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제5호에 따른 온실가스 중 항공기가 국제운항 과정에서 배출하는 이산화탄소를 말한다. 다만, 의료ㆍ소방 등 국토교통부령으로 정하는 국제운항에 따른 이산화탄소는 제외한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국제항공 탄소 배출권» : LegalTerm .aviationCarbon :=
  ⟨"국제항공 탄소 배출권", "제2조제6호", "“국제항공 탄소 배출권”이란 「국제민간항공협약」 및 같은 협약의 부속서 16에서 정한 표준과 방식에 부합하면서 국제민간항공기구가 인정하는 등록부(이하 “국제항공 탄소 배출권 등록부”라 한다)에 등재된 국제항공 탄소 배출에 관한 권리를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«상쇄의무량» : LegalTerm .aviationCarbon :=
  ⟨"상쇄의무량", "제2조제7호", "“상쇄의무량”이란 제6조제1항에 따른 이행의무자가 해당 연도에 배출한 국제항공 탄소 배출량과 국제민간항공기구에서 정하는 해당 연도의 전 세계 국제항공 탄소 배출량 증가율 등을 고려하여 산정되는 것으로서 이행의무자가 상쇄하여야 하는 국제항공 탄소 배출량을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조제3항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 이행의무자의 지정ㆍ취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 이행의무자의 지정ㆍ취소 등 중 ‘3개월 이내’. -/
abbrev bound6p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조제4항. 이행의무자의 지정ㆍ취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제6항. 이행의무자의 지정ㆍ취소 등 중 ‘3개월 이내’. -/
abbrev bound6p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제7조제3항. 검증기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제3항. 검증기관 중 ‘1년 이내’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제1항. 자료의 보관 중 ‘10년 이상’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조. 벌금 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 벌금 중 ‘1억원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제17조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare17 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제18조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AviationCarbon
