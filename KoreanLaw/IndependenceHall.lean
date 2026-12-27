import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 독립기념관법 -/

namespace KoreanLaw.IndependenceHall

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제2항. 정의 선언. -/
def «정의».«독립기념관 자료» : LegalTerm .independenceHall :=
  ⟨"독립기념관 자료", "제6조제2항", "제1항제1호ㆍ제2호 및 제4호에서 “독립기념관 자료”란 우리 민족의 국난 극복사와 국가 발전사를 증명하기 위하여 독립기념관이 수집ㆍ보존ㆍ관리ㆍ전시하는 자료로서 학문적ㆍ역사적 가치가 있는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조. 독립기념관 관장과 이사·감사의 임기 및 연임 단위와 제7조제3항제1·2호 이사의 재직기간 특례. -/
abbrev term (head positionBased : Prop) (months positionMonths renewalMonths : Nat) : Prop :=
  (¬positionBased → (head → months = 36) ∧ (¬head → months = 24) ∧ renewalMonths = 12) ∧
    (positionBased → months = positionMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제3항제4호. 임원 중 ‘8명 이내’. -/
abbrev bound7p3i4 (people : Nat) : Prop :=
  people ≤ 8

/-- 제10조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제18조제2항. 예산의 편성 등 중 ‘2개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제19조제2항. 결산서의 제출 중 ‘2개월 이내’. -/
abbrev bound19p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제20조제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.IndependenceHall
