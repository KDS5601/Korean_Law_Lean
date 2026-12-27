import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노숙인 등의 복지 및 자립지원에 관한 법률 -/

namespace KoreanLaw.Homelessness

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«노숙인 등» : LegalTerm .homelessness :=
  ⟨"노숙인 등", "제2조제1호", "“노숙인 등”이란 다음 각 목의 어느 하나에 해당하는 사람 중 보건복지부령으로 정하는 사람을 말한다.\n가. 상당한 기간 동안 일정한 주거 없이 생활하는 사람\n나. 노숙인시설을 이용하거나 상당한 기간 동안 노숙인시설에서 생활하는 사람\n다. 상당한 기간 동안 주거로서의 적절성이 현저히 낮은 곳에서 생활하는 사람"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«노숙인시설» : LegalTerm .homelessness :=
  ⟨"노숙인시설", "제2조제2호", "“노숙인시설”이란 이 법에 따른 노숙인 등을 위한 노숙인복지시설, 노숙인종합지원센터를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«노숙인시설 종사자» : LegalTerm .homelessness :=
  ⟨"노숙인시설 종사자", "제2조제3호", "“노숙인시설 종사자”란 노숙인시설에서 노숙인 등의 보호, 상담, 복지서비스 연계 및 노숙인 등의 복지에 관한 업무를 담당하는 사람으로서 노숙인시설의 장 및 그 종사자를 말한다."⟩

/-- 제17조제3항. 설치 선언. -/
def «설치».«입소ㆍ퇴소심사위원회» : Institution .homelessness :=
  ⟨"입소ㆍ퇴소심사위원회", "제17조제3항", .optional, "시장ㆍ군수ㆍ구청장은 노숙인 등의 입소ㆍ퇴소 결정 및 다른 사회복지시설로의 전원(轉院) 등 필요한 조치를 위하여 입소ㆍ퇴소심사위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 노숙인 등의 복지 및 자립지원 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제6항. 노숙인 등의 복지 및 자립지원 종합계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제3항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p3 (years : Nat) : Prop :=
  years = 1

/-- 제8조의2. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual8s2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제1항. 주거지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조의2제2항. 상속인 없는 재산의 처리 중 ‘3개월 이상’. -/
abbrev bound17s2p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제20조제4항. 인권교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제4항. 인권교육 중 ‘6개월 이내’. -/
abbrev bound20p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조의2제3항. 보수교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의2제3항. 보수교육 중 ‘6개월 이내’. -/
abbrev bound20s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제26조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제26조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제26조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Homelessness
