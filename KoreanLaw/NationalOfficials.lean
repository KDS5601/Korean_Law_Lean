import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가공무원법 -/

namespace KoreanLaw.NationalOfficials

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2항. 정의 선언. -/
def «정의».«경력직공무원» : LegalTerm .nationalOfficials :=
  ⟨"경력직공무원", "제2조제2항", "“경력직공무원”이란 실적과 자격에 따라 임용되고 그 신분이 보장되며 평생 동안(근무기간을 정하여 임용하는 공무원의 경우에는 그 기간 동안을 말한다) 공무원으로 근무할 것이 예정되는 공무원을 말하며, 그 종류는 다음 각 호와 같다.\n1. 일반직공무원: 기술ㆍ연구 또는 행정 일반에 대한 업무를 담당하는 공무원\n2. 특정직공무원: 법관, 검사, 중대범죄수사청수사관, 외무공무원, 경찰공무원, 소방공무원, 교육공무원, 군인, 군무원, 헌법재판소 헌법연구관, 국가정보원의 직원, 경호공무원과 특수 분야의 업무를 담당하는 공무원으로서 다른 법률에서 특정직공무원으로 지정하는 공무원\n3. 삭제"⟩

/-- 제2조의2제2항. 정의 선언. -/
def «정의».«고위공무원단» : LegalTerm .nationalOfficials :=
  ⟨"고위공무원단", "제2조의2제2항", "제1항의 “고위공무원단”이란 직무의 곤란성과 책임도가 높은 다음 각 호의 직위(이하 “고위공무원단 직위”라 한다)에 임용되어 재직 중이거나 파견ㆍ휴직 등으로 인사관리되고 있는 일반직공무원, 별정직공무원 및 특정직공무원(특정직공무원은 다른 법률에서 고위공무원단에 속하는 공무원으로 임용할 수 있도록 규정하고 있는 경우만 해당한다)의 군(群)을 말한다.\n1. 「정부조직법」 제2조에 따른 중앙행정기관의 실장ㆍ국장 및 이에 상당하는 보좌기관\n2. 행정부 각급 기관(감사원은 제외한다)의 직위 중 제1호의 직위에 상당하는 직위\n3. 「지방자치법」 제123조제2항ㆍ제125조제5항 및 「지방교육자치에 관한 법률」 제33조제2항에 따라 국가공무원으로 보하는 지방자치단체 및 지방교육행정기관의 직위 중 제1호의 직위에 상당하는 직위\n4. 그 밖에 다른 법령에서 고위공무원단에 속하는 공무원으로 임용할 수 있도록 정한 직위"⟩

/-- 제5조제1호. 정의 선언. -/
def «정의».«직위» : LegalTerm .nationalOfficials :=
  ⟨"직위", "제5조제1호", "“직위(職位)”란 1명의 공무원에게 부여할 수 있는 직무와 책임을 말한다."⟩

/-- 제5조제2호. 정의 선언. -/
def «정의».«직급» : LegalTerm .nationalOfficials :=
  ⟨"직급", "제5조제2호", "“직급(職級)”이란 직무의 종류ㆍ곤란성과 책임도가 상당히 유사한 직위의 군을 말한다."⟩

/-- 제5조제3호. 정의 선언. -/
def «정의».«정급» : LegalTerm .nationalOfficials :=
  ⟨"정급", "제5조제3호", "“정급(定級)”이란 직위를 직급 또는 직무등급에 배정하는 것을 말한다."⟩

/-- 제5조제4호. 정의 선언. -/
def «정의».«강임» : LegalTerm .nationalOfficials :=
  ⟨"강임", "제5조제4호", "“강임(降任)”이란 같은 직렬 내에서 하위 직급에 임명하거나 하위 직급이 없어 다른 직렬의 하위 직급으로 임명하거나 고위공무원단에 속하는 일반직공무원(제4조제2항에 따라 같은 조 제1항의 계급 구분을 적용하지 아니하는 공무원은 제외한다)을 고위공무원단 직위가 아닌 하위 직위에 임명하는 것을 말한다."⟩

