import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특정중대범죄 피의자 등 신상정보 공개에 관한 법률 -/

namespace KoreanLaw.SuspectDisclosure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«특정중대범죄» : LegalTerm .suspectDisclosure :=
  ⟨"특정중대범죄", "제2조", "이 법에서 \"특정중대범죄\"란 다음 각 호의 어느 하나에 해당하는 죄를 말한다.\n1. 「형법」 제2편제1장 내란의 죄 및 같은 편 제2장 외환의 죄\n2. 「형법」 제114조(범죄단체 등의 조직)의 죄\n3. 「형법」 제119조(폭발물 사용)의 죄\n4. 「형법」 제164조(현주건조물 등 방화)제2항의 죄\n5. 「형법」 제2편제25장 상해와 폭행의 죄 중 제258조(중상해, 존속중상해), 제258조의2(특수상해), 제259조(상해치사) 및 제262조(폭행치사상)의 죄. 다만, 제262조(폭행치사상)의 죄의 경우 중상해 또는 사망에 이른 경우에 한정한다.\n6. 「특정강력범죄의 처벌에 관한 특례법」 제2조의 특정강력범죄\n7. 「성폭력범죄의 처벌 등에 관한 특례법」 제2조의 성폭력범죄\n8. 「아동ㆍ청소년의 성보호에 관한 법률」 제2조제2호의 아동ㆍ청소년대상 성범죄. 다만, 같은 법 제13조, 제14조제3항, 제15조제2항ㆍ제3항 및 제15조의2의 죄는 제외한다.\n9. 「마약류 관리에 관한 법률」 제58조의 죄. 다만, 같은 조 제4항의 죄는 제외한다.\n10. 「마약류 불법거래 방지에 관한 특례법」 제6조 및 제9조제1항의 죄\n11. 제1호부터 제10호까지의 죄로서 다른 법률에 따라 가중처벌되는 죄"⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«신상정보공개심의위원회» : Institution .suspectDisclosure :=
  ⟨"신상정보공개심의위원회", "제8조제1항", .optional, "검찰총장, 중대범죄수사청장 및 경찰청장은 제4조에 따른 신상정보 공개 여부에 관한 사항을 심의하기 위하여 신상정보공개심의위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 특정중대범죄 피의자 공개 허용 요건. 제2조제3호부터 제6호까지만 잔인성과 중대한 피해를 추가한다. -/
abbrev mayDisclose (minor items3to6 cruel seriousHarm evidence publicInterestOnly : Prop) : Prop :=
  ¬minor ∧ (items3to6 → cruel ∧ seriousHarm) ∧ evidence ∧ publicInterestOnly

/-- 제4조제7항. 피의자 통지 후 유예기간과 이의 없음을 서면으로 표시한 예외. -/
abbrev notice (days : Nat) (writtenNoObjection : Prop) : Prop :=
  5 ≤ days ∨ writtenNoObjection

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제4조제1항. 피의자의 신상정보 공개 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제4조제4항. 피의자의 신상정보 공개 중 ‘30일 이내’. -/
abbrev bound4p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조제7항. 피의자의 신상정보 공개 중 ‘5일 이상’. -/
abbrev bound4p7 (days : Nat) : Prop :=
  days ≥ 5

/-- 제6조제2항. 피의자에 대한 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 피의자에 대한 보상 중 ‘1천만원 이내’(원 단위). -/
abbrev amount6p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제7조제2항. 피고인에 대한 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제3항. 피고인에 대한 보상 중 ‘1천만원 이내’(원 단위). -/
abbrev amount7p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제8조제2항. 신상정보공개심의위원회 중 ‘10인 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제9조. 비밀누설죄 중 ‘1년 이하’. -/
abbrev bound9 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조. 비밀누설죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount9 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SuspectDisclosure
