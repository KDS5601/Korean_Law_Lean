import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정부업무평가 기본법 -/

namespace KoreanLaw.GovernmentEvaluation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«평가» : LegalTerm .governmentEvaluation :=
  ⟨"평가", "제2조제1호", "\"평가\"라 함은 일정한 기관ㆍ법인 또는 단체가 수행하는 정책ㆍ사업ㆍ업무 등(이하 \"정책등\"이라 한다)에 관하여 그 계획의 수립과 집행과정 및 결과 등을 점검ㆍ분석ㆍ평정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정부업무평가» : LegalTerm .governmentEvaluation :=
  ⟨"정부업무평가", "제2조제2호", "\"정부업무평가\"라 함은 국정운영의 능률성ㆍ효과성 및 책임성을 확보하기 위하여 다음 각 목의 기관ㆍ법인 또는 단체(이하 \"평가대상기관\"이라 한다)가 행하는 정책등을 평가하는 것을 말한다.\n가. 중앙행정기관(대통령령이 정하는 대통령 소속기관 및 국무총리 소속기관ㆍ보좌기관을 포함한다. 이하 같다)\n나. 지방자치단체\n다. 중앙행정기관 또는 지방자치단체의 소속기관\n라. 공공기관"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자체평가» : LegalTerm .governmentEvaluation :=
  ⟨"자체평가", "제2조제3호", "\"자체평가\"라 함은 중앙행정기관 또는 지방자치단체가 소관 정책등을 스스로 평가하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«특정평가» : LegalTerm .governmentEvaluation :=
  ⟨"특정평가", "제2조제4호", "\"특정평가\"라 함은 국무총리가 중앙행정기관을 대상으로 국정을 통합적으로 관리하기 위하여 필요한 정책등을 평가하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재평가» : LegalTerm .governmentEvaluation :=
  ⟨"재평가", "제2조제5호", "\"재평가\"라 함은 이미 실시된 평가의 결과ㆍ방법 및 절차에 관하여 그 평가를 실시한 기관 외의 기관이 다시 평가하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«성과관리» : LegalTerm .governmentEvaluation :=
  ⟨"성과관리", "제2조제6호", "\"성과관리\"라 함은 정부업무를 추진함에 있어서 기관의 임무, 중ㆍ장기 목표, 연도별 목표 및 성과지표를 수립하고, 그 집행과정 및 결과를 경제성ㆍ능률성ㆍ효과성 등의 관점에서 관리하는 일련의 활동을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .governmentEvaluation :=
  ⟨"공공기관", "제2조제7호", "\"공공기관\"이라 함은 다음 각 목의 어느 하나에 해당하는 기관ㆍ법인 또는 단체를 말한다.\n가. 「공공기관의 운영에 관한 법률」 제5조제3항에 따라 지정된 공기업 및 준정부기관\n나. 삭제\n다. 「지방공기업법」 제49조의 규정에 의한 지방공사 및 동법 제76조의 규정에 의한 지방공단\n라. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조 또는 제18조의 규정에 의한 연구기관 또는 연구회\n마. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조 또는 제18조의 규정에 의한 연구기관 또는 연구회\n바. 「지방자치단체출연 연구원의 설립 및 운영에 관한 법률」 제4조의 규정에 의한 지방자치단체출연연구원\n사. 그 밖에 대통령령이 정하는 기관ㆍ법인 또는 단체"⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«정부업무평가위원회» : Institution .governmentEvaluation :=
  ⟨"정부업무평가위원회", "제9조제1항", .required, "정부업무평가의 실시와 평가기반의 구축을 체계적ㆍ효율적으로 추진하기 위하여 국무총리 소속하에 정부업무평가위원회를 둔다."⟩

/-- 제10조제9항. 설치 선언. -/
def «설치».«실무위원회» : Institution .governmentEvaluation :=
  ⟨"실무위원회", "제10조제9항", .optional, "위원회의 심의ㆍ의결사항 중 자체평가 및 특정평가에 관한 안건을 미리 검토ㆍ조정하고 위원회로부터 위임받은 사항을 처리하기 위하여 위원회에 실무위원회를 둘 수 있다."⟩

