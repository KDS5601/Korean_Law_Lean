import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 119긴급신고의 관리 및 운영에 관한 법률 -/

namespace KoreanLaw.Emergency119

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«119» : LegalTerm .emergency119 :=
  ⟨"119", "제2조제1호", "“119”란 「전기통신사업법」 제48조에 따른 전기통신번호자원 관리계획에 따라 부여하는 특수번호인 119를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«119긴급신고» : LegalTerm .emergency119 :=
  ⟨"119긴급신고", "제2조제2호", "“119긴급신고”란 화재, 재난, 재해, 구조, 구급, 그 밖의 위급한 상황(이하 “위급한 상황”이라 한다)에서 신고자가 119를 이용한 음성, 문자 신고와 그 밖의 인터넷, 영상, 스마트기기 등을 통하여 신고하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«119긴급신고 관련기관» : LegalTerm .emergency119 :=
  ⟨"119긴급신고 관련기관", "제2조제3호", "“119긴급신고 관련기관”이란 「재난 및 안전관리 기본법」 제3조에 따른 긴급구조기관, 긴급구조지원기관, 재난관리책임기관 및 재난관리주관기관을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공동대응» : LegalTerm .emergency119 :=
  ⟨"공동대응", "제2조제4호", "“공동대응”이란 위급한 상황이 발생하여 국민의 생명과 재산의 피해를 최소화하기 위하여 필요한 경우 119긴급신고 관련기관이 신고정보를 공유하여 공동으로 대응하는 것을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«119접수센터» : Institution .emergency119 :=
  ⟨"119접수센터", "제10조제1항", .required, "소방청장 및 소방본부장은 119긴급신고의 접수, 신고정보의 공유ㆍ이관, 소방대 편성 및 공동대응 요청 등에 필요한 업무를 처리하기 위하여 119접수센터를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국가와 지방자치단체가 마련할 기반. -/
abbrev infrastructure (reception sharing transfer jointResponse : Prop) :=
  reception ∧ sharing ∧ transfer ∧ jointResponse

/-- 제4조. 신속한 대응 요청과 목적 외 신고·거짓 신고의 금지. -/
abbrev mayRequest (emergency expectedEmergency urgentResponseNeeded : Prop) :=
  (emergency ∨ expectedEmergency) ∧ urgentResponseNeeded
abbrev prohibited (otherPurpose falseReport : Prop) := otherPurpose ∨ falseReport

/-- 제5조. 접수 등 업무의 총괄·조정 주체. -/
def coordinator {Office : Type} (responsible fireCommissioner : Office) :=
  responsible = fireCommissioner

/-- 제6조. 다른 법률의 특별 규정 유보. -/
abbrev fallback (specialRule applyAct : Prop) := ¬ specialRule → applyAct

/-- 제7조제1항. 협의회 심의를 거치는 기본계획의 수립 주기(년). -/
def basicPlanYears : Nat := 5

/-- 제8조제1항. 지역별 연간 시행계획 및 통보. -/
abbrev implementation (annual regionSpecific notifiedCommissioner : Prop) :=
  annual ∧ regionSpecific ∧ notifiedCommissioner

/-- 제9조제1항. 긴급신고 처리 업무를 담당하는 소방청장등의 범위. -/
inductive Official where
  | commissioner | regionalChief | stationChief
  deriving Repr, DecidableEq

/-- 제10조제1항. 접수센터 설치·운영 의무 주체. -/
abbrev centerAuthority (o : Official) := o = .commissioner ∨ o = .regionalChief

/-- 제11조제1항. 열거된 개인정보 이용의 목적 제한. -/
abbrev permittedUse (listedInformation receptionDispatchOrJointResponse withinCollectionPurpose : Prop) :=
  listedInformation ∧ receptionDispatchOrJointResponse ∧ withinCollectionPurpose

/-- 제12조제1항. 공동대응·협력 요청을 받은 기관의 장의 의무. -/
abbrev cooperation (requested specialReason mustComply : Prop) :=
  requested ∧ ¬ specialReason → mustComply

/-- 제20조제1항·제2항. 정보통신시스템 평가계획과 결과 통보. -/
abbrev evaluation (annualPlan evaluationConducted resultsNotified : Prop) :=
  annualPlan ∧ evaluationConducted ∧ resultsNotified

/-- 제22조. 정보 및 통계의 관리. -/
abbrev statistics (collect store analyze process manage : Prop) :=
  collect ∧ store ∧ analyze ∧ process ∧ manage

/-- 제24조제1항. 교육·훈련 프로그램의 마련 및 보급. -/
abbrev training (prepared distributed : Prop) := prepared ∧ distributed

/-- 제25조. 서비스 편의성 개선 및 이용을 위한 홍보. -/
abbrev outreach (necessary mustPublicize : Prop) := necessary → mustPublicize

/-- 제26조. 정당한 사유 없는 제11조제2항의 요청 불응에 관한 상한. -/
def imprisonmentMaxYears : Nat := 1
def fineMaxWon : Nat := 10000000

/-- 제27조제1항. 위급상황 거짓 신고의 과태료 상한(원). -/
def falseReportMaxWon : Nat := 5000000

end KoreanLaw.Emergency119
