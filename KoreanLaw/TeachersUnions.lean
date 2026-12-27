import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교원의 노동조합 설립 및 운영 등에 관한 법률 -/

namespace KoreanLaw.TeachersUnions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«교원» : LegalTerm .teachersUnions :=
  ⟨"교원", "제2조", "이 법에서 \"교원\"이란 다음 각 호의 어느 하나에 해당하는 사람을 말한다.\n1. 「유아교육법」 제20조제1항에 따른 교원\n2. 「초ㆍ중등교육법」 제19조제1항에 따른 교원\n3. 「고등교육법」 제14조제2항 및 제4항에 따른 교원. 다만, 강사는 제외한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«교원 노동관계 조정위원회» : Institution .teachersUnions :=
  ⟨"교원 노동관계 조정위원회", "제11조제1항", .required, "교원의 노동쟁의를 조정ㆍ중재하기 위하여 중앙노동위원회에 교원 노동관계 조정위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의2제3항. 근무시간 면제자 등 중 ‘3년마다’. -/
abbrev cycle5s2p3 (years : Nat) : Prop :=
  years = 3

/-- 제9조제3항. 노동쟁의의 조정신청 등 중 ‘30일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조. 중재의 개시 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 중재재정의 확정 등 중 ‘15일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound15p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount15p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제15조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound15p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount15p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.TeachersUnions
