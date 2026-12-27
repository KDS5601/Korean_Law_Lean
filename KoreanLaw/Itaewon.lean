import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 10ㆍ29이태원참사 피해자 권리보장과 진상규명 및 재발방지를 위한 특별법 -/

namespace KoreanLaw.Itaewon

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«10ㆍ29이태원참사» : LegalTerm .itaewon :=
  ⟨"10ㆍ29이태원참사", "제2조제1호", "“10ㆍ29이태원참사”란 2022년 10월 29일 서울특별시 용산구 이태원동 119-3, 119-6 인근에 인파가 밀집된 상황에서 다수의 희생자와 피해자가 발생한 사건을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«희생자» : LegalTerm .itaewon :=
  ⟨"희생자", "제2조제2호", "“희생자”란 10ㆍ29이태원참사 당시 사망한 사람 및 10ㆍ29이태원참사에 따른 신체적ㆍ정신적인 피해로 인하여 사망한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .itaewon :=
  ⟨"피해자", "제2조제3호", "“피해자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 희생자의 배우자(사실상의 배우자를 포함한다. 이하 같다)ㆍ직계존비속ㆍ형제자매(이하 “유가족”이라 한다)\n나. 다음의 어느 하나에 해당하는 사람 중 제52조에 따라 10ㆍ29이태원참사로 인하여 피해를 입었다고 인정받은 사람\n1) 10ㆍ29이태원참사 당시 긴급구조 및 수습에 참여한 사람(직무로서 구조 및 수습에 참여한 공무원은 제외한다)\n2) 10ㆍ29이태원참사 당시 해당 구역 인근에서 사업장을 운영하거나 근로활동을 하고 있던 사람\n3) 그 밖에 10ㆍ29이태원참사로 인하여 신체적ㆍ정신적ㆍ경제적 피해를 입어 회복이 필요한 사람"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«피해지역» : LegalTerm .itaewon :=
  ⟨"피해지역", "제2조제4호", "“피해지역”이란 10ㆍ29이태원참사와 관련하여 「재난 및 안전관리 기본법」에 따라 특별재난지역으로 선포된 지역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«유가족단체» : LegalTerm .itaewon :=
  ⟨"유가족단체", "제2조제5호", "“유가족단체”란 100인 이상의 유가족으로 구성된 단체를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«10ㆍ29이태원참사 진상규명과 재발방지를 위한 특별조사위원회» : Institution .itaewon :=
  ⟨"10ㆍ29이태원참사 진상규명과 재발방지를 위한 특별조사위원회", "제6조제1항", .required, "10ㆍ29이태원참사의 발생원인과 책임소재 등에 관한 진상을 규명하기 위하여 10ㆍ29이태원참사 진상규명과 재발방지를 위한 특별조사위원회(이하 “조사위원회”라 한다)를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .itaewon :=
  ⟨"소위원회", "제18조제1항", .optional, "조사위원회는 그 업무 중 일부를 분담하여 수행하게 하기 위하여 소위원회를 둘 수 있다."⟩

/-- 제22조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .itaewon :=
  ⟨"징계위원회", "제22조제1항", .required, "조사위원회 직원에 대한 징계처분을 의결하기 위하여 징계위원회를 둔다."⟩

/-- 제50조제1항. 설치 선언. -/
def «설치».«10ㆍ29이태원참사피해구제심의위원회» : Institution .itaewon :=
  ⟨"10ㆍ29이태원참사피해구제심의위원회", "제50조제1항", .required, "10ㆍ29이태원참사의 피해자 구제 및 지원에 관한 업무를 수행하기 위하여 국무총리 소속으로 10ㆍ29이태원참사피해구제심의위원회(이하 “심의위원회”라 한다)를 둔다."⟩

/-- 제68조제1항. 설치 선언. -/
def «설치».«10ㆍ29이태원참사 희생자 추모위원회» : Institution .itaewon :=
  ⟨"10ㆍ29이태원참사 희생자 추모위원회", "제68조제1항", .required, "이 법에 따른 희생자 추모사업 등을 효율적으로 추진하기 위하여 국무총리 소속으로 10ㆍ29이태원참사 희생자 추모위원회(이하 “추모위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 상임위원을 포함한 조사위원회 구성. -/
abbrev inquiryMembers (total standing : Nat) := total = 9 ∧ standing = 3

