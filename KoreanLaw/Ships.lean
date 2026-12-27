import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박법 -/

namespace KoreanLaw.Ships

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1항. 정의 선언. -/
def «정의».«선박» : LegalTerm .ships :=
  ⟨"선박", "제1조의2제1항", "이 법에서 “선박”이란 수상 또는 수중에서 항행용으로 사용하거나 사용할 수 있는 배 종류를 말하며 그 구분은 다음 각 호와 같다.\n1. 기선: 기관(機關)을 사용하여 추진하는 선박[선체(船體) 밖에 기관을 붙인 선박으로서 그 기관을 선체로부터 분리할 수 있는 선박 및 기관과 돛을 모두 사용하는 경우로서 주로 기관을 사용하는 선박을 포함한다]과 수면비행선박(표면효과 작용을 이용하여 수면에 근접하여 비행하는 선박을 말한다)\n2. 범선: 돛을 사용하여 추진하는 선박(기관과 돛을 모두 사용하는 경우로서 주로 돛을 사용하는 것을 포함한다)\n3. 부선: 자력항행능력(自力航行能力)이 없어 다른 선박에 의하여 끌리거나 밀려서 항행되는 선박"⟩

/-- 제1조의2제2항. 정의 선언. -/
def «정의».«소형선박» : LegalTerm .ships :=
  ⟨"소형선박", "제1조의2제2항", "이 법에서 “소형선박”이란 다음 각 호의 어느 하나에 해당하는 선박을 말한다.\n1. 총톤수 20톤 미만인 기선 및 범선\n2. 총톤수 100톤 미만인 부선"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조. 선박소유자가 변경 사실을 안 날부터 변경등록 신청. -/
abbrev change (registeredMatterChanged ownerAware applicationFiled : Prop) (days : Nat) : Prop :=
  registeredMatterChanged ∧ ownerAware → applicationFiled ∧ days ≤ 30

/-- 제31조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제29조의2에 따라 해양수산부장관의 업무를 대행하는 대행기관의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제1조의2제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem1s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 등기와 등록 중 ‘60일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제13조제4항. 국제톤수증서 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제4항. 국제톤수증서 등 중 ‘30일 이내’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조. 등록사항의 변경 중 ‘30일 이내’. -/
abbrev bound18 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제1항. 말소등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 말소등록 중 ‘30일 이내’. -/
abbrev bound22p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제22조제2항. 말소등록 중 ‘30일 이내’. -/
abbrev bound22p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조. 일부 적용 제외 선박 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제32조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조. 벌칙 중 ‘5년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제34조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제35조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제35조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.Ships
