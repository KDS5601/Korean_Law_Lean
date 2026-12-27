import KoreanLaw.Core

/-! 지속가능발전 기본법 -/

namespace KoreanLaw.SustainableDevelopment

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
