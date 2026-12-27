import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 의사상자 등 예우 및 지원에 관한 법률 -/

namespace KoreanLaw.PublicRescuers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«구조행위» : LegalTerm .publicRescuers :=
  ⟨"구조행위", "제2조제1호", "\"구조행위\"란 자신의 생명 또는 신체상의 위험을 무릅쓰고 급박한 위해에 처한 다른 사람의 생명ㆍ신체 또는 재산을 구하기 위한 직접적ㆍ적극적 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«의사자» : LegalTerm .publicRescuers :=
  ⟨"의사자", "제2조제2호", "\"의사자(義死者)\"란 직무 외의 행위로서 구조행위를 하다가 사망(의상자가 그 부상으로 인하여 사망한 경우를 포함한다)하여 보건복지부장관이 이 법에 따라 의사자로 인정한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«의상자» : LegalTerm .publicRescuers :=
  ⟨"의상자", "제2조제3호", "\"의상자(義傷者)\"란 직무 외의 행위로서 구조행위를 하다가 대통령령으로 정하는 신체상의 부상을 입어 보건복지부장관이 이 법에 따라 의상자로 인정한 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«의사상자» : LegalTerm .publicRescuers :=
  ⟨"의사상자", "제2조제4호", "\"의사상자\"란 의사자 및 의상자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«의사자유족» : LegalTerm .publicRescuers :=
  ⟨"의사자유족", "제2조제5호", "\"의사자유족\"이란 의사자의 배우자(사실상의 혼인관계에 있는 자를 포함한다. 이하 같다), 자녀, 부모, 조부모 또는 형제자매를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«의상자가족» : LegalTerm .publicRescuers :=
  ⟨"의상자가족", "제2조제6호", "\"의상자가족\"이란 의상자의 배우자, 자녀, 부모, 조부모 또는 형제자매를 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«의사상자심사위원회» : Institution .publicRescuers :=
  ⟨"의사상자심사위원회", "제4조제1항", .required, "다음 각 호의 사항을 심사ㆍ의결하기 위하여 보건복지부에 의사상자심사위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 제5조에 따른 의사상자의 인정 및 의상자의 부상등급의 결정에 관한 사항\n2. 제6조에 따른 의상자의 부상등급 변경에 관한 사항\n3. 제6조의2에 따른 이의신청에 관한 사항\n4. 의사상자ㆍ의사자유족 및 의상자가족의 예우에 관한 사항\n5. 의상자 및 의사자유족에 대한 보상금 지급에 관한 사항\n6. 그 밖에 의사상자 등의 예우 및 지원을 위하여 필요하다고 인정되어 위원장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제5항. 의사상자 인정 청구 후 심사·의결과 연장 포함 결정기한. -/
abbrev recognition (reviewed voted unavoidable : Prop) (days extra : Nat) : Prop :=
  reviewed ∧ voted ∧ days ≤ 60 + extra ∧ extra ≤ 30 ∧ (0 < extra → unavoidable)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제3조제2항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제2항. 의사상자심사위원회 중 ‘15인 이내’. -/
abbrev bound4p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제5조제5항. 인정신청 등 중 ‘60일 이내’. -/
abbrev bound5p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제6조의2제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound6s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조의2제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound6s2p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제10조제1항. 보상금 지급순위 중 ‘2인 이상’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제21조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 50000000

end KoreanLaw.PublicRescuers
