import KoreanLaw.Core

/-! 시설물의 안전 및 유지관리에 관한 특별법 -/

namespace KoreanLaw.FacilitySafety

/-- 제9조제2항. 제3종시설물 지정ㆍ고시 후 서류 제출 의무와 기한. -/
abbrev filing (designated announced submitted : Prop) (monthsElapsed : Nat) : Prop :=
  designated ∧ announced → submitted ∧ monthsElapsed ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 국가 등의 책무 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 시설물의 안전 및 유지관리 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 시설물의 안전 및 유지관리 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제2항. 시설물의 안전 및 유지관리계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제8항. 시설물의 안전 및 유지관리계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 설계도서 등의 제출 등 중 ‘1개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조제5항. 설계도서 등의 제출 등 중 ‘10일 이상 60일 이내’. -/
abbrev bound9p5 (days : Nat) : Prop :=
  days ≥ 10 ∧ days ≤ 60

/-- 제9조제8항. 설계도서 등의 제출 등 중 ‘1개월 이내’. -/
abbrev bound9p8 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제3항. 설계도서 등의 열람 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 정밀안전진단의 실시 중 ‘1년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제3항. 정밀안전진단의 실시 중 각 호의 결합(모두). -/
abbrev allItems12p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제18조제2항. 정밀안전점검 또는 정밀안전진단 실시결과에 대한 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제6항. 소규모 취약시설의 안전점검 등 중 ‘매년’의 주기. -/
abbrev annual19p6 (years : Nat) : Prop :=
  years = 1

/-- 제21조의2제1항. 결과보고서 작성 준수사항 위반자에 대한 명단 공표 중 ‘3회 이상’. -/
abbrev bound21s2p1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제21조의2제3항. 결과보고서 작성 준수사항 위반자에 대한 명단 공표 중 ‘1개월 이상’. -/
abbrev bound21s2p3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제24조제1항. 시설물의 보수ㆍ보강 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제3항. 안전점검등의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 하도급 제한 등 중 ‘100분의 50 이하’. -/
abbrev ratio27p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제28조제3항. 안전진단전문기관의 등록 등 중 ‘30일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제6항. 안전진단전문기관의 등록 등 중 ‘1년 이상’. -/
abbrev bound28p6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제31조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제1항제2호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound31p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제1항제10호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound31p1i10 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조제2항. 행정처분 후의 업무수행 중 ‘30일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제2항. 안전점검등 및 성능평가 실적의 관리 등 중 ‘매년’의 주기. -/
abbrev annual36p2 (years : Nat) : Prop :=
  years = 1

/-- 제38조의3제1항. 협회 설립의 인가 절차 등 중 ‘50인 이상’. -/
abbrev bound38s3p1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제40조제2항. 시설물의 성능평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조. 시설물의 안전 및 유지관리 예산의 확보 중 ‘매년’의 주기. -/
abbrev annual57 (years : Nat) : Prop :=
  years = 1

/-- 제59조제2항. 실태점검 중 ‘1회 이상’. -/
abbrev bound59p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제59조제3항. 실태점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제61조의2제1항. 이행강제금 중 각 호의 결합(어느 하나). -/
abbrev anyItem61s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조의2제1항. 이행강제금 중 ‘100만원 이하’(원 단위). -/
abbrev amount61s2p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제62조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제63조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제63조제2항. 벌칙 중 ‘5년 이상’. -/
abbrev bound63p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제64조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제64조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제64조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound64p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제64조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제65조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제65조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제65조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제65조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제65조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제65조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p3 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제65조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제1항. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제67조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 item2s2 item2s3 item3 item3s2 item4 item5 item6 item6s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item8

/-- 제67조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제67조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제67조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p4 (item1 item2 item6 item8 item9 item10 item11 item12 item13 item14 item15 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item6 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item17

/-- 제67조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount67p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FacilitySafety
