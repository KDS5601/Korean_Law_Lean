import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국도로공사법 -/

namespace KoreanLaw.ExpresswayCorporation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제16조의2제2항. 정의 선언. -/
def «정의».«공익서비스» : LegalTerm .expresswayCorporation :=
  ⟨"공익서비스", "제16조의2제2항", "제1항에서 \"공익서비스\"란 공사가 영리 목적의 영업활동과 관계없이 국가정책이나 공공목적 등을 위하여 제공하는 통행요금 감면 등을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제8조. 공사 이외의 자가 한국도로공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제13조의3. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제12조의2제1항에 따라 위탁받은 업무에 종사하는 자. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제18조제2항. 자료제공의 요청. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제14조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio14p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제15조제3항. 사채의 발행 등 중 ‘2개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제16조의3제2항. 공익서비스 제공에 따른 보상계약의 체결 중 각 호의 결합(모두). -/
abbrev allItems16s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제16조의4제1항. 공익서비스의 제한 등의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조. 벌칙 중 ‘2년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제21조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ExpresswayCorporation
