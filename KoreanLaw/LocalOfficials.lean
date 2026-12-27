import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방공무원법 -/

namespace KoreanLaw.LocalOfficials

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제2항. 정의 선언. -/
def «정의».«경력직공무원» : LegalTerm .localOfficials :=
  ⟨"경력직공무원", "제2조제2항", "“경력직공무원”이란 실적과 자격에 따라 임용되고 그 신분이 보장되며 평생 동안(근무기간을 정하여 임용하는 공무원의 경우에는 그 기간 동안을 말한다) 공무원으로 근무할 것이 예정되는 공무원을 말하며, 그 종류는 다음 각 호와 같다.\n1. 일반직공무원: 기술ㆍ연구 또는 행정 일반에 대한 업무를 담당하는 공무원\n2. 특정직공무원: 공립 대학 및 전문대학에 근무하는 교육공무원, 교육감 소속의 교육전문직원 및 자치경찰공무원과 그 밖에 특수 분야의 업무를 담당하는 공무원으로서 다른 법률에서 특정직공무원으로 지정하는 공무원\n3. 삭제"⟩

/-- 제5조제1호. 정의 선언. -/
def «정의».«직위» : LegalTerm .localOfficials :=
  ⟨"직위", "제5조제1호", "“직위(職位)”란 1명의 공무원에게 부여할 수 있는 직무와 책임을 말한다."⟩

/-- 제5조제2호. 정의 선언. -/
def «정의».«직급» : LegalTerm .localOfficials :=
  ⟨"직급", "제5조제2호", "“직급(職級)”이란 직무의 종류ㆍ곤란성과 책임도가 상당히 유사한 직위의 군(群)을 말하며, 같은 직급에 속하는 직위에 대하여는 임용자격ㆍ시험, 그 밖의 인사행정에서 동일한 취급을 한다."⟩

/-- 제5조제3호. 정의 선언. -/
def «정의».«정급» : LegalTerm .localOfficials :=
  ⟨"정급", "제5조제3호", "“정급(定級)”이란 직위를 직급에 배정하는 것을 말한다."⟩

/-- 제5조제4호. 정의 선언. -/
def «정의».«강임» : LegalTerm .localOfficials :=
  ⟨"강임", "제5조제4호", "“강임(降任)”이란 같은 직렬 내에서 하위 직급에 임명하거나 하위 직급이 없어 다른 직렬의 하위 직급에 임명하는 것을 말한다."⟩

/-- 제5조제5호. 정의 선언. -/
def «정의».«전직» : LegalTerm .localOfficials :=
  ⟨"전직", "제5조제5호", "“전직(轉職)”이란 직렬을 달리하여 임명하는 것을 말한다."⟩

/-- 제5조제6호. 정의 선언. -/
def «정의».«전보» : LegalTerm .localOfficials :=
  ⟨"전보", "제5조제6호", "“전보(轉補)”란 같은 직급 내에서의 보직변경을 말한다."⟩

/-- 제5조제7호. 정의 선언. -/
def «정의».«직군» : LegalTerm .localOfficials :=
  ⟨"직군", "제5조제7호", "“직군(職群)”이란 직무의 성질이 유사한 직렬의 군을 말한다."⟩

/-- 제5조제8호. 정의 선언. -/
def «정의».«직렬» : LegalTerm .localOfficials :=
  ⟨"직렬", "제5조제8호", "“직렬(職列)”이란 직무의 종류가 유사하고, 그 책임과 곤란성의 정도가 다른 직급의 군을 말한다."⟩

/-- 제5조제9호. 정의 선언. -/
def «정의».«직류» : LegalTerm .localOfficials :=
  ⟨"직류", "제5조제9호", "“직류(職類)”란 같은 직렬 내에서 담당 분야가 같은 직무의 군을 말한다."⟩

