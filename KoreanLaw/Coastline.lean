import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 연안관리법 -/

namespace KoreanLaw.Coastline

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«연안» : LegalTerm .coastline :=
  ⟨"연안", "제2조제1호", "“연안”이란 연안해역(沿岸海域)과 연안육역(沿岸陸域)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연안해역» : LegalTerm .coastline :=
  ⟨"연안해역", "제2조제2호", "“연안해역”이란 다음 각 목의 지역을 말한다.\n가. 바닷가[「해양조사와 해양정보 활용에 관한 법률」 제8조제1항제3호에 따른 해안선으로부터 지적공부(地籍公簿)에 등록된 지역까지의 사이를 말한다]\n나. 바다[「해양조사와 해양정보 활용에 관한 법률」 제8조제1항제3호에 따른 해안선으로부터 영해(領海)의 외측한계(外側限界)까지의 사이를 말한다]"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연안육역» : LegalTerm .coastline :=
  ⟨"연안육역", "제2조제3호", "“연안육역”이란 다음 각 목의 지역을 말한다.\n가. 무인도서(無人島嶼)\n나. 연안해역의 육지쪽 경계선으로부터 500미터(「항만법」 제2조제1호에 따른 항만, 「어촌ㆍ어항법」 제2조제3호가목에 따른 국가어항 또는 「산업입지 및 개발에 관한 법률」 제2조제8호에 따른 산업단지의 경우에는 1천미터) 이내의 육지지역(「하천법」 제2조제2호에 따른 하천구역은 제외한다)"⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«연안침식» : LegalTerm .coastline :=
  ⟨"연안침식", "제2조제3호의2", "“연안침식”이란 파도, 조류, 해류, 바람, 해수면 상승, 시설물 설치 등의 영향에 의하여 연안의 지표가 깎이거나 모래 등이 유실되는 현상을 말한다."⟩

/-- 제2조제3호의3. 정의 선언. -/
def «정의».«연안재해» : LegalTerm .coastline :=
  ⟨"연안재해", "제2조제3호의3", "“연안재해”란 연안에서 해일(海溢), 파랑(波浪), 조수, 태풍, 강풍, 해수면 상승 등 해양의 자연현상 또는 급격한 연안침식으로 발생하는 재해를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연안정비사업» : LegalTerm .coastline :=
  ⟨"연안정비사업", "제2조제4호", "“연안정비사업”이란 연안에서 시행하는 다음 각 목의 사업으로서 제25조제1항에 따른 연안정비사업실시계획에 따라 시행하는 사업을 말한다.\n가. 연안재해로부터 연안을 보호하고 훼손된 연안을 정비하는 사업\n나. 연안을 보전 또는 개선하는 사업\n다. 국민이 연안을 쾌적하게 이용할 수 있도록 친수공간(親水空間)을 조성하는 사업"⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«연안침식관리구역» : LegalTerm .coastline :=
  ⟨"연안침식관리구역", "제2조제6호의2", "“연안침식관리구역”이란 제20조의2에 따라 지정ㆍ고시하는 구역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«자연해안» : LegalTerm .coastline :=
  ⟨"자연해안", "제2조제7호", "“자연해안”이란 인위적으로 조성된 시설ㆍ도로 등의 구조물이 없이 자연상태의 해안선이 유지되고 있는 해안을 말한다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«중앙연안관리심의회» : Institution .coastline :=
  ⟨"중앙연안관리심의회", "제30조제1항", .required, "연안관리에 관한 다음 각 호의 사항을 심의하기 위하여 해양수산부장관 소속으로 중앙연안관리심의회를 둔다.\n1. 삭제\n2. 삭제\n2의2. 관리구역의 지정ㆍ지정해제 또는 변경에 관한 사항\n3. 제32조에 따른 자연해안관리목표제에 관한 사항\n4. 연안정비기본계획의 수립ㆍ변경에 관한 사항\n5. 다른 법률에서 중앙연안관리심의회의 심의를 거치도록 한 사항\n6. 그 밖에 해양수산부장관이 필요하다고 인정하는 사항"⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«지역연안관리심의회» : Institution .coastline :=
  ⟨"지역연안관리심의회", "제31조제1항", .required, "관할 연안의 관리에 관한 중요 사항을 심의하기 위하여 시ㆍ도지사 소속으로 지역연안관리심의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제1항. 수립ㆍ고시한 연안정비기본계획 타당성 검토와 조치. -/
abbrev reviewPlan (feasibilityReviewed necessaryActionTaken : Prop) (years : Nat) : Prop :=
  years = 5 ∧ feasibilityReviewed ∧ necessaryActionTaken

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 연안기본조사 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 연안기본조사 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제20조의3제1항. 관리구역 지정의 해제 또는 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의5제1항. 관리구역에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의5제1항제1호. 관리구역에서의 행위제한 등 중 ‘2배 이상’. -/
abbrev bound20s5p1i1 (multiple : Nat) : Prop :=
  multiple ≥ 2

/-- 제20조의5제3항. 관리구역에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의8제1항. 대집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 연안정비기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle21p1 (years : Nat) : Prop :=
  years = 10

/-- 제22조. 연안정비기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems22 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제23조제1항. 연안정비기본계획의 변경 중 ‘5년마다’. -/
abbrev cycle23p1 (years : Nat) : Prop :=
  years = 5

/-- 제27조제1항. 토지 등의 수용ㆍ사용 중 ‘3분의 2 이상’. -/
abbrev ratio27p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제1항. 토지 등의 수용ㆍ사용 중 ‘2분의 1 이상’. -/
abbrev ratio27p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제34조의6제1항. 연안재해 위험평가 실시 등 중 ‘매년’의 주기. -/
abbrev annual34s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조의6제2항. 연안재해 위험평가 실시 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조의7제1항. 바닷가 실태조사 및 등록 등 중 ‘매년’의 주기. -/
abbrev annual34s7p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조의7제3항. 바닷가 실태조사 및 등록 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조의7제4항. 바닷가 실태조사 및 등록 등 중 ‘매년’의 주기. -/
abbrev annual34s7p4 (years : Nat) : Prop :=
  years = 1

/-- 제38조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound38s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제38조의2. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount38s2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제38조의3. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38s3 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Coastline
