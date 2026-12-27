import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 연안사고 예방에 관한 법률 -/

namespace KoreanLaw.CoastalAccidents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«연안해역» : LegalTerm .coastalAccidents :=
  ⟨"연안해역", "제2조제1호", "“연안해역”이란 「연안관리법」 제2조제2호의 지역(「무인도서의 보전 및 관리에 관한 법률」 제2조제1호에 따른 무인도서를 포함한다)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연안사고» : LegalTerm .coastalAccidents :=
  ⟨"연안사고", "제2조제2호", "“연안사고”란 연안해역에서 발생하는 인명에 위해를 끼치는 다음 각 목의 사고를 말한다. 다만, 「해양사고의 조사 및 심판에 관한 법률」 제2조제1호에 따른 해양사고는 제외한다.\n가. 갯벌ㆍ갯바위ㆍ방파제ㆍ연육교ㆍ선착장ㆍ무인도서 등에서 바다에 빠지거나 추락ㆍ고립 등으로 발생한 사고\n나. 연안체험활동 중에 발생한 사고"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연안체험활동» : LegalTerm .coastalAccidents :=
  ⟨"연안체험활동", "제2조제3호", "“연안체험활동”이란 연안해역에서 이루어지는 체험활동으로서 해양수산부령으로 정하는 활동을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«지역연안사고예방협의회» : Institution .coastalAccidents :=
  ⟨"지역연안사고예방협의회", "제8조제1항", .required, "연안사고 예방에 관하여 필요한 사항을 협의하기 위하여 해양경찰청장 소속으로 중앙연안사고예방협의회를 두고, 지방해양경찰청 및 해양경찰서에 각각 광역연안사고예방협의회 및 지역연안사고예방협의회를 둔다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«중앙연안사고예방협의회» : Institution .coastalAccidents :=
  ⟨"중앙연안사고예방협의회", "제8조제1항", .required, "연안사고 예방에 관하여 필요한 사항을 협의하기 위하여 해양경찰청장 소속으로 중앙연안사고예방협의회를 두고, 지방해양경찰청 및 해양경찰서에 각각 광역연안사고예방협의회 및 지역연안사고예방협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제4항. 해양경찰서장의 제1항 본문 신고 수리 여부 통지. -/
abbrev response (received informed : Prop) (daysFromReceipt : Nat) : Prop :=
  received → informed ∧ daysFromReceipt ≤ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 연안사고 예방 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 연안사고 예방 기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제7조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 연안사고 안전관리규정의 작성ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제11조의2제3항. 연안체험활동 안전교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의2제3항. 연안체험활동 안전교육 중 ‘6개월 이내’. -/
abbrev bound11s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조제2항. 연안체험활동 신고 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조제4항. 연안체험활동 신고 중 ‘7일 이내’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제13조의2제4항. 보험등의 가입 정보 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 연안체험활동의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 연안안전의 날과 안전점검 주간 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조. 벌칙 중 ‘1년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare24 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제25조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5

/-- 제25조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제25조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.CoastalAccidents
