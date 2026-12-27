import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공무원의 노동조합 설립 및 운영 등에 관한 법률 -/

namespace KoreanLaw.OfficialsUnions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«공무원» : LegalTerm .officialsUnions :=
  ⟨"공무원", "제2조", "이 법에서 \"공무원\"이란 「국가공무원법」 제2조 및 「지방공무원법」 제2조에서 규정하고 있는 공무원을 말한다. 다만, 「국가공무원법」 제66조제1항 단서 및 「지방공무원법」 제58조제1항 단서에 따른 사실상 노무에 종사하는 공무원과 「교원의 노동조합 설립 및 운영 등에 관한 법률」의 적용을 받는 교원인 공무원은 제외한다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«공무원 노동관계 조정위원회» : Institution .officialsUnions :=
  ⟨"공무원 노동관계 조정위원회", "제14조제1항", .required, "제8조에 따른 단체교섭이 결렬된 경우 이를 조정ㆍ중재하기 위하여 중앙노동위원회에 공무원 노동관계 조정위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .officialsUnions :=
  ⟨"소위원회", "제15조제1항", .required, "위원회에는 전원회의와 소위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 가입 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제3항. 근무시간 면제자 등 중 ‘3년마다’. -/
abbrev cycle7s2p3 (years : Nat) : Prop :=
  years = 3

/-- 제12조제4항. 조정신청 등 중 ‘30일 이내’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제4항. 조정신청 등 중 ‘30일 이내’. -/
abbrev bound12p4n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조. 중재의 개시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 공무원 노동관계 조정위원회의 구성 중 ‘7명 이내’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제16조제1항. 중재재정의 확정 등 중 ‘15일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조. 벌칙 중 ‘5년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.OfficialsUnions
