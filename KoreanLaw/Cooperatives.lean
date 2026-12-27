import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 협동조합 기본법 -/

namespace KoreanLaw.Cooperatives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«협동조합» : LegalTerm .cooperatives :=
  ⟨"협동조합", "제2조제1호", "\"협동조합\"이란 재화 또는 용역의 구매ㆍ생산ㆍ판매ㆍ제공 등을 협동으로 영위함으로써 조합원의 권익을 향상하고 지역 사회에 공헌하고자 하는 사업조직을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«협동조합연합회» : LegalTerm .cooperatives :=
  ⟨"협동조합연합회", "제2조제2호", "\"협동조합연합회\"란 협동조합의 공동이익을 도모하기 위하여 제1호에 따라 설립된 협동조합의 연합회를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사회적협동조합» : LegalTerm .cooperatives :=
  ⟨"사회적협동조합", "제2조제3호", "\"사회적협동조합\"이란 제1호의 협동조합 중 지역주민들의 권익ㆍ복리 증진과 관련된 사업을 수행하거나 취약계층에게 사회서비스 또는 일자리를 제공하는 등 영리를 목적으로 하지 아니하는 협동조합을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사회적협동조합연합회» : LegalTerm .cooperatives :=
  ⟨"사회적협동조합연합회", "제2조제4호", "\"사회적협동조합연합회\"란 사회적협동조합의 공동이익을 도모하기 위하여 제3호에 따라 설립된 사회적협동조합의 연합회를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«이종협동조합연합회» : LegalTerm .cooperatives :=
  ⟨"이종협동조합연합회", "제2조제5호", "\"이종(異種)협동조합연합회\"란 이 법 또는 다른 법률에 따른 협동조합이 공동이익을 도모하기 위하여 설립한 연합회를 말한다."⟩

/-- 제11조의2제1항. 설치 선언. -/
def «설치».«협동조합정책심의위원회» : Institution .cooperatives :=
  ⟨"협동조합정책심의위원회", "제11조의2제1항", .required, "협동조합의 정책에 관한 주요 사항을 심의하기 위하여 기획예산처장관 소속으로 협동조합정책심의위원회(이하 \"심의회\"라 한다)를 둔다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«선거관리위원회» : Institution .cooperatives :=
  ⟨"선거관리위원회", "제38조제1항", .optional, "협동조합은 임원 및 대의원 선거를 공정하게 관리하기 위하여 선거관리위원회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 일반 협동조합 등의 법인격. -/
abbrev legalPerson (coop federation mixedUnderFirst mixedUnderSecond corporateStatus : Prop) : Prop :=
  (coop ∨ federation ∨ (mixedUnderFirst ∧ ¬mixedUnderSecond)) → corporateStatus

/-- 제4조제2항. 사회적협동조합 등의 비영리법인격. -/
abbrev nonprofit (socialCoop socialFederation mixedUnderSecond nonprofitCorporation : Prop) : Prop :=
  (socialCoop ∨ socialFederation ∨ mixedUnderSecond) → nonprofitCorporation

/-- 제6조제2항. 설립ㆍ소유ㆍ운영의 원칙. -/
abbrev principles (voluntaryFormation jointOwnership democraticManagement : Prop) : Prop :=
  voluntaryFormation ∧ jointOwnership ∧ democraticManagement

/-- 제6조제3항. 투기와 일부 조합원만을 위한 사업 금지. -/
abbrev prohibitions (speculative benefitsOnlySomeMembers : Prop) : Prop :=
  ¬speculative ∧ ¬benefitsOnlySomeMembers

/-- 제9조제1항. 공직선거 관여 금지. -/
abbrev elections (supportsParty opposesParty promotesCandidate defeatsCandidate : Prop) : Prop :=
  ¬(supportsParty ∨ opposesParty ∨ promotesCandidate ∨ defeatsCandidate)

/-- 제11조제1항. 협동조합에 관한 정책의 주기 중 ‘3년마다’. -/
def intervalYears11p1 : Nat := 3

/-- 제11조제7항. 협동조합에 관한 정책의 주기 중 ‘2년마다’. -/
def intervalYears11p7 : Nat := 2

/-- 제12조제1항. 협동조합의 날. -/
abbrev cooperativeDay (saturday : Prop) (month day : Nat) : Prop :=
  month = 7 ∧ saturday ∧ 1 ≤ day ∧ day ≤ 7

