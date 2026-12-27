import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유아교육법 -/

namespace KoreanLaw.EarlyEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«유아» : LegalTerm .earlyEducation :=
  ⟨"유아", "제2조제1호", "\"유아\"란 만 3세부터 초등학교 취학전까지의 어린이를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유치원» : LegalTerm .earlyEducation :=
  ⟨"유치원", "제2조제2호", "\"유치원\"이란 유아의 교육을 위하여 이 법에 따라 설립ㆍ운영되는 학교를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .earlyEducation :=
  ⟨"보호자", "제2조제3호", "\"보호자\"란 친권자ㆍ후견인 그 밖의 자로서 유아를 사실상 보호하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«방과후 과정» : LegalTerm .earlyEducation :=
  ⟨"방과후 과정", "제2조제6호", "\"방과후 과정\"이란 제13조제1항에 따른 교육과정 이후에 이루어지는 그 밖의 교육활동과 돌봄활동을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«유아교육ㆍ보육위원회» : Institution .earlyEducation :=
  ⟨"유아교육ㆍ보육위원회", "제4조제1항", .required, "유아교육 및 「영유아보육법」 제2조에 따른 보육에 관한 다음 각호의 사항을 심의하기 위하여 국무총리 소속으로 유아교육ㆍ보육위원회를 둔다.\n1. 유아교육 및 보육에 관한 기본계획\n2. 유치원과 어린이집간의 연계운영\n3. 유아교육 및 보육에 관한 관계 부처 간 협조사항\n4. 그 밖에 위원장이 회의에 부치는 사항"⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«중앙유아교육위원회» : Institution .earlyEducation :=
  ⟨"중앙유아교육위원회", "제5조제1항", .required, "유아교육에 관한 정책, 사업의 기획ㆍ조사 등에 관한 사항을 심의하기 위하여 교육부에 중앙유아교육위원회를 두고, 시ㆍ도 교육청에 시ㆍ도 유아교육위원회를 둔다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«시ㆍ도 유아교육위원회» : Institution .earlyEducation :=
  ⟨"시ㆍ도 유아교육위원회", "제5조제1항", .required, "유아교육에 관한 정책, 사업의 기획ㆍ조사 등에 관한 사항을 심의하기 위하여 교육부에 중앙유아교육위원회를 두고, 시ㆍ도 교육청에 시ㆍ도 유아교육위원회를 둔다."⟩

/-- 제19조의3제1항. 설치 선언. -/
def «설치».«유치원운영위원회» : Institution .earlyEducation :=
  ⟨"유치원운영위원회", "제19조의3제1항", .qualified, "유치원 운영의 자율성을 높이고 지역의 실정과 특성에 맞는 다양한 교육을 창의적으로 실시할 수 있도록 하기 위하여 유치원에 유치원운영위원회를 두어야 한다. 다만, 대통령령으로 정하는 규모 미만의 사립유치원은 유치원운영위원회를 두지 아니할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제2항. 유아교육발전기본계획 중 ‘5년마다’. -/
abbrev cycle3s2p2 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제4항. 유아교육발전기본계획 중 ‘5년마다’. -/
abbrev cycle3s2p4 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제5항. 유아교육발전기본계획 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제3조의2제8항. 유아교육발전기본계획 중 ‘매년’의 주기. -/
abbrev annual3s2p8 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제1항. 교육통계조사 등 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조의2제3항. 교육통계조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의2제5항. 교육통계조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 유치원의 설립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제8조의2제8호. 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount8s2i8 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제19조의3제5항. 유치원운영위원회의 설치 등 중 ‘5명 이상 11명 이내’. -/
abbrev bound19s3p5 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 11

/-- 제19조의3제6항. 유치원운영위원회의 설치 등 중 ‘1명 이상’. -/
abbrev bound19s3p6 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조의4제3항. 유치원운영위원회 위원의 결격사유 확인을 위한 범죄경력 등 조회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조의9제1항. 유치원회계의 운영 중 ‘매년’의 주기. -/
abbrev annual19s9p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조의9제5항. 유치원회계의 운영 중 ‘2개월 이내’. -/
abbrev bound19s9p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제20조제3항. 교직원의 구분 중 ‘매년’의 주기. -/
abbrev annual20p3 (years : Nat) : Prop :=
  years = 1

/-- 제22조제3항. 교원의 자격 중 ‘15년 이상’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제22조의2. 교사 자격 취득의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제3호. 교사 자격 취득의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount22s2i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제22조의5제1항. 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 보조금 등의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 유치원의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제32조제1항. 유치원의 폐쇄 등 중 ‘1년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제1항제2호. 유치원의 폐쇄 등 중 ‘3회 이상’. -/
abbrev bound32p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제32조제1항제3호. 유치원의 폐쇄 등 중 ‘3개월 이상’. -/
abbrev bound32p1i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제32조제3항. 유치원의 폐쇄 등 중 ‘1년 이내’. -/
abbrev bound32p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound34p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제35조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제35조제2항. 과태료 중 ‘3회 이상’. -/
abbrev bound35p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제35조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EarlyEducation
