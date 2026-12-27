import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 문화기본법 -/

namespace KoreanLaw.Culture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조. 정의 선언. -/
def «정의».«문화» : LegalTerm .culture :=
  ⟨"문화", "제3조", "이 법에서 “문화”란 문화예술, 생활 양식, 공동체적 삶의 방식, 가치 체계, 전통 및 신념 등을 포함하는 사회나 사회 구성원의 고유한 정신적ㆍ물질적ㆍ지적ㆍ감성적 특성의 총체를 말한다."⟩

/-- 제11조의2제1항. 설치 선언. -/
def «설치».«한국문화관광연구원» : Institution .culture :=
  ⟨"한국문화관광연구원", "제11조의2제1항", .required, "문화예술의 창달, 문화산업 및 관광진흥을 위한 연구, 조사, 평가를 추진하기 위하여 한국문화관광연구원(이하 “연구원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 문화권에 속하는 권리. -/
abbrev culturalRights (citizen equalTreatment freeCreation participation enjoyment : Prop) : Prop :=
  citizen → equalTreatment ∧ freeCreation ∧ participation ∧ enjoyment

/-- 제5조제1항. 문화예술 지원과 부당 간섭 금지. -/
abbrev support (state localGov promotesArts intervenes justCause : Prop) : Prop :=
  (state ∨ localGov) → promotesArts ∧ (intervenes → justCause)

/-- 제8조제1항. 문화 진흥 기본계획 수립 주기. -/
abbrev basicPlan (established : Prop) (years : Nat) : Prop := years = 5 ∧ established

/-- 제8조제3항. 문화진흥 기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems8p3
    (item1 : Prop) -- 국가 문화 발전의 목표와 방향
    (item2 : Prop) -- 문화진흥을 위한 문화정책의 기본 방향
    (item3 : Prop) -- 문화진흥을 위한 법령ㆍ제도의 마련 등 기반 조성에 관한 사항
    (item4 : Prop) -- 제9조 각 호의 사항과 관련한 문화정책
    (item5 : Prop) -- 국민의 문화적 삶의 질 향상을 위한 시책에 관한 사항
    (item6 : Prop) -- 문화권의 신장에 관한 사항
    (item6a2 : Prop) -- 장애인의 문화 활동 접근권 신장에 관한 사항
    (item7 : Prop) -- 문화ㆍ여가 시설 등의 조성과 활용에 관한 사항
    (item8 : Prop) -- 문화 인력의 양성과 문화교육의 활성화에 관한 사항
    (item9 : Prop) -- 문화정책 관련 조사ㆍ연구와 개발에 관한 사항
    (item10 : Prop) -- 문화 진흥을 위한 재원 조달과 그 운용에 관한 사항
    (item11 : Prop) -- 문화ㆍ여가 시설 등의 감염병 등에 대한 안전ㆍ위생ㆍ방역 관리에 관한 사항
    (item12 : Prop) -- 지역 간 문화 격차 해소 및 균형 있는 문화 진흥에 관한 사항
    (item13 : Prop) -- 그 밖에 문화 진흥을 위하여 필요한 사항으로서 대통령령으로 정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6a2 ∧ item7 ∧ item8 ∧ item9 ∧ item10
    ∧ item11 ∧ item12 ∧ item13

/-- 제8조의2제1항. 연도별 문화 진흥 시행계획. -/
abbrev annualPlan (centralAgencyHead plannedAnnually followsBasicPlan : Prop) : Prop :=
  centralAgencyHead → plannedAnnually ∧ followsBasicPlan

/-- 제9조의3제1항. 문화영향평가 수행기관의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem9a3p1
    (item1 : Prop) -- 국ㆍ공립 연구기관
    (item2 : Prop) -- 국가나 지방자치단체가 출연한 연구기관
    (item3 : Prop) -- 「고등교육법」 제2조에 따른 대학
    (item4 : Prop) -- 「민법」 제32조에 따라 설립된 법인으로서 문화 분야의 정책 연구와 학술 업무를 수행하는 비영리법인
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의3제3항. 문화영향평가 수행기관의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem9a3p3
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 지정을 받은 경우
    (item2 : Prop) -- 제4항에 따른 지정기준에 적합하지 아니하게 된 경우
    (item3 : Prop) -- 지정받은 업무를 정당한 사유 없이 1개월 이상 수행하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의4제3항. 문화영향평가 전담기관의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem9a4p3
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 지정을 받은 경우
    (item2 : Prop) -- 제4항에 따른 지정기준에 적합하지 아니하게 된 경우
    (item3 : Prop) -- 그 밖에 중대한 공익상의 사유로 평가 전담기관의 업무를 계속 수행하기 어렵게 된 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의4제3항. 문화영향평가 전담기관의 지정 등의 수치 요건 ‘6개월 이내’. -/
abbrev bound9a4p3 (months : Nat) : Prop := months ≤ 6

/-- 제12조제1항. 문화의 달. -/
def cultureMonth : Nat := 10

/-- 제12조제1항. 문화의 날. -/
abbrev cultureDay (isSaturday : Prop) (month weekOfMonth : Nat) : Prop :=
  month = cultureMonth ∧ weekOfMonth = 3 ∧ isSaturday

/-- 제12조제2항. 문화가 있는 날을 따로 지정ㆍ운영할 권한. -/
abbrev additionalCultureDay (minister mayDesignateAndOperate : Prop) : Prop :=
  minister → mayDesignateAndOperate

/-- 제12조제3항. 행사와 지정ㆍ운영에 관한 규정. -/
abbrev decree (eventsByDecree designationAndOperationByDecree : Prop) : Prop :=
  eventsByDecree ∧ designationAndOperationByDecree

/-- 제12조의2. 확정 후 국회 소관 상임위원회에 제출. -/
abbrev reporting (finalized submittedToCommittee withoutDelay : Prop) : Prop :=
  finalized → submittedToCommittee ∧ withoutDelay

/-- 제13조의2제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem13a2p1
    (item1 : Prop) -- 제11조의2제7항을 위반하여 한국문화관광연구원 또는 이와 유사한 명칭을 사용한 자
    (item2 : Prop) -- 제11조의3제7항을 위반하여 한국문화정보원 또는 이와 유사한 명칭을 사용한 자
    : Prop :=
  item1 ∨ item2

end KoreanLaw.Culture
