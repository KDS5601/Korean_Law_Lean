import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 불법정치자금 등의 몰수에 관한 특례법 -/

namespace KoreanLaw.IllegalPoliticalFunds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«불법정치자금등» : LegalTerm .illegalPoliticalFunds :=
  ⟨"불법정치자금등", "제2조제1호", "\"불법정치자금등\"이라 함은 다음 각 목의 어느 하나에 해당하는 죄(그 죄와 다른 죄가 「형법」 제40조의 관계에 있는 경우에는 그 다른 죄를 포함한다)의 범죄행위로 얻은 재산을 말한다.\n가. 「정치자금법」 제45조의 죄\n나. 「공직선거법」 제2조의 규정에 따른 선거에 의하여 취임한 공무원이 범한 「형법」 제129조부터 제132조까지, 「특정범죄가중처벌 등에 관한 법률」 제2조 또는 제3조, 「공직자의 이해충돌 방지법」 제27조제1항 및 같은 조 제2항제1호의 죄"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«불법정치자금등에서 유래한 재산» : LegalTerm .illegalPoliticalFunds :=
  ⟨"불법정치자금등에서 유래한 재산", "제2조제2호", "\"불법정치자금등에서 유래한 재산\"이라 함은 불법정치자금등의 과실로서 얻은 재산, 불법정치자금등의 대가로서 얻은 재산, 이들 재산의 대가로서 얻은 재산 등 불법정치자금등의 변형 또는 증식으로 형성된 재산(불법정치자금등이 불법정치자금 등과 관련 없는 재산과 합하여져 변형되거나 증식된 경우에는 불법정치자금등에서 비롯된 부분에 한한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«불법재산» : LegalTerm .illegalPoliticalFunds :=
  ⟨"불법재산", "제2조제3호", "\"불법재산\"이라 함은 불법정치자금등 및 불법정치자금등에서 유래한 재산을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제4항. 제3항 사유 외 참가신청 허가와 몰수 불가능·불필요에 관한 검사 의견을 상당하다고 인정한 경우의 재량. -/
abbrev participation (excluded credibleOpinion granted mayDismiss : Prop) : Prop :=
  (¬excluded ∧ ¬credibleOpinion → granted) ∧ (credibleOpinion → mayDismiss)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제1항. 참가절차 중 ‘14일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조. 몰수재판의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 몰수보전명령의 실효 중 ‘30일 이내’. -/
abbrev bound32p2 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.IllegalPoliticalFunds
