import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생명안전기본법 -/

namespace KoreanLaw.LifeSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«안전» : LegalTerm .lifeSafety :=
  ⟨"안전", "제3조제1호", "\"안전\"이란 안전사고로부터 사람의 생명ㆍ신체 및 재산에 위험이 없는 상태를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«안전사고» : LegalTerm .lifeSafety :=
  ⟨"안전사고", "제3조제2호", "\"안전사고\"란 「재난 및 안전관리 기본법」 제3조제1호에 따른 재난 등 사람의 생명ㆍ신체 및 재산에 피해를 주거나 줄 수 있는 사고로서 대통령령으로 정하는 사고를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .lifeSafety :=
  ⟨"피해자", "제3조제3호", "\"피해자\"란 안전사고로 인하여 신체적ㆍ정신적ㆍ경제적 피해를 입은 사람으로서 대통령령으로 정하는 사람을 말한다. 다만, 안전사고를 목격한 피해자의 경우에는 안전사고를 현장에서 직접 목격한 사람으로 한정한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«안전약자» : LegalTerm .lifeSafety :=
  ⟨"안전약자", "제3조제4호", "\"안전약자\"란 신체적ㆍ경제적ㆍ사회적ㆍ문화적인 이유 등으로 안전사고에 취약한 사람으로서 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 「장애인복지법」 제2조제1항에 따른 장애인\n나. 65세 이상의 노인\n다. 「어린이안전관리에 관한 법률」 제3조제1호에 따른 어린이\n라. 「모자보건법」 제2조제1호에 따른 임산부\n마. 「노숙인 등의 복지 및 자립지원에 관한 법률」 제2조제1호에 따른 노숙인 등\n바. 「다문화가족지원법」 제2조제1호에 따른 다문화가족\n사. 그 밖에 다른 법령으로 정하는 안전사고에 취약한 사람"⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«안전관련기준» : LegalTerm .lifeSafety :=
  ⟨"안전관련기준", "제3조제5호", "\"안전관련기준\"이란 사람의 안전과 안전사고 피해자의 권리를 보장하기 위하여 국가와 지방자치단체(이하 \"국가등\"이라 한다)가 달성하고 유지하는 것이 바람직한 안전의 조건 또는 질적인 수준을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«국민생명안전위원회» : Institution .lifeSafety :=
  ⟨"국민생명안전위원회", "제9조제1항", .required, "안전권을 증진하고 생명존중 안전사회를 건설ㆍ확립하기 위한 생명안전 관련 주요 정책을 심의하기 위하여 대통령 소속으로 국민생명안전위원회(이하 \"생명안전위원회\"라 한다)를 둔다."⟩

/-- 제18조제2항. 설치 선언. -/
def «설치».«국가안전사고조사위원회» : Institution .lifeSafety :=
  ⟨"국가안전사고조사위원회", "제18조제2항", .required, "국가는 안전사고의 발생 원인과 수습 과정의 적정성을 규명하고, 정책개선 권고 및 재발방지대책 수립 등의 업무(이하 \"조사업무\"라 한다)를 독립적으로 수행하기 위하여 국무총리 소속으로 국가안전사고조사위원회(이하 \"조사위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 피해자의 권리. -/
abbrev rescue (victim safetyAccident rightToPromptAndAppropriateRescue : Prop) : Prop :=
  victim ∧ safetyAccident → rightToPromptAndAppropriateRescue

/-- 제9조제3항. 국민생명안전위원회 중 수치 기준 ‘40명 이내’. -/
abbrev bound9p3 (people : Nat) : Prop := people ≤ 40

/-- 제10조제1항. 생명안전종합계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound10p1 (years : Nat) : Prop := years = 5

/-- 제10조제3항. 생명안전종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items10p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제18조제3항. 안전사고에 대한 독립적 조사 등 중 각 호의 결합(어느 하나). -/
abbrev items18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 조사위원회의 구성 및 운영 등 중 수치 기준 ‘15명 이내’. -/
abbrev bound19p1_1 (people : Nat) : Prop := people ≤ 15

/-- 제19조제1항. 조사위원회의 구성 및 운영 등 중 수치 기준 ‘3명 이내’. -/
abbrev bound19p1_2 (people : Nat) : Prop := people ≤ 3

/-- 제19조제2항. 조사위원회의 구성 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev items19p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제5항. 조사위원회의 구성 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev items19p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 지원체계의 확립 등 중 각 호의 결합(어느 하나). -/
abbrev items23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound25_1 (years : Nat) : Prop := years ≤ 5

/-- 제25조. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound25_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

end KoreanLaw.LifeSafety
