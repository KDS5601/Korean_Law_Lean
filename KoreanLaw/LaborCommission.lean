import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노동위원회법 -/

namespace KoreanLaw.LaborCommission

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2항. 설치 선언. -/
def «설치».«지방노동위원회» : Institution .laborCommission :=
  ⟨"지방노동위원회", "제2조제2항", .required, "중앙노동위원회와 지방노동위원회는 고용노동부장관 소속으로 두며, 지방노동위원회의 명칭ㆍ위치 및 관할구역은 대통령령으로 정한다."⟩

/-- 제2조제2항. 설치 선언. -/
def «설치».«중앙노동위원회» : Institution .laborCommission :=
  ⟨"중앙노동위원회", "제2조제2항", .required, "중앙노동위원회와 지방노동위원회는 고용노동부장관 소속으로 두며, 지방노동위원회의 명칭ㆍ위치 및 관할구역은 대통령령으로 정한다."⟩

/-- 제2조제3항. 설치 선언. -/
def «설치».«특별노동위원회» : Institution .laborCommission :=
  ⟨"특별노동위원회", "제2조제3항", .qualified, "특별노동위원회는 관계 법률에서 정하는 사항을 관장하기 위하여 필요한 경우에 해당 사항을 관장하는 중앙행정기관의 장 소속으로 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제2항. 부문별 위원회의 전원 출석과 출석위원 과반수 찬성. 제3항 특례는 별도. -/
abbrev panelPasses (v : Vote) : Prop :=
  v.valid ∧ v.present = v.total ∧ majority v.yes v.present

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 특별노동위원회의 조직 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제2항제1호. 노동위원회의 구성 등 중 ‘10명 이상 50명 이하’. -/
abbrev bound6p2i1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 50

/-- 제6조제2항제2호. 노동위원회의 구성 등 중 ‘10명 이상 70명 이하’. -/
abbrev bound6p2i2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 70

/-- 제11조의2제3항. 위원의 행위규범 중 각 호의 결합(모두). -/
abbrev allItems11s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제1항. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조의2. 단독심판 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 의결 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes17p1 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제17조제3항. 의결 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes17p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제17조의3제1항. 공시송달 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 보고 및 의견 청취 중 ‘1명 이상’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제21조제1항. 위원의 제척ㆍ기피ㆍ회피 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제22조제1항. 협조 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제2항. 중앙노동위원회의 재심권 중 ‘10일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제27조제1항. 중앙노동위원회의 처분에 대한 소송 중 ‘15일 이내’. -/
abbrev bound27p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.LaborCommission
