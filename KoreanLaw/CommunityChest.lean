import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회복지공동모금회법 -/

namespace KoreanLaw.CommunityChest

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사회복지사업» : LegalTerm .communityChest :=
  ⟨"사회복지사업", "제2조제1호", "“사회복지사업”이란 「사회복지사업법」 제2조제1호의 사회복지사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사회복지공동모금» : LegalTerm .communityChest :=
  ⟨"사회복지공동모금", "제2조제2호", "“사회복지공동모금”이란 사회복지사업이나 그 밖의 사회복지활동 지원에 필요한 재원을 조성하기 위하여 이 법에 따라 기부금품을 모집하는 것을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«분과실행위원회» : Institution .communityChest :=
  ⟨"분과실행위원회", "제13조제1항", .required, "모금회의 기획ㆍ홍보ㆍ모금ㆍ배분 업무에 관한 사항을 심의하기 위하여 해당 분야의 전문가와 시민대표 등으로 구성되는 기획분과실행위원회, 홍보분과실행위원회, 모금분과실행위원회 및 배분분과실행위원회 등 분과실행위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제4항. 분과실행위원 임기와 배분분과실행위원의 연임 상한. -/
abbrev subcommitteeTerm (allocation : Prop) (years renewals : Nat) : Prop :=
  years = 2 ∧ (allocation → renewals ≤ 1)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 정관 중 각 호의 결합(모두). -/
abbrev allItems6 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항제3호. 임원 중 ‘15명 이상 20명 이하’. -/
abbrev bound7p1i3 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제9조제1항. 임원의 선임 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 임원의 선임 중 ‘4명 이상’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≥ 4

/-- 제11조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3호. 임원의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount11i3 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제13조제2항. 분과실행위원회 중 ‘1명 이상’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제13조제3항. 분과실행위원회 중 ‘20명 이내’. -/
abbrev bound13p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조제3항. 분과실행위원회 중 ‘20명 이상’. -/
abbrev bound13p3n2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제20조제1항. 배분기준 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조의2제1항. 배분사업의 평가 중 ‘매년’의 주기. -/
abbrev annual23s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 배분결과의 공고 등 중 ‘3개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제3항. 재원의 사용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제3항. 사업계획의 제출 등 중 ‘3개월 이내’. -/
abbrev bound26p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제3항. 보조금 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제35조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound35p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.CommunityChest