/-- 제5조제5호. 정의 선언. -/
def «정의».«전직» : LegalTerm .nationalOfficials :=
  ⟨"전직", "제5조제5호", "“전직(轉職)”이란 직렬을 달리하는 임명을 말한다."⟩

/-- 제5조제6호. 정의 선언. -/
def «정의».«전보» : LegalTerm .nationalOfficials :=
  ⟨"전보", "제5조제6호", "“전보(轉補)”란 같은 직급 내에서의 보직 변경 또는 고위공무원단 직위 간의 보직 변경(제4조제2항에 따라 같은 조 제1항의 계급 구분을 적용하지 아니하는 공무원은 고위공무원단 직위와 대통령령으로 정하는 직위 간의 보직 변경을 포함한다)을 말한다."⟩

/-- 제5조제7호. 정의 선언. -/
def «정의».«직군» : LegalTerm .nationalOfficials :=
  ⟨"직군", "제5조제7호", "“직군(職群)”이란 직무의 성질이 유사한 직렬의 군을 말한다."⟩

/-- 제5조제8호. 정의 선언. -/
def «정의».«직렬» : LegalTerm .nationalOfficials :=
  ⟨"직렬", "제5조제8호", "“직렬(職列)”이란 직무의 종류가 유사하고 그 책임과 곤란성의 정도가 서로 다른 직급의 군을 말한다."⟩

/-- 제5조제9호. 정의 선언. -/
def «정의».«직류» : LegalTerm .nationalOfficials :=
  ⟨"직류", "제5조제9호", "“직류(職類)”란 같은 직렬 내에서 담당 분야가 같은 직무의 군을 말한다."⟩

/-- 제5조제10호. 정의 선언. -/
def «정의».«직무등급» : LegalTerm .nationalOfficials :=
  ⟨"직무등급", "제5조제10호", "“직무등급”이란 직무의 곤란성과 책임도가 상당히 유사한 직위의 군을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«소청심사위원회_제9조제1항» : Institution .nationalOfficials :=
  ⟨"소청심사위원회", "제9조제1항", .required, "행정기관 소속 공무원의 징계처분, 그 밖에 그 의사에 반하는 불리한 처분이나 부작위에 대한 소청을 심사ㆍ결정하게 하기 위하여 인사혁신처에 소청심사위원회를 둔다."⟩

/-- 제9조제2항. 설치 선언. -/
def «설치».«소청심사위원회_제9조제2항» : Institution .nationalOfficials :=
  ⟨"소청심사위원회", "제9조제2항", .required, "국회, 법원, 헌법재판소 및 선거관리위원회 소속 공무원의 소청에 관한 사항을 심사ㆍ결정하게 하기 위하여 국회사무처, 법원행정처, 헌법재판소사무처 및 중앙선거관리위원회사무처에 각각 해당 소청심사위원회를 둔다."⟩

/-- 제28조의6제1항. 설치 선언. -/
def «설치».«고위공무원임용심사위원회» : Institution .nationalOfficials :=
  ⟨"고위공무원임용심사위원회", "제28조의6제1항", .required, "고위공무원단에 속하는 공무원의 채용과 고위공무원단 직위로의 승진임용, 고위공무원으로서 적격한지 여부 및 그 밖에 고위공무원 임용 제도와 관련하여 대통령령으로 정하는 사항을 심사하기 위하여 인사혁신처에 고위공무원임용심사위원회를 둔다."⟩

/-- 제40조의3제2항. 설치 선언. -/
def «설치».«중앙승진심사위원회» : Institution .nationalOfficials :=
  ⟨"중앙승진심사위원회", "제40조의3제2항", .required, "제1항에 따른 승진 심사를 위하여 국회사무총장, 법원행정처장, 헌법재판소사무처장 또는 중앙선거관리위원회사무총장 소속으로 중앙승진심사위원회를 두고, 행정부 소속 공무원의 승진 심사는 제28조의6제3항에 따라 고위공무원임용심사위원회가 담당하며, 각 임용권자나 임용제청권자 단위별로 보통승진심사위원회를 둔다."⟩

