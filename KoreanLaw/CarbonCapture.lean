import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 이산화탄소 포집ㆍ수송ㆍ저장 및 활용에 관한 법률 -/

namespace KoreanLaw.CarbonCapture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«포집» : LegalTerm .carbonCapture :=
  ⟨"포집", "제2조제1호", "“포집”이란 산업활동 등 온실가스 배출원에서 배출되거나 대기 중에 있는 이산화탄소를 국내외에서 저장 또는 활용하기 위하여 용기나 시설에 모으는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수송» : LegalTerm .carbonCapture :=
  ⟨"수송", "제2조제2호", "“수송”이란 포집한 이산화탄소(「해양폐기물 및 해양오염퇴적물 관리법」 제10조제1항에 따른 이산화탄소 스트림과 대통령령으로 정하는 이산화탄소를 말한다. 이하 같다)를 국내외에서 저장 또는 활용하기 위하여 대통령령으로 정하는 수단을 이용하여 저장소 또는 활용사업 시설에 도달하도록 하는 행위를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«저장» : LegalTerm .carbonCapture :=
  ⟨"저장", "제2조제3호", "“저장”이란 포집한 이산화탄소가 대기 중으로 누출되지 아니하도록 국내외 육상 또는 해양 지중에 주입하여 대기와 영구적으로 격리하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«활용» : LegalTerm .carbonCapture :=
  ⟨"활용", "제2조제4호", "“활용”이란 포집한 이산화탄소를 인간 생활이나 경제활동에 유용한 물질로 전환하여 자원으로서 산업에 이용하거나 이산화탄소를 포함하는 배출가스를 직접 이용하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이산화탄소수송관» : LegalTerm .carbonCapture :=
  ⟨"이산화탄소수송관", "제2조제5호", "“이산화탄소수송관”이란 포집한 이산화탄소를 수송하는 배관 및 관계 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«저장소» : LegalTerm .carbonCapture :=
  ⟨"저장소", "제2조제6호", "“저장소”란 포집한 이산화탄소를 대기 또는 해양으로 누출되지 아니하도록 육상 또는 해양 지중에 저장하기 위한 장소로서 대통령령으로 정하는 기준에 적합한 장소를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 포집등에 관한 기본계획. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제51조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제50조제2항에 따라 업무를 위탁받은 기관 또는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 포집등에 관한 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 포집등에 관한 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조제1항. 포집등에 관한 시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 이산화탄소 포집시설 설치계획의 신고 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조제3항. 안전관리자 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항제1호. 안전검사 중 ‘1년 이내’. -/
abbrev bound11p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제1항제1호. 안전검사 중 ‘매년’의 주기. -/
abbrev annual11p1i1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제5항. 저장소의 탐사승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제6항. 저장소의 탐사승인 중 ‘3년 이내’. -/
abbrev bound13p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제1항. 저장후보지의 선정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 저장소의 폐쇄 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조. 저장사업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제1항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제3항. 사업의 승계 등 중 ‘30일 이내’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제1항. 저장사업 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조제1항. 저장사업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound23p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항제3호. 저장사업 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound23p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항제3호. 저장사업 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound23p1i3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제1항. 과징금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조제1항. 모니터링계획의 수립 등 중 ‘15년 이상’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제26조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제6항. 저장소의 운영 등 중 ‘매년’의 주기. -/
abbrev annual28p6 (years : Nat) : Prop :=
  years = 1

/-- 제31조제1항. 집적화단지의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제2항. 이산화탄소 활용 기술 및 제품 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 이산화탄소 활용 전문기업의 확인 등 중 각 호의 결합(모두). -/
abbrev allItems35p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제35조제4항. 이산화탄소 활용 전문기업의 확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 보조ㆍ융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조. 포집등 사업 등에 대한 재원의 투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제2항. 모니터링 결과의 공개 등 중 ‘매년’의 주기. -/
abbrev annual46p2 (years : Nat) : Prop :=
  years = 1

/-- 제49조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제52조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제52조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제52조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제52조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound52p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제52조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제52조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제52조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound52p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount52p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제54조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount54p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제54조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount54p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CarbonCapture
