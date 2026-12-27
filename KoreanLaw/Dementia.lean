import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 치매관리법 -/

namespace KoreanLaw.Dementia

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«치매» : LegalTerm .dementia :=
  ⟨"치매", "제2조제1호", "\"치매\"란 퇴행성 뇌질환 또는 뇌혈관계 질환 등으로 인하여 기억력, 언어능력, 지남력(指南力), 판단력 및 수행능력 등의 기능이 저하됨으로써 일상생활에서 지장을 초래하는 후천적인 다발성 장애를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«치매환자» : LegalTerm .dementia :=
  ⟨"치매환자", "제2조제2호", "\"치매환자\"란 치매로 인한 임상적 특징이 나타나는 사람으로서 의사 또는 한의사로부터 치매로 진단받은 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«경도인지장애» : LegalTerm .dementia :=
  ⟨"경도인지장애", "제2조제3호", "\"경도인지장애\"란 기억력, 언어능력, 지남력, 판단력 및 수행능력 등의 기능이 객관적인 검사에서 확인될 정도로 저하되어 있으나 일상생활을 수행하는 능력은 보존되어 있어 치매가 아닌 상태를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«치매관리» : LegalTerm .dementia :=
  ⟨"치매관리", "제2조제4호", "\"치매관리\"란 치매의 예방과 치매환자에 대한 보호ㆍ지원 및 치매에 관한 조사ㆍ연구 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«치매관리사업수행기관» : LegalTerm .dementia :=
  ⟨"치매관리사업수행기관", "제2조제5호", "\"치매관리사업수행기관\"이란 다음 각 목의 기관을 말한다.\n가. 제16조의 중앙치매센터\n나. 제16조의2의 광역치매센터\n다. 제16조의3의 공립요양병원\n라. 제16조의4의 치매안심병원\n마. 제17조의 치매안심센터\n바. 제3조제1항의 치매관리사업을 수행하는 법인 또는 단체"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«치매관리 전달체계» : LegalTerm .dementia :=
  ⟨"치매관리 전달체계", "제2조제6호", "\"치매관리 전달체계\"란 국가 또는 지방자치단체가 치매관리에 관한 사업을 시행하고 지원하기 위하여 구축하는 치매관리사업수행기관 간의 역할 수행 체계를 말한다."⟩

/-- 제7조. 설치 선언. -/
def «설치».«국가치매관리위원회» : Institution .dementia :=
  ⟨"국가치매관리위원회", "제7조", .required, "보건복지부장관은 종합계획 수립 및 치매관리에 관한 중요 사항을 심의하기 위하여 보건복지부장관 소속으로 국가치매관리위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 치매극복의 날 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 치매관리종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 치매관리종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제4항. 치매관리종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p4 (years : Nat) : Prop :=
  years = 1

/-- 제6조제6항. 치매관리종합계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제1항. 위원회의 구성 중 ‘20명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조제2항. 치매연구사업 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제12조의3제1항. 성년후견제 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 치매실태조사의 실시 중 ‘5년마다’. -/
abbrev cycle14s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제15조제1항. 자료제공의 협조 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 자료제공의 협조 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조의3제7항. 공립요양병원의 설치 및 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조. 벌칙 중 ‘2년 이하’. -/
abbrev bound21 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount21 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.Dementia
