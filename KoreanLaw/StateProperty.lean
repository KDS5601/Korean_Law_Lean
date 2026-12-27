import KoreanLaw.Core

/-! 국유재산법 -/

namespace KoreanLaw.StateProperty

/-- 제4조. 국유재산 관리ㆍ처분에 특별 규정이 있어도 제2장에 저촉되면 이 법을 적용. -/
abbrev applies (specialRule conflictsWithChapterTwo : Prop) : Prop :=
  ¬specialRule ∨ conflictsWithChapterTwo

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조의2제1항. 사용 승인 철회 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 국유재산종합계획 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 국유재산종합계획 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제4항. 국유재산종합계획 중 각 호의 결합(모두). -/
abbrev allItems9p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제12조제2항. 소유자 없는 부동산의 처리 중 ‘6개월 이상’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제21조제2항. 총괄청의 감사 등 중 ‘매년’의 주기. -/
abbrev annual21p2 (years : Nat) : Prop :=
  years = 1

/-- 제26조제2항. 국유재산정책심의위원회 중 ‘20명 이내’. -/
abbrev bound26p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제26조의5제1항. 국유재산관리기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제32조제1항. 사용료 중 ‘매년’의 주기. -/
abbrev annual32p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조제1항. 사용료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제35조제1항. 사용허가기간 중 ‘5년 이내’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제1항. 사용허가의 취소와 철회 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제1항. 용도폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의2제1항. 우선사용예약 중 ‘1개월 이내’. -/
abbrev bound40s2p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제40조의2제3항. 우선사용예약 중 ‘3년 이내’. -/
abbrev bound40s2p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제2항. 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2제2항. 물납 증권의 처분 제한 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation44s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조제1항. 대부기간 중 ‘10년 이내’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제46조제4항. 대부기간 중 ‘30년 이내’. -/
abbrev bound46p4 (years : Nat) : Prop :=
  years ≤ 30

/-- 제48조제1항. 매각 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제2항. 매각대금의 납부 중 ‘20년 이내’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제52조. 매각계약의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 교환 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제1항. 양여 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조의2제1항. 민간참여 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem59s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조의4제1항. 민간참여 개발사업의 평가 중 ‘매년’의 주기. -/
abbrev annual59s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제60조. 현물출자 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조의10. 지식재산 사용료 또는 대부료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조의11제1항. 지식재산의 사용허가등 기간 중 ‘5년 이내’. -/
abbrev bound65s11p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조제2항. 대장과 실태조사 중 ‘매년’의 주기. -/
abbrev annual66p2 (years : Nat) : Prop :=
  years = 1

/-- 제73조의3제3항. 소멸시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem73s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조의3제4항. 소멸시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem73s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조. 은닉재산의 자진반환자 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조. 은닉재산의 자진반환자 등에 관한 특례 중 ‘12년 이하’. -/
abbrev bound78 (years : Nat) : Prop :=
  years ≤ 12

/-- 제80조. 청산절차의 특례 중 ‘2분의 1 이상’. -/
abbrev ratio80 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제82조. 벌칙 중 ‘2년 이하’. -/
abbrev bound82 (years : Nat) : Prop :=
  years ≤ 2

/-- 제82조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount82 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.StateProperty
