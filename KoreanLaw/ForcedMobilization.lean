import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대일항쟁기 강제동원 피해조사 및 국외강제동원 희생자 등 지원에 관한 특별법 -/

namespace KoreanLaw.ForcedMobilization

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대일항쟁기 강제동원 피해» : LegalTerm .forcedMobilization :=
  ⟨"대일항쟁기 강제동원 피해", "제2조제1호", "“대일항쟁기 강제동원 피해”란 만주사변 이후 태평양전쟁에 이르는 시기에 일제에 의하여 강제동원되어 군인ㆍ군무원ㆍ노무자ㆍ위안부 등의 생활을 강요당한 자가 입은 생명ㆍ신체ㆍ재산 등의 피해를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .forcedMobilization :=
  ⟨"피해자", "제2조제2호", "“피해자”란 제1호에 따른 대일항쟁기 강제동원 피해를 입은 사람으로서 제8조제3호에 따라 피해자로 결정된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국외강제동원 희생자» : LegalTerm .forcedMobilization :=
  ⟨"국외강제동원 희생자", "제2조제3호", "“국외강제동원 희생자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 1938년 4월 1일부터 1945년 8월 15일 사이에 일제에 의하여 군인ㆍ군무원 또는 노무자 등으로 국외로 강제동원되어 그 기간 중 또는 국내로 돌아오는 과정에서 사망하거나 행방불명된 사람 또는 대통령령으로 정하는 부상으로 장해를 입은 사람으로서 제8조제6호에 따라 국외강제동원 희생자로 결정을 받은 사람\n나. 「일제강점하 강제동원피해 진상규명 등에 관한 특별법」(이 법에 따라 폐지되는 법률을 말한다. 이하 같다) 제3조제2항제4호나 이 법 제8조제3호에 따라 피해자로 결정을 받은 사람으로서 1938년 4월 1일부터 1945년 8월 15일 사이에 일제에 의하여 군인ㆍ군무원 또는 노무자 등으로 국외로 강제동원되어 그 기간 중 또는 국내로 돌아오는 과정에서 사망하거나 행방불명된 사람\n다. 사할린 지역 강제동원 피해자의 경우는 1938년 4월 1일부터 1990년 9월 30일까지의 기간 중 또는 국내로 돌아오는 과정에서 사망하거나 행방불명된 사람"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국외강제동원 생환자» : LegalTerm .forcedMobilization :=
  ⟨"국외강제동원 생환자", "제2조제4호", "“국외강제동원 생환자”란 1938년 4월 1일부터 1945년 8월 15일 사이에 일제에 의하여 군인ㆍ군무원 또는 노무자 등으로 국외로 강제동원되었다가 국내로 돌아온 사람 중 국외강제동원 희생자에 해당되지 못한 사람으로서 제8조제7호에 따라 국외강제동원 생환자로 결정을 받은 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«미수금피해자» : LegalTerm .forcedMobilization :=
  ⟨"미수금피해자", "제2조제5호", "“미수금피해자”란 1938년 4월 1일부터 1945년 8월 15일 사이에 일제에 의하여 군인ㆍ군무원 또는 노무자 등으로 국외로 강제동원 되어 노무제공 등을 한 대가로 일본국 및 일본 기업 등으로부터 지급받을 수 있었던 급료, 여러 가지 수당, 조위금 또는 부조료 등(이하 “미수금”이라 한다)을 지급받지 못한 사람으로서 제8조제6호에 따라 미수금피해자로 결정을 받은 사람을 말한다."⟩

/-- 제3조제1항. 정의 선언. -/
def «정의».«유족» : LegalTerm .forcedMobilization :=
  ⟨"유족", "제3조제1항", "이 법에서 “유족”이란 피해자, 국외강제동원 희생자, 미수금피해자 가운데 사망하거나 행방불명된 사람의 친족 중 다음 각 호에 해당하는 사람으로서 제8조제3호 및 제6호에 따라 유족으로 결정을 받은 사람을 말한다.\n1. 배우자 및 자녀\n2. 부모\n3. 손자녀\n4. 형제자매"⟩

/-- 제8조. 설치 선언. -/
def «설치».«대일항쟁기강제동원피해조사및국외강제동원희생자등지원위원회» : Institution .forcedMobilization :=
  ⟨"대일항쟁기강제동원피해조사및국외강제동원희생자등지원위원회", "제8조", .required, "다음 각 호의 사항을 심의ㆍ결정하기 위하여 국무총리 소속으로 대일항쟁기강제동원피해조사및국외강제동원희생자등지원위원회(이하 “위원회”라 한다)를 둔다.\n1. 대일항쟁기 강제동원 피해 진상조사 및 피해판정 불능결정에 관한 사항\n2. 대일항쟁기 강제동원 피해와 관련된 국내외 자료의 수집ㆍ분석 및 유해의 조사와 발굴ㆍ수습ㆍ봉환에 관한 사항\n3. 피해자 및 유족의 심사ㆍ결정에 관한 사항\n4. 사료관 및 추도공간 조성에 관한 사항\n5. 이 법에서 정하고 있는 가족관계등록부의 작성에 관한 사항\n6. 국외강제동원 희생자 및 그 유족 또는 미수금피해자 및 그 유족에 해당되는지 여부에 관한 사항\n7. 국외강제동원 생환자에 해당되는지 여부에 관한 사항\n8. 국외강제동원 희생자의 부상으로 인한 장해의 판정에 관한 사항\n9. 위로금등의 지급에 관한 사항\n10. 결과보고서 작성 등에 관한 사항\n11. 그 밖에 대통령령으로 정하는 사항"⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .forcedMobilization :=
  ⟨"분과위원회", "제10조제1항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제6항. 위원회 재심의 결정 기한과 정당한 사유·결정에 의한 1회 연장. -/
abbrev reconsideration (goodReason committeeDecision : Prop) (days extraDays extensions : Nat) :
    Prop :=
  days ≤ 60 + extraDays ∧ extensions ≤ 1 ∧ (extraDays > 0 → goodReason ∧ committeeDecision ∧
    extensions = 1 ∧ extraDays ≤ 30)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 유족의 범위 등 중 ‘2명 이상’. -/
abbrev bound3p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제4조제2호. 위로금 중 ‘2천만원 이하’(원 단위). -/
abbrev amount4i2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제7조. 위로금등 지급의 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 위원회의 구성 및 운영 중 ‘11명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제15조제3항. 위원의 직무상 독립과 신분보장 중 ‘3분의 2 이상’. -/
abbrev ratio15p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제16조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 위원회의 존속기간 및 조사기간 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제1항. 신고 및 신청의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 신고 및 신청의 기각 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 위로금등의 지급 신청 중 ‘30일 이내’. -/
abbrev bound27p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제2항. 위로금등의 지급 신청 중 ‘60일 이내’. -/
abbrev bound27p2n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제27조제3항. 위로금등의 지급 신청 중 ‘60일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제28조제1항. 위로금등 지급 신청의 심의와 결정 중 ‘6개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제5항. 결정서 송달 및 재심의 중 ‘60일 이내’. -/
abbrev bound29p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제29조제6항. 결정서 송달 및 재심의 중 ‘60일 이내’. -/
abbrev bound29p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제34조제1항. 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 결과보고서 작성 등 중 ‘6개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound42p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조제4항. 벌칙 중 ‘2년 이하’. -/
abbrev bound42p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제42조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ForcedMobilization
