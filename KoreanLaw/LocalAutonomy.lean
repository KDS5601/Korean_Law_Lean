import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방자치법 -/

namespace KoreanLaw.LocalAutonomy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제17조의2제10항. 설치 선언. -/
def «설치».«주민자치협의체» : Institution .localAutonomy :=
  ⟨"주민자치협의체", "제17조의2제10항", .optional, "자치회는 기능 수행을 위하여 필요한 경우 다른 자치회와 연계하여 주민자치협의체를 구성ㆍ운영할 수 있다."⟩

/-- 제65조제1항. 설치 선언. -/
def «설치».«윤리특별위원회» : Institution .localAutonomy :=
  ⟨"윤리특별위원회", "제65조제1항", .required, "지방의회의원의 윤리강령과 윤리실천규범 준수 여부 및 징계에 관한 사항을 심사하기 위하여 윤리특별위원회를 둔다."⟩

/-- 제66조제1항. 설치 선언. -/
def «설치».«윤리심사자문위원회» : Institution .localAutonomy :=
  ⟨"윤리심사자문위원회", "제66조제1항", .required, "지방의회의원의 겸직 및 영리행위 등에 관한 지방의회의 의장의 자문과 지방의회의원의 윤리강령과 윤리실천규범 준수 여부 및 징계에 관한 윤리특별위원회의 자문에 응하기 위하여 윤리특별위원회에 윤리심사자문위원회를 둔다."⟩

/-- 제105조제2항. 설치 선언. -/
def «설치».«지방자치단체의 장의 직 인수위원회» : Institution .localAutonomy :=
  ⟨"지방자치단체의 장의 직 인수위원회", "제105조제2항", .optional, "당선인을 보좌하여 지방자치단체의 장의 직 인수와 관련된 업무를 담당하기 위하여 당선이 결정된 때부터 해당 지방자치단체에 지방자치단체의 장의 직 인수위원회(이하 이 조에서 “인수위원회”라 한다)를 설치할 수 있다."⟩

/-- 제166조제1항. 설치 선언. -/
def «설치».«지방자치단체지방분쟁조정위원회» : Institution .localAutonomy :=
  ⟨"지방자치단체지방분쟁조정위원회", "제166조제1항", .required, "제165조제1항에 따른 분쟁의 조정과 제173조제1항에 따른 협의사항의 조정에 필요한 사항을 심의ㆍ의결하기 위하여 행정안전부에 지방자치단체중앙분쟁조정위원회(이하 “중앙분쟁조정위원회”라 한다)를, 시ㆍ도에 지방자치단체지방분쟁조정위원회(이하 “지방분쟁조정위원회”라 한다)를 둔다."⟩

/-- 제166조제1항. 설치 선언. -/
def «설치».«지방자치단체중앙분쟁조정위원회» : Institution .localAutonomy :=
  ⟨"지방자치단체중앙분쟁조정위원회", "제166조제1항", .required, "제165조제1항에 따른 분쟁의 조정과 제173조제1항에 따른 협의사항의 조정에 필요한 사항을 심의ㆍ의결하기 위하여 행정안전부에 지방자치단체중앙분쟁조정위원회(이하 “중앙분쟁조정위원회”라 한다)를, 시ㆍ도에 지방자치단체지방분쟁조정위원회(이하 “지방분쟁조정위원회”라 한다)를 둔다."⟩

/-- 제169조제1항. 설치 선언. -/
def «설치».«행정협의회» : Institution .localAutonomy :=
  ⟨"행정협의회", "제169조제1항", .optional, "지방자치단체는 2개 이상의 지방자치단체에 관련된 사무의 일부를 공동으로 처리하기 위하여 관계 지방자치단체 간의 행정협의회(이하 “협의회”라 한다)를 구성할 수 있다. 이 경우 지방자치단체의 장은 시ㆍ도가 구성원이면 행정안전부장관과 관계 중앙행정기관의 장에게, 시ㆍ군 또는 자치구가 구성원이면 시ㆍ도지사에게 이를 보고하여야 한다."⟩

/-- 제187조제1항. 설치 선언. -/
def «설치».«행정협의조정위원회» : Institution .localAutonomy :=
  ⟨"행정협의조정위원회", "제187조제1항", .required, "중앙행정기관의 장과 지방자치단체의 장이 사무를 처리할 때 의견을 달리하는 경우 이를 협의ㆍ조정하기 위하여 국무총리 소속으로 행정협의조정위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 지방자치단체의 종류. -/
inductive Upper where
  | specialCity | integratedSpecialCity | metropolitanCity | selfGoverningCity
  | province | selfGoverningProvince
  deriving Repr, DecidableEq
inductive Lower where
  | city | county | autonomousDistrict
  deriving Repr, DecidableEq

/-- 제3조제2항. 시·군·자치구를 둘 수 있는 관할 구역. -/
def jurisdiction : Lower → Upper → Bool
  | .city, .integratedSpecialCity | .city, .province | .city, .selfGoverningProvince => true
  | .county, .integratedSpecialCity | .county, .metropolitanCity
  | .county, .province | .county, .selfGoverningProvince => true
  | .autonomousDistrict, .specialCity | .autonomousDistrict, .integratedSpecialCity
  | .autonomousDistrict, .metropolitanCity => true
  | _, _ => false

/-- 제3조제3항. 자치구가 아닌 구를 둘 수 있는 시의 인구 요건. -/
abbrev districtPopulation (residents : Nat) : Prop := 500000 ≤ residents