/-- 제40조의3제2항. 설치 선언. -/
def «설치».«보통승진심사위원회» : Institution .nationalOfficials :=
  ⟨"보통승진심사위원회", "제40조의3제2항", .required, "제1항에 따른 승진 심사를 위하여 국회사무총장, 법원행정처장, 헌법재판소사무처장 또는 중앙선거관리위원회사무총장 소속으로 중앙승진심사위원회를 두고, 행정부 소속 공무원의 승진 심사는 제28조의6제3항에 따라 고위공무원임용심사위원회가 담당하며, 각 임용권자나 임용제청권자 단위별로 보통승진심사위원회를 둔다."⟩

/-- 제50조의2제2항. 설치 선언. -/
def «설치».«적극행정위원회» : Institution .nationalOfficials :=
  ⟨"적극행정위원회", "제50조의2제2항", .optional, "적극행정 추진에 관한 다음 각 호의 사항을 심의하기 위하여 각 기관에 적극행정위원회를 설치ㆍ운영할 수 있다.\n1. 제1항에 따른 계획 수립에 관한 사항\n2. 공무원이 불합리한 규제의 개선 등 공공의 이익을 위해 업무를 적극적으로 추진하기 위하여 해당 업무의 처리 기준, 절차, 방법 등에 관한 의견 제시를 요청한 사항\n3. 그 밖에 적극행정 추진을 위하여 필요하다고 대통령령등으로 정하는 사항"⟩

/-- 제76조의2제4항. 설치 선언. -/
def «설치».«보통고충심사위원회» : Institution .nationalOfficials :=
  ⟨"보통고충심사위원회", "제76조의2제4항", .required, "공무원의 고충을 심사하기 위하여 중앙인사관장기관에 중앙고충심사위원회를, 임용권자 또는 임용제청권자 단위로 보통고충심사위원회를 두되, 중앙고충심사위원회의 기능은 소청심사위원회에서 관장한다."⟩

/-- 제81조제1항. 설치 선언. -/
def «설치».«징계위원회» : Institution .nationalOfficials :=
  ⟨"징계위원회", "제81조제1항", .required, "공무원의 징계처분등을 의결하게 하기 위하여 대통령령등으로 정하는 기관에 징계위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제1항 본문. 신규임용 시 통상 시보 기간의 개월 수. -/
inductive EntryGrade where
  | fifth | sixthOrLower
  deriving Repr, DecidableEq
def probationMonths : EntryGrade → Nat
  | .fifth => 12
  | .sixthOrLower => 6

/-- 제29조제2항. 시보 임용 기간 불산입. -/
abbrev excludedFromProbation (leave relievedOfPosition suspended payCut : Prop) : Prop :=
  leave ∨ relievedOfPosition ∨ suspended ∨ payCut

/-- 제33조제1호·제2호. 성년후견과 미복권 파산에 따른 결격사유. -/
abbrev guardianshipOrBankruptcy (underGuardianship bankrupt rehabilitated : Prop) : Prop :=
  underGuardianship ∨ (bankrupt ∧ ¬ rehabilitated)

/-- 제33조제7호·제8호. 파면과 해임에 따른 결격기간. -/
abbrev disciplinaryBar (dismissal : Bool) (elapsedYears : Nat) : Prop :=
  elapsedYears < (if dismissal then 5 else 3)

/-- 제55조. 소속 기관장 앞에서의 선서 시기. -/
abbrev oathTiming (atInauguration unavoidable afterInauguration : Prop) : Prop :=
  atInauguration ∨ (unavoidable ∧ afterInauguration)

