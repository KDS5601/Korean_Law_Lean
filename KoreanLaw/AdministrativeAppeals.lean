import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 행정심판법 -/

namespace KoreanLaw.AdministrativeAppeals

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«처분» : LegalTerm .administrativeAppeals :=
  ⟨"처분", "제2조제1호", "“처분”이란 행정청이 행하는 구체적 사실에 관한 법집행으로서의 공권력의 행사 또는 그 거부, 그 밖에 이에 준하는 행정작용을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«부작위» : LegalTerm .administrativeAppeals :=
  ⟨"부작위", "제2조제2호", "“부작위”란 행정청이 당사자의 신청에 대하여 상당한 기간 내에 일정한 처분을 하여야 할 법률상 의무가 있는데도 처분을 하지 아니하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재결» : LegalTerm .administrativeAppeals :=
  ⟨"재결", "제2조제3호", "“재결(裁決)”이란 행정심판의 청구에 대하여 제6조에 따른 행정심판위원회가 행하는 판단을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«행정청» : LegalTerm .administrativeAppeals :=
  ⟨"행정청", "제2조제4호", "“행정청”이란 행정에 관한 의사를 결정하여 표시하는 국가 또는 지방자치단체의 기관, 그 밖에 법령 또는 자치법규에 따라 행정권한을 가지고 있거나 위탁을 받은 공공단체나 그 기관 또는 사인(私人)을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«행정심판위원회_제6조제1항» : Institution .administrativeAppeals :=
  ⟨"행정심판위원회", "제6조제1항", .jurisdiction, "다음 각 호의 행정청 또는 그 소속 행정청(행정기관의 계층구조와 관계없이 그 감독을 받거나 위탁을 받은 모든 행정청을 말하되, 위탁을 받은 행정청은 그 위탁받은 사무에 관하여는 위탁한 행정청의 소속 행정청으로 본다. 이하 같다)의 처분 또는 부작위에 대한 행정심판의 청구(이하 “심판청구”라 한다)에 대하여는 다음 각 호의 행정청에 두는 행정심판위원회에서 심리ㆍ재결한다.\n1. 감사원, 국가정보원장, 그 밖에 대통령령으로 정하는 대통령 소속기관의 장\n2. 국회사무총장ㆍ법원행정처장ㆍ헌법재판소사무처장 및 중앙선거관리위원회사무총장\n3. 국가인권위원회, 그 밖에 지위ㆍ성격의 독립성과 특수성 등이 인정되어 대통령령으로 정하는 행정청"⟩

/-- 제6조제2항. 설치 선언. -/
def «설치».«중앙행정심판위원회» : Institution .administrativeAppeals :=
  ⟨"중앙행정심판위원회", "제6조제2항", .jurisdiction, "다음 각 호의 행정청의 처분 또는 부작위에 대한 심판청구에 대하여는 「부패방지 및 국민권익위원회의 설치와 운영에 관한 법률」에 따른 국민권익위원회(이하 “국민권익위원회”라 한다)에 두는 중앙행정심판위원회에서 심리ㆍ재결한다.\n1. 제1항에 따른 행정청 외의 국가행정기관의 장 또는 그 소속 행정청\n2. 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도의 교육감을 포함한다. 이하 “시ㆍ도지사”라 한다) 또는 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)의 의회(의장, 위원회의 위원장, 사무처장 등 의회 소속 모든 행정청을 포함한다)\n3. 「지방자치법」에 따른 지방자치단체조합 등 관계 법률에 따라 국가ㆍ지방자치단체ㆍ공공법인 등이 공동으로 설립한 행정청. 다만, 제3항제3호에 해당하는 행정청은 제외한다."⟩

/-- 제6조제3항. 설치 선언. -/
def «설치».«행정심판위원회_제6조제3항» : Institution .administrativeAppeals :=
  ⟨"행정심판위원회", "제6조제3항", .jurisdiction, "다음 각 호의 행정청의 처분 또는 부작위에 대한 심판청구에 대하여는 시ㆍ도지사 소속으로 두는 행정심판위원회에서 심리ㆍ재결한다.\n1. 시ㆍ도 소속 행정청\n2. 시ㆍ도의 관할구역에 있는 시ㆍ군ㆍ자치구의 장, 소속 행정청 또는 시ㆍ군ㆍ자치구의 의회(의장, 위원회의 위원장, 사무국장, 사무과장 등 의회 소속 모든 행정청을 포함한다)\n3. 시ㆍ도의 관할구역에 있는 둘 이상의 지방자치단체(시ㆍ군ㆍ자치구를 말한다)ㆍ공공법인 등이 공동으로 설립한 행정청"⟩

