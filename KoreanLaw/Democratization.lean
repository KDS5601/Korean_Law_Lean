import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민주화운동 관련자 명예회복 및 보상 등에 관한 법률 -/

namespace KoreanLaw.Democratization

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«민주화운동» : LegalTerm .democratization :=
  ⟨"민주화운동", "제2조제1호", "“민주화운동”이란 1964년 3월 24일 이후 자유민주적 기본질서를 문란하게 하고 헌법에 보장된 국민의 기본권을 침해한 권위주의적 통치에 항거하여 헌법이 지향하는 이념 및 가치의 실현과 민주헌정질서의 확립에 기여하고 국민의 자유와 권리를 회복ㆍ신장시킨 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«민주화운동 관련자» : LegalTerm .democratization :=
  ⟨"민주화운동 관련자", "제2조제2호", "“민주화운동 관련자”(이하 “관련자”라 한다)란 다음 각 목의 어느 하나에 해당하는 사람 중 제4조에 따른 민주화운동관련자명예회복및보상심의위원회에서 심의ㆍ결정된 사람을 말한다.\n가. 민주화운동과 관련하여 사망하거나 행방불명된 사람\n나. 민주화운동과 관련하여 상이(傷痍)를 입은 사람\n다. 민주화운동으로 인하여 대통령령으로 정하는 질병을 앓거나 그 후유증으로 사망한 것으로 인정되는 사람\n라. 민주화운동을 이유로 유죄판결을 받거나 해직되거나 학사징계를 받은 사람"⟩

/-- 제3조제1항. 정의 선언. -/
def «정의».«유족» : LegalTerm .democratization :=
  ⟨"유족", "제3조제1항", "이 법에서 “유족”이란 관련자의 「민법」에 따른 재산상속인을 말한다. 다만, 행방불명된 사람의 경우에는 그가 행방불명된 당시 「민법」에 따라 재산상속인이 될 사람을 유족으로 본다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«민주화운동관련자명예회복및보상심의위원회» : Institution .democratization :=
  ⟨"민주화운동관련자명예회복및보상심의위원회", "제4조제1항", .required, "이 법에 따른 관련자 및 그 유족에 대한 명예회복과 보상금 등을 심의ㆍ결정하기 위하여 국무총리 소속으로 민주화운동관련자명예회복및보상심의위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조. 보상금등 신청 수령일부터 행방불명 여부에 따른 결정기한. -/
abbrev decision (missing : Bool) (days : Nat) (entitlement amount : Prop) : Prop :=
  entitlement ∧ amount ∧ days ≤ (if missing then 120 else 90)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의4제3항. 복직의 권고 등 중 ‘3개월 이내’. -/
abbrev bound5s4p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제1항제1호. 생활지원금 중 ‘30일 이상’. -/
abbrev bound9p1i1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제9조제1항제3호. 생활지원금 중 ‘1년 이상’. -/
abbrev bound9p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제2항. 보상금등의 지급 신청 중 ‘6개월 이내’. -/
abbrev bound10p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조. 심의와 결정 중 ‘90일 이내’. -/
abbrev bound11 (days : Nat) : Prop :=
  days ≤ 90

/-- 제11조. 심의와 결정 중 ‘120일 이내’. -/
abbrev bound11n2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제12조제1항. 결정서 송달 중 ‘30일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제2항. [결정전치주의(決定前置主義)] 중 ‘60일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제1항. 보상금등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제1항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제26조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제3항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount26p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Democratization