/-- 제5조제3항. 관계 지방의회의 의견 청취. -/
abbrev councilOpinion (reorganization areaChange boundaryOnly nameChange referendum : Prop) : Prop :=
  (reorganization ∨ (areaChange ∧ ¬ boundaryOnly) ∨ nameChange) ∧ ¬ referendum

/-- 제5조제6항·제9항. 신청내용 공고 기간과 결정 통보 후 제소기간. -/
abbrev announcement (days : Nat) : Prop := 20 ≤ days
abbrev filingPeriod (daysAfterNotice : Nat) : Prop := daysAfterNotice ≤ 15

/-- 제10조제1항·제3항 본문. 시와 읍의 기본 설치기준. -/
abbrev ordinaryCity (mostlyUrban : Prop) (population : Nat) : Prop :=
  mostlyUrban ∧ 50000 ≤ population
abbrev ordinaryTown (mostlyUrban : Prop) (population : Nat) : Prop :=
  mostlyUrban ∧ 20000 ≤ population

/-- 제28조제1항. 조례의 사무 범위와 주민의 권리 제한ㆍ의무 부과ㆍ벌칙의 법률 위임 요건. -/
abbrev localOrdinance (localAffair withinLaw restrictsRights imposesDuty penalty
    statutoryDelegation : Prop) : Prop :=
  localAffair ∧ withinLaw ∧ ((restrictsRights ∨ imposesDuty ∨ penalty) → statutoryDelegation)

/-- 제28조제2항. 법령이 조례에 맡긴 사항을 그 하위 법령에서 제한하거나 직접 규정할 수 없다. -/
abbrev reservedToOrdinance (delegatedToOrdinance narrowedByLowerRule setByLowerRule : Prop) :=
  delegatedToOrdinance → ¬narrowedByLowerRule ∧ ¬setByLowerRule

/-- 제29조. 지방자치단체장의 권한에 속하는 사무와 법령 또는 조례의 범위. -/
abbrev executiveRule (withinCompetence withinApplicableLawAndOrdinances : Prop) : Prop :=
  withinCompetence ∧ withinApplicableLawAndOrdinances

/-- 제30조. 시ㆍ군ㆍ자치구의 조례ㆍ규칙에 적용하는 시ㆍ도 조례ㆍ규칙의 한계. -/
abbrev localLimit (municipal violatesProvincialRule : Prop) : Prop :=
  municipal → ¬violatesProvincialRule

/-- 제38조. 지방의회의원 선거. -/
abbrev councilElection (byResidents universal equal direct secret : Prop) : Prop :=
  byResidents ∧ universal ∧ equal ∧ direct ∧ secret

/-- 제39조. 지방의회의원 임기. -/
def councilTermYears : Nat := 4

/-- 제53조제1항. 매년 개최하는 정례회 횟수. -/
def annualRegularSessions : Nat := 2

/-- 제54조제1항. 총선거 후 최초 임시회의 소집 기한. -/
abbrev firstSession (daysSinceTermStart : Nat) : Prop := daysSinceTermStart ≤ 25

/-- 제55조. 단체장이 제출할 안건의 사전 공고. -/
abbrev noticeRequired (duringMeeting urgent : Prop) : Prop := ¬ (duringMeeting ∧ urgent)

/-- 제57조제1항·제3항. 지방의회 의장과 부의장 선거 및 임기. -/
abbrev officers (upperTier : Bool) (chairs deputies : Nat) (secretBallot : Prop) : Prop :=
  chairs = 1 ∧ deputies = (if upperTier then 2 else 1) ∧ secretBallot
def presidingTermYears : Nat := 2

/-- 제62조제1항·제2항. 의장·부의장에 대한 불신임 사유와 정족수. -/
abbrev noConfidence (violation nonperformance justified : Prop)
    (proposers : Nat) (v : Vote) : Prop :=
  (violation ∨ (nonperformance ∧ ¬ justified)) ∧ v.valid ∧ proposers ≤ v.total ∧
    v.total ≤ 4 * proposers ∧ majority v.yes v.total

/-- 제72조제1항. 의사정족수. -/
abbrev opening (total present : Nat) : Prop :=
  0 < total ∧ present ≤ total ∧ total ≤ 3 * present

/-- 제73조제1항·제2항. 일반 의결정족수와 가부동수 부결. -/
abbrev ordinaryVote (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present
abbrev tied (yes no : Nat) : Prop := yes = no

/-- 제75조제1항. 비공개 회의의 요건. -/
abbrev mayClose (proposers : Nat) (v : Vote) (chairFindsPublicOrderNeed : Prop) : Prop :=
  (v.valid ∧ 3 ≤ proposers ∧ proposers ≤ v.total ∧ twoThirds v.yes v.present) ∨
    chairFindsPublicOrderNeed

/-- 제108조. 지방자치단체장의 임기와 계속 재임 한도. -/
def executiveTermYears : Nat := 4
abbrev consecutiveTerms (termsIncludingCurrent : Nat) : Prop :=
  1 ≤ termsIncludingCurrent ∧ termsIncludingCurrent ≤ 3

/-- 제142조제1항부터 제3항까지. 회계연도 시작 전 예산안 제출·의결 기한과 동의. -/
abbrev budgetLeadTimes (upperTier : Bool) (submissionDays decisionDays : Nat) : Prop :=
  (if upperTier then 50 else 40) ≤ submissionDays ∧
    (if upperTier then 15 else 10) ≤ decisionDays
abbrev budgetChange (increase newExpense executiveConsent : Prop) : Prop :=
  increase ∨ newExpense → executiveConsent

end KoreanLaw.LocalAutonomy
