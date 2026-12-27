import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전자서명법 -/

namespace KoreanLaw.ElectronicSignature

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전자문서» : LegalTerm .electronicSignature :=
  ⟨"전자문서", "제2조제1호", "\"전자문서\"란 정보처리시스템에 의하여 전자적 형태로 작성되어 송신 또는 수신되거나 저장된 정보를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전자서명» : LegalTerm .electronicSignature :=
  ⟨"전자서명", "제2조제2호", "\"전자서명\"이란 다음 각 목의 사항을 나타내는 데 이용하기 위하여 전자문서에 첨부되거나 논리적으로 결합된 전자적 형태의 정보를 말한다.\n가. 서명자의 신원\n나. 서명자가 해당 전자문서에 서명하였다는 사실"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전자서명생성정보» : LegalTerm .electronicSignature :=
  ⟨"전자서명생성정보", "제2조제3호", "\"전자서명생성정보\"란 전자서명을 생성하기 위하여 이용하는 전자적 정보를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전자서명수단» : LegalTerm .electronicSignature :=
  ⟨"전자서명수단", "제2조제4호", "\"전자서명수단\"이란 전자서명을 하기 위하여 이용하는 전자적 수단을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전자서명인증» : LegalTerm .electronicSignature :=
  ⟨"전자서명인증", "제2조제5호", "\"전자서명인증\"이란 전자서명생성정보가 가입자에게 유일하게 속한다는 사실을 확인하고 이를 증명하는 행위를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«인증서» : LegalTerm .electronicSignature :=
  ⟨"인증서", "제2조제6호", "\"인증서\"란 전자서명생성정보가 가입자에게 유일하게 속한다는 사실 등을 확인하고 이를 증명하는 전자적 정보를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«전자서명인증업무» : LegalTerm .electronicSignature :=
  ⟨"전자서명인증업무", "제2조제7호", "\"전자서명인증업무\"란 전자서명인증, 전자서명인증 관련 기록의 관리 등 전자서명인증서비스를 제공하는 업무를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«전자서명인증사업자» : LegalTerm .electronicSignature :=
  ⟨"전자서명인증사업자", "제2조제8호", "\"전자서명인증사업자\"란 전자서명인증업무를 하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«가입자» : LegalTerm .electronicSignature :=
  ⟨"가입자", "제2조제9호", "\"가입자\"란 전자서명생성정보에 대하여 전자서명인증사업자로부터 전자서명인증을 받은 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«이용자» : LegalTerm .electronicSignature :=
  ⟨"이용자", "제2조제10호", "\"이용자\"란 전자서명인증사업자가 제공하는 전자서명인증서비스를 이용하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 전자적 형태만을 이유로 한 효력 부인 금지. -/
abbrev nonDiscrimination (solelyElectronicForm denied : Prop) : Prop :=
  solelyElectronicForm → ¬denied

/-- 제3조제2항. 법령 또는 당사자의 약정에 따른 전자서명 선택의 효과. -/
abbrev signatureEffect (chosenByLaw chosenByAgreement hasSignatureEffect : Prop) : Prop :=
  chosenByLaw ∨ chosenByAgreement → hasSignatureEffect

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제3항. 운영기준 준수사실의 인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 평가기관 선정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 평가기관 선정의 취소 등 중 ‘1년 이내’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item1s2 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제26조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ElectronicSignature
