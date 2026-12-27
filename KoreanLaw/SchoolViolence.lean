import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교폭력예방 및 대책에 관한 법률 -/

namespace KoreanLaw.SchoolViolence

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학교폭력» : LegalTerm .schoolViolence :=
  ⟨"학교폭력", "제2조제1호", "\"학교폭력\"이란 학교 내외에서 학생을 대상으로 발생한 상해, 폭행, 감금, 협박, 약취ㆍ유인, 명예훼손ㆍ모욕, 공갈, 강요ㆍ강제적인 심부름 및 성폭력, 따돌림, 사이버폭력 등에 의하여 신체ㆍ정신 또는 재산상의 피해를 수반하는 행위를 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«따돌림» : LegalTerm .schoolViolence :=
  ⟨"따돌림", "제2조제1호의2", "\"따돌림\"이란 학교 내외에서 2명 이상의 학생들이 특정인이나 특정집단의 학생들을 대상으로 지속적이거나 반복적으로 신체적 또는 심리적 공격을 가하여 상대방이 고통을 느끼도록 하는 모든 행위를 말한다."⟩

/-- 제2조제1호의3. 정의 선언. -/
def «정의».«사이버폭력» : LegalTerm .schoolViolence :=
  ⟨"사이버폭력", "제2조제1호의3", "\"사이버폭력\"이란 정보통신망(「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제1호의 정보통신망을 말한다)을 이용하여 학생을 대상으로 발생한 따돌림, 딥페이크 영상 등(인공지능 기술 등을 이용하여 학생의 얼굴ㆍ신체 또는 음성을 대상으로 성적 욕망 또는 불쾌감을 유발할 수 있는 형태로 편집ㆍ합성ㆍ가공한 촬영물ㆍ영상물 또는 음성물을 말한다)을 제작ㆍ반포하는 행위 및 그 밖에 신체ㆍ정신 또는 재산상의 피해를 수반하는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교» : LegalTerm .schoolViolence :=
  ⟨"학교", "제2조제2호", "\"학교\"란 「초ㆍ중등교육법」 제2조에 따른 초등학교ㆍ중학교ㆍ고등학교ㆍ특수학교 및 각종학교와 같은 법 제61조에 따라 운영하는 학교를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가해학생» : LegalTerm .schoolViolence :=
  ⟨"가해학생", "제2조제3호", "\"가해학생\"이란 가해자 중에서 학교폭력을 행사하거나 그 행위에 가담한 학생을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«피해학생» : LegalTerm .schoolViolence :=
  ⟨"피해학생", "제2조제4호", "\"피해학생\"이란 학교폭력으로 인하여 피해를 입은 학생을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«장애학생» : LegalTerm .schoolViolence :=
  ⟨"장애학생", "제2조제5호", "\"장애학생\"이란 신체적ㆍ정신적ㆍ지적 장애 등으로 「장애인 등에 대한 특수교육법」 제15조에서 규정하는 특수교육이 필요한 학생을 말한다."⟩

/-- 제7조. 설치 선언. -/
def «설치».«학교폭력대책위원회» : Institution .schoolViolence :=
  ⟨"학교폭력대책위원회", "제7조", .required, "학교폭력의 예방 및 대책에 관한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 학교폭력대책위원회(이하 \"대책위원회\"라 한다)를 둔다.\n1. 학교폭력의 예방 및 대책에 관한 기본계획의 수립 및 시행에 대한 평가\n2. 학교폭력과 관련하여 관계 중앙행정기관 및 지방자치단체의 장이 요청하는 사항\n3. 학교폭력과 관련하여 교육청, 제9조에 따른 학교폭력대책지역위원회, 제10조의2에 따른 학교폭력대책지역협의회, 제12조에 따른 학교폭력대책심의위원회, 전문단체 및 전문가가 요청하는 사항"⟩

/-- 제8조제6항. 설치 선언. -/
def «설치».«학교폭력대책실무위원회» : Institution .schoolViolence :=
  ⟨"학교폭력대책실무위원회", "제8조제6항", .required, "위원회에 상정할 안건을 미리 검토하는 등 안건 심의를 지원하고, 위원회가 위임한 안건을 심의하기 위하여 대책위원회에 학교폭력대책실무위원회(이하 \"실무위원회\"라 한다)를 둔다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«학교폭력대책지역위원회» : Institution .schoolViolence :=
  ⟨"학교폭력대책지역위원회", "제9조제1항", .required, "지역의 학교폭력 문제를 해결하기 위하여 시ㆍ도에 학교폭력대책지역위원회(이하 \"지역위원회\"라 한다)를 둔다."⟩

/-- 제9조제2항. 설치 선언. -/
def «설치».«실무위원회» : Institution .schoolViolence :=
  ⟨"실무위원회", "제9조제2항", .optional, "특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 및 특별자치도지사는 지역위원회의 운영 및 활동에 관하여 교육감과 협의하여야 하며, 그 효율적인 운영을 위하여 실무위원회를 둘 수 있다."⟩

