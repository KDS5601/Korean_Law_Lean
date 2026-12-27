import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해외이주법 -/

namespace KoreanLaw.Emigration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«해외이주자» : LegalTerm .emigration :=
  ⟨"해외이주자", "제2조", "이 법에서 “해외이주자”란 생업에 종사하기 위하여 외국에 이주하는 사람과 그 가족(「민법」 제779조에 따른 관계에 있는 사람을 말한다) 또는 외국인과의 혼인(외국에서 영주권을 취득한 대한민국 국민과 혼인하는 경우를 포함한다) 및 연고(緣故) 관계로 인하여 이주하는 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제3항. 해외이주알선업자의 변경사유 발생 후 변경등록 의무 및 경미한 사항 예외. -/
abbrev change (minor registeredWithinMonth : Prop) : Prop :=
  ¬minor → registeredWithinMonth

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 해외이주의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조. 해외이주신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제2항. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제10조의2제4항. 등록의 결격사유 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의3제3항. 사업장 이전 등의 신고 중 ‘10일 이내’. -/
abbrev bound10s3p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조의5제1항. 해외이주알선업의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의5제1항제2호. 해외이주알선업의 등록 취소 등 중 ‘3개월 이내’. -/
abbrev bound10s5p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조의5제2항. 해외이주알선업의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조의5제2항. 해외이주알선업의 등록 취소 등 중 ‘6개월 이내’. -/
abbrev bound10s5p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조의5제2항제1호. 해외이주알선업의 등록 취소 등 중 ‘3개월 이내’. -/
abbrev bound10s5p2i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제15조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제16조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare16 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Emigration
