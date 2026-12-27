import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 양봉산업의 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.Apiculture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«양봉산업» : LegalTerm .apiculture :=
  ⟨"양봉산업", "제2조제1호", "“양봉산업”이란 꿀벌을 사육하여 판매하거나 다음 각 목에 해당하는 양봉의 산물 또는 부산물을 생산ㆍ가공ㆍ유통ㆍ판매하는 사업을 말한다.\n가. 꿀벌을 사육ㆍ관리하여 얻어지는 벌꿀\n나. 꿀벌로부터 얻어지는 로열젤리ㆍ화분ㆍ봉독ㆍ프로폴리스ㆍ밀랍 및 수벌의 번데기와 그 밖에 대통령령으로 정하는 양봉의 부산물"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«양봉농가» : LegalTerm .apiculture :=
  ⟨"양봉농가", "제2조제2호", "“양봉농가”란 꿀벌을 사육하여 꿀벌 또는 양봉의 산물ㆍ부산물을 생산하고 판매하는 농가를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«밀원식물» : LegalTerm .apiculture :=
  ⟨"밀원식물", "제2조제3호", "“밀원식물”이란 꿀벌이 꽃꿀, 꽃가루와 수액의 수집을 위하여 찾아가는 식물로서 농림축산식품부령으로 정하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획 및 시행계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제15조. 전문인력 양성기관의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제19조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
농림축산식품부장관이 제18조제2항에 따라 위탁한 업무에 종사하는 단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획 및 시행계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획 및 시행계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제5조제3항. 종합계획 및 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제4항. 종합계획 및 시행계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제4항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제4항제4호. 전문인력의 양성 중 ‘1년 이상’. -/
abbrev bound7p4i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제1항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 과태료 중 ‘30만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 300000

end KoreanLaw.Apiculture
