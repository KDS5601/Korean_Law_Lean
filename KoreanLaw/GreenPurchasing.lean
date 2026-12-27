import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 녹색제품 구매촉진에 관한 법률 -/

namespace KoreanLaw.GreenPurchasing

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«녹색제품» : LegalTerm .greenPurchasing :=
  ⟨"녹색제품", "제2조제1호", "“녹색제품”이란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제66조제4항에 따른 제품을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .greenPurchasing :=
  ⟨"공공기관", "제2조제2호", "“공공기관”이라 함은 국가기관, 지방자치단체, 「공공기관의 운영에 관한 법률」 제4조부터 제6조까지의 규정에 따라 지정된 공공기관, 그 밖에 대통령령이 정하는 기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 공공기관 녹색제품 구매실적 집계·제출 기한과 시군구의 시도지사 경유 및 시도지사의 종합 제출. -/
abbrev purchases (municipal governor compiled sentToGovernor sentToMinister aggregated : Prop)
    (monthsAfterYearEnd : Nat) : Prop :=
  compiled ∧ monthsAfterYearEnd ≤ 3 ∧ (municipal → sentToGovernor) ∧ (¬municipal →
    sentToMinister) ∧ (governor → aggregated ∧ sentToMinister)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 녹색제품구매촉진기본계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 녹색제품구매촉진기본계획 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조. 녹색제품의 구매지침 중 ‘매년’의 주기. -/
abbrev annual7 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 녹색제품의 구매이행계획 중 ‘2개월 이내’. -/
abbrev bound8p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제9조제1항. 녹색제품의 구매실적 중 ‘3개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제3항. 녹색제품의 구매실적 중 ‘15일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제10조. 녹색제품의 구매촉진을 위한 협조요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 조달청장의 역할 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제2항. 녹색제품관련 정보의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제4항. 녹색제품 판매 활성화 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.GreenPurchasing