/-- 제10조의2제1항. 설치 선언. -/
def «설치».«학교폭력대책지역협의회» : Institution .schoolViolence :=
  ⟨"학교폭력대책지역협의회", "제10조의2제1항", .required, "학교폭력예방 대책을 수립하고 기관별 추진계획 및 상호 협력ㆍ지원 방안 등을 협의하기 위하여 시ㆍ군ㆍ구에 학교폭력대책지역협의회(이하 \"지역협의회\"라 한다)를 둔다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«학교폭력대책심의위원회» : Institution .schoolViolence :=
  ⟨"학교폭력대책심의위원회", "제12조제1항", .qualified, "학교폭력의 예방 및 대책에 관련된 사항을 심의하기 위하여 「지방교육자치에 관한 법률」 제34조 및 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제80조에 따른 교육지원청(교육지원청이 없는 경우 해당 시ㆍ도 조례로 정하는 기관으로 한다. 이하 같다)에 학교폭력대책심의위원회(이하 \"심의위원회\"라 한다)를 둔다. 다만, 심의위원회 구성에 있어 대통령령으로 정하는 사유가 있는 경우에는 교육감 보고를 거쳐 둘 이상의 교육지원청이 공동으로 심의위원회를 구성할 수 있다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«심의위원회» : Institution .schoolViolence :=
  ⟨"심의위원회", "제12조제1항", .qualified, "학교폭력의 예방 및 대책에 관련된 사항을 심의하기 위하여 「지방교육자치에 관한 법률」 제34조 및 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제80조에 따른 교육지원청(교육지원청이 없는 경우 해당 시ㆍ도 조례로 정하는 기관으로 한다. 이하 같다)에 학교폭력대책심의위원회(이하 \"심의위원회\"라 한다)를 둔다. 다만, 심의위원회 구성에 있어 대통령령으로 정하는 사유가 있는 경우에는 교육감 보고를 거쳐 둘 이상의 교육지원청이 공동으로 심의위원회를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1호의2. 특정 학생 또는 학생 집단에 대한 따돌림의 요건. -/
abbrev bullying (students : Nat) (targeted continuous repeated physical psychological suffering : Prop) : Prop :=
  2 ≤ students ∧ targeted ∧ (continuous ∨ repeated) ∧ (physical ∨ psychological) ∧ suffering

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호의2. ‘따돌림’의 정의 중 ‘2명 이상’. -/
abbrev bound2i1s2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조제2항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p2 (years : Nat) : Prop :=
  years = 5

/-- 제6조제3항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제4항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 대책위원회의 구성 중 ‘20명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제8조제3항제6호. 대책위원회의 구성 중 ‘5년 이상’. -/
abbrev bound8p3i6 (years : Nat) : Prop :=
  years ≥ 5

/-- 제9조제3항. 학교폭력대책지역위원회의 설치 중 ‘11인 이내’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≤ 11

/-- 제10조제1항. 학교폭력대책지역위원회의 기능 등 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 학교폭력대책지역위원회의 기능 등 중 ‘매년’의 주기. -/
abbrev annual10p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제8항. 교육감의 임무 중 ‘2회 이상’. -/
abbrev bound11p8 (times : Nat) : Prop :=
  times ≥ 2

/-- 제11조제8항. 교육감의 임무 중 ‘120일 이내’. -/
abbrev bound11p8n2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제11조제13항. 교육감의 임무 중 ‘1회 이상’. -/
abbrev bound11p13 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제13항. 교육감의 임무 중 ‘매년’의 주기. -/
abbrev annual11p13 (years : Nat) : Prop :=
  years = 1

/-- 제11조의2제6항. 학교폭력 조사ㆍ상담 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제8항. 학교폭력 조사ㆍ상담 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항. 심의위원회의 구성ㆍ운영 중 ‘10명 이상 50명 이내’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 50

/-- 제13조제1항. 심의위원회의 구성ㆍ운영 중 ‘3분의 1 이상’. -/
abbrev ratio13p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제13조제2항. 심의위원회의 구성ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제2항제1호. 심의위원회의 구성ㆍ운영 중 ‘4분의 1 이상’. -/
abbrev ratio13p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제14조제3항. 전문상담교사 배치 및 전담기구 구성 중 ‘3분의 1 이상’. -/
abbrev ratio14p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조제1항. 학교폭력 예방교육 등 중 ‘1회 이상’. -/
abbrev bound15p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조제2항. 학교폭력 예방교육 등 중 ‘1회 이상’. -/
abbrev bound15p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조의2제1항. 학교폭력예방의 날 지정ㆍ운영 중 ‘매년’의 주기. -/
abbrev annual15s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 피해학생의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6

/-- 제16조제3항. 피해학생의 보호 중 ‘7일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제1항. 가해학생에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제17조제9항. 가해학생에 대한 조치 중 ‘14일 이내’. -/
abbrev bound17p9 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조의5. 재판기간에 관한 규정 중 ‘90일 이내’. -/
abbrev bound17s5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제17조의5. 재판기간에 관한 규정 중 ‘60일 이내’. -/
abbrev bound17s5n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조의4제2항. 정보통신망의 이용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의5제2항. 학생보호인력의 배치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조. 벌칙 중 ‘1년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SchoolViolence
