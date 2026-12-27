import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업은행법 -/

namespace KoreanLaw.IndustrialBank

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«중소기업자» : LegalTerm .industrialBank :=
  ⟨"중소기업자", "제2조제1항", "이 법에서 “중소기업자”란 「중소기업기본법」 제2조에 따른 중소기업자(중소기업자로 보는 경우를 포함한다)를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제36조의3. 차환을 위한 일시 초과 발행 시 1개월 내 종전 채권 상환 액면금액. -/
abbrev refinance (issued redeemed : Nat) (withinMonth : Prop) : Prop :=
  withinMonth ∧ redeemed = issued

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제33조. 업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제37조제3항. 회계연도ㆍ예산 및 결산 중 ‘3개월 이내’. -/
abbrev bound37p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제42조제1호. 이익금의 처리 중 ‘100분의 25 이상’. -/
abbrev ratio42i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제46조제4항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조. 연차보고서 중 ‘4개월 이내’. -/
abbrev bound49 (months : Nat) : Prop :=
  months ≤ 4

/-- 제59조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.IndustrialBank