/-- 제15조제1항. 설립 시 발기인 수와 정관ㆍ총회ㆍ신고. -/
abbrev formation (charter adoptedAtFoundingMeeting reportedToCompetentGovernor : Prop) (eligibleFounders : Nat) : Prop :=
  5 ≤ eligibleFounders ∧ charter ∧ adoptedAtFoundingMeeting ∧ reportedToCompetentGovernor

/-- 제15조제2항. 설립신고 등의 수치 요건 ‘20일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop := days ≤ 20

/-- 제15조제4항. 창립총회 의결에서 총원은 개의 전 설립동의서 제출자 수. -/
abbrev foundingVote (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ twoThirds v.yes v.present

/-- 제16조제1항. 정관 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems16p1
    (item1 : Prop) -- 목적
    (item2 : Prop) -- 명칭 및 주된 사무소의 소재지
    (item3 : Prop) -- 조합원 및 대리인의 자격
    (item4 : Prop) -- 조합원의 가입, 탈퇴 및 제명에 관한 사항
    (item5 : Prop) -- 출자 1좌의 금액과 납입 방법 및 시기, 조합원의 출자좌수 한도
    (item6 : Prop) -- 우선출자에 관한 사항
    (item7 : Prop) -- 조합원의 권리와 의무에 관한 사항
    (item8 : Prop) -- 잉여금과 손실금의 처리에 관한 사항
    (item9 : Prop) -- 적립금의 적립방법 및 사용에 관한 사항
    (item10 : Prop) -- 사업의 범위 및 회계에 관한 사항
    (item11 : Prop) -- 기관 및 임원에 관한 사항
    (item12 : Prop) -- 공고의 방법에 관한 사항
    (item13 : Prop) -- 해산에 관한 사항
    (item14 : Prop) -- 출자금의 양도에 관한 사항
    (item15 : Prop) -- 그 밖에 총회ㆍ이사회의 운영 등에 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11
    ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제19조제1항. 설립등기와 성립. -/
abbrev incorporation (registeredAtMainOffice incorporated : Prop) : Prop :=
  registeredAtMainOffice → incorporated

/-- 제22조제1항. 조합원별 최소 출자좌수. -/
abbrev minimumContribution (shares : Nat) : Prop := 1 ≤ shares

/-- 제22조제2항. 조합원 1인의 출자좌수 상한. -/
abbrev shareLimit (individual total : Nat) : Prop := 100 * individual ≤ 30 * total

/-- 제22조제3항. 출자금에 대한 질권 금지. -/
abbrev pledge (paidContribution pledged : Prop) : Prop := paidContribution → ¬pledged

/-- 제23조제1항. 출자좌수와 무관한 조합원의 의결권과 선거권. -/
abbrev oneMemberOneVote (member : Prop) (votingRights electoralRights : Nat) : Prop :=
  member → votingRights = 1 ∧ electoralRights = 1

/-- 제24조제2항. 탈퇴 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p2
    (item1 : Prop) -- 조합원의 자격이 없는 경우
    (item2 : Prop) -- 사망한 경우
    (item4 : Prop) -- 성년후견개시의 심판을 받은 경우
    (item5 : Prop) -- 조합원인 법인이 해산한 경우
    (item6 : Prop) -- 그 밖에 정관으로 정하는 사유에 해당하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제1항. 제명 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem25p1
    (item1 : Prop) -- 정관으로 정한 기간 이상 협동조합의 사업을 이용하지 아니한 경우
    (item2 : Prop) -- 출자 및 경비의 납입 등 협동조합에 대한 의무를 이행하지 아니한 경우
    (item3 : Prop) -- 그 밖에 정관으로 정하는 사유에 해당하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 제명의 수치 요건 ‘10일 전까지’. -/
abbrev bound25p2 (days : Nat) : Prop := days ≥ 10

/-- 제28조제5항. 총회의 수치 요건 ‘7일 전까지’. -/
abbrev bound28p5 (days : Nat) : Prop := days ≥ 7

/-- 제29조제2항. 제1항제1호ㆍ제7호ㆍ제8호ㆍ제8호의2ㆍ제9호의 의결 구분. -/
abbrev specialMatter (item1 item7 item8 item8a2 item9 : Prop) : Prop :=
  item1 ∨ item7 ∨ item8 ∨ item8a2 ∨ item9

/-- 제29조제2항. 총회 의결 정족수. -/
abbrev assemblyVote (v : Vote) (special : Prop) : Prop :=
  v.valid ∧ majority v.present v.total ∧
  ((special ∧ twoThirds v.yes v.present) ∨ (¬special ∧ majority v.yes v.present))

/-- 제30조제1항. 총회 의사록 작성. -/
abbrev minutes (generalMeeting minutesPrepared : Prop) : Prop :=
  generalMeeting → minutesPrepared

/-- 제30조제2항. 총회의 의사록의 수치 요건 ‘3인 이상’. -/
abbrev bound30p2 (persons : Nat) : Prop := persons ≥ 3

/-- 제32조제5항. 이사회의 수치 요건 ‘10인 미만’. -/
abbrev bound32p5 (persons : Nat) : Prop := persons < 10

/-- 제34조제1항. 임원의 수치 요건 ‘3명 이상’. -/
abbrev bound34p1n1 (persons : Nat) : Prop := persons ≥ 3

/-- 제34조제1항. 임원의 수치 요건 ‘1명 이상’. -/
abbrev bound34p1n2 (persons : Nat) : Prop := persons ≥ 1

/-- 제35조제1항. 정관으로 정하는 임원의 임기. -/
abbrev officerTerm (setByCharter : Prop) (years : Nat) : Prop := setByCharter ∧ years ≤ 4

/-- 제35조제2항. 이사장의 연임 상한. -/
abbrev reappointments (chair : Prop) (consecutiveRenewals : Nat) : Prop :=
  chair → consecutiveRenewals ≤ 2

/-- 제36조제1항. 임원 등의 결격사유 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem36p1
    (item1 : Prop) -- 피성년후견인
    (item3 : Prop) -- 파산선고를 받고 복권되지 아니한 사람
    (item4 : Prop) -- 금고 이상의 실형을 선고받고 그 집행이 끝나거나(집행이 끝난 것으로 보는 경우를 포함한다) 집행이 면제된 날부터 3년이 지나지 아니한 사람
    (item5 : Prop) -- 금고 이상의 형의 집행유예를 선고받고 그 유예기간 중에 있는 사람
    (item6 : Prop) -- 금고 이상의 형의 선고유예를 받고 그 선고유예기간 중에 있는 사람
    (item6a2 : Prop) -- 「형법」 제303조 또는 「성폭력범죄의 처벌 등에 관한 특례법」 제10조에 규정된 죄를 범한 사람으로서 300만원 이상의 벌금형을 선고받고 그 형이 확정된 후 2년이 지나지 아니한 사람
    (item7 : Prop) -- 법원의 판결 또는 다른 법률에 따라 자격이 상실 또는 정지된 사람
    : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6a2 ∨ item7

/-- 제37조제1항. 선거운동의 제한 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem37p1
    (item1 : Prop) -- 조합원(협동조합에 가입신청을 한 자를 포함한다. 이하 이 조에서 같다)이나 그 가족(조합원의 배우자, 조합원 또는 그 배우자의 직계 존속ㆍ비속과 형제자매, 조합원의 직계 존속ㆍ비속 및 형제자매의 배우자를 말한다. 이하 같다) 또는 조합원이나 그 가족이 설립ㆍ운영하고 있는 기관ㆍ단체ㆍ시설에 대한 다음 각 목의 어느 하나에 해당하는 행위
    (item2 : Prop) -- 후보자가 되지 못하도록 하거나 후보자를 사퇴하게 할 목적으로 후보자가 되려는 사람이나 후보자에게 제1호 각 목에 규정된 행위를 하는 행위
    (item3 : Prop) -- 제1호 또는 제2호의 이익이나 직을 제공받거나 그 제공의 의사표시를 승낙하는 행위 또는 그 제공을 요구하거나 알선하는 행위
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제1항. 결산보고서의 승인의 수치 요건 ‘7일 전까지’. -/
abbrev bound52p1 (days : Nat) : Prop := days ≥ 7

/-- 제53조제1항. 출자감소의 의결의 수치 요건 ‘14일 이내’. -/
abbrev bound53p1 (days : Nat) : Prop := days ≤ 14

/-- 제53조제3항. 출자감소의 의결의 수치 요건 ‘30일 이상’. -/
abbrev bound53p3 (days : Nat) : Prop := days ≥ 30

/-- 제56조제5항. 합병 및 분할의 수치 요건 ‘20일 이내’. -/
abbrev bound56p5 (days : Nat) : Prop := days ≤ 20

/-- 제56조제8항. 합병 및 분할의 수치 요건 ‘60일 이내’. -/
abbrev bound56p8 (days : Nat) : Prop := days ≤ 60

/-- 제57조제1항. 해산 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem57p1
    (item1 : Prop) -- 정관으로 정한 해산 사유의 발생
    (item2 : Prop) -- 총회의 의결
    (item3 : Prop) -- 합병ㆍ분할 또는 파산
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제2항. 해산의 수치 요건 ‘14일 이내’. -/
abbrev bound57p2 (days : Nat) : Prop := days ≤ 14

/-- 제57조의2제2항. 휴면협동조합의 해산의 수치 요건 ‘2개월 이내’. -/
abbrev bound57a2p2 (months : Nat) : Prop := months ≤ 2

/-- 제57조의2제4항. 휴면협동조합의 해산의 수치 요건 ‘3년 이내’. -/
abbrev bound57a2p4 (years : Nat) : Prop := years ≤ 3

/-- 제58조제4항. 청산인의 수치 요건 ‘2회 이상’. -/
abbrev bound58p4 (times : Nat) : Prop := times ≥ 2

/-- 제60조의2제7항. 법인등의 조직변경의 수치 요건 ‘20일 이내’. -/
abbrev bound60a2p7 (days : Nat) : Prop := days ≤ 20

/-- 제61조제1항. 설립등기의 수치 요건 ‘14일 이내’. -/
abbrev bound61p1 (days : Nat) : Prop := days ≤ 14

/-- 제61조제2항. 설립등기 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems61p2
    (item1 : Prop) -- 제16조제1항제1호와 제2호의 사항
    (item2 : Prop) -- 출자 총좌수와 납입한 출자금의 총액
    (item3 : Prop) -- 설립신고 연월일
    (item4 : Prop) -- 임원의 성명ㆍ주민등록번호 및 주소(임원이 법인인 경우에는 법인의 명칭, 법인등록번호 및 주소). 다만, 이사장이 아닌 임원의 주소는 제외한다.
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제62조. 지사무소의 설치등기의 수치 요건 ‘21일 이내’. -/
abbrev bound62 (days : Nat) : Prop := days ≤ 21

/-- 제63조제1항. 이전등기의 수치 요건 ‘21일 이내’. -/
abbrev bound63p1 (days : Nat) : Prop := days ≤ 21

/-- 제63조제2항. 이전등기의 수치 요건 ‘21일 이내’. -/
abbrev bound63p2 (days : Nat) : Prop := days ≤ 21

/-- 제64조제1항. 변경등기의 수치 요건 ‘21일 이내’. -/
abbrev bound64p1 (days : Nat) : Prop := days ≤ 21

/-- 제64조제2항. 변경등기의 수치 요건 ‘3개월 이내’. -/
abbrev bound64p2 (months : Nat) : Prop := months ≤ 3

/-- 제65조제1항. 합병등기의 수치 요건 ‘14일 이내’. -/
abbrev bound65p1 (days : Nat) : Prop := days ≤ 14

/-- 제66조제1항. 해산등기의 수치 요건 ‘14일 이내’. -/
abbrev bound66p1 (days : Nat) : Prop := days ≤ 14

/-- 제66조의2제1항. 계속등기의 수치 요건 ‘14일 이내’. -/
abbrev bound66a2p1 (days : Nat) : Prop := days ≤ 14

/-- 제67조제1항. 청산인등기의 수치 요건 ‘14일 이내’. -/
abbrev bound67p1 (days : Nat) : Prop := days ≤ 14

/-- 제68조제1항. 청산종결등기의 수치 요건 ‘14일 이내’. -/
abbrev bound68p1 (days : Nat) : Prop := days ≤ 14

/-- 제68조의2. 조직변경의 등기의 수치 요건 ‘14일 이내’. -/
abbrev bound68a2 (days : Nat) : Prop := days ≤ 14

/-- 제70조의2. 감독 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem70a2
    (item1 : Prop) -- 조합원 수가 제15조제1항에 따른 최저 발기인 수 미만으로 2년 이상 경과한 경우
    (item2 : Prop) -- 제28조에 따른 총회를 2년 이상 연속하여 개최하지 아니한 경우
    (item3 : Prop) -- 제45조에 따른 협동조합의 사업을 2년 이상 계속하여 수행하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제71조제2항. 설립신고 등의 수치 요건 ‘20일 이내’. -/
abbrev bound71p2 (days : Nat) : Prop := days ≤ 20

/-- 제74조제2항. 탈퇴 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem74p2
    (item1 : Prop) -- 회원으로서의 자격을 상실한 경우
    (item2 : Prop) -- 해산 또는 파산한 경우
    (item3 : Prop) -- 그 밖에 정관으로 정하는 사유에 해당하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제80조의2제3항. 공제사업의 수치 요건 ‘60일 이내’. -/
abbrev bound80a2p3 (days : Nat) : Prop := days ≤ 60

/-- 제85조제1항. 설립인가 등의 수치 요건 ‘5인 이상’. -/
abbrev bound85p1 (persons : Nat) : Prop := persons ≥ 5

/-- 제85조제3항. 설립인가 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem85p3
    (item1 : Prop) -- 설립인가 구비서류가 미비된 경우
    (item2 : Prop) -- 설립의 절차, 정관 및 사업계획서의 내용이 법령을 위반한 경우
    (item3 : Prop) -- 그 밖에 설립인가 기준에 미치지 못하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제4항. 설립인가 등의 수치 요건 ‘60일 이내’. -/
abbrev bound85p4 (days : Nat) : Prop := days ≤ 60

/-- 제86조제1항. 정관 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems86p1
    (item1 : Prop) -- 목적
    (item2 : Prop) -- 명칭 및 주된 사무소의 소재지
    (item3 : Prop) -- 조합원 및 대리인의 자격
    (item4 : Prop) -- 조합원의 가입, 탈퇴 및 제명에 관한 사항
    (item5 : Prop) -- 출자 1좌의 금액과 납입 방법 및 시기, 조합원의 출자좌수 한도
    (item6 : Prop) -- 조합원의 권리와 의무에 관한 사항
    (item7 : Prop) -- 잉여금과 손실금의 처리에 관한 사항
    (item8 : Prop) -- 적립금의 적립방법 및 사용에 관한 사항
    (item9 : Prop) -- 사업의 범위 및 회계에 관한 사항
    (item10 : Prop) -- 기관 및 임원에 관한 사항
    (item11 : Prop) -- 공고의 방법에 관한 사항
    (item12 : Prop) -- 해산에 관한 사항
    (item13 : Prop) -- 출자금의 양도에 관한 사항
    (item14 : Prop) -- 그 밖에 총회ㆍ이사회의 운영 등에 관하여 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11
    ∧ item12 ∧ item13 ∧ item14

/-- 제86조제4항. 정관의 수치 요건 ‘10일 이내’. -/
abbrev bound86p4 (days : Nat) : Prop := days ≤ 10

/-- 제101조제8항. 합병 및 분할의 수치 요건 ‘60일 이내’. -/
abbrev bound101p8 (days : Nat) : Prop := days ≤ 60

/-- 제102조제1항. 해산 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem102p1
    (item1 : Prop) -- 정관으로 정한 해산 사유의 발생
    (item2 : Prop) -- 총회의 의결
    (item3 : Prop) -- 합병ㆍ분할 또는 파산
    (item4 : Prop) -- 설립인가의 취소
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제102조제2항. 해산의 수치 요건 ‘14일 이내’. -/
abbrev bound102p2 (days : Nat) : Prop := days ≤ 14

/-- 제103조제4항. 청산인의 수치 요건 ‘2회 이상’. -/
abbrev bound103p4 (times : Nat) : Prop := times ≥ 2

/-- 제104조. 잔여재산의 처리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem104
    (item1 : Prop) -- 상급 사회적협동조합연합회
    (item2 : Prop) -- 유사한 목적의 사회적협동조합
    (item3 : Prop) -- 비영리법인ㆍ공익법인
    (item4 : Prop) -- 국고
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제105조의2제8항. 협동조합, 비영리사단법인 및 법인등의 조직변경 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem105a2p8
    (item1 : Prop) -- 조직변경의 절차가 법령에 위반되는 경우
    (item2 : Prop) -- 정관 및 사업계획서의 내용이 법령에 위반되는 경우
    (item3 : Prop) -- 그 밖에 기획예산처장관이 사회적협동조합으로의 조직변경에 필요하다고 인정하여 고시하는 기준에 미치지 못하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제105조의2제9항. 협동조합, 비영리사단법인 및 법인등의 조직변경의 수치 요건 ‘60일 이내’. -/
abbrev bound105a2p9 (days : Nat) : Prop := days ≤ 60

/-- 제106조제1항. 설립등기의 수치 요건 ‘60일 이내’. -/
abbrev bound106p1 (days : Nat) : Prop := days ≤ 60

/-- 제106조제2항. 설립등기 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems106p2
    (item1 : Prop) -- 제86조제1항제1호와 제2호의 사항
    (item2 : Prop) -- 출자 총좌수와 납입한 출자금의 총액
    (item3 : Prop) -- 설립인가 연월일
    (item4 : Prop) -- 임원의 성명ㆍ주민등록번호 및 주소. 다만, 이사장이 아닌 임원의 주소는 제외한다.
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제107조제1항. 합병등기의 수치 요건 ‘14일 이내’. -/
abbrev bound107p1 (days : Nat) : Prop := days ≤ 14

/-- 제108조제1항. 해산등기의 수치 요건 ‘14일 이내’. -/
abbrev bound108p1 (days : Nat) : Prop := days ≤ 14

/-- 제108조의3. 조직변경의 등기의 수치 요건 ‘14일 이내’. -/
abbrev bound108a3 (days : Nat) : Prop := days ≤ 14

/-- 제111조제2항. 감독 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem111p2
    (item1 : Prop) -- 제85조에 따른 설립인가 및 절차에 적합한지 확인할 필요가 있는 경우
    (item2 : Prop) -- 이 법, 이 법에 따른 명령 또는 정관을 위반하였는지 확인할 필요가 있는 경우
    (item3 : Prop) -- 사회적협동조합의 사업이 관계 법령을 위반하였는지 확인할 필요가 있는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제111조제3항. 감독 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem111p3
    (item1 : Prop) -- 조합원 수가 제85조제1항에 따른 최저 발기인 수 미만으로 1년 이상 경과한 경우
    (item2 : Prop) -- 제92조에 따라 준용되는 제28조에 따른 총회를 2년 이상 연속하여 개최하지 아니한 경우
    (item3 : Prop) -- 제93조에 따른 사회적협동조합의 사업을 1년 이상 계속하여 수행하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제112조제1항. 설립인가의 취소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem112p1
    (item1 : Prop) -- 정당한 사유 없이 설립인가를 받은 날부터 1년 이내에 제93조제1항에 따른 주 사업을 개시하지 아니하거나 1년 이상 계속하여 사업을 실시하지 아니한 경우
    (item2 : Prop) -- 2회 이상 제111조제5항 및 제6항에 따른 처분을 받고도 시정하지 아니한 경우
    (item3 : Prop) -- 제85조제6항에 따라 대통령령으로 정한 설립인가 기준에 미달하게 된 경우
    (item4 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 설립인가를 받은 경우
    (item5 : Prop) -- 제106조제1항에 따른 기한까지 설립등기를 하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제115조의11제1항. 설립인가의 취소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem115a11p1
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 설립인가를 받은 경우
    (item2 : Prop) -- 정당한 사유 없이 설립인가를 받은 날부터 1년 이상 계속하여 사업을 실시하지 아니한 경우
    (item3 : Prop) -- 제115조의2제3항에 따라 대통령령으로 정한 설립인가 기준에 미달한 경우
    (item4 : Prop) -- 제115조의10제1항에 따라 준용되는 제106조제1항에 따른 기한 내에 설립등기를 하지 아니한 경우
    (item5 : Prop) -- 2회 이상 제115조의13에 따라 준용되는 제111조제5항 및 제6항에 따른 처분을 받고도 시정하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제117조제1항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem117p1
    (item1 : Prop) -- 협동조합등 및 협동조합연합회등의 사업목적 이외의 다른 용도로 자금을 사용한 경우
    (item2 : Prop) -- 투기를 목적으로 협동조합등 및 협동조합연합회등의 재산을 처분하거나 이용한 경우
    : Prop :=
  item1 ∨ item2

/-- 제117조제1항. 벌칙의 수치 요건 ‘7년 이하’. -/
abbrev bound117p1 (years : Nat) : Prop := years ≤ 7

/-- 제117조제2항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem117p2
    (item1 : Prop) -- 제45조제3항, 제50조제1항ㆍ제3항, 제51조부터 제53조까지, 제55조, 제58조, 제80조제3항, 제97조제1항ㆍ제3항, 제98조, 제103조 및 제104조(제82조ㆍ제83조ㆍ제100조ㆍ제115조 또는 제115조의7부터 제115조의9까지의 규정에 따라 준용되는 경우를 포함한다)를 위반한 경우
    (item2 : Prop) -- 거짓 또는 부정한 방법으로 등기를 한 경우
    (item3 : Prop) -- 총회의 의결을 받아야 하는 사항에 대하여 의결을 받지 아니하고 집행한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제117조제2항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound117p2 (years : Nat) : Prop := years ≤ 3

/-- 제117조제3항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem117p3
    (item1 : Prop) -- 제9조제2항을 위반하여 공직선거에 관여한 자
    (item2 : Prop) -- 제37조(제79조ㆍ제92조ㆍ제115조 및 제115조의6에 따라 준용되는 경우를 포함한다)를 위반한 자
    : Prop :=
  item1 ∨ item2

/-- 제117조제3항. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound117p3 (years : Nat) : Prop := years ≤ 2

/-- 제119조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem119p1
    (item1 : Prop) -- 제3조제2항을 위반하여 중복되거나 혼동되는 명칭을 사용한 협동조합등 또는 협동조합연합회등
    (item2 : Prop) -- 제3조제3항을 위반하여 같은 조 제1항에 따른 문자 또는 이와 유사한 문자를 명칭에 사용한 자
    (item3 : Prop) -- 제3조제5항에 따른 명칭의 사용 금지 또는 수정 명령을 따르지 아니한 협동조합연합회등
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제119조제2항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem119p2
    (item1 : Prop) -- 제22조제2항(제76조ㆍ제91조ㆍ제115조제1항 및 제115조의5제1항ㆍ제2항에 따라 준용되는 경우를 포함한다)을 위반하여 조합원등 1인의 출자좌수 제한을 초과하게 한 경우
    (item2 : Prop) -- 제22조의2제2항ㆍ제3항을 위반하여 우선출자의 총액 한도를 초과하게 한 경우
    (item3 : Prop) -- 제23조제1항(제91조에 따라 준용되는 경우를 포함한다)을 위반하여 조합원의 의결권ㆍ선거권에 차등을 둔 경우
    (item4 : Prop) -- 제46조, 제81조 및 제95조(제115조제2항 및 제115조의7에 따라 준용되는 경우를 포함한다)를 위반하여 조합원등이 아닌 자에게 협동조합등의 사업을 이용하게 한 경우
    (item5 : Prop) -- 제94조를 위반하여 소액대출 및 상호부조의 총사업한도, 이자율, 대출한도, 상호부조의 범위, 상호부조금, 상호부조계약 및 상호부조회비 등을 초과하게 한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제119조제3항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem119p3
    (item1 : Prop) -- 신고ㆍ등기를 게을리한 때
    (item2 : Prop) -- 제49조제2항(제82조 및 제115조의8제1항에 따라 준용되는 경우를 포함한다) 및 제96조제2항(제115조제3항 및 제115조의8제2항에 따라 준용되는 경우를 포함한다)에 따른 서류비치를 게을리한 때
    (item3 : Prop) -- 제49조(제82조 및 제115조의8제1항에 따라 준용되는 경우를 포함한다), 제49조의2(제82조에 따라 준용되는 경우를 포함한다), 제96조(제115조제3항 및 제115조의8제2항에 따라 준용되는 경우를 포함한다) 및 제96조의2(제115조제3항 및 제115조의8에 따라 준용되는 경우를 포함한다)에 따른 운영의 공개를 게을리한 때
    (item4 : Prop) -- 감독기관 또는 총회에 대하여 거짓의 진술 또는 보고를 하거나 사실을 은폐한 때
    (item5 : Prop) -- 감독기관의 검사를 거부ㆍ방해 또는 기피한 때
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.Cooperatives
