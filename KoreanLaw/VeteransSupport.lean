import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 제대군인지원에 관한 법률 -/

namespace KoreanLaw.VeteransSupport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«제대군인» : LegalTerm .veteransSupport :=
  ⟨"제대군인", "제2조제1항제1호", "\"제대군인\"이란 「병역법」, 「군인사법」 또는 「대체역의 편입 및 복무 등에 관한 법률」에 따라 군 또는 공익 분야에서의 복무를 마치고 전역[퇴역ㆍ면역(免役) 또는 소집해제를 포함한다. 이하 같다]한 사람을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«장기복무 제대군인» : LegalTerm .veteransSupport :=
  ⟨"장기복무 제대군인", "제2조제1항제2호", "\"장기복무 제대군인\"이란 10년 이상 현역으로 복무하고, 장교ㆍ준사관 또는 부사관으로 전역한 사람을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«중기복무 제대군인» : LegalTerm .veteransSupport :=
  ⟨"중기복무 제대군인", "제2조제1항제3호", "\"중기복무 제대군인\"이란 5년 이상 10년 미만 현역으로 복무하고, 장교ㆍ준사관 또는 부사관으로 전역한 사람을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«의무복무 제대군인» : LegalTerm .veteransSupport :=
  ⟨"의무복무 제대군인", "제2조제1항제4호", "\"의무복무 제대군인\"이란 「병역법」, 「군인사법」 또는 「대체역의 편입 및 복무 등에 관한 법률」에 따라 5년 미만의 기간을 현역, 보충역 또는 대체역으로 복무하고 전역한 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 제16조 외의 지원을 희망하는 사람의 국가보훈부장관에 대한 신청. -/
abbrev application (seeking article16 applied : Prop) : Prop :=
  seeking ∧ ¬article16 → applied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항제2호. ‘장기복무 제대군인’의 정의 중 ‘10년 이상’. -/
abbrev bound2p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제2조제1항제3호. ‘중기복무 제대군인’의 정의 중 ‘5년 이상 10년 미만’. -/
abbrev bound2p1i3 (years : Nat) : Prop :=
  years ≥ 5 ∧ years < 10

/-- 제2조제1항제4호. ‘의무복무 제대군인’의 정의 중 ‘5년 미만’. -/
abbrev bound2p1i4 (years : Nat) : Prop :=
  years < 5

/-- 제3조의2제1항. 제대군인 주간 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 지원신청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제2항. 이 법에 따른 지원을 받을 권리의 발생 및 소멸시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제2항. 인적정보의 수집ㆍ관리 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 3

/-- 제14조제1항. 취업지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제3항. 취업지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 채용 시 우대 등 중 ‘6개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의2제4항. 제대군인 고용 우수 기업등의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의3제1항. 전직지원금 지급 중단 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제4항. 의료 지원 중 각 호의 결합(모두). -/
abbrev allItems20p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제25조제1항. 법 적용대상으로부터의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제1항제3호. 법 적용대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound25p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제1항제4호. 법 적용대상으로부터의 배제 중 ‘1년 이상’. -/
abbrev bound25p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조의2제2항. 자료의 제공 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제28조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.VeteransSupport
