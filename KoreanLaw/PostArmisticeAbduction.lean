import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군사정전에 관한 협정 체결 이후 납북피해자의 보상 및 지원에 관한 법률 -/

namespace KoreanLaw.PostArmisticeAbduction

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«납북자» : LegalTerm .postArmisticeAbduction :=
  ⟨"납북자", "제2조제1호", "“납북자”란 대한민국 국민으로서 1953년 7월 27일 한국 군사정전에 관한 협정이 체결된 이후에 본인의 의사에 반하여 남한(군사분계선 이남지역을 말한다. 이하 같다)에서 북한(군사분계선 이북지역을 말한다. 이하 같다)에 들어가 거주하게 된 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«귀환납북자» : LegalTerm .postArmisticeAbduction :=
  ⟨"귀환납북자", "제2조제2호", "“귀환납북자”란 북한을 벗어나 남한으로 귀환한 납북자를 말한다. 다만, 남한으로 귀환한 후 「국가보안법」 제4조, 제5조 및 제7조부터 제9조까지의 규정을 위반한 이유로 처벌 받은 자를 제외한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«납북피해자» : LegalTerm .postArmisticeAbduction :=
  ⟨"납북피해자", "제2조제3호", "“납북피해자”란 다음 각 목에 해당하는 자를 말한다.\n가. 3년 이상 납북된 귀환납북자\n나. 3년 이상 납북되어 귀환하지 못하고 있거나 북한에 거주 중 사망한 납북자의 가족과 가목에 해당하는 자의 가족\n다. 납북자의 가족 또는 귀환납북자 중에서 납북과 관련하여 국가공권력의 행사로 인하여 사망하거나 상이를 입은 자"⟩

/-- 제3조제1항. 정의 선언. -/
def «정의».«가족» : LegalTerm .postArmisticeAbduction :=
  ⟨"가족", "제3조제1항", "이 법에서 “가족”이란 납북 당시 납북자의 친족인 사람 중에서 다음 각 호에 해당하는 사람을 말한다.\n1. 배우자(사실상의 배우자를 포함한다) 및 자녀\n2. 부모\n3. 손자녀\n4. 조부모\n5. 형제자매"⟩

/-- 제3조제2항. 정의 선언. -/
def «정의».«유족» : LegalTerm .postArmisticeAbduction :=
  ⟨"유족", "제3조제2항", "이 법에서 “유족”이란 제2조제3호다목에 해당하는 납북피해자의 「민법」에 따른 재산상속인을 말한다."⟩

/-- 제6조. 설치 선언. -/
def «설치».«납북피해자보상및지원심의위원회» : Institution .postArmisticeAbduction :=
  ⟨"납북피해자보상및지원심의위원회", "제6조", .required, "납북피해자의 보상 및 지원에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 통일부장관 소속으로 납북피해자보상및지원심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 납북피해자에 해당하는지 여부에 관한 사항\n2. 납북피해자에 대한 제8조에 따른 정착금, 제9조에 따른 피해위로금, 제10조에 따른 보상금 및 제11조에 따른 의료지원금 등의 지급 및 귀환납북자의 보호ㆍ지원에 관한 사항\n3. 상이를 입은 납북피해자에 대한 요양기간 및 장해등급의 판정에 관한 사항\n4. 납북자 문제에 관한 실태조사 등 납북자 문제의 해결을 위하여 필요한 사항\n5. 납북자 가족의 권리침해 등에 대한 조사 및 보상ㆍ명예회복에 관한 사항\n6. 그 밖에 납북피해자의 보상 및 지원 등과 관련하여 대통령령이 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 신청일부터 제12조제3항 서류 보완기간을 제외한 피해위로금 및 보호·지원 심의·결정 기한. -/
abbrev decision (decided : Prop) (elapsedDays supplementationDays : Nat) : Prop :=
  supplementationDays ≤ elapsedDays ∧ decided ∧ elapsedDays - supplementationDays ≤ 180

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제1항제1호. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound7p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제1항제2호. 위원회의 구성 등 중 ‘5년 이상’. -/
abbrev bound7p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제7조제5항. 위원회의 구성 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제3항. 피해위로금 중 ‘2인 이상’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조제2항. 피해위로금등의 지급신청 중 ‘3년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제13조. 신청의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 심의 및 결정 중 ‘180일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 180

/-- 제15조제1항. 결정서의 송달 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제2항. 재심의 중 ‘90일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제20조제1항. 피해위로금등의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제3항. 사실조사 등 중 ‘10일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조제4항. 사실조사 등 중 ‘3분의 2 이상’. -/
abbrev ratio23p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제30조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound30p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PostArmisticeAbduction
