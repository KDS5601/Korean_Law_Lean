import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 의료ㆍ요양 등 지역 돌봄의 통합지원에 관한 법률 -/

namespace KoreanLaw.IntegratedCare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«통합지원» : LegalTerm .integratedCare :=
  ⟨"통합지원", "제2조제1호", "“통합지원”이란 제2호에 따른 통합지원 대상자에게 이 법에 따라 국가와 지방자치단체의 장이 보건의료, 건강관리, 장기요양, 일상생활돌봄, 주거, 그 밖에 대통령령으로 정하는 분야의 서비스 등(이하 “보건의료등”이라 한다)을 직접 또는 연계하여 통합적으로 제공하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«통합지원 대상자» : LegalTerm .integratedCare :=
  ⟨"통합지원 대상자", "제2조제2호", "“통합지원 대상자”란 노쇠, 장애, 질병, 사고 등(이하 “노쇠등”이라 한다)으로 일상생활 유지에 어려움이 있어 복합적인 지원을 필요로 하는 노인, 장애인 등으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«통합지원 관련기관» : LegalTerm .integratedCare :=
  ⟨"통합지원 관련기관", "제2조제3호", "“통합지원 관련기관”이란 통합지원 대상자에게 제15조부터 제19조까지의 통합지원 서비스를 제공하는 개인ㆍ법인ㆍ기관ㆍ단체, 그 밖에 대통령령으로 정하는 자를 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«통합지원협의체» : Institution .integratedCare :=
  ⟨"통합지원협의체", "제20조제1항", .required, "시ㆍ도지사 및 시장ㆍ군수ㆍ구청장은 관할구역 내에서 통합지원의 원활한 추진과 통합지원 관련기관 등과의 연계ㆍ협력을 강화하기 위하여 통합지원협의체를 둔다. 이 경우 「사회보장급여의 이용ㆍ제공 및 수급권자 발굴에 관한 법률」 제41조에 따른 지역사회보장협의체와 통합하여 운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제2항. 통합지원 대상자 발굴 시 사전 설명과 동의. -/
abbrev outreach (seekingRecipients explained priorConsent : Prop) : Prop :=
  seekingRecipients → explained ∧ priorConsent

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 통합지원 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 통합지원 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제1항. 지역계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 지역계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제1항. 추진성과의 평가 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제5항. 신청ㆍ발굴 및 조사 등 중 ‘1회 이상’. -/
abbrev bound10p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조제5항. 신청ㆍ발굴 및 조사 등 중 ‘매년’의 주기. -/
abbrev annual10p5 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 퇴원환자 등의 연계 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 통합지원정보시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제3항. 정보의 제공ㆍ활용 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조. 벌칙 중 ‘5년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.IntegratedCare
