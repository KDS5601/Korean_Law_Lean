import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양경찰장비 도입 및 관리에 관한 법률 -/

namespace KoreanLaw.CoastGuardEquipment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양경찰장비» : LegalTerm .coastGuardEquipment :=
  ⟨"해양경찰장비", "제2조제1호", "“해양경찰장비”란 「해양경찰법」 제14조에 따른 해양경찰의 직무를 수행하는 데 필요한 함정ㆍ항공기 및 탑재장비를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«탑재장비» : LegalTerm .coastGuardEquipment :=
  ⟨"탑재장비", "제2조제2호", "“탑재장비”란 함정 또는 항공기에 탑재하여 사용하는 장비로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도입» : LegalTerm .coastGuardEquipment :=
  ⟨"도입", "제2조제3호", "“도입”이란 해양경찰장비를 구매하거나 건조ㆍ제작하여 해양경찰장비관리자에게 인계하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관리» : LegalTerm .coastGuardEquipment :=
  ⟨"관리", "제2조제4호", "“관리”란 해양경찰장비관리자가 해양경찰장비를 인수하여 그 본래의 성능을 발휘할 수 있도록 하기 위한 점검ㆍ정비ㆍ처분 등의 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«운용» : LegalTerm .coastGuardEquipment :=
  ⟨"운용", "제2조제5호", "“운용”이란 해양경찰장비를 그 기능 및 목적에 맞도록 안전하게 사용하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«처분» : LegalTerm .coastGuardEquipment :=
  ⟨"처분", "제2조제6호", "“처분”이란 매각, 양여 등의 방법으로 해양경찰장비의 소유권이 국가 외의 자에게 이전되거나 다른 기관에 관리권이 이전되는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«내용연수» : LegalTerm .coastGuardEquipment :=
  ⟨"내용연수", "제2조제7호", "“내용연수”(耐用年數)란 해양경찰장비의 운용에 지장이 없는 상태에서 해양경찰의 직무를 원활하게 수행할 수 있을 것으로 예측한 해양경찰장비의 경제적 사용연수를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«해양경찰장비관리자» : LegalTerm .coastGuardEquipment :=
  ⟨"해양경찰장비관리자", "제2조제8호", "“해양경찰장비관리자”란 해양경찰장비를 직접 관리ㆍ운용하는 해양경찰청 소속 공무원을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 해양경찰장비 도입 및 관리에 관한 기본계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 해양경찰장비 도입 및 관리에 관한 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 해양경찰장비 도입 및 관리에 관한 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제4조제3항. 해양경찰장비 도입 및 관리에 관한 기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 해양경찰장비의 연구개발 및 관련 산업의 진흥 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제8조제3항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제3항. 전문인력의 양성 중 ‘6개월 이내’. -/
abbrev bound8p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CoastGuardEquipment
