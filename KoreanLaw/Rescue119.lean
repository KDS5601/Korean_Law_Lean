import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 119구조ㆍ구급에 관한 법률 -/

namespace KoreanLaw.Rescue119

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«구조» : LegalTerm .rescue119 :=
  ⟨"구조", "제2조제1호", "“구조”란 화재, 재난ㆍ재해 및 테러, 그 밖의 위급한 상황(이하 “위급상황”이라 한다)에서 외부의 도움을 필요로 하는 사람(이하 “요구조자”라 한다)의 생명, 신체 및 재산을 보호하기 위하여 수행하는 모든 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«119구조대» : LegalTerm .rescue119 :=
  ⟨"119구조대", "제2조제2호", "“119구조대”란 탐색 및 구조활동에 필요한 장비를 갖추고 소방공무원으로 편성된 단위조직을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«구급» : LegalTerm .rescue119 :=
  ⟨"구급", "제2조제3호", "“구급”이란 응급환자에 대하여 행하는 상담, 응급처치 및 이송 등의 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«119구급대» : LegalTerm .rescue119 :=
  ⟨"119구급대", "제2조제4호", "“119구급대”란 구급활동에 필요한 장비를 갖추고 소방공무원으로 편성된 단위조직을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«응급환자» : LegalTerm .rescue119 :=
  ⟨"응급환자", "제2조제5호", "“응급환자”란 「응급의료에 관한 법률」 제2조제1호의 응급환자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«응급처치» : LegalTerm .rescue119 :=
  ⟨"응급처치", "제2조제6호", "“응급처치”란 「응급의료에 관한 법률」 제2조제3호의 응급처치를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«구급차등» : LegalTerm .rescue119 :=
  ⟨"구급차등", "제2조제7호", "“구급차등”이란 「응급의료에 관한 법률」 제2조제6호의 구급차등을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«지도의사» : LegalTerm .rescue119 :=
  ⟨"지도의사", "제2조제8호", "“지도의사”란 「응급의료에 관한 법률」 제52조의 지도의사를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«119항공대» : LegalTerm .rescue119 :=
  ⟨"119항공대", "제2조제9호", "“119항공대”란 항공기, 구조ㆍ구급 장비 및 119항공대원으로 구성된 단위조직을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«119항공대원» : LegalTerm .rescue119 :=
  ⟨"119항공대원", "제2조제10호", "“119항공대원”이란 구조ㆍ구급을 위한 119항공대에 근무하는 조종사, 정비사, 항공교통관제사, 운항관리사, 119구조ㆍ구급대원을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«119구조견» : LegalTerm .rescue119 :=
  ⟨"119구조견", "제2조제11호", "“119구조견”이란 위급상황에서 「소방기본법」 제4조에 따른 소방활동의 보조를 목적으로 소방기관에서 운용하는 개를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«119구조견대» : LegalTerm .rescue119 :=
  ⟨"119구조견대", "제2조제12호", "“119구조견대”란 위급상황에서 119구조견을 활용하여 「소방기본법」 제4조에 따른 소방활동을 수행하는 소방공무원으로 편성된 단위조직을 말한다."⟩

/-- 제10조의2제1항. 설치 선언. -/
def «설치».«119구급상황관리센터» : Institution .rescue119 :=
  ⟨"119구급상황관리센터", "제10조의2제1항", .required, "소방청장은 119구급대원 등에게 응급환자 이송 등에 관한 정보를 효율적으로 제공하기 위하여 소방청과 시ㆍ도 소방본부에 119구급상황관리센터(이하 “구급상황센터”라 한다)를 설치ㆍ운영하여야 한다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«중앙 구조ㆍ구급정책협의회» : Institution .rescue119 :=
  ⟨"중앙 구조ㆍ구급정책협의회", "제27조제1항", .required, "제3조제1항에 따른 구조ㆍ구급관련 새로운 기술의 연구ㆍ개발 등과 기본계획 및 집행계획에 관하여 필요한 사항을 관계 중앙행정기관 등과 협의하기 위하여 소방청에 중앙 구조ㆍ구급정책협의회를 둔다."⟩

