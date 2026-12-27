import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 112신고의 운영 및 처리에 관한 법률 -/

namespace KoreanLaw.Report112

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«112» : LegalTerm .report112 :=
  ⟨"112", "제2조제1호", "“112”란 「전기통신사업법」 제48조에 따른 전기통신번호자원 관리계획에 따라 부여하는 특수번호인 112를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«112신고» : LegalTerm .report112 :=
  ⟨"112신고", "제2조제2호", "“112신고”란 범죄나 각종 사건ㆍ사고 등 위급한 상황이 발생하였거나 발생할 것이 예상될 때 그 피해자 또는 이를 인지한 사람이 112를 이용한 음성, 문자 신고와 그 밖의 인터넷, 영상, 스마트기기 등을 통하여 신고하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 생명·신체 및 재산 보호와 공공의 안녕·질서 유지. -/
abbrev purpose (life body property publicPeace order : Prop) :=
  life ∧ body ∧ property ∧ publicPeace ∧ order

/-- 제2조제1호. 특수번호. -/
def number : Nat := 112

/-- 제3조. 국가의 대응·협력 체계 및 접근성 보장 의무. -/
abbrev stateDuties (response cooperation accessibility : Prop) := response ∧ cooperation ∧ accessibility

/-- 제4조. 신속한 대응 요청권 및 목적 외 신고와 거짓 신고의 금지. -/
abbrev mayRequest (emergency expectedEmergency : Prop) := emergency ∨ expectedEmergency
abbrev prohibited (otherPurpose fabricated : Prop) := otherPurpose ∨ fabricated

/-- 제5조. 다른 법률의 특별 규정 유보. -/
abbrev fallback (specialRule applyAct : Prop) := ¬ specialRule → applyAct

/-- 제6조제1항. 112치안종합상황실의 설치·운영 주체. -/
inductive ResponsibleOfficial where
  | nationalChief | regionalChief | stationChief
  deriving Repr, DecidableEq

/-- 제7조제1항. 경찰사무 구분과 관할에 관계없는 접수·처리 의무. -/
abbrev handling (received promptAcceptance promptProcessing : Prop) :=
  received → promptAcceptance ∧ promptProcessing

/-- 제8조제1항. 접수에 따른 신속한 출동과 필요한 조치. -/
abbrev response (accepted promptDispatch necessaryMeasures : Prop) :=
  accepted → promptDispatch ∧ necessaryMeasures

/-- 제9조제1항. 공동대응·협력 요청과 요청받은 기관의 의무. -/
abbrev coordination (necessary mayRequestSupport requested specialReason mustComply : Prop) :=
  (necessary → mayRequestSupport) ∧ (requested ∧ ¬ specialReason → mustComply)

/-- 제10조제1항. 신고자 보호 의무의 대상. -/
abbrev protectedReporter (victim witness requestsEmergencyRescue : Prop) :=
  victim ∨ witness ∨ requestsEmergencyRescue

/-- 제11조제3항. 영상정보 보호·관리에 관한 개인정보 보호법 적용. -/
abbrev recordings (regulatedHere followPrivacyAct : Prop) := ¬ regulatedHere → followPrivacyAct

/-- 제12조제1항. 접수 및 처리 상황의 기록과 보존. -/
abbrev recordDuty (recorded preserved : Prop) := recorded ∧ preserved

/-- 제13조제1항. 경찰청장의 정보시스템 구축·운영 의무. -/
abbrev systemDuty (established operated : Prop) := established ∧ operated

/-- 제14조제1항. 관계 기관에 대한 정보시스템 연계 요청 요건. -/
abbrev linkageRequest (urgentProtection informationSharingNeeded : Prop) :=
  urgentProtection ∧ informationSharingNeeded

/-- 제15조제1항·제2항. 전문인력 양성·교육과 필요시 대국민 홍보. -/
abbrev training (programs publicityNeeded publicity : Prop) := programs ∧ (publicityNeeded → publicity)

/-- 제16조제1항. 공이 큰 신고자의 포상 및 예산 범위 안의 포상금. -/
abbrev monetaryAward (significantContribution : Prop) (amount budget : Nat) :=
  significantContribution ∧ amount ≤ budget

/-- 제17조. 신고자 정보 목적 외 이용에 관한 징역 또는 벌금의 상한. -/
def imprisonmentMaxYears : Nat := 5
def fineMaxWon : Nat := 50000000

/-- 제18조제1항. 위급상황을 거짓으로 꾸민 신고의 과태료 상한(원). -/
def falseReportMaxWon : Nat := 5000000

end KoreanLaw.Report112
