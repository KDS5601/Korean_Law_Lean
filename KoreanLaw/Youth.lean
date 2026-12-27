import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 청소년 기본법 -/

namespace KoreanLaw.Youth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .youth :=
  ⟨"청소년", "제3조제1호", "“청소년”이란 9세 이상 24세 이하인 사람을 말한다. 다만, 다른 법률에서 청소년에 대한 적용을 다르게 할 필요가 있는 경우에는 따로 정할 수 있다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«청소년육성» : LegalTerm .youth :=
  ⟨"청소년육성", "제3조제2호", "“청소년육성”이란 청소년활동을 지원하고 청소년의 복지를 증진하며 근로 청소년을 보호하는 한편, 사회 여건과 환경을 청소년에게 유익하도록 개선하고 청소년을 보호하여 청소년에 대한 교육을 보완함으로써 청소년의 균형 있는 성장을 돕는 것을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«청소년활동» : LegalTerm .youth :=
  ⟨"청소년활동", "제3조제3호", "“청소년활동”이란 청소년의 균형 있는 성장을 위하여 필요한 활동과 이러한 활동을 소재로 하는 수련활동ㆍ교류활동ㆍ문화활동 등 다양한 형태의 활동을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«청소년복지» : LegalTerm .youth :=
  ⟨"청소년복지", "제3조제4호", "“청소년복지”란 청소년이 정상적인 삶을 누릴 수 있는 기본적인 여건을 조성하고 조화롭게 성장ㆍ발달할 수 있도록 제공되는 사회적ㆍ경제적 지원을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«청소년보호» : LegalTerm .youth :=
  ⟨"청소년보호", "제3조제5호", "“청소년보호”란 청소년의 건전한 성장에 유해한 물질ㆍ물건ㆍ장소ㆍ행위 등 각종 청소년 유해 환경을 규제하거나 청소년의 접촉 또는 접근을 제한하는 것을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«청소년시설» : LegalTerm .youth :=
  ⟨"청소년시설", "제3조제6호", "“청소년시설”이란 청소년활동ㆍ청소년복지 및 청소년보호에 제공되는 시설을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«청소년지도자» : LegalTerm .youth :=
  ⟨"청소년지도자", "제3조제7호", "“청소년지도자”란 다음 각 목의 사람을 말한다.\n가. 제21조에 따른 청소년지도사\n나. 제22조에 따른 청소년상담사\n다. 청소년시설, 청소년단체 및 청소년 관련 기관에서 청소년육성에 필요한 업무에 종사하는 사람"⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«청소년단체» : LegalTerm .youth :=
  ⟨"청소년단체", "제3조제8호", "“청소년단체”란 청소년육성을 주된 목적으로 설립된 법인이나 대통령령으로 정하는 단체를 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«청소년정책위원회» : Institution .youth :=
  ⟨"청소년정책위원회", "제10조제1항", .required, "청소년정책에 관한 주요 사항을 심의ㆍ조정하기 위하여 성평등가족부에 청소년정책위원회를 둔다."⟩

