import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 보건의료기본법 -/

namespace KoreanLaw.Healthcare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«보건의료» : LegalTerm .healthcare :=
  ⟨"보건의료", "제3조제1호", "\"보건의료\"란 국민의 건강을 보호ㆍ증진하기 위하여 국가ㆍ지방자치단체ㆍ보건의료기관 또는 보건의료인 등이 행하는 모든 활동을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«보건의료서비스» : LegalTerm .healthcare :=
  ⟨"보건의료서비스", "제3조제2호", "\"보건의료서비스\"란 국민의 건강을 보호ㆍ증진하기 위하여 보건의료인이 행하는 모든 활동을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«보건의료인» : LegalTerm .healthcare :=
  ⟨"보건의료인", "제3조제3호", "\"보건의료인\"이란 보건의료 관계 법령에서 정하는 바에 따라 자격ㆍ면허 등을 취득하거나 보건의료서비스에 종사하는 것이 허용된 자를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«보건의료기관» : LegalTerm .healthcare :=
  ⟨"보건의료기관", "제3조제4호", "\"보건의료기관\"이란 보건의료인이 공중(公衆) 또는 특정 다수인을 위하여 보건의료서비스를 행하는 보건기관, 의료기관, 약국, 그 밖에 대통령령으로 정하는 기관을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«공공보건의료기관» : LegalTerm .healthcare :=
  ⟨"공공보건의료기관", "제3조제5호", "\"공공보건의료기관\"이란 국가ㆍ지방자치단체, 그 밖의 공공단체가 설립ㆍ운영하는 보건의료기관을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«보건의료정보» : LegalTerm .healthcare :=
  ⟨"보건의료정보", "제3조제6호", "\"보건의료정보\"란 보건의료와 관련한 지식 또는 부호ㆍ숫자ㆍ문자ㆍ음성ㆍ음향ㆍ영상 등으로 표현된 모든 종류의 자료를 말한다."⟩

/-- 제20조. 설치 선언. -/
def «설치».«보건의료정책심의위원회» : Institution .healthcare :=
  ⟨"보건의료정책심의위원회", "제20조", .required, "보건의료에 관한 주요 시책을 심의하기 위하여 보건복지부장관 소속으로 보건의료정책심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제21조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .healthcare :=
  ⟨"실무위원회", "제21조제4항", .required, "위원회의 회의를 효율적으로 운영하기 위하여 위원회에 실무위원회를 두고, 위원회의 심의사항을 보다 전문적으로 검토하기 위하여 분야별로 분과위원회를 둘 수 있다."⟩

/-- 제21조제4항. 설치 선언. -/
def «설치».«분과위원회_제21조제4항» : Institution .healthcare :=
  ⟨"분과위원회", "제21조제4항", .optional, "위원회의 회의를 효율적으로 운영하기 위하여 위원회에 실무위원회를 두고, 위원회의 심의사항을 보다 전문적으로 검토하기 위하여 분야별로 분과위원회를 둘 수 있다."⟩

/-- 제23조의2제1항. 설치 선언. -/
def «설치».«수급추계위원회» : Institution .healthcare :=
  ⟨"수급추계위원회", "제23조의2제1항", .required, "보건의료인력에 대하여 주기적으로 중장기 수급추계를 실시하고, 그 결과를 심의하기 위하여 보건복지부장관 소속으로 다음 각 호의 직종별로 수급추계위원회(이하 \"수급추계위원회\"라 한다)를 각각 둔다.\n1. 「의료법」 제2조에 따른 의사ㆍ치과의사ㆍ한의사\n2. 「간호법」 제2조에 따른 간호사\n3. 「약사법」 제2조에 따른 약사 및 한약사\n4. 「의료기사 등에 관한 법률」 제1조의2에 따른 의료기사\n5. 그 밖에 보건복지부령으로 정하는 보건의료인력"⟩

/-- 제23조의2제9항. 설치 선언. -/
def «설치».«분과위원회_제23조의2제9항» : Institution .healthcare :=
  ⟨"분과위원회", "제23조의2제9항", .optional, "수급추계위원회는 업무를 효율적으로 수행하기 위하여 필요한 경우 분과위원회를 둘 수 있다."⟩

/-- 제26조의2제1항. 설치 선언. -/
def «설치».«보건의료인력 업무조정위원회» : Institution .healthcare :=
  ⟨"보건의료인력 업무조정위원회", "제26조의2제1항", .required, "「보건의료인력지원법」 제2조제3호에 따른 보건의료인력의 업무(각각의 면허ㆍ자격의 근거가 되는 법률에서 정하는 업무를 말한다)에 대하여 업무 전문성과 업무 환경, 협업의 필요성 등을 고려하여 그 구체적인 범위를 심의하기 위하여 보건복지부장관 소속으로 보건의료인력 업무조정위원회(이하 \"업무조정위원회\"라 한다)를 둔다."⟩

