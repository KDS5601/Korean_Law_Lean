import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 진폐의 예방과 진폐근로자의 보호 등에 관한 법률 -/

namespace KoreanLaw.Pneumoconiosis

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«진폐» : LegalTerm .pneumoconiosis :=
  ⟨"진폐", "제2조제1호", "“진폐”란 분진을 흡입하여 폐에 생기는 섬유증식성(纖維增殖性) 변화를 주된 증상으로 하는 질병을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«합병증» : LegalTerm .pneumoconiosis :=
  ⟨"합병증", "제2조제2호", "“합병증”이란 진폐와 합병된 폐결핵이나 그 밖에 진폐의 진행 과정에 따라 생기는 진폐와 밀접한 관계가 있다고 인정되는 질병으로서 고용노동부령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«분진작업» : LegalTerm .pneumoconiosis :=
  ⟨"분진작업", "제2조제3호", "“분진작업”이란 토석ㆍ암석 또는 광물을 취급하는 작업 중 그 작업에 종사하는 근로자가 진폐에 걸릴 우려가 있는 것으로서 대통령령으로 정하는 작업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .pneumoconiosis :=
  ⟨"근로자", "제2조제4호", "“근로자”란 「근로기준법」 제2조에 따른 근로자로서 분진작업에 종사하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업주» : LegalTerm .pneumoconiosis :=
  ⟨"사업주", "제2조제5호", "“사업주”란 분진작업을 행하는 사업 또는 사업장(이하 “사업”이라 한다)에서 근로자를 사용하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 분진작업 근로자의 연간 정기검진 최소 횟수와 그해 채용·임시검진 예외. -/
abbrev annualExam (hiring temporary : Prop) (regularCount : Nat) : Prop :=
  hiring ∨ temporary ∨ 1 ≤ regularCount

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 정기 건강진단 중 ‘1회 이상’. -/
abbrev bound11p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제11조제1항. 정기 건강진단 중 ‘매년’의 주기. -/
abbrev annual11p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 임시 건강진단 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항제1호. 임시 건강진단 중 ‘1년 이상’. -/
abbrev bound12p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제13조제1항. 이직자 건강진단 중 ‘1년 이내’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제4항. 건강진단기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제4항. 건강진단기관 중 ‘6개월 이내’. -/
abbrev bound15p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제4항제6호. 건강진단기관 중 ‘2회 이상’. -/
abbrev bound15p4i6 (times : Nat) : Prop :=
  times ≥ 2

/-- 제19조제1항. 진폐관리구분판정에 대한 심사 청구 중 ‘90일 이내’. -/
abbrev bound19p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제19조제2항. 진폐관리구분판정에 대한 심사 청구 중 ‘3명 이상’. -/
abbrev bound19p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제24조의2제1항. 관계 기관 등에 대한 협조요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의2제1항. 관계 기관 등에 대한 협조요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조의3. 벌칙 중 ‘10년 이하’. -/
abbrev bound32s3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제32조의3. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount32s3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제34조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제35조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare35 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제36조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제36조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제36조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount36p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Pneumoconiosis
