import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군용항공기 운용 등에 관한 법률 -/

namespace KoreanLaw.MilitaryAircraft

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군용항공기» : LegalTerm .militaryAircraft :=
  ⟨"군용항공기", "제2조제1호", "“군용항공기”란 군이 사용하는 비행기ㆍ회전익항공기ㆍ무인항공기ㆍ비행선(飛行船)ㆍ활공기(滑空機), 그 밖의 항공기기를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군용비행장» : LegalTerm .militaryAircraft :=
  ⟨"군용비행장", "제2조제2호", "“군용비행장”이란 군용항공기의 이륙ㆍ착륙(이수 및 착수를 포함한다)을 위하여 사용되는 육지 또는 수면의 일정한 구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«방공식별구역» : LegalTerm .militaryAircraft :=
  ⟨"방공식별구역", "제2조제3호", "“방공식별구역”이란 국가안전보장 목적상 항공기의 용이한 식별， 위치 확인 및 통제가 요구되는 지상 및 해상의 일정 공역(空域)으로서 제9조에 따라 설정된 공역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전시» : LegalTerm .militaryAircraft :=
  ⟨"전시", "제2조제4호", "“전시”란 상대국이나 교전단체에 대하여 선전포고를 하였거나 대적행위를 취한 때부터 당해 상대국이나 교전단체에 대한 휴전 협정이 성립된 때까지의 기간을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 장관이 정한 긴급출동 등 적용 제외. -/
abbrev emergency (operated reasonSpecifiedByMinister paragraphOneApplies : Prop) : Prop :=
  operated ∧ reasonSpecifiedByMinister → ¬paragraphOneApplies

/-- 제15조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제14조제3항에 따른 위탁업무에 종사하는 수탁기관의 임원과 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 군 항공교통관제사 자격증명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제4항. 군 항공교통관제사 자격증명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 자격증명의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제7조제1항. 자격증명의 취소 등 중 ‘1년 이내’. -/
abbrev bound7p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제1항. 영공을 침범한 항공기 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제16조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MilitaryAircraft
