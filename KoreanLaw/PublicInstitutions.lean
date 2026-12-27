import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공기관의 운영에 관한 법률 -/

namespace KoreanLaw.PublicInstitutions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제8조. 설치 선언. -/
def «설치».«공공기관운영위원회» : Institution .publicInstitutions :=
  ⟨"공공기관운영위원회", "제8조", .required, "공공기관의 운영에 관한 업무를 수행하기 위하여 재정경제부장관 소속으로 공공기관운영위원회(이하 “운영위원회”라 한다)를 둔다."⟩

/-- 제20조제2항. 설치 선언. -/
def «설치».«감사위원회_제20조제2항» : Institution .publicInstitutions :=
  ⟨"감사위원회", "제20조제2항", .qualified, "시장형 공기업과 자산규모가 2조원 이상인 준시장형 공기업에는 제24조제1항에 따른 감사를 갈음하여 제1항에 따른 위원회로서 이사회에 감사위원회를 설치하여야 한다. 다만, 새로 감사위원회를 설치하여야 하는 공기업에 감사가 있는 경우에는 그 감사의 임기가 종료된 후에 설치한다."⟩

/-- 제20조제3항. 설치 선언. -/
def «설치».«감사위원회_제20조제3항» : Institution .publicInstitutions :=
  ⟨"감사위원회", "제20조제3항", .optional, "자산규모가 2조원 미만인 준시장형 공기업과 준정부기관은 다른 법률의 규정에 따라 감사위원회를 설치할 수 있다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«임원추천위원회» : Institution .publicInstitutions :=
  ⟨"임원추천위원회", "제29조제1항", .required, "제25조ㆍ제26조에 따라 공기업ㆍ준정부기관의 임원 후보자를 추천하고, 제31조제2항에 따른 기관장 후보자와의 계약안에 관한 사항의 협의 등을 수행하기 위하여 공기업ㆍ준정부기관에 임원추천위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 공공기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제1항제3호. 공공기관 중 ‘100분의 50 이상’. -/
abbrev ratio4p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제4조제1항제3호. 공공기관 중 ‘100분의 30 이상’. -/
abbrev ratio4p1i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제4조제1항제4호. 공공기관 중 ‘100분의 50 이상’. -/
abbrev ratio4p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제4조제1항제4호. 공공기관 중 ‘100분의 30 이상’. -/
abbrev ratio4p1i4n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제4조제1항제5호. 공공기관 중 ‘100분의 50 이상’. -/
abbrev ratio4p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제4조제1항제5호. 공공기관 중 ‘100분의 30 이상’. -/
abbrev ratio4p1i5n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제4조제2항. 공공기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 공공기관 등의 지정 절차 중 ‘1개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제7조제1항. 기관 신설에 대한 심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항제3호. 기관 신설에 대한 심사 중 ‘100분의 30 이상’. -/
abbrev ratio7p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제9조제1항제5호. 운영위원회의 구성 중 ‘14명 이내’. -/
abbrev bound9p1i5 (people : Nat) : Prop :=
  people ≤ 14

/-- 제9조제6항. 운영위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 운영위원회의 회의 중 ‘20인 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제13조제2항. 고객헌장과 고객만족도 조사 중 ‘1회 이상’. -/
abbrev bound13p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제16조제2항. 정관의 기재사항 중 ‘3개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제1항. 구성 중 ‘15인 이내’. -/
abbrev bound18p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제19조제1항. 회의 중 ‘3분의 1 이상’. -/
abbrev ratio19p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제22조제2항. 해임 요청 등 중 ‘2인 이상’. -/
abbrev bound22p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제24조제3항. 임원 중 ‘2분의 1 미만’. -/
abbrev ratio24p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part < 1 * base

/-- 제24조제3항. 임원 중 ‘2분의 1 이상’. -/
abbrev ratio24p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제24조제3항. 임원 중 ‘2분의 1 이상’. -/
abbrev ratio24p3n3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제24조제4항. 임원 중 ‘3분의 2 미만’. -/
abbrev ratio24p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part < 2 * base

/-- 제24조제4항. 임원 중 ‘3분의 2 이상’. -/
abbrev ratio24p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제24조제4항. 임원 중 ‘3분의 2 이상’. -/
abbrev ratio24p4n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제25조제4항. 공기업 임원의 임면 중 ‘3개월 이내’. -/
abbrev bound25p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제4항. 공기업 임원의 임면 중 ‘2명 이상’. -/
abbrev bound25p4n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제26조제3항. 준정부기관 임원의 임면 중 ‘3년 이상’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제29조제4항. 임원추천위원회 중 ‘2분의 1 미만’. -/
abbrev ratio29p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part < 1 * base

/-- 제30조제2항제1호. 임원후보자 추천 기준 등 중 ‘3년 이상’. -/
abbrev bound30p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제30조제2항제2호. 임원후보자 추천 기준 등 중 ‘3년 이상’. -/
abbrev bound30p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제30조제2항제3호. 임원후보자 추천 기준 등 중 ‘3년 이상’. -/
abbrev bound30p2i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제30조제2항제4호. 임원후보자 추천 기준 등 중 ‘3년 이상’. -/
abbrev bound30p2i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제31조제5항. 기관장과의 계약 등 중 ‘3개월 이내’. -/
abbrev bound31p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제31조제5항. 기관장과의 계약 등 중 ‘6개월 미만’. -/
abbrev bound31p5n2 (months : Nat) : Prop :=
  months < 6

/-- 제31조제6항. 기관장과의 계약 등 중 ‘1회 이상’. -/
abbrev bound31p6 (times : Nat) : Prop :=
  times ≥ 1

/-- 제34조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제2항제1호. 회계원칙 등 중 ‘100분의 10 이하’. -/
abbrev ratio39p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제39조제2항제2호. 회계원칙 등 중 ‘100분의 30 이하’. -/
abbrev ratio39p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제39조의2제1항. 중장기재무관리계획의 수립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의2제1항. 중장기재무관리계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual39s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제39조의2제2항. 중장기재무관리계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems39s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제42조제3항. 운영계획의 수립 중 ‘2개월 이내’. -/
abbrev bound42p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제43조제1항. 결산서의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제3항. 결산서의 제출 중 ‘매년’의 주기. -/
abbrev annual43p3 (years : Nat) : Prop :=
  years = 1

/-- 제46조제1항. 경영목표의 수립 중 ‘매년’의 주기. -/
abbrev annual46p1 (years : Nat) : Prop :=
  years = 1

/-- 제46조제2항. 경영목표의 수립 중 ‘3개월 이내’. -/
abbrev bound46p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조제1항. 경영실적 등의 보고 중 ‘매년’의 주기. -/
abbrev annual47p1 (years : Nat) : Prop :=
  years = 1

/-- 제48조제7항. 경영실적 평가 중 ‘매년’의 주기. -/
abbrev annual48p7 (years : Nat) : Prop :=
  years = 1

/-- 제49조. 연차보고서의 작성 중 ‘매년’의 주기. -/
abbrev annual49 (years : Nat) : Prop :=
  years = 1

/-- 제53조의2. 수사기관등의 수사 개시ㆍ종료 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조의2. 수사기관등의 수사 개시ㆍ종료 통보 중 ‘10일 이내’. -/
abbrev bound53s2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제53조의3제1항. 의원면직의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound55p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제55조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제56조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제56조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount56p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제56조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound56p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제56조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount56p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제56조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound56p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제56조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount56p3 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.PublicInstitutions