/-- 제6조제4항. 설치 선언. -/
def «설치».«행정심판위원회_제6조제4항» : Institution .administrativeAppeals :=
  ⟨"행정심판위원회", "제6조제4항", .jurisdiction, "제2항제1호에도 불구하고 대통령령으로 정하는 국가행정기관 소속 특별지방행정기관의 장의 처분 또는 부작위에 대한 심판청구에 대하여는 해당 행정청의 직근 상급행정기관에 두는 행정심판위원회에서 심리ㆍ재결한다."⟩

/-- 제8조제6항. 설치 선언. -/
def «설치».«소위원회» : Institution .administrativeAppeals :=
  ⟨"소위원회", "제8조제6항", .optional, "중앙행정심판위원회는 심판청구사건(이하 “사건”이라 한다) 중 「도로교통법」에 따른 자동차운전면허 행정처분에 관한 사건(소위원회가 중앙행정심판위원회에서 심리ㆍ의결하도록 결정한 사건은 제외한다)을 심리ㆍ의결하게 하기 위하여 4명의 위원으로 구성하는 소위원회를 둘 수 있다."⟩

/-- 제8조제8항. 설치 선언. -/
def «설치».«전문위원회» : Institution .administrativeAppeals :=
  ⟨"전문위원회", "제8조제8항", .optional, "중앙행정심판위원회는 위원장이 지정하는 사건을 미리 검토하도록 필요한 경우에는 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1호. 처분은 공권력의 행사·거부 또는 이에 준하는 행정작용이다. -/
def «처분» («구체적사실에관한행정청의법집행» «공권력행사» «거부» «준하는행정작용» : Prop) : Prop :=
  («구체적사실에관한행정청의법집행» ∧ («공권력행사» ∨ «거부»)) ∨ «준하는행정작용»

/-- 제2조제2호. 부작위의 요건. -/
def «부작위» («당사자의신청» «상당한기간내처분할법률상의무» «처분함» : Prop) : Prop :=
  «당사자의신청» ∧ «상당한기간내처분할법률상의무» ∧ ¬«처분함»

/-- 제2조제4호. 행정청의 두 범주. -/
def «행정청» («국가또는지자체기관» «행정의사결정및표시» «공공단체또는그기관또는사인»
    «법령또는자치법규상권한» «위탁받은권한» : Prop) : Prop :=
  («국가또는지자체기관» ∧ «행정의사결정및표시») ∨
    («공공단체또는그기관또는사인» ∧ («법령또는자치법규상권한» ∨ «위탁받은권한»))

/-- 제3조제2항. 대통령의 처분 또는 부작위에 관한 청구 제한. -/
abbrev presidentialBar (presidentialActOrOmission allowedByOtherLaw : Prop) :=
  presidentialActOrOmission ∧ ¬ allowedByOtherLaw

/-- 제5조. 행정심판의 종류. -/
inductive Appeal where
  | revocation | declarationOfNullityEtc | performanceOfDuty
  deriving Repr, DecidableEq

/-- 제6조제1항제1호부터 제3호까지. 자체 위원회를 두는 행정청.
기관은 대통령령 지정 기관과 지역별 설치청을 구별하는 식별자이다. -/
inductive «자체설치청» («기관» : Type) where
  | «감사원» | «국가정보원장» | «대통령령지정대통령소속기관장» («기관장» : «기관»)
  | «국회사무총장» | «법원행정처장» | «헌법재판소사무처장» | «중앙선거관리위원회사무총장»
  | «국가인권위원회» | «대통령령지정독립행정청» («행정청» : «기관»)
  deriving Repr, DecidableEq

/-- 제6조제1항. 계층과 무관하게 감독을 받거나 해당 사무를 위탁받은 경우이다. -/
def «소속행정청» («감독받음» «위탁받음» «해당위탁사무» : Prop) : Prop :=
  «감독받음» ∨ («위탁받음» ∧ «해당위탁사무»)

