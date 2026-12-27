import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국립국가폭력트라우마치유센터의 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.TraumaCenter

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가폭력» : LegalTerm .traumaCenter :=
  ⟨"국가폭력", "제2조제1호", "\"국가폭력\"이란 1945년 8월 15일 이후 국가 공권력의 불법적 행사에 의하여 국민의 헌법상 기본권을 제한하거나 침해한 행위로서 민간인 집단희생, 사망ㆍ고문ㆍ상해ㆍ실종 등 중대한 인권침해 및 조작의혹, 테러ㆍ폭력ㆍ학살, 군 의문사 및 「제대군인지원에 관한 법률」 제2조에 따른 제대군인이 군 복무 중 겪은 중대한 인권침해 등과 관련된 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국가폭력등» : LegalTerm .traumaCenter :=
  ⟨"국가폭력등", "제2조제2호", "\"국가폭력등\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 국가폭력\n나. 1945년 8월 15일 이후 대한민국의 정통성을 부정하거나 대한민국을 적대시하는 세력 또는 국제테러단체에 의한 테러ㆍ인권유린과 폭력ㆍ학살ㆍ의문사사건"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«치유대상자» : LegalTerm .traumaCenter :=
  ⟨"치유대상자", "제2조제3호", "\"치유대상자\"란 국가폭력등에 의하여 사망 또는 행방불명되거나 구금ㆍ부상ㆍ고문ㆍ가혹행위 또는 인권침해 등 그 밖의 피해를 입은 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 생존 피해자\n나. 피해자의 배우자, 직계존속ㆍ비속 및 형제자매 중 국가폭력등으로 인하여 트라우마를 보이는 사람\n다. 국가폭력등을 조사ㆍ기록하거나 피해자를 지원ㆍ치유하는 중에 트라우마를 보이는 사람\n라. 그 밖에 가목부터 다목까지의 사람에 준하는 사람으로서 대통령령으로 정하는 사람"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조. 법정 치유센터 명칭이나 유사 명칭의 사용 제한과 대통령령 예외. -/
abbrev protectedName (statutoryCenter exempt exactName similarName : Prop) : Prop :=
  ¬statutoryCenter ∧ ¬exempt → ¬exactName ∧ ¬similarName

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제2항. 정관 중 ‘3분의 2 이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제9조제5항제1호. 임원 중 ‘2명 이상’. -/
abbrev bound9p5i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제9조제5항제2호. 임원 중 ‘1명 이상’. -/
abbrev bound9p5i2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제9조제5항제3호. 임원 중 ‘1명 이상’. -/
abbrev bound9p5i3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제11조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제2항. 원장 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제4항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio13p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제14조. 감사의 의무 중 ‘매년’의 주기. -/
abbrev annual14 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 관계 기관 등에 대한 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 벌칙 중 ‘3년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TraumaCenter
