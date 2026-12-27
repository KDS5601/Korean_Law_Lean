import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산부산물 재활용 촉진에 관한 법률 -/

namespace KoreanLaw.FishByproducts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수산물» : LegalTerm .fishByproducts :=
  ⟨"수산물", "제2조제1호", "\"수산물\"이란 「수산업ㆍ어촌발전 기본법」 제3조제7호에 따른 수산물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수산부산물» : LegalTerm .fishByproducts :=
  ⟨"수산부산물", "제2조제2호", "\"수산부산물\"이란 수산물의 포획ㆍ채취ㆍ양식ㆍ가공ㆍ판매 등의 과정에서 기본 생산물 외에 부수적으로 발생한 뼈, 지느러미, 내장, 껍질 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수산부산물 재활용» : LegalTerm .fishByproducts :=
  ⟨"수산부산물 재활용", "제2조제3호", "\"수산부산물 재활용\"이란 수산부산물을 식품ㆍ비료ㆍ사료ㆍ화장품ㆍ의약품 등 완성품의 원료, 공유수면 매립재, 건축물자재, 탈황제, 소석회 등으로 제조ㆍ가공하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수산부산물 수집ㆍ운반업» : LegalTerm .fishByproducts :=
  ⟨"수산부산물 수집ㆍ운반업", "제2조제4호", "\"수산부산물 수집ㆍ운반업\"이란 수산부산물을 수집하여 수산부산물 자원화시설 또는 중간처리업자에게 운반하는 영업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수산부산물 중간처리업» : LegalTerm .fishByproducts :=
  ⟨"수산부산물 중간처리업", "제2조제5호", "\"수산부산물 중간처리업\"이란 수산부산물을 세척, 분리, 선별, 파쇄하거나 재활용제품으로 제조ㆍ가공하는 영업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수산부산물 처리업» : LegalTerm .fishByproducts :=
  ⟨"수산부산물 처리업", "제2조제6호", "\"수산부산물 처리업\"이란 수산부산물의 수집ㆍ운반업 또는 수산부산물의 중간처리업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수산부산물 자원화시설» : LegalTerm .fishByproducts :=
  ⟨"수산부산물 자원화시설", "제2조제7호", "\"수산부산물 자원화시설\"이란 수산부산물의 재활용과 자원화를 위하여 해양수산부장관 및 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 또는 특별자치도지사(이하 \"시ㆍ도지사\"라 한다)가 설치ㆍ운영하는 시설을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 수산부산물 재활용 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 수산부산물 재활용 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 수산부산물 재활용 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제10조제2항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제3항. 권리ㆍ의무의 승계 중 ‘30일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제4항. 권리ㆍ의무의 승계 중 ‘6개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제13조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항제2호. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound13p1i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항제2호. 허가의 취소 등 중 ‘3개월 이내’. -/
abbrev bound13p1i2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조제1항제4호. 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound13p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제13조제1항제4호. 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound13p1i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제14조제1항. 처리업자에 대한 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 처리업자에 대한 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제20조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제20조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제20조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제20조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FishByproducts