/-- 제6조제1항부터 제4항까지. 위원회의 종류와 소속을 함께 선언한다. -/
inductive «행정심판위원회» («기관» : Type) where
  | «자체» («설치청» : «자체설치청» «기관»)
  | «중앙행정심판위원회»
  | «시도» («시도지사» : «기관»)
  | «직근상급» («상급행정기관» : «기관»)
  deriving Repr, DecidableEq

/-- 제6조. 위원회별 설치 근거 선언을 참조한다. -/
def «행정심판위원회».«설치근거» {«기관» : Type} :
    «행정심판위원회» «기관» → Institution .administrativeAppeals
  | .«자체» _ => «설치».«행정심판위원회_제6조제1항»
  | .«중앙행정심판위원회» => «설치».«중앙행정심판위원회»
  | .«시도» _ => «설치».«행정심판위원회_제6조제3항»
  | .«직근상급» _ => «설치».«행정심판위원회_제6조제4항»

/-- 제6조. 설치기관은 심판 대상인 처분청과 구분한다. -/
inductive «설치기관» («기관» : Type) where
  | «제1항행정청» («설치청» : «자체설치청» «기관»)
  | «국민권익위원회»
  | «시도지사» («지사» : «기관»)
  | «직근상급행정기관» («상급청» : «기관»)
  deriving Repr, DecidableEq

/-- 제6조. 위원회별 설치기관. -/
def «행정심판위원회».«소속» {«기관» : Type} : «행정심판위원회» «기관» → «설치기관» «기관»
  | .«자체» «청» => .«제1항행정청» «청»
  | .«중앙행정심판위원회» => .«국민권익위원회»
  | .«시도» «지사» => .«시도지사» «지사»
  | .«직근상급» «상급청» => .«직근상급행정기관» «상급청»

/-- 제6조. 처분 또는 부작위를 한 행정청을 법정 요건에 따라 분류한 입력.
제2항제1호에서 제1항의 기관을 먼저 제외한다. 제4항의 지정 여부와
제3항제3호에 해당하는 공동설립 여부는 외부 사실로 입력한다. -/
inductive «처분청구분» («기관» : Type) where
  | «자체설치청또는그소속» («설치청» : «자체설치청» «기관»)
  | «그밖의국가기관장또는그소속» («제4항해당시직근상급청» : Option «기관»)
  | «시도지사또는시도의회»  -- 교육감과 의회 소속 행정청 포함
  | «공동설립행정청» («제3항제3호해당시시도지사» : Option «기관»)
  | «시도소속» («시도지사» : «기관»)
  | «시군구장또는그소속이나의회» («시도지사» : «기관»)
  deriving Repr, DecidableEq

/-- 제6조제1항부터 제4항까지. 심리·재결할 위원회.
제2항제3호 단서와 제4항의 특례에 해당하면 중앙위원회 관할에서 제외한다. -/
def «관할» {«기관» : Type} : «처분청구분» «기관» → «행정심판위원회» «기관»
  | .«자체설치청또는그소속» «청» => .«자체» «청»
  | .«그밖의국가기관장또는그소속» none | .«시도지사또는시도의회»
  | .«공동설립행정청» none => .«중앙행정심판위원회»
  | .«시도소속» «지사» | .«시군구장또는그소속이나의회» «지사»
  | .«공동설립행정청» (some «지사») => .«시도» «지사»
  | .«그밖의국가기관장또는그소속» (some «상급청») => .«직근상급» «상급청»

/-- 제2조제3호. 제6조에 따른 위원회의 행정심판청구에 관한 판단.
관할의 적합성과 재결의 효력은 별도로 판단한다. -/
structure «재결» («기관» «판단» : Type) where
  «위원회» : «행정심판위원회» «기관»
  «심판청구에대한판단» : «판단»

/-- 제7조제1항. 위원장 한 명을 포함한 위원 수. -/
abbrev committee (members chairs : Nat) := chairs = 1 ∧ chairs ≤ members ∧ members ≤ 50