/-- 제10조제6항. 설치 선언. -/
def «설치».«청소년정책실무위원회» : Institution .youth :=
  ⟨"청소년정책실무위원회", "제10조제6항", .required, "청소년정책위원회에서 심의ㆍ조정할 사항을 미리 검토하거나 위임된 사항을 처리하는 등 청소년정책위원회의 운영을 지원하기 위하여 청소년정책위원회에 청소년정책실무위원회를 둔다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«지방청소년정책위원회» : Institution .youth :=
  ⟨"지방청소년정책위원회", "제11조제1항", .qualified, "지방자치단체의 청소년정책에 관한 주요 사항을 심의하기 위하여 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 및 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)의 소속으로 지방청소년정책위원회를 둔다. 다만, 지방청소년정책위원회의 기능을 담당하기에 적합한 다른 위원회가 있는 경우에는 해당 지방자치단체의 조례로 정하는 바에 따라 그 위원회가 지방청소년정책위원회의 기능을 대신하거나 지방청소년정책위원회의 기능을 포함하여 운영할 수 있다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«한국청소년단체협의회» : Institution .youth :=
  ⟨"한국청소년단체협의회", "제40조제1항", .optional, "청소년단체는 청소년육성을 위한 다음 각 호의 활동을 하기 위하여 성평등가족부장관의 인가를 받아 한국청소년단체협의회를 설립할 수 있다.\n1. 회원단체의 사업과 활동에 대한 협조ㆍ지원\n2. 청소년지도자의 연수와 권익 증진\n3. 청소년 관련 분야의 국제기구활동\n4. 외국 청소년단체와의 교류 및 지원\n5. 남ㆍ북청소년 및 해외교포청소년과의 교류ㆍ지원\n6. 청소년활동에 관한 조사ㆍ연구ㆍ지원\n7. 청소년 관련 도서 출판 및 정보 지원\n8. 청소년육성을 위한 홍보 및 실천 운동\n9. 제41조에 따른 지방청소년단체협의회에 대한 협조 및 지원\n10. 그 밖에 청소년육성을 위하여 필요한 사업"⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«지방청소년단체협의회» : Institution .youth :=
  ⟨"지방청소년단체협의회", "제41조제1항", .optional, "특정지역을 활동 범위로 하는 청소년단체는 청소년육성을 위하여 그 지역을 관할하는 시ㆍ도의 조례로 정하는 바에 따라 시ㆍ도지사의 인가를 받아 지방청소년단체협의회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1호. 다른 법률에서 별도로 정할 수 있는 범위와 구분한 기본 연령. -/
abbrev youth (age : Nat) : Prop := 9 ≤ age ∧ age ≤ 24

/-- 제5조의2제3항. 청소년 관련 정책 수립 절차에서 보장할 사항. -/
abbrev policyParticipation (participationGuaranteed viewsCollected : Prop) : Prop :=
  participationGuaranteed ∨ viewsCollected

/-- 제8조의2제2항. 근로 청소년의 권익보호에 필요한 국가와 지방자치단체의 조치. -/
abbrev laborRights (education counseling publicity : Prop) : Prop :=
  education ∧ counseling ∧ publicity

/-- 제10조제3항. 위원장 포함 정원과 제4항제15호 전문가ㆍ제16호 청소년의 각각의 최소 비율.
두 위촉 구분의 인원은 각 호에 따라 따로 센다. -/
abbrev committee (chairs total experts youths : Nat) : Prop :=
  chairs = 1 ∧ chairs + experts + youths ≤ total ∧ total ≤ 30 ∧
    total ≤ 5 * experts ∧ total ≤ 5 * youths

/-- 제10조제5항. 제4항제15호부터 제17호까지 위촉위원의 임기. -/
def appointedTermYears : Nat := 2

/-- 제11조제1항. 지방청소년정책위원회 설치 또는 조례에 따른 적합한 위원회의 대행ㆍ통합 운영. -/
abbrev localCommittee (established suitable ordinance substitutes incorporates : Prop) : Prop :=
  established ∨ (suitable ∧ ordinance ∧ (substitutes ∨ incorporates))

/-- 제13조제1항. 청소년육성 기본계획 수립의 주기와 협의 후 심의 절차. -/
abbrev basicPlan (intervalYears : Nat) (reviewAfterConsultation : Prop) : Prop :=
  intervalYears = 5 ∧ reviewAfterConsultation

/-- 제14조제2항. 매년 성평등가족부장관에게 제출할 두 자료. -/
abbrev yearlySubmission (nextPlan previousResults : Prop) : Prop :=
  nextPlan ∧ previousResults

/-- 제15조의2제1항. 청소년 실태조사 주기와 결과 공표. -/
abbrev survey (intervalYears : Nat) (published : Prop) : Prop :=
  intervalYears = 3 ∧ published