/-- 제5조제10호. 정의 선언. -/
def «정의».«직무등급» : LegalTerm .localOfficials :=
  ⟨"직무등급", "제5조제10호", "“직무등급”이란 직무의 곤란성과 책임도가 상당히 유사한 직위의 군을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«인사위원회» : Institution .localOfficials :=
  ⟨"인사위원회", "제7조제1항", .required, "지방자치단체에 임용권자(임용권을 위임받은 자는 제외하되, 그중 시의 구청장과 지방자치단체의 장이 필요하다고 인정하는 소속 기관의 장을 포함한다)별로 인사위원회를 두되, 시ㆍ도에 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 교육감 소속으로 인사위원회를 두는 경우에는 필요하면 제1인사위원회와 제2인사위원회를 둘 수 있다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«제2인사위원회» : Institution .localOfficials :=
  ⟨"제2인사위원회", "제7조제1항", .optional, "지방자치단체에 임용권자(임용권을 위임받은 자는 제외하되, 그중 시의 구청장과 지방자치단체의 장이 필요하다고 인정하는 소속 기관의 장을 포함한다)별로 인사위원회를 두되, 시ㆍ도에 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 교육감 소속으로 인사위원회를 두는 경우에는 필요하면 제1인사위원회와 제2인사위원회를 둘 수 있다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«제1인사위원회» : Institution .localOfficials :=
  ⟨"제1인사위원회", "제7조제1항", .optional, "지방자치단체에 임용권자(임용권을 위임받은 자는 제외하되, 그중 시의 구청장과 지방자치단체의 장이 필요하다고 인정하는 소속 기관의 장을 포함한다)별로 인사위원회를 두되, 시ㆍ도에 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 교육감 소속으로 인사위원회를 두는 경우에는 필요하면 제1인사위원회와 제2인사위원회를 둘 수 있다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«교육소청심사위원회» : Institution .localOfficials :=
  ⟨"교육소청심사위원회", "제13조제1항", .required, "지방자치단체의 장 소속 공무원의 징계, 그 밖에 그 의사에 반하는 불리한 처분이나 부작위(不作爲)에 대한 소청을 심사ㆍ결정하기 위하여 시ㆍ도에 임용권자(시ㆍ도의회의 의장 및 임용권을 위임받은 자는 제외한다)별로 지방소청심사위원회 및 교육소청심사위원회(이하 “심사위원회”라 한다)를 둔다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«지방소청심사위원회» : Institution .localOfficials :=
  ⟨"지방소청심사위원회", "제13조제1항", .required, "지방자치단체의 장 소속 공무원의 징계, 그 밖에 그 의사에 반하는 불리한 처분이나 부작위(不作爲)에 대한 소청을 심사ㆍ결정하기 위하여 시ㆍ도에 임용권자(시ㆍ도의회의 의장 및 임용권을 위임받은 자는 제외한다)별로 지방소청심사위원회 및 교육소청심사위원회(이하 “심사위원회”라 한다)를 둔다."⟩

/-- 제75조의2제2항. 설치 선언. -/
def «설치».«적극행정위원회» : Institution .localOfficials :=
  ⟨"적극행정위원회", "제75조의2제2항", .qualified, "적극행정 추진에 관한 다음 각 호의 사항을 심의하기 위하여 지방자치단체의 장 소속으로 적극행정위원회를 둔다. 다만, 적극행정위원회를 두기 어려운 경우에는 인사위원회(시ㆍ도에 복수의 인사위원회를 두는 경우 제1인사위원회를 말한다)가 적극행정위원회의 기능을 대신할 수 있다.\n1. 제1항에 따른 계획 수립에 관한 사항\n2. 공무원이 불합리한 규제의 개선 등 공공의 이익을 위해 업무를 적극적으로 추진하기 위하여 해당 업무의 처리 기준, 절차, 방법 등에 관한 의견 제시를 요청한 사항\n3. 그 밖에 적극행정 추진을 위하여 필요하다고 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제28조제1항 본문. 신규임용 시 통상 시보 기간의 개월 수. -/
inductive EntryGrade where
  | fifth | sixthOrLower
  deriving Repr, DecidableEq
def probationMonths : EntryGrade → Nat
  | .fifth => 12
  | .sixthOrLower => 6

/-- 제28조제2항. 시보 임용 기간 불산입. -/
abbrev excludedFromProbation (leave relievedOfPosition suspended payCut : Prop) : Prop :=
  leave ∨ relievedOfPosition ∨ suspended ∨ payCut

/-- 제46조제1항. 직무 수행에 필요한 실비보상. -/
abbrev reimbursement (necessaryForDuties providedByOrdinance : Prop) : Prop :=
  necessaryForDuties ∧ providedByOrdinance

