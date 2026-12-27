import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주민투표법 -/

namespace KoreanLaw.LocalReferendum

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제20조제1항. 정의 선언. -/
def «정의».«투표운동» : LegalTerm .localReferendum :=
  ⟨"투표운동", "제20조제1항", "이 법에서 “투표운동”이라 함은 주민투표에 부쳐진 사항에 관하여 찬성 또는 반대하게 하거나 주민투표에 부쳐진 두 가지 사항중 하나를 지지하게 하는 행위를 말한다. 다만, 주민투표에 부쳐진 사항에 관한 단순한 의견개진 및 의사표시는 투표운동으로 보지 아니한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항ㆍ제2항. 연령은 투표일, 등록과 체류 등은 투표인명부 작성기준일 기준. -/
abbrev eligible (ageOnElectionDay : Nat) (resident registeredLocally foreignResident
    continuingResidence coveredByOrdinance disqualified : Prop) : Prop :=
  18 ≤ ageOnElectionDay ∧ resident ∧ ¬disqualified ∧
    (registeredLocally ∨ (foreignResident ∧ continuingResidence ∧ coveredByOrdinance))

/-- 제24조제1항. 총 투표수와 유효투표수를 구별한 투표율 및 득표 요건. -/
abbrev wins (electors ballots valid support : Nat) : Prop :=
  0 < electors ∧ support ≤ valid ∧ valid ≤ ballots ∧ ballots ≤ electors ∧
    electors ≤ 4 * ballots ∧ majority support valid

/-- 제24조제1항 단서. 투표율 미달 또는 유효득표 동수. -/
abbrev neither (electors ballots firstVotes secondVotes : Nat) : Prop :=
  4 * ballots < electors ∨ firstVotes = secondVotes

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 주민투표권 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제1항. 주민투표권 중 ‘18세 이상’. -/
abbrev bound5p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제6조제1항. 투표인명부의 작성 및 확정 중 ‘5일 이내’. -/
abbrev bound6p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제7조제2항. 주민투표의 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제2항. 국가정책에 관한 주민투표 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 주민투표의 실시요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 주민투표의 실시요건 중 ‘18세 이상’. -/
abbrev bound9p2 (age : Nat) : Prop :=
  age ≥ 18

/-- 제9조제2항. 주민투표의 실시요건 중 ‘20분의 1 이상’. -/
abbrev ratio9p2 (part base : Nat) : Prop :=
  0 < base ∧ 20 * part ≥ 1 * base

/-- 제9조제2항. 주민투표의 실시요건 중 ‘5분의 1 이하’. -/
abbrev ratio9p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≤ 1 * base

/-- 제9조제4항. 주민투표의 실시요건 중 ‘매년’의 주기. -/
abbrev annual9p4 (years : Nat) : Prop :=
  years = 1

/-- 제9조제5항. 주민투표의 실시요건 중 ‘3분의 2 이상’. -/
abbrev ratio9p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조제1항. 청구인서명부의 심사ㆍ확인 등 중 ‘10일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제1항. 청구인서명부의 심사ㆍ확인 등 중 ‘5일 이내’. -/
abbrev bound12p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제12조제2항. 청구인서명부의 심사ㆍ확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조제5항. 청구인서명부의 심사ㆍ확인 등 중 ‘14일 이내’. -/
abbrev bound12p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제12조제8항. 청구인서명부의 심사ㆍ확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의2제2항. 주민투표청구심의회 중 ‘2명 이상’. -/
abbrev bound12s2p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조의2제3항. 주민투표청구심의회 중 ‘7명 이상’. -/
abbrev bound12s2p3 (people : Nat) : Prop :=
  people ≥ 7

/-- 제13조제1항. 주민투표의 발의 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 주민투표의 발의 중 ‘7일 이내’. -/
abbrev bound13p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제1항. 주민투표공보의 발행 중 ‘1회 이상’. -/
abbrev bound17p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제18조의2제1항. 전자적 방법에 의한 투표ㆍ개표 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의2제5항. 전자적 방법에 의한 투표ㆍ개표 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 투표운동기간 및 투표운동을 할 수 없는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제2항제5호. 투표운동기간 및 투표운동을 할 수 없는 자 중 ‘1회 이하’. -/
abbrev bound21p2i5 (times : Nat) : Prop :=
  times ≤ 1

/-- 제22조제1항. 투표운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 주민투표결과의 확정 중 ‘4분의 1 이상’. -/
abbrev ratio24p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제24조제6항. 주민투표결과의 확정 중 ‘2년 이내’. -/
abbrev bound24p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제1항. 주민투표소송 등 중 ‘14일 이내’. -/
abbrev bound25p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제25조제1항. 주민투표소송 등 중 ‘100분의 1 이상’. -/
abbrev ratio25p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제25조제2항. 주민투표소송 등 중 ‘10일 이내’. -/
abbrev bound25p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제26조제1항. 재투표 및 투표연기 중 ‘20일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제27조제2항. 주민투표경비 중 ‘3일 이내’. -/
abbrev bound27p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제28조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제28조. 벌칙 중 ‘5년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 벌칙 중 ‘3년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조. 벌칙 중 ‘1년 이하’. -/
abbrev bound30 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.LocalReferendum
