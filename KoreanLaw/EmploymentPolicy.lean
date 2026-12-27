import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 고용정책 기본법 -/

namespace KoreanLaw.EmploymentPolicy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«근로자» : LegalTerm .employmentPolicy :=
  ⟨"근로자", "제2조", "이 법에서 \"근로자\"란 사업주에게 고용된 사람과 취업할 의사를 가진 사람을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«지역고용심의회» : Institution .employmentPolicy :=
  ⟨"지역고용심의회", "제10조제1항", .required, "고용에 관한 주요 사항을 심의하기 위하여 고용노동부에 고용정책심의회(이하 \"정책심의회\"라 한다)를 두고, 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도에 지역고용심의회를 둔다. 이 경우 「노사관계 발전 지원에 관한 법률」 제3조제1항에 따른 지역 노사민정 간 협력 활성화를 위한 협의체가 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도에 구성되어 있는 경우에는 이를 지역고용심의회로 볼 수 있다."⟩

/-- 제10조제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .employmentPolicy :=
  ⟨"전문위원회", "제10조제4항", .optional, "정책심의회를 효율적으로 운영하고 정책심의회의 심의 사항을 전문적으로 심의하도록 하기 위하여 정책심의회에 분야별로 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 모집·채용 단계의 차별 금지. -/
abbrev hiring (recruiting hiring reasonableGround discriminationOnListedBasis : Prop) : Prop :=
  (recruiting ∨ hiring) ∧ ¬ reasonableGround → ¬ discriminationOnListedBasis

/-- 제7조제2항. 고용서비스 제공자의 차별 금지. -/
abbrev service (providingService reasonableGround discriminationOnListedBasis : Prop) : Prop :=
  providingService ∧ ¬ reasonableGround → ¬ discriminationOnListedBasis

/-- 제8조제1항. 고용정책 기본계획. -/
abbrev nationalPlan (consultedRelevantAgencies : Prop) (intervalYears : Nat) : Prop :=
  consultedRelevantAgencies ∧ intervalYears = 5

/-- 제8조제3항. 고용정책 기본계획의 수립ㆍ시행 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems8p3
    (item1 : Prop) -- 고용에 관한 중장기 정책목표 및 방향
    (item2 : Prop) -- 인력의 수요와 공급에 영향을 미치는 경제, 산업, 교육, 복지 또는 인구정책 등의 동향(動向)에 관한 사항
    (item3 : Prop) -- 고용 동향과 인력의 수급 전망에 관한 사항
    (item4 : Prop) -- 제6조제1항 각 호의 사항에 관한 시책의 기본 방향에 관한 사항
    (item5 : Prop) -- 그 밖의 고용 관련 주요 시책에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제9조제1항. 지역고용계획 수립을 위한 심의. -/
abbrev localPlan (adopted regionalCouncilDeliberated : Prop) : Prop :=
  adopted → regionalCouncilDeliberated

/-- 제10조제1항. 고용정책 심의기구. -/
inductive Council where
  | national | regional
  deriving Repr, DecidableEq

/-- 제10조제3항. 고용정책심의회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem10p3
    (item1 : Prop) -- 근로자와 사업주를 대표하는 사람
    (item2 : Prop) -- 고용문제에 관하여 학식과 경험이 풍부한 사람
    (item3 : Prop) -- 「지방자치법」 제182조에 따른 전국 시ㆍ도지사 협의체에서 추천하는 사람
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제3항. 고용정책심의회의 수치 요건 ‘30명 이내’. -/
abbrev bound10p3 (persons : Nat) : Prop := persons ≤ 30

/-- 제13조제1항. 고용영향평가의 분석 대상. -/
abbrev assessment (changeInJobs employmentQuality : Prop) : Prop :=
  changeInJobs ∧ employmentQuality

/-- 제13조제2항. 고용영향평가 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem13p2
    (item1 : Prop) -- 「국가재정법」 제31조제1항에 따른 예산요구서에 포함된 세출예산사업
    (item2 : Prop) -- 「국가재정법」 제66조제5항에 따른 기금운용계획안에 포함된 기금사업
    : Prop :=
  item1 ∨ item2

/-- 제13조제3항. 고용영향평가 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem13p3
    (item1 : Prop) -- 관계 중앙행정기관의 장 또는 지방자치단체의 장이 고용영향평가를 요청하는 정책으로서 고용노동부장관이 고용영향평가가 필요하다고 인정하는 정책
    (item2 : Prop) -- 정책심의회에서 고용영향평가를 하기로 심의한 정책
    (item3 : Prop) -- 고용노동부장관이 직권으로 고용영향평가가 필요하다고 인정하는 정책
    (item4 : Prop) -- 대규모의 예산이 투입되는 정책으로서 대통령령으로 정하는 정책
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제9항. 고용영향평가 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem13p9
    (item1 : Prop) -- 국가나 지방자치단체가 출연한 연구기관(국가나 지방자치단체의 출연기관이 재출연한 연구기관을 포함한다)
    (item2 : Prop) -- 민간연구기관
    : Prop :=
  item1 ∨ item2

/-- 제15조의6제1항. 근로자 수에 따른 고용형태 공시 의무. -/
abbrev disclosure (annuallyDisclosed : Prop) (workers statutoryThreshold : Nat) : Prop :=
  statutoryThreshold ≤ workers → annuallyDisclosed

/-- 제16조제1항. 인력 수급 동향과 전망의 조사 및 공표. -/
abbrev laborForecast (surveyed preparedAnnually publishedAnnually : Prop) : Prop :=
  surveyed ∧ preparedAnnually ∧ publishedAnnually

/-- 제41조. 벌칙의 수치 요건 ‘10년 이하’. -/
abbrev bound41 (years : Nat) : Prop := years ≤ 10

/-- 제42조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem42p1
    (item1 : Prop) -- 제33조제1항을 위반하여 신고를 하지 아니하거나 거짓으로 신고한 자
    (item2 : Prop) -- 제38조제1항에 따른 보고를 하지 아니하거나 거짓으로 보고한 자
    (item3 : Prop) -- 제38조제2항에 따른 질문에 대하여 답변을 거부ㆍ방해 또는 기피하거나 거짓으로 답변한 자 또는 같은 항에 따른 검사를 거부ㆍ방해 또는 기피한 자
    : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.EmploymentPolicy