/-- 제14조제2항. 설치 선언. -/
def «설치».«자체평가위원회_제14조제2항» : Institution .governmentEvaluation :=
  ⟨"자체평가위원회", "제14조제2항", .required, "중앙행정기관의 장은 자체평가조직 및 자체평가위원회를 구성ㆍ운영하여야 한다. 이 경우 평가의 공정성과 객관성을 확보하기 위하여 자체평가위원의 3분의 2이상은 민간위원으로 하여야 한다."⟩

/-- 제18조제2항. 설치 선언. -/
def «설치».«자체평가위원회_제18조제2항» : Institution .governmentEvaluation :=
  ⟨"자체평가위원회", "제18조제2항", .required, "지방자치단체의 장은 자체평가조직 및 자체평가위원회를 구성ㆍ운영하여야 한다. 이 경우 평가의 공정성과 객관성을 담보하기 위하여 자체평가위원의 3분의 2이상은 민간위원으로 하여야 한다."⟩

/-- 제21조제4항. 설치 선언. -/
def «설치».«지방자치단체합동평가위원회» : Institution .governmentEvaluation :=
  ⟨"지방자치단체합동평가위원회", "제21조제4항", .optional, "행정안전부장관은 지방자치단체에 대한 합동평가를 효율적으로 추진하기 위하여 행정안전부장관 소속하에 지방자치단체합동평가위원회를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제2항. 성과관리전략계획 타당성 검토의 최대 간격. -/
abbrev strategyReview (yearsBetweenReviews : Nat) : Prop := yearsBetweenReviews ≤ 3

/-- 제8조제2항. 정부업무평가기본계획 타당성 검토의 최대 간격. -/
abbrev evaluationReview (yearsBetweenReviews : Nat) : Prop := yearsBetweenReviews ≤ 3

/-- 제8조제2항. 정부업무평가기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems8p2
    (item1 : Prop) -- 정부업무 성과관리 및 평가에 관한 정책의 기본방향에 관한 사항
    (item2 : Prop) -- 정부업무평가제도의 발전방향에 관한 기본적인 사항
    (item3 : Prop) -- 정부업무평가와 관련한 연구ㆍ개발에 관한 사항
    (item4 : Prop) -- 각종 평가제도와 평가방법 등의 실효성 확보에 관한 사항
    (item5 : Prop) -- 평가관련 인력의 전문성ㆍ독립성 확보에 관한 사항
    (item6 : Prop) -- 제13조제1항의 규정에 의한 전자통합평가체계(이하 "전자통합평가체계"라 한다)의 구축ㆍ운영 및 개선에 관한 사항
    (item7 : Prop) -- 평가관련 예산ㆍ조직 등의 지원에 관한 사항
    (item8 : Prop) -- 그 밖에 대통령령이 정하는 평가업무의 발전에 관한 주요 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제3항. 연도별 시행계획의 수립 시한. -/
abbrev annualDeadline (month : Nat) : Prop := 1 ≤ month ∧ month ≤ 3

/-- 제10조제1항. 위원회 구성. -/
abbrev commission (members chairs : Nat) : Prop := chairs = 2 ∧ 2 ≤ members ∧ members ≤ 15

/-- 제10조제5항. 위원회의 구성 및 운영의 임기 연수. -/
def termYears10p5 : Nat := 2

/-- 제14조제2항. 중앙행정기관 자체평가위원회의 민간위원 비율. -/
abbrev centralCommittee (total privateMembers : Nat) : Prop :=
  0 < total ∧ privateMembers ≤ total ∧ twoThirds privateMembers total

/-- 제16조제1항. 자체평가계획 제출 시한. -/
abbrev submission (month : Nat) : Prop := 1 ≤ month ∧ month ≤ 4

/-- 제16조제3항. 평가 결과 제출 시한. -/
abbrev report (month : Nat) : Prop := 1 ≤ month ∧ month ≤ 3

/-- 제18조제2항. 지방자치단체 자체평가위원회의 민간위원 비율. -/
abbrev localCommittee (total privateMembers : Nat) : Prop :=
  0 < total ∧ privateMembers ≤ total ∧ twoThirds privateMembers total

end KoreanLaw.GovernmentEvaluation
