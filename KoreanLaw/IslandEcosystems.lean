import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 독도 등 도서지역의 생태계 보전에 관한 특별법 -/

namespace KoreanLaw.IslandEcosystems

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특정도서» : LegalTerm .islandEcosystems :=
  ⟨"특정도서", "제2조제1호", "“특정도서”란 사람이 거주하지 아니하거나 극히 제한된 지역에만 거주하는 섬[이하 “무인도서(無人島嶼)등”이라 한다]으로서 자연생태계ㆍ지형ㆍ지질ㆍ자연환경(이하 “자연생태계등”이라 한다)이 우수한 독도 등 기후에너지환경부장관이 지정하여 고시하는 도서(島嶼)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자연생태계» : LegalTerm .islandEcosystems :=
  ⟨"자연생태계", "제2조제2호", "“자연생태계”란 일정한 지역의 생물공동체와 이를 유지하고 있는 무기적(無機的) 환경이 결합된 물질계 또는 기능계를 말하며, 화석ㆍ종유석(鐘乳石) 등과 같이 퇴적작용, 풍화작용, 용해작용 또는 화산활동 등에 의하여 자연적으로 생성된 물질을 포함한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제2항. 허가를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제15조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제14조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 특정도서의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제4항. 특정도서의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제1항. 특정도서보전 기본계획 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제2항. 특정도서보전 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제8조제1항. 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제8조제2항. 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제1항. 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 법령위반에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 벌칙 중 ‘5년 이하’. -/
abbrev bound14 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare15 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제16조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.IslandEcosystems