/-- 제47조. 소속 기관장 앞에서의 선서 시기. -/
abbrev oathTiming (atInauguration unavoidable afterInauguration : Prop) : Prop :=
  atInauguration ∨ (unavoidable ∧ afterInauguration)

/-- 제48조. 성실 의무. -/
abbrev diligence (lawAbiding faithfulPerformance : Prop) : Prop :=
  lawAbiding ∧ faithfulPerformance

/-- 제49조. 소속 상사의 직무상 명령에 대한 복종의 의무 및 의견 진술. -/
abbrev obedience (onDuty officialOrderBySuperior obeyed : Prop) : Prop :=
  onDuty ∧ officialOrderBySuperior → obeyed
def mayStateOpinion : Bool := true

/-- 제50조제2항. 수사기관의 구속 전 소속 기관장 통보. -/
abbrev priorNoticeRequired (intendsDetention caughtInAct : Prop) : Prop :=
  intendsDetention ∧ ¬ caughtInAct

/-- 제51조. 친절하고 공정한 직무 수행. -/
abbrev service (courteous fair : Prop) : Prop := courteous ∧ fair

/-- 제51조의2제1항·제2항. 종교차별 금지와 명령에 따르지 않을 수 있는 경우. -/
abbrev religiousNeutrality (religiousDiscrimination : Prop) : Prop :=
  ¬ religiousDiscrimination
abbrev mayDeclineOrder (officialOrderOfSuperior violatesNeutrality : Prop) : Prop :=
  officialOrderOfSuperior ∧ violatesNeutrality

/-- 제52조. 직무상 비밀 엄수. -/
abbrev confidentiality (learnedOnDuty keptSecret : Prop) : Prop :=
  learnedOnDuty → keptSecret

/-- 제53조제1항·제2항. 직무 관련 금품 및 상하 관계의 증여 금지. -/
abbrev integrity (dutyRelated gaveOrReceivedRewardGiftOrHospitality
    giftToSuperior giftFromSubordinate : Prop) : Prop :=
  ¬ (dutyRelated ∧ gaveOrReceivedRewardGiftOrHospitality) ∧
    ¬ giftToSuperior ∧ ¬ giftFromSubordinate

/-- 제54조. 외국 정부로부터 영예 또는 증여를 받는 경우. -/
abbrev foreignHonorOrGift (foreignHonor foreignGift presidentialPermission : Prop) : Prop :=
  foreignHonor ∨ foreignGift → presidentialPermission

/-- 제55조. 품위 유지의 의무. -/
abbrev dignity (conductDamagingDignity : Prop) : Prop := ¬ conductDamagingDignity

/-- 제56조제1항. 영리 업무와 겸직 제한. -/
abbrev outsideWork (forProfit additionalPosition agencyHeadPermission : Prop) : Prop :=
  ¬ forProfit ∧ (additionalPosition → agencyHeadPermission)

/-- 제58조제1항. 노동운동·공무 외의 집단행위 금지와 예외. -/
abbrev collectiveAction (manualLabor laborMovement otherNonOfficialAction : Prop) : Prop :=
  ¬ manualLabor → ¬ (laborMovement ∨ otherNonOfficialAction)

/-- 제66조제1항·제2항. 일반 정년과 정년 도달 월에 따른 퇴직일. -/
def defaultRetirementAge : Nat := 60
def retirementDate (month : Nat) : Option (Nat × Nat) :=
  if 1 ≤ month ∧ month ≤ 6 then some (6, 30)
  else if 7 ≤ month ∧ month ≤ 12 then some (12, 31)
  else none

/-- 제70조. 징계의 종류. -/
inductive Discipline where
  | dismissal | removal | demotion | suspension | payReduction | reprimand
  deriving Repr, DecidableEq

/-- 제71조제3항·제4항. 정직 및 감봉의 기간과 보수 삭감 비율. -/
abbrev duration (months : Nat) : Prop := 1 ≤ months ∧ months ≤ 3
abbrev suspension (months : Nat) (retainsStatus performsDuties receivesPay : Prop) : Prop :=
  duration months ∧ retainsStatus ∧ ¬ performsDuties ∧ ¬ receivesPay
def reductionRate : Rat := 1 / 3

end KoreanLaw.LocalOfficials
