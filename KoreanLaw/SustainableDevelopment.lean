import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지속가능발전 기본법 -/

namespace KoreanLaw.SustainableDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지속가능성» : LegalTerm .sustainableDevelopment :=
  ⟨"지속가능성", "제2조제1호", "“지속가능성”이란 현재 세대의 필요를 충족시키기 위하여 미래 세대가 사용할 경제ㆍ사회ㆍ환경 등의 자원을 낭비하거나 여건을 저하(低下)시키지 아니하고 이들이 서로 조화와 균형을 이루는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지속가능발전» : LegalTerm .sustainableDevelopment :=
  ⟨"지속가능발전", "제2조제2호", "“지속가능발전”이란 지속가능한 경제 성장과 포용적 사회, 깨끗하고 안정적인 환경이 지속가능성에 기초하여 조화와 균형을 이루는 발전을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지속가능한 경제 성장» : LegalTerm .sustainableDevelopment :=
  ⟨"지속가능한 경제 성장", "제2조제3호", "“지속가능한 경제 성장”이란 지속가능한 생산ㆍ소비 구조 및 사회기반시설을 갖추고, 산업이 성장하며 양질의 일자리가 증진되는 등 경제 성장의 산물이 모든 구성원에게 조화롭게 분배되는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«포용적 사회» : LegalTerm .sustainableDevelopment :=
  ⟨"포용적 사회", "제2조제4호", "“포용적 사회”란 모든 구성원이 존엄과 평등, 그리고 건강한 환경 속에서 자신의 잠재력을 실현할 수 있도록 경제ㆍ사회ㆍ문화적으로 공정하며 취약계층에 대한 사회안전망이 보장된 사회를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지속가능발전목표» : LegalTerm .sustainableDevelopment :=
  ⟨"지속가능발전목표", "제2조제5호", "“지속가능발전목표”란 2015년 국제연합(UN: United Nations) 총회에서 채택한 지속가능발전을 달성하기 위한 17개의 목표를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국가지속가능발전목표» : LegalTerm .sustainableDevelopment :=
  ⟨"국가지속가능발전목표", "제2조제6호", "“국가지속가능발전목표”란 제17조에 따른 지속가능발전 국가위원회에서 지속가능발전목표와 국내 경제적ㆍ사회적ㆍ환경적 여건 및 지역적 균형에 대한 고려 등을 반영하여 제7조에 따른 지속가능발전 국가기본전략으로 수립하는 국가목표를 말한다."⟩

/-- 제17조. 설치 선언. -/
def «설치».«지속가능발전 국가위원회» : Institution .sustainableDevelopment :=
  ⟨"지속가능발전 국가위원회", "제17조", .required, "지속가능발전을 효율적으로 추진하기 위하여 필요한 대통령의 자문에 응하거나 주요 정책을 심의하기 위하여 대통령 소속으로 지속가능발전 국가위원회를 둔다."⟩

/-- 제18조제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .sustainableDevelopment :=
  ⟨"전문위원회", "제18조제5항", .required, "국가위원회의 심의사항에 관한 전문적인 검토를 위하여 다음 각 호에 해당하는 분야의 전문위원회를 둔다.\n1. 지속가능발전 전략\n2. 지속가능한 경제 성장\n3. 포용적 사회\n4. 생태ㆍ환경 및 기후위기 대응\n5. 이해관계자 협력\n6. 그 밖에 대통령령으로 정하는 분야"⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«지속가능발전 지방위원회» : Institution .sustainableDevelopment :=
  ⟨"지속가능발전 지방위원회", "제20조제1항", .qualified, "지방의 지속가능발전을 효율적으로 추진하기 위하여 지방자치단체의 장의 소속으로 지속가능발전 지방위원회를 둔다. 다만, 시ㆍ군ㆍ구의 경우에는 해당 지방의 실정에 맞추어 지방위원회를 둘 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«지방위원회» : Institution .sustainableDevelopment :=
  ⟨"지방위원회", "제20조제1항", .qualified, "지방의 지속가능발전을 효율적으로 추진하기 위하여 지방자치단체의 장의 소속으로 지속가능발전 지방위원회를 둔다. 다만, 시ㆍ군ㆍ구의 경우에는 해당 지방의 실정에 맞추어 지방위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제5호. 2015년 국제연합 총회에서 채택한 지속가능발전목표 수. -/
def goalCount : Nat := 17

/-- 제4조제2항. 국가와 지방자치단체의 종합적인 미래 발전전략에 포함할 분야. -/
abbrev strategyFields (sustainableGrowth inclusiveSociety ecologyAndClimate : Prop) : Prop :=
  sustainableGrowth ∧ inclusiveSociety ∧ ecologyAndClimate