/-- 제7조제5항. 위원장을 제외한 지정위원 수. 단서에 따른 근거가 있을 때만 6명 구성이 가능하다. -/
abbrev meetingSize (exceptionAuthorized : Prop) (designated : Nat) : Prop :=
  designated = 8 ∨ (exceptionAuthorized ∧ designated = 6)

/-- 제7조제5항. 지정위원 중 위촉위원의 하한. 위원장이 공무원이 아닌 경우를 구별한다. -/
abbrev meetingComposition (exceptionAuthorized : Prop) (nonOfficialChair : Bool)
    (designated appointed : Nat) : Prop :=
  meetingSize exceptionAuthorized designated ∧ appointed ≤ designated ∧
    (if designated = 8 then (if nonOfficialChair then 5 else 6)
     else (if nonOfficialChair then 4 else 5)) ≤ appointed

/-- 제8조제1항. 중앙행정심판위원회는 제7조의 50명 제한에서 제외한다. -/
def «구성요건» {«기관» : Type} («위원회» : «행정심판위원회» «기관»)
    («위원수» «위원장수» «상임위원수» : Nat) : Prop :=
  «상임위원수» ≤ «위원수» ∧ match «위원회» with
  | .«중앙행정심판위원회» => «위원장수» = 1 ∧ «위원장수» ≤ «위원수» ∧ «위원수» ≤ 70 ∧ «상임위원수» ≤ 4
  | _ => committee «위원수» «위원장수»

/-- 제9조제2항. 중앙행정심판위원회 임명직 상임위원 임기와 연임. -/
abbrev standingMember (years renewals : Nat) := years = 3 ∧ renewals ≤ 1

/-- 제15조제1항. 공동 청구 시 선정대표자를 두는 경우의 인원. -/
abbrev representatives (count : Nat) := 1 ≤ count ∧ count ≤ 3

/-- 제24조제1항. 심판청구서 등을 받은 후 위원회 송부 기간의 기본 일수. -/
def forwardingDays : Nat := 10

/-- 제27조제1항. 처분이 있음을 알게 된 날부터의 일반 청구기간. -/
def filingDays : Nat := 90

/-- 제30조제1항. 심판청구 자체는 처분의 효력·집행·절차의 속행에 영향을 주지 않는다. -/
abbrev filingAlone (altersEffect altersExecution altersContinuation : Prop) :=
  ¬ altersEffect ∧ ¬ altersExecution ∧ ¬ altersContinuation

/-- 제42조제1항. 심판청구 취하의 시기와 서면 요건. -/
abbrev withdrawal (beforeResolution written : Prop) := beforeResolution ∧ written

/-- 제45조. 재결의 기본 기한과 부득이한 사정이 있는 경우 위원장의 직권 연장. -/
def decisionDays (extended : Bool) := if extended then 60 + 30 else 60
abbrev extensionNotice (extended : Prop) (daysBeforeEnd : Nat) := extended → 7 ≤ daysBeforeEnd

/-- 제47조. 심판대상 밖의 재결 및 청구인에게 불리한 변경 금지. -/
abbrev limits (outsideSubject worseForClaimant : Prop) := ¬ outsideSubject ∧ ¬ worseForClaimant

/-- 제48조제2항. 청구인에게 송달된 때 재결의 효력 발생. -/
abbrev effect (servedOnClaimant takesEffect : Prop) := servedOnClaimant → takesEffect

/-- 제51조. 이미 재결이 있는 경우의 재청구 제한. -/
abbrev repeatBar (decided sameDecision sameActOrOmission : Prop) :=
  decided ∧ (sameDecision ∨ sameActOrOmission)

/-- 제59조제1항. 근거 부재ㆍ상위 법령 위배ㆍ과도한 부담 등으로 크게 불합리한 명령 등에 대한
중앙행정심판위원회의 시정 요청 권한과 요청 시 법제처장 통보 의무. -/
abbrev correctionRequest (hearingOrDeciding basisOfActionOrOmission seriouslyUnreasonable
    mayRequest requested notifiedMinisterOfLegislation : Prop) : Prop :=
  (hearingOrDeciding ∧ basisOfActionOrOmission ∧ seriouslyUnreasonable → mayRequest) ∧
    (requested → notifiedMinisterOfLegislation)

end KoreanLaw.AdministrativeAppeals
