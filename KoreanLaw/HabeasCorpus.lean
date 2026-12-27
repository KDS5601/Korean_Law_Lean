import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인신보호법 -/

namespace KoreanLaw.HabeasCorpus

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«피수용자» : LegalTerm .habeasCorpus :=
  ⟨"피수용자", "제2조제1항", "이 법에서 \"피수용자\"란 자유로운 의사에 반하여 국가, 지방자치단체, 공법인 또는 개인, 민간단체 등이 운영하는 의료시설ㆍ복지시설ㆍ수용시설ㆍ보호시설(이하 \"수용시설\"이라 한다)에 수용ㆍ보호 또는 감금되어 있는 자를 말한다. 다만, 형사절차에 따라 체포ㆍ구속된 자, 수형자 및 「출입국관리법」에 따라 보호된 자는 제외한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«수용자» : LegalTerm .habeasCorpus :=
  ⟨"수용자", "제2조제2항", "이 법에서 \"수용자\"란 수용시설의 장 또는 운영자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 청구의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조. 상소 중 ‘7일 이내’. -/
abbrev bound15 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound18p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제18조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제19조제1항. 심문기일에 출석하지 아니한 경우의 과태료 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제19조제2항. 심문기일에 출석하지 아니한 경우의 과태료 등 중 ‘7일 이내’. -/
abbrev bound19p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제20조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.HabeasCorpus
