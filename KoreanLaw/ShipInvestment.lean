import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 선박투자회사법 -/

namespace KoreanLaw.ShipInvestment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박투자회사» : LegalTerm .shipInvestment :=
  ⟨"선박투자회사", "제2조제1호", "“선박투자회사”란 자산을 선박(「선박안전법」 제2조제1호에 따른 선박을 말한다. 이하 같다)에 투자하여 그 수익을 주주에게 분배하는 것을 목적으로 이 법에 따라 설립된 회사를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«선박운용회사» : LegalTerm .shipInvestment :=
  ⟨"선박운용회사", "제2조제2호", "“선박운용회사”란 선박투자회사의 위탁을 받아 선박 등의 자산을 운용하는 업무를 하는 자로서 제31조에 따라 해양수산부장관의 허가를 받은 회사를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자산보관회사» : LegalTerm .shipInvestment :=
  ⟨"자산보관회사", "제2조제3호", "“자산보관회사”란 「자본시장과 금융투자업에 관한 법률」에 따른 신탁업자로서 선박투자회사의 위탁을 받아 그 자산의 보관 및 이와 관련된 업무를 하는 회사를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«선박운항회사» : LegalTerm .shipInvestment :=
  ⟨"선박운항회사", "제2조제4호", "“선박운항회사”란 선박투자회사 또는 그 자회사가 소유하는 선박을 대선(貸船)받아 운항 또는 대선하는 업무를 하는 회사를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 선박투자회사 이외의 자가 선박투자회사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 존립기간 중 ‘3년 이상’. -/
abbrev bound6 (years : Nat) : Prop :=
  years ≥ 3

/-- 제7조제1항. 발기인 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제2항. 선박투자업의 인가 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제4항. 선박투자업의 인가 중 ‘20일 이내’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제14조제2항. 인가의 실효 중 ‘6개월 이내’. -/
abbrev bound14p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제3항. 주식소유의 제한 중 ‘3개월 이내’. -/
abbrev bound18p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제21조제1항. 이사회의 직무 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제3항. 이사회의 직무 중 ‘1회 이상’. -/
abbrev bound21p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조제3항. 이사회의 직무 중 ‘매년’의 주기. -/
abbrev annual21p3 (years : Nat) : Prop :=
  years = 1

/-- 제25조제2항. 자금의 차입 및 사채의 발행 중 ‘3개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제26조제1항. 대선 중 ‘2년 이상’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제29조제1항. 거래의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항제3호. 거래의 제한 중 ‘100분의 10 이상’. -/
abbrev ratio29p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제31조제2항. 선박운용회사의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제33조제2항. 선박운용회사의 행위준칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조. 긴급한 계약해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항. 감사보고서 중 ‘2주 이내’. -/
abbrev bound39p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제41조제3항. 수입의 분배 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제4항. 수입의 분배 중 ‘1회 이상’. -/
abbrev bound41p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제43조. 자산운용명세의 보고 중 ‘6개월마다’. -/
abbrev cycle43 (months : Nat) : Prop :=
  months = 6

/-- 제44조제1항. 감독ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제2항. 감독ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 선박투자업의 인가취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조. 해산 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조. 해산보고 중 ‘30일 이내’. -/
abbrev bound50 (days : Nat) : Prop :=
  days ≤ 30

/-- 제52조. 선박등록에 관한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio52 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제53조제1항. 소수의 투자자를 대상으로 하는 선박투자회사에 관한 특례 중 ‘200인 이내’. -/
abbrev bound53p1 (people : Nat) : Prop :=
  people ≤ 200

/-- 제53조의2제5항. 전문투자자를 대상으로 하는 선박투자회사에 대한 특례 중 ‘1년 이상’. -/
abbrev bound53s2p5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제54조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조의3. 채무상환 등을 위하여 매각되는 선박에 투자하는 선박투자회사에 관한 특례 중 ‘100분의 70 이상’. -/
abbrev ratio55s3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제56조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제56조. 벌칙 중 ‘5년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조. 벌칙 중 ‘3년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조. 벌칙 중 ‘1년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 1

/-- 제58조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제59조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare59 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제60조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ShipInvestment