/-- 제9조제1항. 최초 조사개시 결정일부터의 활동 종료 기한(연·월·일). -/
def endDate : Nat × Nat × Nat := (2027, 9, 16)

/-- 제9조제2항. 조사 완료 후 보고서·백서 작성 및 발간을 위한 연장. -/
abbrev extension (investigationComplete publicationNeed resolution : Prop)
    (priorExtensions months : Nat) :=
  investigationComplete ∧ publicationNeed ∧ resolution ∧ priorExtensions = 0 ∧ 0 < months ∧ months ≤ 3

/-- 제12조. 상임위원의 겸직 금지 대상과 위원의 정치활동 제한. -/
abbrev prohibitedPost (otherPublicPost educationalOfficer listedByCommittee : Prop) :=
  (otherPublicPost ∧ ¬ educationalOfficer) ∨ listedByCommittee
abbrev politicalRestriction (member politicalActivity : Prop) := member → ¬ politicalActivity

/-- 제13조제1항. 위원 결격사유. -/
abbrev disqualified (publicServiceBar partyMember candidateOrPreliminary subjectWhoContributed : Prop) :=
  publicServiceBar ∨ partyMember ∨ candidateOrPreliminary ∨ subjectWhoContributed

/-- 제14조제1항. 본인·배우자·전 배우자의 과거 또는 현재 친족관계. 피해자인 조사대상자는 제외. -/
abbrev excluded (selfRelated spouseRelated formerSpouseRelated subjectIsVictim : Prop) :=
  (selfRelated ∨ spouseRelated ∨ formerSpouseRelated) ∧ ¬ subjectIsVictim

/-- 제15조. 특별 규정이 없는 회의의 의결 요건. -/
abbrev vote (v : Vote) := v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제16조제1항·제2항. 의사 공개의 예외 및 피해자의 정보 제공 신청. -/
abbrev publicity (openMeeting necessityFound : Prop) := openMeeting ∨ necessityFound
abbrev mayInform (closed victimRequests : Prop) := closed ∧ victimRequests

/-- 제17조제1항. 위원을 제외한 직원 정원의 상한. -/
abbrev staff (count : Nat) := count ≤ 60

/-- 제27조제2항. 조사개시 결정 전의 사전조사. -/
abbrev preliminary (necessary beforeDecision : Prop) (days : Nat) :=
  necessary ∧ beforeDecision ∧ days ≤ 30

/-- 제31조제1항. 위원회가 고발한 사건에서 각 기산점부터의 기한(개월). -/
def investigationMonths : Nat := 3
def firstInstanceMonths : Nat := 6
def secondInstanceMonths : Nat := 3
def finalInstanceMonths : Nat := 3

/-- 제46조제1항. 조사 종료 후 종합보고서 작성과 보고. -/
abbrev report (months : Nat) (written toAssembly toPresident : Prop) :=
  months ≤ 3 ∧ written ∧ toAssembly ∧ toPresident

/-- 제49조. 활동 종료 뒤 사무처의 존속기간(개월). -/
def remainingOfficeMonths : Nat := 3

/-- 제51조제1항. 심의위원회 구성 및 제5호 위원 수의 한도. -/
abbrev reviewMembers (total chair categoryFive : Nat) :=
  total = 9 ∧ chair = 1 ∧ 3 * categoryFive ≤ total

/-- 제52조제1항. 피해자 인정 신청 형식. -/
abbrev application (written evidenceAttached toReviewCommittee : Prop) :=
  written ∧ evidenceAttached ∧ toReviewCommittee

/-- 제53조. 재심의 신청·결정 기간과 사실조사 등을 위한 한 차례의 연장. -/
def reconsiderationRequestDays : Nat := 30
def reconsiderationDecisionMonths : Nat := 2
abbrev extendDecision (foundNecessary : Prop) (priorExtensions days : Nat) :=
  foundNecessary ∧ priorExtensions = 0 ∧ 0 < days ∧ days ≤ 30

/-- 제78조의2. 피해자 또는 법정대리인이 손해와 가해자를 모두 안 날부터의 특례. -/
abbrev damagesLimitation (knowsHarm knowsWrongdoer : Prop) (yearsUnusedSinceKnowledge : Nat) :=
  knowsHarm ∧ knowsWrongdoer ∧ 5 ≤ yearsUnusedSinceKnowledge

end KoreanLaw.Itaewon
