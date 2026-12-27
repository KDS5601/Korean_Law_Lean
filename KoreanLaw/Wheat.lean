import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 밀산업 육성법 -/

namespace KoreanLaw.Wheat

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«밀» : LegalTerm .wheat :=
  ⟨"밀", "제2조제1호", "“밀”이란 벼과(―科) 밀속(―屬) 식물 및 그 낟알을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«밀가루» : LegalTerm .wheat :=
  ⟨"밀가루", "제2조제2호", "“밀가루”란 밀알을 선별, 가수(加水), 분쇄, 분리 등의 과정을 거쳐 얻은 분말 또는 이에 식품이나 식품첨가물을 가한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«밀가공품» : LegalTerm .wheat :=
  ⟨"밀가공품", "제2조제3호", "“밀가공품”이란 밀과 밀가루를 원료 또는 재료로 하여 가공한 식품 또는 가공품을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«밀산업» : LegalTerm .wheat :=
  ⟨"밀산업", "제2조제4호", "“밀산업”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 밀 재배업ㆍ유통업ㆍ판매업\n나. 밀 제분업\n다. 밀가공품 제조업ㆍ유통업ㆍ판매업\n라. 그 밖에 밀, 밀가루 또는 밀가공품과 관련된 재화 또는 용역을 제공하는 산업으로서 농림축산식품부령으로 정하는 산업"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«밀산업종사자» : LegalTerm .wheat :=
  ⟨"밀산업종사자", "제2조제5호", "“밀산업종사자”란 밀의 생산ㆍ가공ㆍ유통ㆍ판매 등 밀산업에 종사하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«토종종자» : LegalTerm .wheat :=
  ⟨"토종종자", "제2조제6호", "“토종종자”란 밀 품종 중 예로부터 우리나라 고유의 유전특성 또는 외래종과 구분되는 특징을 지닌 종자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획의 수립. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제19조. 교육훈련기관 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제4항. 교육훈련 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 교육훈련 중 ‘6개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제8조제4항제4호. 교육훈련 중 ‘1년 이상’. -/
abbrev bound8p4i4 (years : Nat) : Prop :=
  years ≥ 1

end KoreanLaw.Wheat