/-- 제27조제2항. 설치 선언. -/
def «설치».«시ㆍ도 구조ㆍ구급정책협의회» : Institution .rescue119 :=
  ⟨"시ㆍ도 구조ㆍ구급정책협의회", "제27조제2항", .required, "시ㆍ도 집행계획의 수립ㆍ시행에 필요한 사항을 해당 시ㆍ도의 구조ㆍ구급관련기관 등과 협의하기 위하여 시ㆍ도 소방본부에 시ㆍ도 구조ㆍ구급정책협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 신기술 연구·개발과 서비스 질 향상을 위한 시책. -/
abbrev policy (researchAndDevelopment improveService planned implemented : Prop) :=
  researchAndDevelopment ∧ improveService ∧ planned ∧ implemented

/-- 제4조제2항. 구조·구급대원의 요청에 따른 협조 의무. -/
abbrev assist (necessaryRequestInEmergency specialReason mustAssist : Prop) :=
  necessaryRequestInEmergency ∧ ¬ specialReason → mustAssist

/-- 제4조제3항. 발견 시 신고와 구조·악화 방지 노력. -/
abbrev discovery (found notifyWithoutDelay attemptRescueOrPreventDeterioration : Prop) :=
  found → notifyWithoutDelay ∧ attemptRescueOrPreventDeterioration

/-- 제5조. 다른 법률의 특별 규정 유보. -/
abbrev fallback (specialRule applyAct : Prop) := ¬ specialRule → applyAct

/-- 제6조제1항. 구조·구급 기본계획. -/
abbrev nationalPlan (consulted relevantDecree adopted implemented : Prop) :=
  consulted ∧ relevantDecree ∧ adopted ∧ implemented

/-- 제7조제1항. 시·도 집행계획의 수립 주기(년). -/
def regionalPlanYears : Nat := 1

/-- 제11조제1항. 구조·구급대의 통합 편성 및 운영 권한. -/
abbrev integration (mayOrganizeTogether mayOperateTogether : Prop) :=
  mayOrganizeTogether ∧ mayOperateTogether

/-- 제13조제1항·제3항. 위급상황과 대통령령상 비위급상황에 관한 조치. -/
abbrev emergencyResponse (emergency promptDispatch necessaryActivities : Prop) :=
  emergency → promptDispatch ∧ necessaryActivities
abbrev nonEmergency (designatedNonEmergency mayDeclineDispatch : Prop) :=
  designatedNonEmergency → mayDeclineDispatch

/-- 제14조제1항·제2항. 지방자치단체 협력 요청과 응할 의무. -/
abbrev localCooperation (necessary mayAsk requested specialReason mustCooperate : Prop) :=
  (necessary → mayAsk) ∧ (requested ∧ ¬ specialReason → mustCooperate)

/-- 제17조. 인도받은 사람에 대한 보호조치. -/
abbrev care (received deceased necessaryProtection appropriatePostmortemMeasures : Prop) :=
  received → (deceased → appropriatePostmortemMeasures) ∧ (¬ deceased → necessaryProtection)

/-- 제19조제1항·제2항. 보호자가 없을 때의 연락과 연락처 불명 시 통보. -/
abbrev contact (rescuedOrTreated guardianAbsent immediateNotice : Prop) :=
  rescuedOrTreated ∧ guardianAbsent → immediateNotice
abbrev unknownContact (unknown notifyLocalAuthority : Prop) := unknown → notifyLocalAuthority

/-- 제22조제1항. 활동상황의 기록과 보관. -/
abbrev activityLog (record preserve : Prop) := record ∧ preserve

/-- 제28조. 정당한 사유 없는 방해의 징역 또는 벌금 상한. -/
def imprisonmentMaxYears : Nat := 5
def fineMaxWon : Nat := 50000000

end KoreanLaw.Rescue119