/-- 제56조. 성실 의무. -/
abbrev diligence (lawAbiding faithfulPerformance : Prop) : Prop :=
  lawAbiding ∧ faithfulPerformance

/-- 제57조. 소속 상관의 직무상 명령에 대한 복종의 의무. -/
abbrev obedience (onDuty officialOrderBySuperior obeyed : Prop) : Prop :=
  onDuty ∧ officialOrderBySuperior → obeyed

/-- 제58조제2항. 수사기관의 구속 전 소속 기관장 통보. -/
abbrev priorNoticeRequired (intendsDetention caughtInAct : Prop) : Prop :=
  intendsDetention ∧ ¬ caughtInAct

/-- 제59조. 친절하고 공정한 직무 수행. -/
abbrev service (courteous fair : Prop) : Prop := courteous ∧ fair

/-- 제59조의2제1항·제2항. 종교차별 금지와 명령에 따르지 않을 수 있는 경우. -/
abbrev religiousNeutrality (religiousDiscrimination : Prop) : Prop :=
  ¬ religiousDiscrimination
abbrev mayDeclineOrder (officialOrderOfSuperior violatesNeutrality : Prop) : Prop :=
  officialOrderOfSuperior ∧ violatesNeutrality

/-- 제60조. 재직 중 및 퇴직 후 비밀 엄수. -/
abbrev confidentiality (learnedOnDuty serving retired keptSecret : Prop) : Prop :=
  learnedOnDuty ∧ (serving ∨ retired) → keptSecret

/-- 제61조제1항·제2항. 직무 관련 금품 및 상하 관계의 증여 금지. -/
abbrev integrity (dutyRelated gaveOrReceivedRewardGiftOrHospitality
    giftToSuperior giftFromSubordinate : Prop) : Prop :=
  ¬ (dutyRelated ∧ gaveOrReceivedRewardGiftOrHospitality) ∧
    ¬ giftToSuperior ∧ ¬ giftFromSubordinate

/-- 제62조. 외국 정부로부터 영예 또는 증여를 받는 경우. -/
abbrev foreignHonorOrGift (foreignHonor foreignGift presidentialPermission : Prop) : Prop :=
  foreignHonor ∨ foreignGift → presidentialPermission

/-- 제63조. 품위 유지의 의무. -/
abbrev dignity (conductDamagingDignity : Prop) : Prop := ¬ conductDamagingDignity

/-- 제64조제1항. 영리 업무와 겸직 제한. -/
abbrev outsideWork (forProfit additionalPosition agencyHeadPermission : Prop) : Prop :=
  ¬ forProfit ∧ (additionalPosition → agencyHeadPermission)

/-- 제66조제1항. 노동운동·공무 외의 집단행위 금지와 예외. -/
abbrev collectiveAction (manualLabor laborMovement otherNonOfficialAction : Prop) : Prop :=
  ¬ manualLabor → ¬ (laborMovement ∨ otherNonOfficialAction)

/-- 제74조제1항·제4항. 일반 정년과 정년 도달 월에 따른 퇴직일. -/
def defaultRetirementAge : Nat := 60
def retirementDate (month : Nat) : Option (Nat × Nat) :=
  if 1 ≤ month ∧ month ≤ 6 then some (6, 30)
  else if 7 ≤ month ∧ month ≤ 12 then some (12, 31)
  else none

/-- 제79조. 징계의 종류. -/
inductive Discipline where
  | dismissal | removal | demotion | suspension | payReduction | reprimand
  deriving Repr, DecidableEq

/-- 제80조제3항·제4항. 정직 및 감봉의 기간과 보수 삭감 비율. -/
abbrev duration (months : Nat) : Prop := 1 ≤ months ∧ months ≤ 3
abbrev suspension (months : Nat) (retainsStatus performsDuties receivesPay : Prop) : Prop :=
  duration months ∧ retainsStatus ∧ ¬ performsDuties ∧ ¬ receivesPay
def reductionRate : Rat := 1 / 3

end KoreanLaw.NationalOfficials
