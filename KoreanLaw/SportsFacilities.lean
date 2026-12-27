import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 체육시설의 설치ㆍ이용에 관한 법률 -/

namespace KoreanLaw.SportsFacilities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«체육시설» : LegalTerm .sportsFacilities :=
  ⟨"체육시설", "제2조제1호", "“체육시설”이란 체육 활동에 지속적으로 이용되는 시설(정보처리 기술이나 기계장치를 이용한 가상의 운동경기 환경에서 실제 운동경기를 하는 것처럼 체험하는 시설을 포함한다. 다만, 「게임산업진흥에 관한 법률」 제2조제1호에 따른 게임물은 제외한다)과 그 부대시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«체육시설업» : LegalTerm .sportsFacilities :=
  ⟨"체육시설업", "제2조제2호", "“체육시설업”이란 영리를 목적으로 체육시설을 설치ㆍ경영하거나 체육시설을 이용한 교습행위를 제공하는 업(業)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«체육시설업자» : LegalTerm .sportsFacilities :=
  ⟨"체육시설업자", "제2조제3호", "“체육시설업자”란 제19조제1항ㆍ제2항 또는 제20조에 따라 체육시설업을 등록하거나 신고한 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«회원» : LegalTerm .sportsFacilities :=
  ⟨"회원", "제2조제4호", "“회원”이란 1년 이상의 기간을 정하여 체육시설업의 시설 또는 그 시설을 활용한 교습행위를 일반이용자보다 유리한 조건으로 우선적으로 이용하기로 체육시설업자(제12조에 따른 사업계획 승인을 받은 자를 포함한다)와 약정한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«일반이용자» : LegalTerm .sportsFacilities :=
  ⟨"일반이용자", "제2조제5호", "“일반이용자”란 1년 미만의 일정 기간을 정하여 체육시설의 이용 또는 그 시설을 활용한 교습행위의 대가(이하 “이용료”라 한다)를 내고 체육시설을 이용하거나 그 시설을 활용한 교습을 받기로 체육시설업자와 약정한 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제1항. 폐업 또는 3개월 이상 휴업 시 그 날부터 30일 이내 통보 의무. -/
abbrev closure (closed : Prop) (monthsSuspended : Nat) (notified : Prop) (days : Nat) : Prop :=
  closed ∨ 3 ≤ monthsSuspended → notified ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘회원’의 정의 중 ‘1년 이상’. -/
abbrev bound2i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제2조제5호. ‘일반이용자’의 정의 중 ‘1년 미만’. -/
abbrev bound2i5 (years : Nat) : Prop :=
  years < 1

/-- 제4조의2제1항. 체육시설 안전관리에 관한 기본계획 등 수립 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 체육시설 안전관리에 관한 기본계획 등 수립 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6

/-- 제4조의2제2항제3호의2. 체육시설 안전관리에 관한 기본계획 등 수립 중 ‘13세 미만’. -/
abbrev bound4s2p2i3s2 (age : Nat) : Prop :=
  age < 13

/-- 제4조의2제3항. 체육시설 안전관리에 관한 기본계획 등 수립 중 ‘매년’의 주기. -/
abbrev annual4s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제4항. 체육시설 안전관리에 관한 기본계획 등 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 등록 체육시설업의 시설 설치 기간 중 ‘4년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제16조제1항. 등록 체육시설업의 시설 설치 기간 중 ‘6년 이내’. -/
abbrev bound16p1n2 (years : Nat) : Prop :=
  years ≤ 6

/-- 제20조제3항. 체육시설업의 신고 중 ‘7일 이내’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제3항. 체육시설업의 신고 중 ‘5일 이내’. -/
abbrev bound20p3n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제21조제3항. 체육시설의 이용 질서 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 체육시설업 등의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 휴업 또는 폐업 통보 등 중 ‘3개월 이상’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제29조제1항. 휴업 또는 폐업 통보 등 중 ‘30일 이내’. -/
abbrev bound29p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제31조제1항. 사업계획 승인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제32조제2항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound32p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound38p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제38조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제38조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제38조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound38p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제40조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SportsFacilities
