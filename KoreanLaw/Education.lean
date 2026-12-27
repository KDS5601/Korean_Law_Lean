import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교육기본법 -/

namespace KoreanLaw.Education

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제17조의2제4항. 설치 선언. -/
def «설치».«양성평등교육심의회» : Institution .education :=
  ⟨"양성평등교육심의회", "제17조의2제4항", .required, "학교교육에서 양성평등을 증진하기 위한 학교교육과정의 기준과 내용 등 대통령령으로 정하는 사항에 관한 교육부장관의 자문에 응하기 위하여 양성평등교육심의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 평생학습과 능력ㆍ적성에 따른 교육을 받을 권리. -/
abbrev learningRights (citizen lifelongLearningRight educationByAbilityAndAptitude : Prop) : Prop :=
  citizen → lifelongLearningRight ∧ educationByAbilityAndAptitude

/-- 제4조제1항. 교육 기회의 평등. -/
abbrev equalOpportunity (citizen discriminationOnListedOrSimilarGrounds : Prop) : Prop :=
  citizen → ¬discriminationOnListedOrSimilarGrounds

/-- 제5조제1항. 국가와 지방자치단체의 교육 보장 의무와 국가의 자율성 존중 의무. -/
abbrev educationalAutonomy (state localGov independence professionalism respectLocalAutonomy : Prop) : Prop :=
  ((state ∨ localGov) → independence ∧ professionalism) ∧ (state → respectLocalAutonomy)

/-- 제6조제1항. 교육 목적에 따른 운영과 편견 전파 금지. -/
abbrev neutrality (servesEducationalPurpose promotesPoliticalBias promotesPartisanBias promotesPersonalBias : Prop) : Prop :=
  servesEducationalPurpose ∧ ¬(promotesPoliticalBias ∨ promotesPartisanBias ∨ promotesPersonalBias)

/-- 제6조제2항. 국가 또는 지방자치단체가 세운 학교의 특정 종교 교육 금지. -/
abbrev religiousNeutrality (stateSchool municipalSchool teachesForSpecificReligion : Prop) : Prop :=
  (stateSchool ∨ municipalSchool) → ¬teachesForSpecificReligion

/-- 제8조제1항. 의무교육의 구성과 연수. -/
abbrev compulsoryYears (primary secondary : Nat) : Prop := primary = 6 ∧ secondary = 3

/-- 제8조제2항. 의무교육을 받을 권리. -/
abbrev compulsoryRight (citizen entitledToCompulsoryEducation : Prop) : Prop :=
  citizen → entitledToCompulsoryEducation

/-- 제10조제1항. 전 국민을 위한 평생교육의 장려. -/
abbrev encouragement (lifelongEducationForAll encouraged : Prop) : Prop :=
  lifelongEducationForAll → encouraged

/-- 제12조제1항. 학교교육 또는 평생교육 과정에서 학습자의 기본적 인권. -/
abbrev humanRights (learner schoolEducation lifelongEducation respected protectedRights : Prop) : Prop :=
  learner ∧ (schoolEducation ∨ lifelongEducation) → respected ∧ protectedRights

/-- 제13조제1항. 보호자의 자녀 교육 권리와 책임. -/
abbrev guardians (guardian rightToEducate dutyToEducate : Prop) : Prop :=
  guardian → rightToEducate ∧ dutyToEducate

/-- 제23조의3제1항. 학생정보의 교육 목적 사용. -/
abbrev studentData (studentInfo collected processed used managed educationalPurpose : Prop) : Prop :=
  studentInfo ∧ (collected ∨ processed ∨ used ∨ managed) → educationalPurpose

end KoreanLaw.Education
