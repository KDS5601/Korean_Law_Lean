import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부마민주항쟁 관련자의 명예회복 및 보상 등에 관한 법률 -/

namespace KoreanLaw.BumaRestoration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«부마민주항쟁» : LegalTerm .bumaRestoration :=
  ⟨"부마민주항쟁", "제2조제1호", "\"부마민주항쟁\"이란 1979년 10월 16일부터 10월 20일까지를 전후하여 부산ㆍ마산 및 창원 등 경남일원에서 유신체제에 대항하여 발생한 민주화운동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«관련자» : LegalTerm .bumaRestoration :=
  ⟨"관련자", "제2조제2호", "\"관련자\"란 다음 각 목의 어느 하나에 해당하는 자 중 제4조에 따른 부마민주항쟁진상규명및관련자명예회복심의위원회에서 심의ㆍ결정된 자를 말한다.\n가. 부마민주항쟁과 관련하여 사망하거나 행방불명된 자\n나. 부마민주항쟁과 관련하여 상이를 입은 자\n다. 부마민주항쟁과 관련하여 대통령령으로 정하는 질병을 앓거나 그 후유증으로 사망한 것으로 인정되는 자\n라. 부마민주항쟁과 관련하여 수배ㆍ연행 또는 구금된 자\n마. 부마민주항쟁과 관련하여 공소기각ㆍ유죄판결ㆍ면소판결ㆍ해직 또는 학사징계를 받은 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관계기관등» : LegalTerm .bumaRestoration :=
  ⟨"관계기관등", "제2조제3호", "\"관계기관등\"이란 부마민주항쟁과 관련하여 신고인 및 조사대상자를 제외한 그 밖의 관계 기관, 시설 및 단체를 말한다."⟩

/-- 제3조제1항. 정의 선언. -/
def «정의».«유족» : LegalTerm .bumaRestoration :=
  ⟨"유족", "제3조제1항", "이 법에서 \"유족\"이란 「민법」에 따른 관련자의 재산상속인을 말한다. 다만, 행방불명된 자의 경우에는 그가 행방불명된 당시 「민법」에 따라 재산상속인이 될 자를 유족으로 본다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«부마민주항쟁진상규명및관련자명예회복심의위원회» : Institution .bumaRestoration :=
  ⟨"부마민주항쟁진상규명및관련자명예회복심의위원회", "제4조제1항", .required, "이 법에서 정하는 업무를 수행하기 위하여 국무총리 소속으로 부마민주항쟁진상규명및관련자명예회복심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제25조. 부마민주항쟁 보상금등 신청 후 위원회 결정 기한과 행방불명자 특례. -/
abbrev paymentDecision (missing decisionAndAmount : Prop) (daysFromClaim : Nat) : Prop :=
  (¬missing → decisionAndAmount ∧ daysFromClaim ≤ 90) ∧ (missing → decisionAndAmount ∧
    daysFromClaim ≤ 120)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 위원회의 구성 등 중 ‘15명 이내’. -/
abbrev bound5p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제1항. 부마민주항쟁 진상규명기간 중 ‘1년 이내’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제6조제2항. 부마민주항쟁 진상규명기간 중 ‘1년 이내’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조. 진상규명을 위한 조사방법 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조의2제1항. 동행명령 중 ‘2회 이상’. -/
abbrev bound8s2p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제10조제1항. 진상조사보고서 작성 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제1항제1호. 생활지원금 중 ‘30일 이상’. -/
abbrev bound22p1i1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제22조제1항제3호. 생활지원금 중 ‘1년 이상’. -/
abbrev bound22p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조제2항. 보상금등의 지급신청 중 ‘6개월 이내’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조. 심의와 결정 중 ‘90일 이내’. -/
abbrev bound25 (days : Nat) : Prop :=
  days ≤ 90

/-- 제25조. 심의와 결정 중 ‘120일 이내’. -/
abbrev bound25n2 (days : Nat) : Prop :=
  days ≤ 120

/-- 제26조제1항. 결정서 송달 중 ‘30일 이내’. -/
abbrev bound26p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 재심의 중 ‘30일 이내’. -/
abbrev bound27p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조제2항. 결정전치주의 중 ‘60일 이내’. -/
abbrev bound31p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제33조제1항. 보상금등의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제35조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제35조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound35p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.BumaRestoration