/-- 제6조제2항. 관련 법률의 제정ㆍ개정 시 목적과 기본원칙에 부합해야 한다. -/
abbrev consistency (enacting amending meetsPurpose meetsPrinciples : Prop) : Prop :=
  enacting ∨ amending → meetsPurpose ∧ meetsPrinciples

/-- 제7조제1항ㆍ제5항. 국가기본전략의 계획 단위와 재검토ㆍ정비 주기. -/
abbrev nationalStrategy (horizonYears reviewYears : Nat) : Prop :=
  horizonYears = 20 ∧ reviewYears = 5

/-- 제7조제4항. 국가기본전략 수립ㆍ변경 시 경미한 변경에도 국가위원회 심의는 남는다. -/
abbrev nationalReview (minorAmendment committee cabinet president : Prop) : Prop :=
  committee ∧ (¬ minorAmendment → cabinet ∧ president)

/-- 제8조제1항ㆍ제3항. 지방기본전략의 기간과 국가기본전략과의 조화. -/
abbrev localStrategy (horizonYears reviewYears : Nat) (aligned : Prop) : Prop :=
  horizonYears = 20 ∧ reviewYears = 5 ∧ aligned

/-- 제8조제4항. 조례상 경미한 변경에 대한 지방위원회 심의 생략. -/
abbrev localReview (minorAmendment reviewed : Prop) : Prop :=
  ¬ minorAmendment → reviewed

/-- 제9조제1항ㆍ제3항. 중앙ㆍ지방 추진계획의 수립ㆍ이행 주기. -/
def implementationIntervalYears : Nat := 5

/-- 제11조. 중앙ㆍ지방 추진계획의 주기적 점검, 결과 송부 및 필요한 경우 수정ㆍ보완. -/
abbrev progressCheck (intervalYears : Nat) (checked sent necessary revised : Prop) : Prop :=
  intervalYears = 2 ∧ checked ∧ sent ∧ (necessary → revised)

/-- 제14조제7항. 검토 결과를 받고 타당하다고 인정할 때의 반영과 통보. -/
abbrev feedback (received appropriate reflected notified : Prop) : Prop :=
  received ∧ appropriate → reflected ∧ notified

/-- 제15조제2항. 지표에 따른 국가 또는 지방자치단체의 지속가능성 평가 주기. -/
def assessmentIntervalYears : Nat := 2

/-- 제16조제1항ㆍ제2항. 국가ㆍ지방 보고서에 담을 두 결과와 보고ㆍ제출 후 공표 요건. -/
abbrev report (intervalYears : Nat) (progress assessment publishedAfterSubmission : Prop) : Prop :=
  intervalYears = 2 ∧ progress ∧ assessment ∧ publishedAfterSubmission

/-- 제18조제1항. 위원장 포함 60명 이내이며 비공무원이 전체 위원의 과반수여야 한다. -/
abbrev committee (chairs total nonOfficials : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ total ∧ total ≤ 60 ∧ nonOfficials ≤ total ∧ majority nonOfficials total

/-- 제18조제4항. 연임 가능한 위촉위원의 한 임기. -/
def appointedTermYears : Nat := 2

/-- 제20조제1항. 시ㆍ군ㆍ구 이외 지방자치단체의 지방위원회 설치 의무. -/
abbrev localCommittee (cityCountyOrDistrict established : Prop) : Prop :=
  ¬ cityCountyOrDistrict → established

/-- 제27조제3항. 정보망 구축ㆍ운영 자료 제출 요구를 받은 기관장의 의무. -/
abbrev networkData (requested justifiedRefusal submitted : Prop) : Prop :=
  requested ∧ ¬ justifiedRefusal → submitted

/-- 제30조제2항. 제1항의 요구에 응할 의무와 정당한 사유의 예외. -/
abbrev cooperate (requested justifiedRefusal complied : Prop) : Prop :=
  requested ∧ ¬ justifiedRefusal → complied

/-- 제32조제2항ㆍ제3항. 중앙추진계획의 수립ㆍ변경이나 점검 결과 수령 시 지체 없는 보고. -/
abbrev assemblyReport (adopted changed receivedCheck standingCommittee specialCommittee : Prop) : Prop :=
  adopted ∨ changed ∨ receivedCheck → standingCommittee ∨ specialCommittee

/-- 제32조제4항. 지방기본전략 또는 지방추진계획 수립ㆍ변경 시 두 기관에 지체 없이 알린다. -/
abbrev localReport (strategyAction planAction reportedToCouncil submittedToCommittee : Prop) : Prop :=
  strategyAction ∨ planAction → reportedToCouncil ∧ submittedToCommittee

end KoreanLaw.SustainableDevelopment
