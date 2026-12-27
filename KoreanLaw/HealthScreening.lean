import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건강검진기본법 -/

namespace KoreanLaw.HealthScreening

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«건강검진» : LegalTerm .healthScreening :=
  ⟨"건강검진", "제3조제1호", "\"건강검진\"이란 건강상태 확인과 질병의 예방 및 조기발견을 목적으로 제2호에 따른 건강검진기관을 통하여 진찰 및 상담, 이학적 검사, 진단검사, 병리검사, 영상의학 검사 등 의학적 검진을 시행하는 것을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«건강검진기관» : LegalTerm .healthScreening :=
  ⟨"건강검진기관", "제3조제2호", "\"건강검진기관(이하 \"검진기관\"이라 한다)\"이란 국가건강검진을 실시하기 위하여 제14조에 따라 지정을 받아 건강검진을 시행하는 기관을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«국가건강검진» : LegalTerm .healthScreening :=
  ⟨"국가건강검진", "제3조제3호", "\"국가건강검진\"이란 제11조 및 제12조에 따라 국가와 지방자치단체가 시행하는 건강검진으로 다음 각 목과 같다.\n가. 「모자보건법」에 따른 영유아에 대한 건강검진\n나. 「영유아보육법」에 따른 영유아에 대한 건강검진\n다. 「학교보건법」에 따른 초ㆍ중ㆍ고등학교 학생의 건강검사\n라. 「청소년복지지원법」에 따른 청소년 건강진단\n마. 「국민건강보험법」에 따른 건강검진\n바. 「산업안전보건법」에 따른 일반건강진단\n사. 「의료급여법」에 따른 건강검진\n아. 「암관리법」에 따른 암검진\n자. 「노인복지법」에 따른 건강진단\n차. 그 밖에 보건복지부령으로 정하는 건강검진"⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«건강검진자료» : LegalTerm .healthScreening :=
  ⟨"건강검진자료", "제3조제4호", "\"건강검진자료(이하 \"검진자료\"라 한다)\"란 국가건강검진을 통하여 얻은 개인의 신상정보로서 문진ㆍ진찰ㆍ의사소견 및 각종 검사결과 등 건강검진에 관한 문서 또는 광ㆍ전자적 방식으로 처리한 부호ㆍ문자ㆍ음성 및 영상 등의 자료를 말한다."⟩

/-- 제8조. 설치 선언. -/
def «설치».«국가건강검진위원회» : Institution .healthScreening :=
  ⟨"국가건강검진위원회", "제8조", .required, "건강검진종합계획의 수립 등 국가건강검진에 관한 중요한 사항을 결정하기 위하여 보건복지부장관 소속으로 국가건강검진위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제9조제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .healthScreening :=
  ⟨"전문위원회", "제9조제4항", .optional, "위원회는 산하에 건강검진 지침 개발, 평가 및 질 관리 등 대통령령으로 정하는 전문적인 사항을 검토하기 위하여 분과별 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조. 공공과 민간의 협력. -/
abbrev cooperation (healthWorker publicProvider privateProvider cooperationEffort : Prop) : Prop :=
  (healthWorker ∨ publicProvider ∨ privateProvider) → cooperationEffort

/-- 제7조제1항. 다른 법률과의 관계. -/
abbrev applicability (nationalScreening otherLawGoverns thisActApplies : Prop) : Prop :=
  nationalScreening ∧ ¬ otherLawGoverns → thisActApplies

/-- 제9조제1항. 위원회의 구성 중 수치 기준 ‘15인 이내’. -/
abbrev bound9p1 (people : Nat) : Prop := people ≤ 15

/-- 제11조제1항. 건강검진종합계획 중 수치 기준 ‘5년마다’. -/
abbrev bound11p1 (years : Nat) : Prop := years = 5

/-- 제11조제2항. 건강검진종합계획 중 각 호의 결합(모두). -/
abbrev items11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제16조제1항. 검진기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev items16p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제1항. 검진기관의 지정취소 등 중 수치 기준 ‘6개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop := months ≤ 6

/-- 제16조제2항. 검진기관의 지정취소 등 중 수치 기준 ‘2년 이내’. -/
abbrev bound16p2 (years : Nat) : Prop := years ≤ 2

/-- 제28조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound28_1 (years : Nat) : Prop := years ≤ 3

/-- 제28조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound28_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

end KoreanLaw.HealthScreening