/-- 제15조의2제2항. 실태조사 자료 제출 또는 의견 진술 요청에 대한 협조. -/
abbrev cooperation (dataRequest opinionRequest goodCause cooperated : Prop) : Prop :=
  (dataRequest ∨ opinionRequest) ∧ ¬ goodCause → cooperated

/-- 제16조. 매년 청소년의 달. -/
def youthMonth : Nat := 5

/-- 제21조의2제1항. 청소년지도사 자격의 필수 취소 사유. -/
abbrev mustRevoke (disqualified fraud lent transferred : Prop) : Prop :=
  disqualified ∨ fraud ∨ lent ∨ transferred

/-- 제21조의2제2항. 청소년지도사 자격 취소 전 청문. -/
abbrev revocationHearing (intendsRevocation hearing : Prop) : Prop :=
  intendsRevocation → hearing

/-- 제21조의3. 부정행위 처분을 받은 날부터 3년간의 검정 응시 제한. -/
abbrev examBar (sanctionedForCheating : Prop) (elapsedYears : Nat) : Prop :=
  sanctionedForCheating ∧ elapsedYears < 3

/-- 제24조의2제2항. 해당 시설 등 운영자가 보수교육을 이유로 하는 불리한 처우의 금지. -/
abbrev trainingProtection (attendsTraining disadvantagedForTraining : Prop) : Prop :=
  attendsTraining → ¬ disadvantagedForTraining

/-- 제28조의2제2항제3호다목. 해당 위반으로 벌금형이 확정된 경우의 금액(원)과 기간 기준.
집행유예를 포함하며 제4호에 따른 별도 결격사유는 따로 판단한다. -/
abbrev fineBar (listedViolation : Prop) (won yearsSinceFinal : Nat) : Prop :=
  listedViolation ∧ 1000000 ≤ won ∧ yearsSinceFinal < 5

/-- 제30조제1항. 청소년단체가 할 수 있는 수익사업의 요건. -/
abbrev revenueBusiness (inCharter relatedToYouthDevelopment : Prop) : Prop :=
  inCharter ∧ relatedToYouthDevelopment

/-- 제52조의2제2항. 각 호의 기관장ㆍ종사자가 직무상 위반 사실을 알게 된 경우의 신고 의무. -/
abbrev laborReport (listedStaff learnedOnDuty toMinister toLaborInspector : Prop) : Prop :=
  listedStaff ∧ learnedOnDuty → toMinister ∨ toLaborInspector

/-- 제52조의2제3항. 신고인을 식별할 수 있는 정보의 전달ㆍ공개ㆍ보도 금지. -/
abbrev reporterProtection (identifyingInformation shared disclosed published : Prop) : Prop :=
  identifyingInformation → ¬ (shared ∨ disclosed ∨ published)

/-- 제54조제2항. 기금 출연자의 용도 지정 시 특정 단체나 개인 지원 금지. -/
abbrev earmarking (specifiesPurpose particularGroup particularPerson : Prop) : Prop :=
  specifiesPurpose → ¬ (particularGroup ∨ particularPerson)

/-- 제64조의2. 두 벌칙 사유 중 하나에 해당하는지 판정한다. -/
abbrev penaltyGround (certificateOffense reporterDisclosure : Prop) : Prop :=
  certificateOffense ∨ reporterDisclosure

/-- 제65조. 제64조의 업무상 위반에 관한 양벌규정의 주의ㆍ감독 단서. -/
abbrev employerFine (workViolation dueCare supervision fined : Prop) : Prop :=
  workViolation ∧ ¬ (dueCare ∧ supervision) → fined

/-- 제66조제1항. 제1호의 보고ㆍ검사 위반 또는 제2호의 제61조 위반 시 과태료 상한(원). -/
abbrev fine (missedReport refused obstructed evaded violated61 : Prop) (won : Nat) : Prop :=
  missedReport ∨ refused ∨ obstructed ∨ evaded ∨ violated61 → won ≤ 5000000

end KoreanLaw.Youth
