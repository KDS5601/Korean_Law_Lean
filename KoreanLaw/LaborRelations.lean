import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노동조합 및 노동관계조정법 -/

namespace KoreanLaw.LaborRelations

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .laborRelations :=
  ⟨"근로자", "제2조제1호", "\"근로자\"라 함은 직업의 종류를 불문하고 임금ㆍ급료 기타 이에 준하는 수입에 의하여 생활하는 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .laborRelations :=
  ⟨"사용자", "제2조제2호", "\"사용자\"라 함은 사업주, 사업의 경영담당자 또는 그 사업의 근로자에 관한 사항에 대하여 사업주를 위하여 행동하는 자를 말한다. 이 경우 근로계약 체결 당사자가 아니더라도 근로자의 근로조건에 대하여 실질적이고 구체적으로 지배ㆍ결정할 수 있는 지위에 있는 자도 그 범위에 있어서는 사용자로 본다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사용자단체» : LegalTerm .laborRelations :=
  ⟨"사용자단체", "제2조제3호", "\"사용자단체\"라 함은 노동관계에 관하여 그 구성원인 사용자에 대하여 조정 또는 규제할 수 있는 권한을 가진 사용자의 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«노동조합» : LegalTerm .laborRelations :=
  ⟨"노동조합", "제2조제4호", "\"노동조합\"이라 함은 근로자가 주체가 되어 자주적으로 단결하여 근로조건의 유지ㆍ개선 기타 근로자의 경제적ㆍ사회적 지위의 향상을 도모함을 목적으로 조직하는 단체 또는 그 연합단체를 말한다. 다만, 다음 각목의 1에 해당하는 경우에는 노동조합으로 보지 아니한다.\n가. 사용자 또는 항상 그의 이익을 대표하여 행동하는 자의 참가를 허용하는 경우\n나. 경비의 주된 부분을 사용자로부터 원조받는 경우\n다. 공제ㆍ수양 기타 복리사업만을 목적으로 하는 경우\n라. 삭제\n마. 주로 정치운동을 목적으로 하는 경우"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«노동쟁의» : LegalTerm .laborRelations :=
  ⟨"노동쟁의", "제2조제5호", "\"노동쟁의\"라 함은 노동조합과 사용자 또는 사용자단체(이하 \"勞動關係 當事者\"라 한다)간에 임금ㆍ근로시간ㆍ복지ㆍ해고ㆍ근로자의 지위 기타 대우등 근로조건의 결정과 근로조건에 영향을 미치는 사업경영상의 결정에 관한 주장의 불일치 및 제92조제2호가목부터 라목까지의 사항에 관한 사용자의 명백한 단체협약 위반으로 인하여 발생한 분쟁상태를 말한다. 이 경우 주장의 불일치라 함은 당사자간에 합의를 위한 노력을 계속하여도 더이상 자주적 교섭에 의한 합의의 여지가 없는 경우를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«쟁의행위» : LegalTerm .laborRelations :=
  ⟨"쟁의행위", "제2조제6호", "\"쟁의행위\"라 함은 파업ㆍ태업ㆍ직장폐쇄 기타 노동관계 당사자가 그 주장을 관철할 목적으로 행하는 행위와 이에 대항하는 행위로서 업무의 정상적인 운영을 저해하는 행위를 말한다."⟩

/-- 제42조의2제1항. 정의 선언. -/
def «정의».«필수유지업무» : LegalTerm .laborRelations :=
  ⟨"필수유지업무", "제42조의2제1항", "이 법에서 \"필수유지업무\"라 함은 제71조제2항의 규정에 따른 필수공익사업의 업무 중 그 업무가 정지되거나 폐지되는 경우 공중의 생명ㆍ건강 또는 신체의 안전이나 공중의 일상생활을 현저히 위태롭게 하는 업무로서 대통령령이 정하는 업무를 말한다."⟩

/-- 제55조제1항. 설치 선언. -/
def «설치».«조정위원회» : Institution .laborRelations :=
  ⟨"조정위원회", "제55조제1항", .required, "노동쟁의의 조정을 위하여 노동위원회에 조정위원회를 둔다."⟩

/-- 제64조제1항. 설치 선언. -/
def «설치».«중재위원회» : Institution .laborRelations :=
  ⟨"중재위원회", "제64조제1항", .required, "노동쟁의의 중재 또는 재심을 위하여 노동위원회에 중재위원회를 둔다."⟩

