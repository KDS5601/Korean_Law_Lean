import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 성별영향평가법 -/

namespace KoreanLaw.GenderAssessment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«성별영향평가» : LegalTerm .genderAssessment :=
  ⟨"성별영향평가", "제2조제1호", "“성별영향평가”란 중앙행정기관의 장 및 지방자치단체의 장이 정책을 수립하거나 시행하는 과정에서 그 정책이 성평등에 미칠 영향을 평가하여 정책이 성평등의 실현에 기여할 수 있도록 하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중앙행정기관» : LegalTerm .genderAssessment :=
  ⟨"중앙행정기관", "제2조제2호", "“중앙행정기관”이란 「정부조직법」에 따른 중앙행정기관 및 그 밖의 법률에 따라 설치된 중앙행정기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지방자치단체» : LegalTerm .genderAssessment :=
  ⟨"지방자치단체", "제2조제3호", "“지방자치단체”란 「지방자치법」에 따른 지방자치단체와 특별시ㆍ광역시ㆍ도ㆍ특별자치도의 교육청을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«중앙성별영향평가위원회» : Institution .genderAssessment :=
  ⟨"중앙성별영향평가위원회", "제13조제1항", .required, "성별영향평가제도의 운영 및 개선 등에 관한 사항을 심의ㆍ조정하기 위하여 성평등가족부장관 소속으로 중앙성별영향평가위원회(이하 이 조에서 “중앙위원회”라 한다)를 둔다."⟩

/-- 제13조의2제1항. 설치 선언. -/
def «설치».«지방성별영향평가위원회» : Institution .genderAssessment :=
  ⟨"지방성별영향평가위원회", "제13조의2제1항", .required, "성별영향평가제도의 운영 등에 관한 사항을 심의ㆍ조정하기 위하여 지방자치단체의 장 소속으로 지방성별영향평가위원회(이하 이 조에서 “지방위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조. 대상 정책 관련 소관 법령 제정ㆍ개정 시 법제처 심사 전 평가. -/
abbrev assessmentBeforeReview (enacted amended assessedBeforeReview : Prop) : Prop :=
  enacted ∨ amended → assessedBeforeReview

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제2항. 성별영향평가서의 작성 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 성별영향평가결과의 반영 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제3항. 특정성별영향평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제2항. 지방자치단체의 특정성별영향평가 중 ‘매년’의 주기. -/
abbrev annual10s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 정책 등 개선 권고 및 의견 표명 중 ‘30일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조제3항. 정책 등 개선 권고 및 의견 표명 중 ‘30일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 종합분석보고서의 작성과 제출 등 중 ‘1회 이상’. -/
abbrev bound12p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제17조제1항. 성별영향평가기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.GenderAssessment
