import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 벌금 미납자의 사회봉사 집행에 관한 특례법 -/

namespace KoreanLaw.UnpaidFines

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«벌금 미납자» : LegalTerm .unpaidFines :=
  ⟨"벌금 미납자", "제2조제1호", "\"벌금 미납자\"란 법원으로부터 벌금을 선고받아 확정되었는데도 그 벌금을 내지 아니한 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사회봉사» : LegalTerm .unpaidFines :=
  ⟨"사회봉사", "제2조제2호", "\"사회봉사\"란 보호관찰관이 지정한 일시와 장소에서 공공의 이익을 위하여 실시하는 무보수 근로를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사회봉사 대상자» : LegalTerm .unpaidFines :=
  ⟨"사회봉사 대상자", "제2조제3호", "\"사회봉사 대상자\"란 벌금 미납자의 신청에 따른 검사의 청구로 법원이 사회봉사를 허가한 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제4항. 신청일부터 출석·자료제출 요구에 걸린 중복 없는 일수를 제외한 결정기한. -/
abbrev decision (days excluded : Nat) : Prop :=
  excluded ≤ days ∧ days - excluded ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 사회봉사의 신청 중 ‘30일 이내’. -/
abbrev bound4p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조제2항. 사회봉사의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제4항. 사회봉사의 청구 중 ‘7일 이내’. -/
abbrev bound5p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제6조제1항. 사회봉사 허가 중 ‘14일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제6조제2항. 사회봉사 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제6조제4항. 사회봉사 허가 중 ‘1시간 미만’. -/
abbrev bound6p4 (hours : Nat) : Prop :=
  hours < 1

/-- 제6조제5항. 사회봉사 허가 중 ‘15일 이내’. -/
abbrev bound6p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조제2항. 사회봉사 허가 여부에 대한 통지 중 ‘3일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제8조제1항. 사회봉사의 신고 중 ‘10일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제3항. 사회봉사의 집행 중 ‘1시간 미만’. -/
abbrev bound10p3 (hours : Nat) : Prop :=
  hours < 1

/-- 제11조. 사회봉사의 집행기간 중 ‘6개월 이내’. -/
abbrev bound11 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항. 사회봉사 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제4항. 사회봉사 허가의 취소 중 ‘14일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제14조제7항. 사회봉사 허가의 취소 중 ‘7일 이내’. -/
abbrev bound14p7 (days : Nat) : Prop :=
  days ≤ 7

/-- 제15조제1항. 사회봉사의 종료 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.UnpaidFines
