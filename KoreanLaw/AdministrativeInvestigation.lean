import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 행정조사기본법 -/

namespace KoreanLaw.AdministrativeInvestigation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«행정조사» : LegalTerm .administrativeInvestigation :=
  ⟨"행정조사", "제2조제1호", "“행정조사”란 행정기관이 정책을 결정하거나 직무를 수행하는 데 필요한 정보나 자료를 수집하기 위하여 현장조사ㆍ문서열람ㆍ시료채취 등을 하거나 조사대상자에게 보고요구ㆍ자료제출요구 및 출석ㆍ진술요구를 행하는 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«행정기관» : LegalTerm .administrativeInvestigation :=
  ⟨"행정기관", "제2조제2호", "“행정기관”이란 법령 및 조례ㆍ규칙(이하 “법령등”이라 한다)에 따라 행정권한이 있는 기관과 그 권한을 위임 또는 위탁받은 법인ㆍ단체 또는 그 기관이나 개인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«조사원» : LegalTerm .administrativeInvestigation :=
  ⟨"조사원", "제2조제3호", "“조사원”이란 행정조사업무를 수행하는 행정기관의 공무원ㆍ직원 또는 개인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«조사대상자» : LegalTerm .administrativeInvestigation :=
  ⟨"조사대상자", "제2조제4호", "“조사대상자”란 행정조사의 대상이 되는 법인ㆍ단체 또는 그 기관이나 개인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항·제2항. 최소 범위, 남용 금지 및 조사 대상 선정. -/
abbrev principles (minimum abuse suitableSelection : Prop) := minimum ∧ ¬ abuse ∧ suitableSelection

/-- 제5조. 법령등의 근거와 자발적인 협조 단서. -/
abbrev basis (authorized voluntary : Prop) := authorized ∨ voluntary

/-- 제9조제1항. 출석·진술 요구 시 출석요구서 발송. -/
abbrev summons (attendanceOrStatement sentWithListedMatters : Prop) :=
  attendanceOrStatement → sentWithListedMatters

/-- 제12조. 시료채취의 한도 및 손실 보상. -/
abbrev sample (minimal interferesWithNormalEconomicActivity : Prop) :=
  minimal ∧ ¬ interferesWithNormalEconomicActivity
abbrev compensation (lossFromSampling compensatedAsPrescribed : Prop) :=
  lossFromSampling → compensatedAsPrescribed

/-- 제15조제1항 본문. 중복조사 제한의 동일성 요건. -/
abbrev repetition (priorRegularOrOccasional sameSubject sameMatter : Prop) :=
  priorRegularOrOccasional ∧ sameSubject ∧ sameMatter

/-- 제17조제1항 본문. 조사 개시 전 통지 일수. -/
def noticeDays : Nat := 7

/-- 제18조. 조사를 받을 수 없을 때 연기 요청 사유와 신청서 기재 내용. -/
abbrev postponement (notified unable disaster prescribedReason : Prop) :=
  notified ∧ unable ∧ (disaster ∨ prescribedReason)
abbrev application (period reason : Prop) := period ∧ reason

/-- 제21조제2항. 제출 의견의 반영. -/
abbrev opinion (submitted reasonable reflected : Prop) := submitted ∧ reasonable → reflected

/-- 제23조제2항. 관계 전문가의 입회와 의견 진술. -/
abbrev expert (qualified mayAttend mayStateOpinion : Prop) :=
  qualified → mayAttend ∧ mayStateOpinion

/-- 제24조. 조사결과 확정 후 특별규정이 없을 때의 통지 기한. -/
abbrev resultNotice (specialRule : Prop) (days : Nat) := ¬ specialRule → days ≤ 7

end KoreanLaw.AdministrativeInvestigation
