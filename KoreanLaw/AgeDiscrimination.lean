import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고용상 연령차별금지 및 고령자고용촉진에 관한 법률 -/

namespace KoreanLaw.AgeDiscrimination

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«고령자» : LegalTerm .ageDiscrimination :=
  ⟨"고령자", "제2조제1호", "\"고령자\"란 인구와 취업자의 구성 등을 고려하여 대통령령으로 정하는 연령 이상인 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«준고령자» : LegalTerm .ageDiscrimination :=
  ⟨"준고령자", "제2조제2호", "\"준고령자\"란 대통령령으로 정하는 연령 이상인 사람으로서 고령자가 아닌 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업주» : LegalTerm .ageDiscrimination :=
  ⟨"사업주", "제2조제3호", "\"사업주\"란 근로자를 사용하여 사업을 하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .ageDiscrimination :=
  ⟨"근로자", "제2조제4호", "\"근로자\"란 「근로기준법」 제2조제1항제1호에 따른 근로자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기준고용률» : LegalTerm .ageDiscrimination :=
  ⟨"기준고용률", "제2조제5호", "\"기준고용률\"이란 사업장에서 상시 사용하는 근로자를 기준으로 하여 사업주가 고령자의 고용촉진을 위하여 고용하여야 할 고령자의 비율로서 고령자의 현황과 고용 실태 등을 고려하여 사업의 종류별로 대통령령으로 정하는 비율을 말한다."⟩

/-- 제14조제2항제2호. 정의 선언. -/
def «정의».«근로자대표» : LegalTerm .ageDiscrimination :=
  ⟨"근로자대표", "제14조제2항제2호", "사업주가 근로자 대표의 동의를 받아 일정 연령 이상까지 고용을 보장하는 조건으로 일정 연령, 근속시점 또는 임금액을 기준으로 임금을 감액하는 제도를 시행하는 경우에 그 제도의 적용을 받는 근로자에게 일정 기간 지급하는 고용 지원금. 이 경우 \"근로자대표\"란 근로자의 과반수로 조직된 노동조합이 있는 경우에는 그 노동조합의 대표자를 말하며, 해당 노동조합이 없는 경우에는 근로자의 과반수를 대표하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의3제1항. 고령자 고용촉진 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의3제2항. 고령자 고용촉진 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조의5. 차별금지의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조의7제1항. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조의7제2항. 시정명령 중 각 호의 결합(모두). -/
abbrev allItems4s7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제4조의7제3항. 시정명령 중 ‘3개월 이내’. -/
abbrev bound4s7p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제11조의3제1항. 고령자인재은행 및 중견전문인력 고용지원센터의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제1항. 사업주의 고령자 고용현황의 제출 등 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 정년 중 ‘60세 이상’. -/
abbrev bound19p1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제19조제2항. 정년 중 ‘60세 미만’. -/
abbrev bound19p2 (age : Nat) : Prop :=
  age < 60

/-- 제19조의2제3항. 정년연장에 따른 임금체계 개편 등 중 ‘60세 이상’. -/
abbrev bound19s2p3 (age : Nat) : Prop :=
  age ≥ 60

/-- 제20조제1항. 정년제도 운영현황의 제출 등 중 ‘매년’의 주기. -/
abbrev annual20p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조의3제3항. 퇴직예정자 등에 대한 재취업지원서비스 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의3제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound23s3p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조의3제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23s3p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조의3제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount23s3p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제24조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AgeDiscrimination
