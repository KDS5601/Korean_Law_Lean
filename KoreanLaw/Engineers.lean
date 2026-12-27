import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기술사법 -/

namespace KoreanLaw.Engineers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«기술사» : LegalTerm .engineers :=
  ⟨"기술사", "제2조", "이 법에서 “기술사”란 해당 기술 분야에 관한 고도의 전문지식과 실무경험에 입각한 응용능력을 보유한 사람으로서 「국가기술자격법」 제10조에 따라 기술사 자격을 취득한 사람을 말한다."⟩

/-- 제3조의2제1항. 설치 선언. -/
def «설치».«기술사제도발전심의위원회» : Institution .engineers :=
  ⟨"기술사제도발전심의위원회", "제3조의2제1항", .required, "기술사제도에 관한 중요 사항을 심의하기 위하여 과학기술정보통신부에 기술사제도발전심의위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제3조의2제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .engineers :=
  ⟨"전문위원회", "제3조의2제6항", .optional, "위원회를 효율적으로 운영하기 위하여 필요한 경우에는 위원회에 분야별로 전문위원회를 둘 수 있다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«기술사회» : Institution .engineers :=
  ⟨"기술사회", "제14조제1항", .optional, "기술사는 그 직무의 개선, 기술능력의 향상 및 품위의 보전을 도모하기 위하여 과학기술정보통신부장관의 인가를 받아 기술사회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 개업 목적 사무소 개설 시 과학기술정보통신부장관 등록과 합동사무소 개설 가능 인원. -/
abbrev practice (opening registered jointOfficePermitted : Prop) (engineers : Nat) : Prop :=
  (opening → registered) ∧ (engineers ≥ 2 → jointOfficePermitted)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 기술사의 직무 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3p3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제3조의2제3항. 기술사제도발전심의위원회 중 ‘30명 이내’. -/
abbrev bound3s2p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제3조의2제4항제1호. 기술사제도발전심의위원회 중 ‘15명 이내’. -/
abbrev bound3s2p4i1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제3조의2제4항제2호. 기술사제도발전심의위원회 중 ‘9명 이내’. -/
abbrev bound3s2p4i2 (people : Nat) : Prop :=
  people ≤ 9

/-- 제3조의2제4항제3호. 기술사제도발전심의위원회 중 ‘5명 이내’. -/
abbrev bound3s2p4i3 (people : Nat) : Prop :=
  people ≤ 5

/-- 제5조제1항. 기술사제도발전 기본계획의 수립 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조의4제3항. 근무처와 경력 등의 신고와 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s4p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제5조의7제4항. 등록 및 등록 갱신 중 ‘3년 이상’. -/
abbrev bound5s7p4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제5조의8제1항. 등록 및 등록 갱신의 거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의9제1항. 등록 및 갱신된 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 기술사사무소의 개설등록 등 중 ‘2명 이상’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조제4항. 기술사사무소의 개설등록 등 중 각 호의 결합(모두). -/
abbrev allItems6p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제6조제4항제1호. 기술사사무소의 개설등록 등 중 ‘3명 이상’. -/
abbrev bound6p4i1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제7조. 등록거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2호. 등록취소 중 ‘1개월 이내’. -/
abbrev bound12i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조의2제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조. 벌칙 중 ‘1년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제22조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제22조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Engineers
