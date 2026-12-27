import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 긴급복지지원법 -/

namespace KoreanLaw.EmergencyWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«위기상황» : LegalTerm .emergencyWelfare :=
  ⟨"위기상황", "제2조", "이 법에서 \"위기상황\"이란 본인 또는 본인과 생계 및 주거를 같이 하고 있는 가구구성원이 다음 각 호의 어느 하나에 해당하는 사유로 인하여 생계유지 등이 어렵게 된 것을 말한다.\n1. 주소득자(主所得者)가 사망, 가출, 행방불명, 구금시설에 수용되는 등의 사유로 소득을 상실한 경우\n2. 중한 질병 또는 부상을 당한 경우\n3. 가구구성원으로부터 방임(放任) 또는 유기(遺棄)되거나 학대 등을 당한 경우\n4. 가정폭력을 당하여 가구구성원과 함께 원만한 가정생활을 하기 곤란하거나 가구구성원으로부터 성폭력을 당한 경우\n5. 화재 또는 자연재해 등으로 인하여 거주하는 주택 또는 건물에서 생활하기 곤란하게 된 경우\n6. 주소득자 또는 부소득자(副所得者)의 휴업, 폐업 또는 사업장의 화재 등으로 인하여 실질적인 영업이 곤란하게 된 경우\n7. 주소득자 또는 부소득자의 실직으로 소득을 상실한 경우\n8. 보건복지부령으로 정하는 기준에 따라 지방자치단체의 조례로 정한 사유가 발생한 경우\n9. 그 밖에 보건복지부장관이 정하여 고시하는 사유가 발생한 경우"⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«긴급지원심의위원회» : Institution .emergencyWelfare :=
  ⟨"긴급지원심의위원회", "제12조제1항", .required, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 시(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제10조제2항에 따른 행정시를 포함한다. 이하 같다)ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 긴급지원심의위원회를 둔다.\n1. 제10조제3항에 따른 긴급지원연장 결정\n2. 제14조제1항에 따른 긴급지원의 적정성 심사\n3. 제15조제1항에 따른 긴급지원의 중단 또는 지원비용의 환수 결정\n4. 그 밖에 긴급지원심의위원회의 위원장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제7조제3항. 지원요청 및 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제7조의2제1항. 위기상황의 발굴 중 ‘1회 이상’. -/
abbrev bound7s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제12조제2항. 긴급지원심의위원회 중 ‘15명 이내’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조제3항. 긴급지원심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제3항. 긴급지원심의위원회 중 ‘2분의 1 이상’. -/
abbrev ratio12p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제16조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 이의신청 중 ‘10일 이내’. -/
abbrev bound16p1n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제16조제2항. 이의신청 중 ‘15일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조. 벌칙 중 ‘3년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 3

/-- 제19조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.EmergencyWelfare
