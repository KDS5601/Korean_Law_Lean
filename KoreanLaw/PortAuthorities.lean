import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항만공사법 -/

namespace KoreanLaw.PortAuthorities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조. 설치 선언. -/
def «설치».«항만위원회» : Institution .portAuthorities :=
  ⟨"항만위원회", "제10조", .required, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 공사에 항만위원회(이하 “위원회”라 한다)를 둔다.\n1. 경영목표ㆍ예산ㆍ자금계획ㆍ사업계획 및 운영계획\n2. 예비비의 사용 및 예산의 이월\n3. 결산\n4. 기본재산의 취득 및 처분\n5. 장기차입금의 차입 및 사채의 발행과 그 상환계획\n6. 항만시설의 임대료 및 사용료의 기준 설정\n7. 잉여금의 처분\n8. 투자 및 출연\n9. 정관의 변경\n10. 내규의 제정 및 변경\n11. 제16조의2에 따른 임원추천위원회 위원의 선임\n12. 지사 또는 분사무소의 설치\n13. 그 밖에 위원회가 특히 필요하다고 인정하는 사항"⟩

/-- 제16조의2제1항. 설치 선언. -/
def «설치».«임원추천위원회» : Institution .portAuthorities :=
  ⟨"임원추천위원회", "제16조의2제1항", .required, "임원후보자를 추천하기 위하여 공사에 임원추천위원회(이하 “추천위원회”라 한다)를 둔다."⟩

/-- 제36조의2제1항. 설치 선언. -/
def «설치».«항만공사운영협의회» : Institution .portAuthorities :=
  ⟨"항만공사운영협의회", "제36조의2제1항", .optional, "해양수산부장관은 공사 간의 협의가 필요한 사항을 협의ㆍ조정하기 위하여 필요하면 관계 공무원 및 공사의 임직원 등으로 항만공사운영협의회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조. 공사 이외의 자가 항만공사 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제40조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
공사의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제1항. 구성 중 ‘15명 이내’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제11조의2제2항. 해임요청 등 중 ‘2명 이상’. -/
abbrev bound11s2p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제13조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 회의 중 ‘3분의 1 이상’. -/
abbrev ratio14p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제15조. 위원의 제척 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 임원의 임명 중 ‘5명 이내’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제16조의2제4항. 임원추천위원회 중 ‘2분의 1 미만’. -/
abbrev ratio16s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part < 1 * base

/-- 제24조제5항. 준공확인 중 ‘3일 이내’. -/
abbrev bound24p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제30조제4항. 사용료 및 임대료의 징수 중 ‘7일 이내’. -/
abbrev bound30p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제32조제1항제2호. 손익금의 처리 중 ‘10분의 2 이상’. -/
abbrev ratio32p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 2 * base

/-- 제42조제4항. 사업의 위탁 등 중 ‘7일 이내’. -/
abbrev bound42p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제43조. 벌칙 중 ‘2년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 2

/-- 제43조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제44조. 벌칙 중 ‘1년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PortAuthorities
