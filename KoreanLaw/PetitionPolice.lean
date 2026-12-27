import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 청원경찰법 -/

namespace KoreanLaw.PetitionPolice

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«청원경찰» : LegalTerm .petitionPolice :=
  ⟨"청원경찰", "제2조", "이 법에서 “청원경찰”이란 다음 각 호의 어느 하나에 해당하는 기관의 장 또는 시설ㆍ사업장 등의 경영자가 경비{이하 “청원경찰경비”(請願警察經費)라 한다}를 부담할 것을 조건으로 경찰의 배치를 신청하는 경우 그 기관ㆍ시설 또는 사업장 등의 경비(警備)를 담당하게 하기 위하여 배치하는 경찰을 말한다.\n1. 국가기관 또는 공공단체와 그 관리하에 있는 중요 시설 또는 사업장\n2. 국내 주재(駐在) 외국기관\n3. 그 밖에 행정안전부령으로 정하는 중요 시설, 사업장 또는 장소"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조의2. 퇴직 시 청원주의 퇴직금 지급 원칙. 국가기관과 지방자치단체는 별도 규정 대상이다. -/
abbrev severance (retired state municipal paid : Prop) : Prop :=
  retired ∧ ¬state ∧ ¬municipal → paid

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의2제1항. 청원경찰의 징계 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항제1호. 청원경찰경비 중 ‘15년 미만’. -/
abbrev bound6p2i1 (years : Nat) : Prop :=
  years < 15

/-- 제6조제2항제2호. 청원경찰경비 중 ‘15년 이상 23년 미만’. -/
abbrev bound6p2i2 (years : Nat) : Prop :=
  years ≥ 15 ∧ years < 23

/-- 제6조제2항제3호. 청원경찰경비 중 ‘23년 이상 30년 미만’. -/
abbrev bound6p2i3 (years : Nat) : Prop :=
  years ≥ 23 ∧ years < 30

/-- 제6조제2항제4호. 청원경찰경비 중 ‘30년 이상’. -/
abbrev bound6p2i4 (years : Nat) : Prop :=
  years ≥ 30

/-- 제7조. 보상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2호. 보상금 중 ‘2년 이내’. -/
abbrev bound7i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제1항. 직권남용 금지 등 중 ‘6개월 이하’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의6. 당연 퇴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조. 벌칙 중 ‘1년 이하’. -/
abbrev bound11 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제12조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount12p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PetitionPolice
