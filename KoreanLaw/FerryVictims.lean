import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 4ㆍ16세월호참사 피해구제 및 지원 등을 위한 특별법 -/

namespace KoreanLaw.FerryVictims

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«4ㆍ16세월호참사» : LegalTerm .ferryVictims :=
  ⟨"4ㆍ16세월호참사", "제2조제1호", "\"4ㆍ16세월호참사\"란 「4ㆍ16세월호참사 진상규명 및 안전사회 건설 등을 위한 특별법」 제2조제1호에 따른 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .ferryVictims :=
  ⟨"희생자", "제2조제2호", "\"희생자\"란 「4ㆍ16세월호참사 진상규명 및 안전사회 건설 등을 위한 특별법」 제2조제2호에 따른 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .ferryVictims :=
  ⟨"피해자", "제2조제3호", "\"피해자\"란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 4ㆍ16세월호참사 당시 세월호에 승선한 사람 중 희생자 외의 사람(세월호의 선원으로서 여객의 구조에 필요한 조치를 하지 아니하고 탈출한 사람은 제외한다)\n나. 희생자의 배우자ㆍ직계존비속ㆍ형제자매\n다. 가목에 해당하는 사람의 배우자ㆍ직계존비속ㆍ형제자매\n라. 그 밖에 4ㆍ16세월호참사와 관련하여 희생자 또는 가목에 해당하는 사람과 나목ㆍ다목에 준하는 관계가 있는 경우 등 제5조에 따른 4ㆍ16세월호참사 배상 및 보상 심의위원회에서 인정한 사람"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«미수습자» : LegalTerm .ferryVictims :=
  ⟨"미수습자", "제2조제4호", "\"미수습자\"란 4ㆍ16세월호참사 당시 세월호에 승선하여 수습되지 아니한 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«피해지역» : LegalTerm .ferryVictims :=
  ⟨"피해지역", "제2조제5호", "\"피해지역\"이란 4ㆍ16세월호참사와 관련하여 「재난 및 안전관리 기본법」에 따라 특별재난지역으로 선포된 지역을 말한다."⟩

/-- 제5조. 설치 선언. -/
def «설치».«4ㆍ16세월호참사 배상 및 보상 심의위원회» : Institution .ferryVictims :=
  ⟨"4ㆍ16세월호참사 배상 및 보상 심의위원회", "제5조", .required, "국가가 재해를 예방하고 그 위험으로부터 국민을 보호하여야 할 의무에 대하여 확인하고 4ㆍ16세월호참사와 관련하여 배상 및 보상 등에 관한 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 4ㆍ16세월호참사 배상 및 보상 심의위원회(이하 \"심의위원회\"라 한다)를 둔다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«안산트라우마센터» : Institution .ferryVictims :=
  ⟨"안산트라우마센터", "제35조제1항", .required, "국가는 피해자와 안산지역 공동체의 특수성을 고려하여 피해자의 종합적인 정신건강관리를 위한 안산트라우마센터를 설치하여야 한다."⟩

/-- 제37조제1항. 설치 선언. -/
def «설치».«4ㆍ16세월호참사 피해자 지원 및 희생자 추모위원회» : Institution .ferryVictims :=
  ⟨"4ㆍ16세월호참사 피해자 지원 및 희생자 추모위원회", "제37조제1항", .required, "이 법에 따른 피해자 지원 및 희생자 추모사업 등을 효율적으로 추진하기 위하여 국무총리 소속으로 4ㆍ16세월호참사 피해자 지원 및 희생자 추모위원회(이하 \"지원ㆍ추모위원회\"라 한다)를 둔다."⟩

/-- 제37조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .ferryVictims :=
  ⟨"분과위원회", "제37조제3항", .required, "지원ㆍ추모위원회는 그 업무 중 일부를 분담하여 수행하게 하기 위하여 다음 각 호의 분과위원회를 둔다.\n1. 피해자 지원 분과위원회\n2. 희생자 추모사업 분과위원회"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제2항. 특별 사유로 신청하지 못한 경우 해소일부터, 그 밖에는 시행일부터의 6개월 기한. -/
abbrev application (prevented : Bool) (monthsFromStart monthsFromResolution : Nat) : Prop :=
  if prevented then monthsFromResolution ≤ 6 else monthsFromStart ≤ 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 배상금 및 위로지원금의 지급대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 손실의 보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 심의위원회의 심의ㆍ의결 등 중 ‘15명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제2항. 심의위원회의 심의ㆍ의결 등 중 ‘5분의 1 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제9조제3항. 사실조사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 배상금 등의 지급신청 중 ‘6개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제2항. 배상금 등의 지급신청 중 ‘6개월 이내’. -/
abbrev bound10p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조. 지급결정 중 ‘120일 이내’. -/
abbrev bound12 (days : Nat) : Prop :=
  days ≤ 120

/-- 제13조제1항. 결정서의 송달 중 ‘30일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제3항. 신청인의 동의와 배상금 등의 지급 등 중 ‘1년 이내’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제2항. 임시지급 및 정산 중 ‘30일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제4항. 생활지원금 등 중 ‘1년 이내’. -/
abbrev bound23p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항. 근로자의 치유휴직 중 ‘1년 이내’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제2항. 근로자의 치유휴직 중 ‘6개월 이내’. -/
abbrev bound26p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제1항. 교육비 지원과 특별전형 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 교육비 지원과 특별전형 등 중 ‘100분의 1 이내’. -/
abbrev ratio28p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

/-- 제33조제2항. 단원고등학교의 교육 정상화 지원 중 각 호의 결합(모두). -/
abbrev allItems33p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제33조제4항. 단원고등학교의 교육 정상화 지원 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation33p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제34조제1항. 교직원의 휴직 등 중 ‘1년 이내’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제1항. 교직원의 휴직 등 중 ‘1년 이내’. -/
abbrev bound34p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조제4항. 4ㆍ16세월호참사 피해자 지원 및 희생자 추모위원회 중 ‘20명 이내’. -/
abbrev bound37p4 (people : Nat) : Prop :=
  people ≤ 20

/-- 제42조제2항. 국가등의 구상권 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제46조제1항. 배상금 등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.FerryVictims
