import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 비송사건절차법 -/

namespace KoreanLaw.NonContentious

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제31조. 정의 선언. -/
def «정의».«신청» : LegalTerm .nonContentious :=
  ⟨"신청", "제31조", "이 편에서 “신청”이란 신청과 신고를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 제1편의 적용 범위. -/
abbrev scope (nonContentious withinCourtJurisdiction specialRule : Prop) :=
  nonContentious ∧ withinCourtJurisdiction ∧ ¬ specialRule

/-- 제3조. 관할법원이 여러 개인 경우의 우선관할. -/
abbrev jurisdiction (multiple firstReceiving competent : Prop) :=
  multiple ∧ firstReceiving → competent

/-- 제6조제1항. 본인 출석 명령이 없는 경우 소송능력자에 의한 대리. -/
abbrev representation (litigationCapacity personalAppearanceOrdered : Prop) :=
  litigationCapacity ∧ ¬ personalAppearanceOrdered

/-- 제7조제1항. 대리권의 증명에 관한 민사소송법 준용 조 번호. -/
def proofOfAgency : Number := ⟨89, 0⟩

/-- 제8조. 신청 및 진술에 관한 민사소송법 준용 조 번호. -/
def applicationAndStatement : Number := ⟨161, 0⟩

/-- 제11조. 사실 탐지와 필요하다고 인정하는 증거조사. -/
abbrev examination (findFacts examineNecessaryEvidence : Prop) :=
  findFacts ∧ examineNecessaryEvidence

/-- 제13조. 심문의 비공개와 개별 방청 허가. -/
abbrev hearing (publicHearing deemedSuitable mayAdmit : Prop) :=
  ¬ publicHearing ∧ (deemedSuitable → mayAdmit)

/-- 제17조제1항. 결정에 의한 재판. -/
abbrev form (adjudication byOrder : Prop) := adjudication → byOrder

/-- 제18조제1항. 고지에 의한 효력 발생. -/
abbrev notification (notifiedRecipient takesEffect : Prop) := notifiedRecipient → takesEffect

/-- 제20조제1항. 재판으로 인하여 권리를 침해당한 자의 항고. -/
abbrev appeal (rightsInfringedByDecision mayAppeal : Prop) := rightsInfringedByDecision → mayAppeal

/-- 제21조. 특별한 규정이 없는 경우의 항고 효력. -/
abbrev appealEffect (specialRule enforcementStayedByAppeal : Prop) :=
  ¬ specialRule → ¬ enforcementStayedByAppeal

end KoreanLaw.NonContentious
