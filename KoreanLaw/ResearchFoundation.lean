import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국연구재단법 -/

namespace KoreanLaw.ResearchFoundation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제15조제3항. 설치 선언. -/
def «설치».«외부평가위원회» : Institution .researchFoundation :=
  ⟨"외부평가위원회", "제15조제3항", .required, "연구사업관리전문가의 공정한 업무수행 평가를 위하여 평가자 선정과정, 평가과정, 연구사업의 효율성 등을 검토하는 외부평가위원회를 두어야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 재단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제21조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
재단의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 임원 등 중 ‘15명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제3항. 임원 등 중 ‘3분의 2 이상’. -/
abbrev ratio6p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조제2항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio9p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제22조. 벌칙 중 ‘3년 이하’. -/
abbrev bound22 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제23조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ResearchFoundation
