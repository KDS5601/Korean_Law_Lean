import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가기술자격법 -/

namespace KoreanLaw.TechnicalQualifications

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가기술자격» : LegalTerm .technicalQualifications :=
  ⟨"국가기술자격", "제2조제1호", "\"국가기술자격\"이란 「자격기본법」에 따른 국가자격 중 산업과 관련이 있는 기술ㆍ기능 및 서비스 분야의 자격을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국가기술자격의 등급» : LegalTerm .technicalQualifications :=
  ⟨"국가기술자격의 등급", "제2조제2호", "\"국가기술자격의 등급\"이란 기술인력이 보유한 직무 수행능력의 수준에 따라 차등적으로 부여되는 국가기술자격의 단계를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가기술자격의 직무분야» : LegalTerm .technicalQualifications :=
  ⟨"국가기술자격의 직무분야", "제2조제3호", "\"국가기술자격의 직무분야\"란 산업현장에서 요구되는 직무 수행능력의 내용에 따라 국가기술자격을 분류한 것으로서 고용노동부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국가기술자격의 종목» : LegalTerm .technicalQualifications :=
  ⟨"국가기술자격의 종목", "제2조제4호", "\"국가기술자격의 종목\"이란 국가기술자격의 등급을 직종별로 구분한 것으로 국가기술자격 취득의 기본단위를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«국가기술자격 정책심의위원회» : Institution .technicalQualifications :=
  ⟨"국가기술자격 정책심의위원회", "제6조제1항", .required, "국가기술자격제도에 관한 중요한 사항을 심의하기 위하여 고용노동부에 국가기술자격 정책심의위원회(이하 \"정책심의회\"라 한다)를 둔다."⟩

/-- 제6조제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .technicalQualifications :=
  ⟨"전문위원회", "제6조제4항", .optional, "정책심의회를 효율적으로 운영하기 위하여 필요하다고 인정하는 경우에는 정책심의회에 분야별로 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국가기술자격제도발전기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 국가기술자격제도발전기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제8조의2제1항. 국가기술자격의 운영분야 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의3제2항. 과정이수 및 평가를 통한 국가기술자격 취득종목의 관리 중 각 호의 결합(모두). -/
abbrev allItems10s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제10조의3제4항. 과정이수 및 평가를 통한 국가기술자격 취득종목의 관리 중 ‘매년’의 주기. -/
abbrev annual10s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제11조. 응시의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2호. 응시의 제한 중 ‘3년 이내’. -/
abbrev bound11i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조의2. 지정교육ㆍ훈련과정 이수자의 자격취득제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 국가기술자격 검정 과목의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제1항. 국가기술자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의2제1항. 수탁기관에 대한 위탁 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의5제1항. 지정교육ㆍ훈련과정 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의2제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount26s2p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제27조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare27 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.TechnicalQualifications
