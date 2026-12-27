import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교원의 지위 향상 및 교육활동 보호를 위한 특별법 -/

namespace KoreanLaw.TeachersStatus

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제7조제1항. 설치 선언. -/
def «설치».«교원소청심사위원회» : Institution .teachersStatus :=
  ⟨"교원소청심사위원회", "제7조제1항", .required, "각급학교 교원의 징계처분과 그 밖에 그 의사에 반하는 불리한 처분(「교육공무원법」 제11조의4제4항 및 「사립학교법」 제53조의2제6항에 따른 교원에 대한 재임용 거부처분을 포함한다. 이하 같다)에 대한 소청심사(訴請審査)를 하기 위하여 교육부에 교원소청심사위원회(이하 \"심사위원회\"라 한다)를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«교권보호위원회» : Institution .teachersStatus :=
  ⟨"교권보호위원회", "제18조제1항", .required, "「유아교육법」에 따른 유치원 및 「초ㆍ중등교육법」에 따른 학교(이하 \"고등학교 이하 각급학교\"라 한다) 교원의 교육활동 보호에 관한 다음 각 호의 사항을 심의하기 위하여 시ㆍ도 교육청에 교권보호위원회(이하 \"시ㆍ도교권보호위원회\"라 한다)를 둔다.\n1. 제15조에 따른 시행계획의 수립\n2. 제2항에 따른 지역교권보호위원회에서 조정되지 아니한 분쟁의 조정\n3. 그 밖에 교육감이 교원의 교육활동 보호를 위하여 시ㆍ도교권보호위원회의 심의가 필요하다고 인정하는 사항"⟩

/-- 제18조제2항. 설치 선언. -/
def «설치».«지역교권보호위원회» : Institution .teachersStatus :=
  ⟨"지역교권보호위원회", "제18조제2항", .required, "고등학교 이하 각급학교 교원의 교육활동 보호에 관한 다음 각 호의 사항을 심의하기 위하여 「지방교육자치에 관한 법률」 제34조 및 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제80조에 따른 교육지원청(교육지원청이 없는 경우 해당 시ㆍ도의 조례로 정하는 기관으로 한다. 이하 같다)에 지역교권보호위원회(이하 \"지역교권보호위원회\"라 한다)를 둔다.\n1. 교육활동 침해 기준 마련 및 예방 대책 수립\n2. 제25조제2항 각 호에 따른 교육활동 침해학생에 대한 조치\n3. 제26조제2항 각 호에 따른 교육활동 침해 보호자 등에 대한 조치\n4. 교원의 교육활동과 관련된 분쟁의 조정\n5. 그 밖에 교육장이 교원의 교육활동 보호를 위하여 지역교권보호위원회의 심의가 필요하다고 인정하는 사항"⟩

/-- 제19조. 정의 선언. -/
def «정의».«교육활동 침해행위» : LegalTerm .teachersStatus :=
  ⟨"교육활동 침해행위", "제19조", "이 법에서 \"교육활동 침해행위\"란 고등학교 이하 각급학교에 소속된 학생 또는 그 보호자(친권자, 후견인 및 그 밖에 법률에 따라 학생을 부양할 의무가 있는 자를 말한다. 이하 같다) 등이 대면 또는 비대면 교육활동 중인 교원에 대하여 다음 각 호의 어느 하나에 해당하는 행위를 하는 것을 말한다.\n1. 다음 각 목의 어느 하나에 해당하는 범죄 행위\n가. 「형법」 제2편제8장(공무방해에 관한 죄), 제11장(무고의 죄), 제25장(상해와 폭행의 죄), 제30장(협박의 죄), 제33장(명예에 관한 죄), 제314조(업무방해) 또는 제42장(손괴의 죄)에 해당하는 범죄 행위\n나. 「성폭력범죄의 처벌 등에 관한 특례법」 제2조제1항에 따른 성폭력범죄 행위\n다. 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제44조의7제1항에 따른 불법정보 유통 행위\n라. 그 밖에 다른 법률에서 형사처벌 대상으로 규정한 범죄 행위로서 교원의 교육활동을 침해하는 행위\n2. 교원의 교육활동을 부당하게 간섭하거나 제한하는 행위로서 다음 각 목의 어느 하나에 해당하는 행위\n가. 목적이 정당하지 아니한 민원을 반복적이거나 교육활동에 현저한 지장을 주는 방식으로 제기하는 행위\n나. 교원의 법적 의무가 아닌 일을 지속적으로 강요하는 행위\n다. 그 밖에 교육부장관이 정하여 고시하는 행위"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 교원소청심사위원회의 설치 중 ‘9명 이상 12명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 12

/-- 제8조제1항. 위원의 자격과 임명 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제1항제1호. 위원의 자격과 임명 중 ‘5년 이상’. -/
abbrev bound8p1i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제8조제1항제2호. 위원의 자격과 임명 중 ‘10년 이상’. -/
abbrev bound8p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제8조의2제1항. 위원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 소청심사의 청구 등 중 ‘30일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 소청심사 결정 등 중 ‘60일 이내’. -/
abbrev bound10p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조제3항. 소청심사 결정 등 중 ‘30일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제4항. 소청심사 결정 등 중 ‘30일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의4제1항. 이행강제금 중 ‘2천만원 이하’(원 단위). -/
abbrev amount10s4p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제10조의4제4항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual10s4p4 (years : Nat) : Prop :=
  years = 1

/-- 제10조의5제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s5p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 교원지위향상심의회의 설치 중 ‘7명 이내’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≤ 7

/-- 제13조제1항. 교원지위향상심의회의 설치 중 ‘5명 이내’. -/
abbrev bound13p1n2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제14조제2항. 교원의 교육활동 보호에 관한 종합계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle14p2 (years : Nat) : Prop :=
  years = 5

/-- 제14조제3항. 교원의 교육활동 보호에 관한 종합계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems14p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제14조제6항. 교원의 교육활동 보호에 관한 종합계획의 수립ㆍ시행 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제7항. 교원의 교육활동 보호에 관한 종합계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual14p7 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제3항. 교권보호위원회의 설치ㆍ운영 중 ‘10분의 2 이상’. -/
abbrev ratio18p3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제19조. 교육활동 침해행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 교육활동 침해행위 예방교육 중 ‘1회 이상’. -/
abbrev bound24p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제24조제1항. 교육활동 침해행위 예방교육 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조제2항. 교육활동 침해학생에 대한 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제25조제7항. 교육활동 침해학생에 대한 조치 등 중 ‘14일 이내’. -/
abbrev bound25p7 (days : Nat) : Prop :=
  days ≤ 14

/-- 제26조제2항. 교육활동 침해 보호자 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 교육활동 침해 보호자 등에 대한 조치 중 ‘14일 이내’. -/
abbrev bound26p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제31조제1항. 교원의 근무환경 실태조사 중 ‘3년마다’. -/
abbrev cycle31p1 (years : Nat) : Prop :=
  years = 3

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 벌칙 중 ‘1년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.TeachersStatus
