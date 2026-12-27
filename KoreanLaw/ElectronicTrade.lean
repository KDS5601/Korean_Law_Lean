import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전자무역 촉진에 관한 법률 -/

namespace KoreanLaw.ElectronicTrade

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전자무역» : LegalTerm .electronicTrade :=
  ⟨"전자무역", "제2조제1호", "“전자무역”이란 「대외무역법」 제2조제1호에 따른 무역의 일부 또는 전부가 전자무역문서로 처리되는 거래를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«무역업자» : LegalTerm .electronicTrade :=
  ⟨"무역업자", "제2조제2호", "“무역업자”란 「대외무역법」 제2조제3호에 따른 무역거래자로서 무역관계기관에 대외무역 법령, 외국환 거래 법령, 그 밖에 대통령령으로 정하는 법령과 운송ㆍ보험 등 당사자 간의 계약(이하 “무역관련법령등”이라 한다)에 따라 신청ㆍ신고ㆍ보고 등(이하 “신청등”이라 한다)을 하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«무역관계기관» : LegalTerm .electronicTrade :=
  ⟨"무역관계기관", "제2조제3호", "“무역관계기관”이란 무역업자에게 무역관련법령등에서 정하는 무역 관련 역무를 제공하거나 승인, 면허, 인증, 신고의 수리 등(이하 “승인등”이라 한다)을 하는 기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전자무역문서» : LegalTerm .electronicTrade :=
  ⟨"전자무역문서", "제2조제4호", "“전자무역문서”란 전자무역에 사용되는 「전자문서 및 전자거래 기본법」 제2조제1호에 따른 전자문서를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전자무역기반시설» : LegalTerm .electronicTrade :=
  ⟨"전자무역기반시설", "제2조제5호", "“전자무역기반시설”이란 정보통신망을 통하여 무역업자와 무역관계기관을 체계적으로 연계하여 전자무역문서의 중계ㆍ보관 및 증명 등의 업무를 수행하는 정보시스템을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 전자무역기반사업자의 결격사유 발생에 따른 지정 실효와 법인 임원 교체 예외. -/
abbrev lapse (cause officer replacedWithinThreeMonths : Prop) : Prop :=
  cause ∧ ¬(officer ∧ replacedWithinThreeMonths)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 전자무역기반사업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제2항. 전자무역기반사업자의 결격사유 중 ‘3개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조제2항. 이용요금의 신고 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조. 시정명령 중 ‘6개월 이내’. -/
abbrev bound10 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제1항. 지정의 취소 등 중 ‘1년 이내’. -/
abbrev bound11p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제2항. 지정의 취소 등 중 ‘5억원 이하’(원 단위). -/
abbrev amount11p2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제21조제2항. 전자무역문서 및 무역정보의 공개 중 ‘20일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제30조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제31조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조. 벌칙 중 ‘5년 이하’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제32조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.ElectronicTrade
