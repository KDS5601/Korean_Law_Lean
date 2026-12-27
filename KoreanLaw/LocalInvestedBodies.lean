import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방자치단체 출자ㆍ출연 기관의 운영에 관한 법률 -/

namespace KoreanLaw.LocalInvestedBodies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제1항. 설치 선언. -/
def «설치».«출자ㆍ출연 기관 운영심의위원회» : Institution .localInvestedBodies :=
  ⟨"출자ㆍ출연 기관 운영심의위원회", "제6조제1항", .required, "출자ㆍ출연 기관의 운영 등에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 지방자치단체에 출자ㆍ출연 기관 운영심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 제7조제1항에 따른 출자ㆍ출연 기관의 설립ㆍ운영의 타당성 등\n2. 제9조제4항에 따른 출자ㆍ출연 기관의 임원에 대한 해임 또는 해임 요구\n3. 제29조제1항제3호에 따른 경영실적 평가 제외 대상기관의 선정\n4. 제30조제1항 및 제2항에 따른 경영진단 대상기관의 선정\n5. 제30조제3항 각 호에 따른 경영진단 결과 필요한 조치\n6. 제30조제4항에 따른 조치 제외기관의 선정\n7. 그 밖에 출자ㆍ출연 기관의 운영과 관련하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제4항. 공무원이 아닌 위원의 임기와 연임 상한. -/
abbrev tenure (official : Prop) (years renewals : Nat) : Prop :=
  ¬official → years ≤ 2 ∧ renewals ≤ 1

/-- 제34조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
출자ㆍ출연 기관의 임직원으로서 공무원이 아닌 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 적용 대상 등 중 ‘100분의 10 이상’. -/
abbrev ratio2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제2조제2항. 적용 대상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제2조제3항. 적용 대상 등 중 ‘100분의 50 미만’. -/
abbrev ratio2p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제2조제4항. 적용 대상 등 중 ‘100분의 25 이상’. -/
abbrev ratio2p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제4조제1항. 지방자치단체의 출자ㆍ출연과 대상 사업 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조. 출자ㆍ출연 기관의 지정ㆍ고시 등 중 ‘1개월 이내’. -/
abbrev bound5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제2항. 출자ㆍ출연 기관 운영심의위원회 중 ‘15명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제4항. 출자ㆍ출연 기관 운영심의위원회 중 ‘2년 이내’. -/
abbrev bound6p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조제2항. 정관 중 ‘3개월 이내’. -/
abbrev bound8p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제1항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항제3호. 임원의 결격사유 등 중 ‘300만원 이상’(원 단위). -/
abbrev amount10p1i3 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제11조제1항. 지방자치단체의 장과의 성과계약 중 ‘1개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제17조의2제2항. 청렴서약서의 제출 중 각 호의 결합(모두). -/
abbrev allItems17s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제17조의3. 청렴서약 위반에 따른 계약의 해제ㆍ해지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조. 결산 중 ‘2개월 이내’. -/
abbrev bound19 (months : Nat) : Prop :=
  months ≤ 2

/-- 제24조제1항. 출자ㆍ출연 기관의 해산 요청 등 중 ‘100분의 10 미만’. -/
abbrev ratio24p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 10 * base

/-- 제24조제2항. 출자ㆍ출연 기관의 해산 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제2항. 검사ㆍ보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 검사ㆍ보고 등 중 ‘3년마다’. -/
abbrev cycle26p2 (years : Nat) : Prop :=
  years = 3

/-- 제26조제2항제1호. 검사ㆍ보고 등 중 ‘100분의 50 이상’. -/
abbrev ratio26p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제26조제2항제2호. 검사ㆍ보고 등 중 ‘100분의 50 미만’. -/
abbrev ratio26p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제28조제1항. 경영실적의 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 경영실적의 평가 중 ‘6개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제1항제1호. 경영실적의 평가 중 ‘2분의 1 이상’. -/
abbrev ratio28p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제28조제1항제2호. 경영실적의 평가 중 ‘100분의 25 이상’. -/
abbrev ratio28p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제28조제1항제3호. 경영실적의 평가 중 ‘100분의 25 미만’. -/
abbrev ratio28p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 25 * base

/-- 제28조제2항. 경영실적의 평가 중 ‘100분의 25 이상’. -/
abbrev ratio28p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제28조제2항. 경영실적의 평가 중 ‘100분의 25 미만’. -/
abbrev ratio28p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 25 * base

/-- 제28조제3항. 경영실적의 평가 중 ‘3개월 이내’. -/
abbrev bound28p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조제1항. 경영실적 평가의 제외 대상기관과 시기 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항제2호. 경영실적 평가의 제외 대상기관과 시기 조정 중 ‘1년 미만’. -/
abbrev bound29p1i2 (years : Nat) : Prop :=
  years < 1

/-- 제30조제1항. 경영진단의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항제2호. 경영진단의 실시 등 중 ‘5년 이상’. -/
abbrev bound30p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제30조제1항제3호. 경영진단의 실시 등 중 ‘2년 이상’. -/
abbrev bound30p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제30조제1항제3호. 경영진단의 실시 등 중 ‘2분의 1 이상’. -/
abbrev ratio30p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제30조제4항. 경영진단의 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 통합공시 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation33p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제33조제3항. 통합공시 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의2. 수사기관 등의 수사 등 개시ㆍ종료 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의2. 수사기관 등의 수사 등 개시ㆍ종료 통보 중 ‘10일 이내’. -/
abbrev bound34s2 (days : Nat) : Prop :=
  days ≤ 10

end KoreanLaw.LocalInvestedBodies
