import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국해양진흥공사법 -/

namespace KoreanLaw.OceanBusiness

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«선박» : LegalTerm .oceanBusiness :=
  ⟨"선박", "제2조제1호", "“선박”이란 「선박안전법」 제2조제1호에 따른 선박을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해운항만업» : LegalTerm .oceanBusiness :=
  ⟨"해운항만업", "제2조제2호", "“해운항만업”이란 다음 각 목의 사업을 말한다.\n가. 「해운법」 제2조제1호에 따른 해운업\n나. 「항만운송사업법」 제2조제2항에 따른 항만운송사업 및 같은 법 제2조제4항에 따른 항만운송관련사업 중 대통령령으로 정하는 사업\n다. 「항만법」 제2조제7호에 따른 항만개발사업 및 같은 법 제2조제12호에 따른 항만배후단지개발사업(다른 법률에 따라 시행되는 항만개발사업 및 항만배후단지개발사업을 포함한다)\n라. 「선박의 입항 및 출항 등에 관한 법률」 제2조제4호에 따른 예선을 이용하여 무역항에서 예선업무를 하는 사업\n마. 「도선법」 제2조제1호에 따른 도선업무를 하는 사업"⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«해외항만개발사업» : LegalTerm .oceanBusiness :=
  ⟨"해외항만개발사업", "제2조제2호의2", "“해외항만개발사업”이란 「항만법」 제2조제7호에 따른 항만개발사업에 준하여 대한민국 외에서 관할국가의 법령에 따라 항만시설과 유사한 내용으로 지정되는 시설의 신설, 개축, 보강, 유지, 보수, 운영 및 준설 등을 하는 사업을 말한다."⟩

/-- 제2조제2호의3. 정의 선언. -/
def «정의».«해외항만물류사업» : LegalTerm .oceanBusiness :=
  ⟨"해외항만물류사업", "제2조제2호의3", "“해외항만물류사업”이란 대한민국 외에서 관할국가의 법령에 따라 해운, 항만 및 연계 물류시설의 개발, 보강, 유지, 보수 및 운영을 하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해운항만사업자» : LegalTerm .oceanBusiness :=
  ⟨"해운항만사업자", "제2조제3호", "“해운항만사업자”란 해운항만업을 영위하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 공사의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제10조. 공사 이외의 자가 한국해양진흥공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제12조제1항제2호. 손익금의 처리 중 ‘100분의 20 이상’. -/
abbrev ratio12p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제12조제1항제3호. 손익금의 처리 중 ‘100분의 20 이상’. -/
abbrev ratio12p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제23조. 벌칙 중 ‘2년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 2

/-- 제23조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제24조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.OceanBusiness
