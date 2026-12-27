import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국보훈복지의료공단법 -/

namespace KoreanLaw.VeteransCare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제7조제1항. 설치 선언. -/
def «설치».«보훈병원» : Institution .veteransCare :=
  ⟨"보훈병원", "제7조제1항", .required, "제6조제1호의 사업을 수행하기 위하여 공단에 보훈병원을 두되, 보훈병원은 특별시와 공단의 정관으로 정하는 지역에 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제5항. 공단 이사장과 이사·감사 임기 및 연임 단위, 제3항제1·2호 이사의 재직기간 특례. -/
abbrev tenure (chair exOfficio : Prop) (termMonths positionMonths renewalMonths : Nat) : Prop :=
  (¬exOfficio → (chair → termMonths = 36) ∧ (¬chair → termMonths = 24) ∧ renewalMonths = 12)
    ∧ (exOfficio → termMonths = positionMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제8조제1항제2호. 임원 중 ‘4명 이내’. -/
abbrev bound8p1i2 (people : Nat) : Prop :=
  people ≤ 4

/-- 제10조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제19조제2항. 예산의 편성 등 중 ‘2개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제20조제1항. 결산서의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제3항. 생산품목의 우선구매 등 중 ‘매년’의 주기. -/
abbrev annual22p3 (years : Nat) : Prop :=
  years = 1

/-- 제24조의2제2항. 자료의 제공 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제29조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.VeteransCare