/-- 제71조제1항. 정의 선언. -/
def «정의».«공익사업» : LegalTerm .laborRelations :=
  ⟨"공익사업", "제71조제1항", "이 법에서 \"공익사업\"이라 함은 공중의 일상생활과 밀접한 관련이 있거나 국민경제에 미치는 영향이 큰 사업으로서 다음 각호의 사업을 말한다.\n1. 정기노선 여객운수사업 및 항공운수사업\n2. 수도사업, 전기사업, 가스사업, 석유정제사업 및 석유공급사업\n3. 공중위생사업, 의료사업 및 혈액공급사업\n4. 은행 및 조폐사업\n5. 방송 및 통신사업"⟩

/-- 제71조제2항. 정의 선언. -/
def «정의».«필수공익사업» : LegalTerm .laborRelations :=
  ⟨"필수공익사업", "제71조제2항", "이 법에서 \"필수공익사업\"이라 함은 제1항의 공익사업으로서 그 업무의 정지 또는 폐지가 공중의 일상생활을 현저히 위태롭게 하거나 국민경제를 현저히 저해하고 그 업무의 대체가 용이하지 아니한 다음 각호의 사업을 말한다.\n1. 철도사업, 도시철도사업 및 항공운수사업\n2. 수도사업, 전기사업, 가스사업, 석유정제사업 및 석유공급사업\n3. 병원사업 및 혈액공급사업\n4. 한국은행사업\n5. 통신사업"⟩

/-- 제72조제1항. 설치 선언. -/
def «설치».«특별조정위원회» : Institution .laborRelations :=
  ⟨"특별조정위원회", "제72조제1항", .required, "공익사업의 노동쟁의의 조정을 위하여 노동위원회에 특별조정위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 법인으로 하려는 노동조합의 등기. -/
abbrev incorporation (intendsIncorporation registered : Prop) : Prop :=
  intendsIncorporation → registered

/-- 제11조. 규약 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems11
    (item1 : Prop) -- 명칭
    (item2 : Prop) -- 목적과 사업
    (item3 : Prop) -- 주된 사무소의 소재지
    (item4 : Prop) -- 조합원에 관한 사항(聯合團體인 勞動組合에 있어서는 그 構成團體에 관한 사항)
    (item5 : Prop) -- 소속된 연합단체가 있는 경우에는 그 명칭
    (item6 : Prop) -- 대의원회를 두는 경우에는 대의원회에 관한 사항
    (item7 : Prop) -- 회의에 관한 사항
    (item8 : Prop) -- 대표자와 임원에 관한 사항
    (item9 : Prop) -- 조합비 기타 회계에 관한 사항
    (item10 : Prop) -- 규약변경에 관한 사항
    (item11 : Prop) -- 해산에 관한 사항
    (item12 : Prop) -- 쟁의행위와 관련된 찬반투표 결과의 공개, 투표자 명부 및 투표용지 등의 보존ㆍ열람에 관한 사항
    (item13 : Prop) -- 대표자와 임원의 규약위반에 대한 탄핵에 관한 사항
    (item14 : Prop) -- 임원 및 대의원의 선거절차에 관한 사항
    (item15 : Prop) -- 규율과 통제에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11
    ∧ item12 ∧ item13 ∧ item14 ∧ item15

/-- 제12조제1항. 신고증의 교부의 수치 요건 ‘3일 이내’. -/
abbrev bound12p1 (days : Nat) : Prop := days ≤ 3

/-- 제12조제2항. 신고증의 교부의 수치 요건 ‘20일 이내’. -/
abbrev bound12p2n1 (days : Nat) : Prop := days ≤ 20

/-- 제12조제2항. 신고증의 교부의 수치 요건 ‘3일 이내’. -/
abbrev bound12p2n2 (days : Nat) : Prop := days ≤ 3

/-- 제13조제1항. 변경사항의 신고등의 수치 요건 ‘30일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop := days ≤ 30

/-- 제14조제1항. 서류비치등의 수치 요건 ‘30일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop := days ≤ 30

/-- 제15조제1항. 총회 개최 최소 횟수. -/
abbrev assemblyFrequency (meetingsEachYear : Nat) : Prop := 1 ≤ meetingsEachYear

