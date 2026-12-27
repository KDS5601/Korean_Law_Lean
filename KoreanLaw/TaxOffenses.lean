import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 조세범 처벌법 -/

namespace KoreanLaw.TaxOffenses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«조세» : LegalTerm .taxOffenses :=
  ⟨"조세", "제2조", "이 법에서 \"조세\"란 관세를 제외한 국세를 말한다."⟩

/-- 제3조제6항. 정의 선언. -/
def «정의».«사기나 그 밖의 부정한 행위» : LegalTerm .taxOffenses :=
  ⟨"사기나 그 밖의 부정한 행위", "제3조제6항", "제1항에서 \"사기나 그 밖의 부정한 행위\"란 다음 각 호의 어느 하나에 해당하는 행위로서 조세의 부과와 징수를 불가능하게 하거나 현저히 곤란하게 하는 적극적 행위를 말한다.\n1. 이중장부의 작성 등 장부의 거짓 기장\n2. 거짓 증빙 또는 거짓 문서의 작성 및 수취\n3. 장부와 기록의 파기\n4. 재산의 은닉, 소득ㆍ수익ㆍ행위ㆍ거래의 조작 또는 은폐\n5. 고의적으로 장부를 작성하지 아니하거나 비치하지 아니하는 행위 또는 계산서, 세금계산서 또는 계산서합계표, 세금계산서합계표의 조작\n6. 「조세특례제한법」 제5조의2제1호에 따른 전사적 기업자원 관리설비의 조작 또는 전자세금계산서의 조작\n7. 그 밖에 위계(僞計)에 의한 행위 또는 부정한 행위"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조. 제3조부터 제14조까지의 조세범 공소시효. 단서의 행위자에 관한 제18조 법인은 10년. -/
abbrev limitation (corporation18 aggravatedActor : Bool) (years : Nat) : Prop :=
  years = (if corporation18 && aggravatedActor then 10 else 7)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 조세 포탈 등 중 ‘2년 이하’. -/
abbrev bound3p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제3조제1항. 조세 포탈 등 중 ‘2배 이하’. -/
abbrev bound3p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제3조제1항. 조세 포탈 등 중 ‘3년 이하’. -/
abbrev bound3p1n3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제3조제1항. 조세 포탈 등 중 ‘3배 이하’. -/
abbrev bound3p1n4 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제3조제1항제1호. 조세 포탈 등 중 ‘3억원 이상’(원 단위). -/
abbrev amount3p1i1 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제3조제1항제1호. 조세 포탈 등 중 ‘100분의 30 이상’. -/
abbrev ratio3p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제3조제1항제2호. 조세 포탈 등 중 ‘5억원 이상’(원 단위). -/
abbrev amount3p1i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제3조제3항. 조세 포탈 등 중 ‘2년 이내’. -/
abbrev bound3p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제3조제3항. 조세 포탈 등 중 ‘6개월 이내’. -/
abbrev bound3p3n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제3조제6항. 조세 포탈 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제4조제1항. 면세유의 부정 유통 중 ‘3년 이하’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제4조제1항. 면세유의 부정 유통 중 ‘5배 이하’. -/
abbrev bound4p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제4조제2항. 면세유의 부정 유통 중 ‘3년 이하’. -/
abbrev bound4p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제4조제2항. 면세유의 부정 유통 중 ‘5배 이하’. -/
abbrev bound4p2n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제4조의2. 면세유류 구입카드등의 부정 발급 중 ‘3년 이하’. -/
abbrev bound4s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제4조의2. 면세유류 구입카드등의 부정 발급 중 ‘3천만원 이하’(원 단위). -/
abbrev amount4s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제5조. 가짜석유제품의 제조 또는 판매 중 ‘5년 이하’. -/
abbrev bound5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제5조. 가짜석유제품의 제조 또는 판매 중 ‘5배 이하’. -/
abbrev bound5n2 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제6조. 무면허 주류의 제조 및 판매 중 ‘3년 이하’. -/
abbrev bound6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제1항. 체납처분 면탈 중 ‘3년 이하’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제7조제1항. 체납처분 면탈 중 ‘3천만원 이하’(원 단위). -/
abbrev amount7p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제7조제3항. 체납처분 면탈 중 ‘2년 이하’. -/
abbrev bound7p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제7조제3항. 체납처분 면탈 중 ‘2천만원 이하’(원 단위). -/
abbrev amount7p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제8조. 장부의 소각ㆍ파기 등 중 ‘5년 이내’. -/
abbrev bound8 (years : Nat) : Prop :=
  years ≤ 5

/-- 제8조. 장부의 소각ㆍ파기 등 중 ‘2년 이하’. -/
abbrev bound8n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조. 장부의 소각ㆍ파기 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount8 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제9조제1항. 성실신고 방해 행위 중 ‘2년 이하’. -/
abbrev bound9p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조제1항. 성실신고 방해 행위 중 ‘2천만원 이하’(원 단위). -/
abbrev amount9p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제9조제2항. 성실신고 방해 행위 중 ‘1년 이하’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제2항. 성실신고 방해 행위 중 ‘1천만원 이하’(원 단위). -/
abbrev amount9p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제10조제1항. 세금계산서의 발급의무 위반 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 세금계산서의 발급의무 위반 등 중 ‘1년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제1항. 세금계산서의 발급의무 위반 등 중 ‘2배 이하’. -/
abbrev bound10p1n2 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제10조제2항. 세금계산서의 발급의무 위반 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제2항. 세금계산서의 발급의무 위반 등 중 ‘1년 이하’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제2항. 세금계산서의 발급의무 위반 등 중 ‘2배 이하’. -/
abbrev bound10p2n2 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제10조제3항. 세금계산서의 발급의무 위반 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제3항. 세금계산서의 발급의무 위반 등 중 ‘3년 이하’. -/
abbrev bound10p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제3항. 세금계산서의 발급의무 위반 등 중 ‘3배 이하’. -/
abbrev bound10p3n2 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제11조제1항. 명의대여행위 등 중 ‘2년 이하’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조제1항. 명의대여행위 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount11p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제11조제2항. 명의대여행위 등 중 ‘1년 이하’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제2항. 명의대여행위 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제12조. 납세증명표지의 불법사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조. 납세증명표지의 불법사용 등 중 ‘2년 이하’. -/
abbrev bound12 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조. 납세증명표지의 불법사용 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount12 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제13조제1항. 원천징수의무자의 처벌 중 ‘1천만원 이하’(원 단위). -/
abbrev amount13p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제13조제2항. 원천징수의무자의 처벌 중 ‘2년 이하’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제2항. 원천징수의무자의 처벌 중 ‘2천만원 이하’(원 단위). -/
abbrev amount13p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제14조제1항. 거짓으로 기재한 근로소득 원천징수영수증의 발급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 거짓으로 기재한 근로소득 원천징수영수증의 발급 등 중 ‘2년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조제1항. 거짓으로 기재한 근로소득 원천징수영수증의 발급 등 중 ‘100분의 20 이하’. -/
abbrev ratio14p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제15조제1항. 해외금융계좌정보의 비밀유지 의무 등의 위반 중 ‘5년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제1항. 해외금융계좌정보의 비밀유지 의무 등의 위반 중 ‘3천만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제16조제1항. 해외금융계좌 신고의무 불이행 중 ‘2년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항. 해외금융계좌 신고의무 불이행 중 ‘100분의 13 이상’. -/
abbrev ratio16p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 13 * base

/-- 제16조제1항. 해외금융계좌 신고의무 불이행 중 ‘100분의 20 이하’. -/
abbrev ratio16p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제18조. 양벌 규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare18 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.TaxOffenses
