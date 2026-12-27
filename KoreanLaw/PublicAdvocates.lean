import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공익법무관에 관한 법률 -/

namespace KoreanLaw.PublicAdvocates

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공익법무관» : LegalTerm .publicAdvocates :=
  ⟨"공익법무관", "제2조제1호", "\"공익법무관\"이란 「병역법」 제34조의6제1항에 따라 공익법무관에 편입된 사람으로서 법무부장관에 의하여 임용되어 법률구조업무나 국가소송 등의 사무에 종사하도록 명령을 받은 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«법률구조업무» : LegalTerm .publicAdvocates :=
  ⟨"법률구조업무", "제2조제2호", "\"법률구조업무\"란 「법률구조법」에 따라 경제적으로 어렵거나 법을 몰라서 법의 보호를 충분히 받지 못하는 사람을 위하여 다음 각 목의 법인이나 기관에서 법률 상담, 소송대리(訴訟代理), 그 밖의 법률 사무에 관하여 지원하는 업무를 말한다.\n가. 대통령령으로 정하는 법인\n나. 법무부와 그 소속 기관, 공소청(광역공소청, 지방공소청 및 지방공소청 지청을 포함한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가소송 등의 사무» : LegalTerm .publicAdvocates :=
  ⟨"국가소송 등의 사무", "제2조제3호", "\"국가소송 등의 사무\"란 국가를 당사자 또는 참가인으로 하는 소송 및 행정소송(행정청을 참가인으로 하는 경우를 포함한다)의 수행과 법률자문업무 등 공공 목적의 업무 수행에 필요한 법률 사무에 관하여 지원하는 업무를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«각급 기관» : LegalTerm .publicAdvocates :=
  ⟨"각급 기관", "제2조제4호", "\"각급 기관\"이란 제2호가목에 따른 법인 및 같은 호 나목에 따른 기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제1항. 법무부장관의 직무 외 사유에 의한 미근무 기간만큼 복무 연장 가능성과 제16조제4호 예외. -/
abbrev serviceExtension (offDutyCause absentAtLeastMonth statusRevoked mayExtendByAbsence : Prop) :
    Prop :=
  offDutyCause ∧ absentAtLeastMonth ∧ ¬statusRevoked → mayExtendByAbsence

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 명단 통보 등 중 ‘매년’의 주기. -/
abbrev annual4p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조. 직무위반의 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조. 근무상황 평가 보고 중 ‘1개월 이내’. -/
abbrev bound13 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조. 신분 박탈 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제3호. 신분 박탈 중 ‘8일 이상’. -/
abbrev bound16i3 (days : Nat) : Prop :=
  days ≥ 8

/-- 제16조제4호. 신분 박탈 중 ‘1년 이내’. -/
abbrev bound16i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제4호. 신분 박탈 중 ‘3개월 이내’. -/
abbrev bound16i4n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제1항. 복무기간 연장 등 중 ‘1개월 이상’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제17조제2항. 복무기간 연장 등 중 ‘7일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제2항. 복무기간 연장 등 중 ‘3분의 1 이하’. -/
abbrev ratio17p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

end KoreanLaw.PublicAdvocates