/-- 제16조제2항. 총회 일반결의와 단서의 특별결의. -/
abbrev assemblyVote (specialMatter : Bool) (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧
    (if specialMatter then twoThirds v.yes v.present else majority v.yes v.present)

/-- 제18조제3항. 임시총회등의 소집의 수치 요건 ‘15일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop := days ≤ 15

/-- 제18조제4항. 임시총회등의 소집의 수치 요건 ‘15일 이내’. -/
abbrev bound18p4 (days : Nat) : Prop := days ≤ 15

/-- 제19조. 소집의 절차의 수치 요건 ‘7일전까지’. -/
abbrev bound19 (days : Nat) : Prop := days ≥ 7

/-- 제21조제3항. 규약 및 결의처분의 시정의 수치 요건 ‘30일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop := days ≤ 30

/-- 제23조제2항. 임원 임기. -/
abbrev term (setByRules : Prop) (years : Nat) : Prop := setByRules ∧ years ≤ 3

/-- 제24조의2제2항. 근로시간면제심의위원회의 주기 중 ‘3년마다’. -/
def intervalYears24a2p2 : Nat := 3

/-- 제25조제1항. 6개월간 회계감사 최소 횟수. -/
abbrev audits (auditsInSixMonths : Nat) : Prop := 1 ≤ auditsInSixMonths

/-- 제28조제2항. 해산사유의 수치 요건 ‘15일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop := days ≤ 15

/-- 제29조의4제2항. 공정대표의무 등의 수치 요건 ‘3개월 이내’. -/
abbrev bound29a4p2 (months : Nat) : Prop := months ≤ 3

/-- 제30조제1항. 교섭 및 체결의 원칙. -/
abbrev bargaining (goodFaith abuseOfAuthority : Prop) : Prop := goodFaith ∧ ¬ abuseOfAuthority

/-- 제30조제2항. 교섭·협약체결 거부 및 해태의 제한. -/
abbrev refusal (justCause refused neglected : Prop) : Prop :=
  ¬ justCause → ¬ (refused ∨ neglected)

/-- 제31조제1항. 단체협약의 작성. -/
abbrev agreement (written laborSigned laborSealed employerSigned employerSealed : Prop) : Prop :=
  written ∧ (laborSigned ∨ laborSealed) ∧ (employerSigned ∨ employerSealed)

/-- 제31조제2항. 단체협약의 작성의 수치 요건 ‘15일 이내’. -/
abbrev bound31p2 (days : Nat) : Prop := days ≤ 15

/-- 제32조제1항. 노사가 합의하는 단체협약 유효기간 상한. -/
abbrev duration (months : Nat) : Prop := months ≤ 36

/-- 제32조제2항. 유효기간을 정하지 않았거나 상한을 초과한 경우. -/
def effectiveMonths (agreed : Option Nat) : Nat := min (agreed.getD 36) 36

/-- 제34조제2항. 단체협약의 해석의 수치 요건 ‘30일 이내’. -/
abbrev bound34p2 (days : Nat) : Prop := days ≤ 30

/-- 제35조. 동종 근로자에 대한 일반적 구속력의 수치 요건. -/
abbrev coverage (sameKind covered : Nat) : Prop :=
  0 < sameKind ∧ covered ≤ sameKind ∧ sameKind ≤ 2 * covered

/-- 제54조제1항. 조정기간의 수치 요건 ‘15일 이내’. -/
abbrev bound54p1 (days : Nat) : Prop := days ≤ 15

/-- 제54조제2항. 조정기간의 수치 요건 ‘15일 이내’. -/
abbrev bound54p2 (days : Nat) : Prop := days ≤ 15

/-- 제55조제3항. 조정위원회의 구성의 수치 요건 ‘3일전까지’. -/
abbrev bound55p3 (days : Nat) : Prop := days ≥ 3

/-- 제60조제4항. 조정안의 작성의 수치 요건 ‘7일 이내’. -/
abbrev bound60p4 (days : Nat) : Prop := days ≤ 7

/-- 제62조. 중재의 개시 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem62
    (item1 : Prop) -- 관계 당사자의 쌍방이 함께 중재를 신청한 때
    (item2 : Prop) -- 관계 당사자의 일방이 단체협약에 의하여 중재를 신청한 때
    : Prop :=
  item1 ∨ item2

/-- 제69조제1항. 중재재정등의 확정의 수치 요건 ‘10일 이내’. -/
abbrev bound69p1 (days : Nat) : Prop := days ≤ 10

/-- 제69조제2항. 중재재정등의 확정의 수치 요건 ‘15일 이내’. -/
abbrev bound69p2 (days : Nat) : Prop := days ≤ 15

/-- 제79조제2항. 중앙노동위원회의 중재회부 결정권의 수치 요건 ‘15일 이내’. -/
abbrev bound79p2 (days : Nat) : Prop := days ≤ 15

/-- 제81조제1항. 부당노동행위 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem81p1
    (item1 : Prop) -- 근로자가 노동조합에 가입 또는 가입하려고 하였거나 노동조합을 조직하려고 하였거나 기타 노동조합의 업무를 위한 정당한 행위를 한 것을 이유로 그 근로자를 해고하거나 그 근로자에게 불이익을 주는 행위
    (item2 : Prop) -- 근로자가 어느 노동조합에 가입하지 아니할 것 또는 탈퇴할 것을 고용조건으로 하거나 특정한 노동조합의 조합원이 될 것을 고용조건으로 하는 행위. 다만, 노동조합이 당해 사업장에 종사하는 근로자의 3분의 2 이상을 대표하고 있을 때에는 근로자가 그 노동조합의 조합원이 될 것을 고용조건으로 하는 단체협약의 체결은 예외로 하며, 이 경우 사용자는 근로자가 그 노동조합에서 제명된 것 또는 그 노동조합을 탈퇴하여 새로 노동조합을 조직하거나 다른 노동조합에 가입한 것을 이유로 근로자에게 신분상 불이익한 행위를 할 수 없다.
    (item3 : Prop) -- 노동조합의 대표자 또는 노동조합으로부터 위임을 받은 자와의 단체협약체결 기타의 단체교섭을 정당한 이유없이 거부하거나 해태하는 행위
    (item4 : Prop) -- 근로자가 노동조합을 조직 또는 운영하는 것을 지배하거나 이에 개입하는 행위와 근로시간 면제한도를 초과하여 급여를 지급하거나 노동조합의 운영비를 원조하는 행위. 다만, 근로자가 근로시간 중에 제24조제2항에 따른 활동을 하는 것을 사용자가 허용함은 무방하며, 또한 근로자의 후생자금 또는 경제상의 불행 그 밖에 재해의 방지와 구제 등을 위한 기금의 기부와 최소한의 규모의 노동조합사무소의 제공 및 그 밖에 이에 준하여 노동조합의 자주적인 운영 또는 활동을 침해할 위험이 없는 범위에서의 운영비 원조행위는 예외로 한다.
    (item5 : Prop) -- 근로자가 정당한 단체행위에 참가한 것을 이유로 하거나 또는 노동위원회에 대하여 사용자가 이 조의 규정에 위반한 것을 신고하거나 그에 관한 증언을 하거나 기타 행정관청에 증거를 제출한 것을 이유로 그 근로자를 해고하거나 그 근로자에게 불이익을 주는 행위
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제85조제1항. 구제명령의 확정의 수치 요건 ‘10일 이내’. -/
abbrev bound85p1 (days : Nat) : Prop := days ≤ 10

/-- 제85조제2항. 구제명령의 확정의 수치 요건 ‘15일 이내’. -/
abbrev bound85p2 (days : Nat) : Prop := days ≤ 15

/-- 제88조. 벌칙의 수치 요건 ‘5년 이하’. -/
abbrev bound88 (years : Nat) : Prop := years ≤ 5

/-- 제89조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem89
    (item1 : Prop) -- 제37조제2항, 제38조제1항, 제42조제1항 또는 제42조의2제2항의 규정에 위반한 자
    (item2 : Prop) -- 제85조제3항(제29조의4제4항에서 준용하는 경우를 포함한다)에 따라 확정되거나 행정소송을 제기하여 확정된 구제명령에 위반한 자
    : Prop :=
  item1 ∨ item2

/-- 제89조. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound89 (years : Nat) : Prop := years ≤ 3

/-- 제90조. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound90 (years : Nat) : Prop := years ≤ 2

/-- 제91조. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound91 (years : Nat) : Prop := years ≤ 1

end KoreanLaw.LaborRelations
