import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어촌 전기공급사업 촉진법 -/

namespace KoreanLaw.RuralElectricity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자가발전시설공사» : LegalTerm .ruralElectricity :=
  ⟨"자가발전시설공사", "제2조제1호", "“자가발전시설공사”란 「전기사업법」 제2조제8호에 따른 배전사업자(配電事業者)(이하 “배전사업자”라 한다)가 전기를 공급할 수 없는 섬에 전기를 공급하는 시설(이하 “자가발전시설”이라 한다)을 설치하기 위한 발전시설공사(태양열ㆍ풍력이나 그 밖의 대체에너지에 의한 발전시설공사를 포함한다) 및 배전시설공사(송전ㆍ변전시설공사는 제외한다. 이하 같다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전기사업자» : LegalTerm .ruralElectricity :=
  ⟨"전기사업자", "제2조제2호", "“전기사업자”란 「한국전력공사법」에 따른 한국전력공사를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«단위공사» : LegalTerm .ruralElectricity :=
  ⟨"단위공사", "제2조제3호", "“단위공사”란 전기가 공급되지 아니하는 지역의 전기공급을 촉진하기 위하여 이 법에 따라 하는 전기시설공사로서 전기사업자가 하나의 집단공사로 인정하는 배전시설공사나 특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사ㆍ시장 또는 군수(이하 “지방자치단체장”이라 한다)가 하나의 집단공사로 인정하는 자가발전시설공사를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«계약전력» : LegalTerm .ruralElectricity :=
  ⟨"계약전력", "제2조제4호", "“계약전력”이란 전기사업자(자가발전시설에 의하여 전기를 공급하는 지역은 시장ㆍ군수를 말한다)와 전기사용자 간의 약정에 따라 전기사용자가 사용할 수 있는 최대전력을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제1항. 재정융자금의 거치 후 균등 분할 상환. -/
abbrev repayment (equalPayments : Prop) (grace years : Nat) : Prop :=
  grace = 5 ∧ years = 30 ∧ equalPayments

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 사업계획 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조제2항. 사업계획 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 부담금의 예치 등 중 ‘2개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조. 사업계획 중 ‘매년’의 주기. -/
abbrev annual13 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.RuralElectricity
