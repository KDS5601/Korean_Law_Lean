import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국적법 -/

namespace KoreanLaw.Nationality

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제22조제1항. 설치 선언. -/
def «설치».«국적심의위원회» : Institution .nationality :=
  ⟨"국적심의위원회", "제22조제1항", .required, "국적에 관한 다음 각 호의 사항을 심의하기 위하여 법무부장관 소속으로 국적심의위원회(이하 “위원회”라 한다)를 둔다.\n1. 제6조제3항 단서에 해당하는 간이귀화 허가에 관한 사항\n2. 제7조제1항제3호에 해당하는 특별귀화 허가에 관한 사항\n3. 제14조의2에 따른 대한민국 국적의 이탈 허가에 관한 사항\n4. 제14조의4에 따른 대한민국 국적의 상실 결정에 관한 사항\n5. 그 밖에 국적업무와 관련하여 법무부장관이 심의를 요청하는 사항"⟩

/-- 제23조제7항. 설치 선언. -/
def «설치».«분과위원회» : Institution .nationality :=
  ⟨"분과위원회", "제23조제7항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 분야별로 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 출생과 동시에 국적을 취득하는 세 가지 경우. -/
abbrev atBirth (koreanParentAtBirth fatherDiedBeforeBirth fatherKoreanAtDeath
    bornInKorea bothParentsUnknown parentsStateless : Prop) : Prop :=
  koreanParentAtBirth ∨ (fatherDiedBeforeBirth ∧ fatherKoreanAtDeath) ∨
    (bornInKorea ∧ (bothParentsUnknown ∨ parentsStateless))

/-- 제2조제2항. 기아의 국내 출생 추정. -/
abbrev presumeDomesticBirth (foundling foundInKorea : Prop) : Prop :=
  foundling ∧ foundInKorea

/-- 제3조제1항·제2항. 인지에 따른 신고 시 국적 취득. -/
abbrev byRecognition (foreigner recognizedByKoreanParent minorUnderCivilAct
    koreanParentAtBirth reportedToMinister : Prop) : Prop :=
  foreigner ∧ recognizedByKoreanParent ∧ minorUnderCivilAct ∧
    koreanParentAtBirth ∧ reportedToMinister

/-- 제4조제3항. 귀화허가를 받은 사람의 국적 취득. -/
abbrev byNaturalization (permission oath oathWaived certificateReceived : Prop) : Prop :=
  permission ∧ (oath ∨ oathWaived) ∧ certificateReceived

/-- 제5조. 일반귀화에 필요한 요건. -/
abbrev generalRequirements (continuousDomicileYears : Nat)
    (permanentResidence adult goodConduct livelihood basicKnowledge
      ministerFindsNoHarm : Prop) : Prop :=
  5 ≤ continuousDomicileYears ∧ permanentResidence ∧ adult ∧ goodConduct ∧
    livelihood ∧ basicKnowledge ∧ ministerFindsNoHarm

/-- 제6조제1항. 간이귀화에서 제5조제1호 및 제1호의2를 면제할 수 있는 경우. -/
abbrev simplifiedByFamily (continuousDomicileYears : Nat)
    (formerlyKoreanParent bornInKorea parentBornInKorea adoptedByKorean adultAtAdoption : Prop) : Prop :=
  3 ≤ continuousDomicileYears ∧ (formerlyKoreanParent ∨
    (bornInKorea ∧ parentBornInKorea) ∨ (adoptedByKorean ∧ adultAtAdoption))

/-- 제6조제2항제1호·제2호. 국민인 배우자와 혼인 중인 외국인의 기간 요건. -/
abbrev spousePeriods (marriageYears continuousMarriedDomicileYears : Nat) : Prop :=
  2 ≤ continuousMarriedDomicileYears ∨
    (3 ≤ marriageYears ∧ 1 ≤ continuousMarriedDomicileYears)

/-- 제8조제1항·제2항. 부모의 국적 취득에 따른 수반 취득. -/
abbrev accompanyingAcquisition (childOfForeigner minorUnderCivilAct appliedTogether
    parentAcquiredNationality : Prop) : Prop :=
  childOfForeigner ∧ minorUnderCivilAct ∧ appliedTogether ∧ parentAcquiredNationality

/-- 제11조제1항·제2항. 외국 국적 포기 후 신고에 따른 재취득. -/
abbrev reacquisition (lostUnderArticle10p3 renouncedWithinOneYear reported : Prop) : Prop :=
  lostUnderArticle10p3 ∧ renouncedWithinOneYear ∧ reported

/-- 제11조의2제2항. 복수국적자의 외국 국적 포기 의무가 발생하는 경우. -/
abbrev renunciationRequired (dualNational seeksRestrictedPost : Prop) : Prop :=
  dualNational ∧ seeksRestrictedPost

/-- 제15조제1항. 외국 국적을 자진 취득한 때의 국적 상실. -/
abbrev lossByChoice (korean acquiredForeignNationalityVoluntarily : Prop) : Prop :=
  korean ∧ acquiredForeignNationalityVoluntarily

/-- 제15조제2항. 외국 국적 취득일로 소급하는 국적 상실 의제. -/
abbrev deemedLoss (korean byMarriage byAdoption byRecognition asSpouseOrMinorChild
    retentionReportedWithinSixMonths : Prop) : Prop :=
  korean ∧ (byMarriage ∨ byAdoption ∨ byRecognition ∨ asSpouseOrMinorChild) ∧
    ¬ retentionReportedWithinSixMonths

/-- 제17조제1항. 법무부장관의 관보 고시 사유. -/
abbrev gazetteNotice (acquisition loss : Prop) : Prop := acquisition ∨ loss

/-- 제18조제2항. 양도할 수 있는 국민 전용 권리의 국민에 대한 양도 의무. -/
abbrev transferRequired (lostNationality acquiredWhileKorean transferable
    otherwiseProvided : Prop) : Prop :=
  lostNationality ∧ acquiredWhileKorean ∧ transferable ∧ ¬ otherwiseProvided
def transferYears : Nat := 3

/-- 제19조. 신청이나 신고를 법정대리인이 대신하는 연령. -/
abbrev byRepresentative (age : Nat) : Prop := age < 15

/-- 제23조제1항·제3항·제4항. 국적심의위원회 구성과 안건별 위원 지명. -/
abbrev committeeSize (membersIncludingChair chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ membersIncludingChair ∧ membersIncludingChair ≤ 30
def appointedTermYears (vacancyRemaining : Option Nat) : Nat := vacancyRemaining.getD 2
abbrev agendaMembers (designated commissioned : Nat) : Prop :=
  10 ≤ designated ∧ designated ≤ 15 ∧ commissioned ≤ designated ∧ majority commissioned designated

/-- 제27조. 위원 중 공무원이 아닌 사람을 공무원으로 보는 형법 조 번호. -/
abbrev deemedOfficialFor (article : Nat) : Prop :=
  article = 127 ∨ (129 ≤ article ∧ article ≤ 132)

end KoreanLaw.Nationality
