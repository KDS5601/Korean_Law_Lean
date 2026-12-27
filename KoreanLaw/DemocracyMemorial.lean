import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민주화운동기념사업회법 -/

namespace KoreanLaw.DemocracyMemorial

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«민주화운동» : LegalTerm .democracyMemorial :=
  ⟨"민주화운동", "제2조", "이 법에서 \"민주화운동\"이란 2ㆍ28대구민주화운동, 3ㆍ8대전민주의거, 3ㆍ15의거, 4ㆍ19혁명, 부ㆍ마항쟁, 인천5ㆍ3민주항쟁, 6ㆍ10항쟁 등 1948년 8월 15일 대한민국 정부수립 이후 헌법에 보장된 국민의 기본권을 침해한 권위주의적 통치에 항거하여 국민의 자유와 권리를 회복ㆍ신장시킨 활동으로서 대통령령으로 정하는 활동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제3항. 기념사업회 이사장의 이사회 소집·의장 직무와 재적 이사 3분의 1 이상 요구 시 지체 없는 소집. -/
abbrev boardMeeting (convenes presides calledWithoutDelay : Prop) (directors requesting : Nat) :
    Prop :=
  (convenes ∧ presides) ∧ (directors > 0 ∧ 3 * requesting ≥ directors → calledWithoutDelay)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제7조제1항. 임원 중 ‘5명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제7조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound7p1n2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제4항. 임원 중 ‘3명 이내’. -/
abbrev bound7p4 (people : Nat) : Prop :=
  people ≤ 3

/-- 제10조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio11p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제19조. 결산 보고 중 ‘60일 이내’. -/
abbrev bound19 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조제2항. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.DemocracyMemorial
