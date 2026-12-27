import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한국사학진흥재단법 -/

namespace KoreanLaw.PrivateSchoolFoundation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2. 정의 선언. -/
def «정의».«사학기관» : LegalTerm .privateSchoolFoundation :=
  ⟨"사학기관", "제1조의2", "이 법에서 “사학기관”이란 다음 각 호에 해당하는 학교, 법인 또는 평생교육시설을 말한다.\n1. 「사립학교법」 제2조에 따른 사립학교 및 이를 설치ㆍ경영하는 학교법인\n2. 「평생교육법」 제33조제3항에 따라 교육부장관의 인가를 받은 원격대학 형태의 평생교육시설 및 이를 설치ㆍ운영하는 법인\n3. 「평생교육법」 제31조에 따라 법인이 설치ㆍ경영하는 학력인정 학교형태의 평생교육시설 및 이를 설치ㆍ운영하는 법인"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제3항. 재단 이사 중 학교법인 임원 최소 인원. -/
abbrev directorComposition (schoolOfficers : Nat) : Prop :=
  schoolOfficers ≥ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제1항. 임원 중 ‘7명 이상 9명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 9

/-- 제7조제1항. 임원 중 ‘2명 이내’. -/
abbrev bound7p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제7조제3항. 임원 중 ‘2명 이상’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제10조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 국ㆍ공유재산의 대부 또는 사용ㆍ수익 중 ‘30년 이내’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 30

/-- 제18조제3항. 기금의 조성 중 ‘매년’의 주기. -/
abbrev annual18p3 (years : Nat) : Prop :=
  years = 1

/-- 제32조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PrivateSchoolFoundation