/-- 제26조의2제7항. 설치 선언. -/
def «설치».«분과위원회_제26조의2제7항» : Institution .healthcare :=
  ⟨"분과위원회", "제26조의2제7항", .optional, "업무조정위원회의 심의사항을 보다 전문적으로 검토하기 위하여 분야별로 분과위원회를 둘 수 있다. 이 경우 분과위원회의 위원은 「보건의료인력지원법」 제2조제3호에 따른 보건의료인력을 대표하는 단체가 추천하는 사람이 과반수가 되도록 구성하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 국가의 보호를 받을 권리. -/
abbrev healthRight (citizen personalHealthProtection familyHealthProtection : Prop) : Prop :=
  citizen → personalHealthProtection ∧ familyHealthProtection

/-- 제11조제1항. 보건의료시책의 공개청구권. -/
abbrev informationRight (citizen mayRequestPolicyDisclosure : Prop) : Prop :=
  citizen → mayRequestPolicyDisclosure

/-- 제12조. 설명을 들은 뒤 동의 여부를 결정할 권리. -/
abbrev selfDetermination (sufficientExplanation subsequentChoice : Prop) : Prop :=
  sufficientExplanation ∧ subsequentChoice

/-- 제13조. 보건의료 관련 비밀 보장. -/
abbrev confidentiality (bodilyPrivacy healthPrivacy personalPrivacy : Prop) : Prop :=
  bodilyPrivacy ∧ healthPrivacy ∧ personalPrivacy

/-- 제14조제1항. 국민의 건강 보호·증진과 비용 부담. -/
abbrev responsibility (healthEfforts bearsCostsUnderLaw : Prop) : Prop :=
  healthEfforts ∧ bearsCostsUnderLaw

/-- 제15조제1항. 보건의료발전계획 수립. -/
abbrev developmentPlan (consultation deliberation : Prop) (intervalYears : Nat) : Prop :=
  consultation ∧ deliberation ∧ intervalYears = 5

/-- 제21조제1항. 위원회의 구성의 수치 요건 ‘25명 이내’. -/
abbrev bound21p1 (persons : Nat) : Prop := persons ≤ 25

/-- 제23조의2제4항. 수급추계위원회의 수치 요건 ‘15명 이내’. -/
abbrev bound23a2p4 (persons : Nat) : Prop := persons ≤ 15

/-- 제23조의2제6항. 수급추계위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23a2p6
    (item1 : Prop) -- 보건의료 공급자를 대표하는 단체로서 제1항 각 호에 따른 보건의료인력 직종별 단체 및 「의료법」 제52조에 따른 의료기관단체가 추천하는 전문가
    (item2 : Prop) -- 보건의료 수요자를 대표하는 단체로서 노동자단체, 소비자ㆍ환자 관련 시민단체 등이 추천하는 전문가
    (item3 : Prop) -- 보건의료 관련 학회, 연구기관 등이 추천하는 전문가
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제6항. 수급추계위원회의 수치 요건 ‘7일 이상’. -/
abbrev bound23a2p6 (days : Nat) : Prop := days ≥ 7

/-- 제23조의3제1항. 의료인력수급추계센터 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23a3p1
    (item1 : Prop) -- 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 정부출연연구기관
    (item2 : Prop) -- 「공공기관의 운영에 관한 법률」에 따른 공공기관
    : Prop :=
  item1 ∨ item2

/-- 제26조의2제3항. 보건의료인력 업무조정위원회의 수치 요건 ‘3명 이내’. -/
abbrev bound26a2p3n1 (persons : Nat) : Prop := persons ≤ 3

/-- 제26조의2제3항. 보건의료인력 업무조정위원회의 수치 요건 ‘50명 이상’. -/
abbrev bound26a2p3n2 (persons : Nat) : Prop := persons ≥ 50

/-- 제26조의2제3항. 보건의료인력 업무조정위원회의 수치 요건 ‘100명 이하’. -/
abbrev bound26a2p3n3 (persons : Nat) : Prop := persons ≤ 100

/-- 제26조의2제6항. 보건의료인력 업무조정위원회의 수치 요건 ‘25명 이내’. -/
abbrev bound26a2p6 (persons : Nat) : Prop := persons ≤ 25

/-- 제37조의3제1항. 기후변화에 따른 국민건강영향평가 등의 주기 중 ‘5년마다’. -/
def intervalYears37a3p1 : Nat := 5

/-- 제37조의4제1항. 전담기관의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem37a4p1
    (item1 : Prop) -- 국공립 연구기관
    (item2 : Prop) -- 「고등교육법」 제2조에 따른 학교(부설 연구기관을 포함한다)
    (item3 : Prop) -- 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 정부출연연구기관
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제1항. 보건의료 실태조사의 주기 중 ‘5년마다’. -/
def intervalYears55p1 : Nat := 5

end KoreanLaw.Healthcare
