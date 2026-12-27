import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 염업조합법 -/

namespace KoreanLaw.SaltCooperative

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«염업» : LegalTerm .saltCooperative :=
  ⟨"염업", "제2조제1호", "“염업”이란 「소금산업 진흥법」 제2조에 따른 소금 또는 함수를 제조하거나 소금을 재제조 또는 가공하는 것을 업으로 하는 것을 말한다"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소금제조업자» : LegalTerm .saltCooperative :=
  ⟨"소금제조업자", "제2조제2호", "“소금제조업자”란 「소금산업 진흥법」 제2조제14호에 따른 소금제조업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«조합» : LegalTerm .saltCooperative :=
  ⟨"조합", "제2조제3호", "“조합”이란 이 법에 따라 설립된 염업조합을 말한다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«조합선거관리위원회» : Institution .saltCooperative :=
  ⟨"조합선거관리위원회", "제29조제1항", .required, "조합은 임원선거 또는 대의원선거를 공정하게 관리하기 위하여 정관으로 정하는 바에 따라 조합선거관리위원회를 구성ㆍ운영한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 조합 이외의 자가 염업조합 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제6조제2항. 조합의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 설립 등 중 ‘20인 이상’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 20

/-- 제11조제3항. 총회 중 ‘매년’의 주기. -/
abbrev annual11p3 (years : Nat) : Prop :=
  years = 1

/-- 제11조제4항. 총회 중 ‘3분의 2 이상’. -/
abbrev ratio11p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제13조제1항. 총회의 소집청구 중 ‘100분의 10 이상’. -/
abbrev ratio13p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제13조제2항. 총회의 소집청구 중 ‘2주 이내’. -/
abbrev bound13p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제13조제3항. 총회의 소집청구 중 ‘5일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제15조제1항. 의결권의 제한 등 중 ‘3분의 2 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제15조제3항. 의결권의 제한 등 중 ‘100분의 3 이상’. -/
abbrev ratio15p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제17조제3항. 대의원 중 ‘3분의 1이상’. -/
abbrev ratio17p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제19조제1항제7호. 이사회의 의결사항 중 ‘3분의 1 이상’. -/
abbrev ratio19p1i7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제20조제1항. 임원 중 ‘9인 이상 12인 이하’. -/
abbrev bound20p1 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 12

/-- 제20조제1항. 임원 중 ‘2분의 1 이상’. -/
abbrev ratio20p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제20조제2항. 임원 중 ‘2인 이내’. -/
abbrev bound20p2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제21조제4항. 임원의 직무 중 ‘30일 이상’. -/
abbrev bound21p4 (days : Nat) : Prop :=
  days ≥ 30

/-- 제24조제1항. 임원자격의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11

/-- 제24조제1항제9호. 임원자격의 제한 중 ‘100만원 이상’(원 단위). -/
abbrev amount24p1i9 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제24조제1항제9호의2. 임원자격의 제한 중 ‘300만원 이상’(원 단위). -/
abbrev amount24p1i9s2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제27조제2항. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio27p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제27조제2항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio27p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제3항. 임원의 해임 중 ‘5분의 1 이상’. -/
abbrev ratio27p3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제28조제1항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조. 상법의 준용 중 ‘100분의 3 이상’. -/
abbrev ratio30 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제30조. 상법의 준용 중 ‘100분의 3 이상’. -/
abbrev ratio30n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제30조. 상법의 준용 중 ‘100분의 1 이상’. -/
abbrev ratio30n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제30조. 상법의 준용 중 ‘100분의 1 이상’. -/
abbrev ratio30n4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제39조제1항. 회계장부 등의 열람 등 중 ‘5분의 1 이상’. -/
abbrev ratio39p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제39조제3항. 회계장부 등의 열람 등 중 ‘100분의 3 이상’. -/
abbrev ratio39p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제40조제1항. 법정적립금ㆍ사업준비금과 이월금 중 ‘10분의 1 이상’. -/
abbrev ratio40p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제40조제4항. 법정적립금ㆍ사업준비금과 이월금 중 ‘2분의 1 이상’. -/
abbrev ratio40p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제43조. 결산 중 ‘2개월 이내’. -/
abbrev bound43 (months : Nat) : Prop :=
  months ≤ 2

/-- 제44조제1항. 감자와 공고 중 ‘2주 이내’. -/
abbrev bound44p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제44조제3항. 감자와 공고 중 ‘30일 이상’. -/
abbrev bound44p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제48조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제2항. 해산 중 ‘2주 이내’. -/
abbrev bound48p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제49조제2항. 검사 중 ‘3분의 1 이상’. -/
abbrev ratio49p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제50조. 위법 또는 부당 의결사항의 취소 또는 집행정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제2항. 위법행위에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound51p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제52조. 해산명령 등 중 ‘1년 이내’. -/
abbrev bound52 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조. 해산명령 등 중 ‘1년 이상’. -/
abbrev bound52n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제53조제1항. 보고 등 중 ‘2주 이내’. -/
abbrev bound53p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제56조. 당선인의 선거범죄로 인한 당선무효 중 ‘100만원 이상’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제57조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound57p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제57조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount57p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19

/-- 제58조. 벌칙 중 ‘3년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제58조제9호. 벌칙 중 ‘10분의 1 이상’. -/
abbrev ratio58i9 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제58조제11호. 벌칙 중 ‘2분의 1 이상’. -/
abbrev ratio58i11 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제59조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제59조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount59p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제59조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제59조제3항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount59p3 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제59조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount59p3n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제60조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제60조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.SaltCooperative
