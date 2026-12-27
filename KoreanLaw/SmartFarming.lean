import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 스마트농업 육성 및 지원에 관한 법률 -/

namespace KoreanLaw.SmartFarming

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«스마트농업» : LegalTerm .smartFarming :=
  ⟨"스마트농업", "제2조제1호", "“스마트농업”이란 농업(「농업ㆍ농촌 및 식품산업 기본법」에 따른 농업을 말한다. 이하 같다)의 생산성ㆍ품질 향상과 경영비ㆍ노동비 절감 등을 위하여 농업 분야에 정보통신기술 등 첨단기술을 접목한 농업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«스마트농업데이터» : LegalTerm .smartFarming :=
  ⟨"스마트농업데이터", "제2조제2호", "“스마트농업데이터”란 스마트농업을 경영하는 과정에서 생산되거나 활용되는 생육환경 및 생육상태 등에 관한 정보로서 수치ㆍ문자ㆍ영상 등의 형태로 표시된 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 스마트농업 육성을 위한 기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 스마트농업 육성을 위한 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 스마트농업 육성을 위한 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제4조제3항. 스마트농업 육성을 위한 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 시ㆍ도 스마트농업 육성을 위한 계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항. 시ㆍ도 스마트농업 육성을 위한 계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제4항. 스마트농업 전문인력 교육기관의 지정 등 중 ‘2개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제8조제5항. 스마트농업 전문인력 교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제5항제3호. 스마트농업 전문인력 교육기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound8p5i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조제1항. 스마트농업관리사 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 스마트농업관리사의 자격 취소 및 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 스마트농업관리사의 자격 취소 및 정지 중 ‘3년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제3항. 스마트농업 지원 거점단지의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems14p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제14조제9항. 스마트농업 지원 거점단지의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제8항. 스마트농업 육성지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 지구조성사업 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 지구조성사업 실시계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제21조제1항. 자료제출의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제2항. 자료제출의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제2항. 「공유재산 및 물품 관리법」에 관한 특례 중 ‘10년 이내’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제22조제2항. 「공유재산 및 물품 관리법」에 관한 특례 중 ‘10년 이내’. -/
abbrev bound22p2n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제23조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조. 벌칙 중 ‘1년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SmartFarming
