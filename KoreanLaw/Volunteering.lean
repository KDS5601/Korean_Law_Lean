import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자원봉사활동 기본법 -/

namespace KoreanLaw.Volunteering

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«자원봉사활동» : LegalTerm .volunteering :=
  ⟨"자원봉사활동", "제3조제1호", "\"자원봉사활동\"이란 개인 또는 단체가 지역사회ㆍ국가 및 인류사회를 위하여 대가 없이 자발적으로 시간과 노력을 제공하는 행위를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«자원봉사자» : LegalTerm .volunteering :=
  ⟨"자원봉사자", "제3조제2호", "\"자원봉사자\"란 자원봉사활동을 하는 사람을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«자원봉사단체» : LegalTerm .volunteering :=
  ⟨"자원봉사단체", "제3조제3호", "\"자원봉사단체\"란 자원봉사활동을 주된 사업으로 하거나 이를 지원하기 위하여 설립된 비영리 법인 또는 단체를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«자원봉사센터» : LegalTerm .volunteering :=
  ⟨"자원봉사센터", "제3조제4호", "\"자원봉사센터\"란 자원봉사활동의 개발ㆍ장려ㆍ연계ㆍ협력 등의 사업을 수행하기 위하여 법령과 조례 등에 따라 설치된 기관ㆍ법인ㆍ단체 등을 말한다."⟩

/-- 제5조제2항. 정의 선언. -/
def «정의».«선거운동» : LegalTerm .volunteering :=
  ⟨"선거운동", "제5조제2항", "제1항에서 \"선거운동\"이란 「공직선거법」 제58조제1항에 따른 선거운동을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«자원봉사진흥위원회» : Institution .volunteering :=
  ⟨"자원봉사진흥위원회", "제8조제1항", .required, "자원봉사활동에 관한 주요 정책을 심의하기 위하여 행정안전부장관 소속으로 관계 공무원 및 민간 전문가로 구성된 자원봉사진흥위원회를 둔다."⟩

/-- 제8조제3항. 설치 선언. -/
def «설치».«실무위원회» : Institution .volunteering :=
  ⟨"실무위원회", "제8조제3항", .optional, "제2항에 따른 심의 사항을 미리 검토하고 관계 기관 간의 협의 사항을 정리하기 위하여 자원봉사진흥위원회에 실무위원회를 둘 수 있다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«한국자원봉사협의회» : Institution .volunteering :=
  ⟨"한국자원봉사협의회", "제17조제1항", .optional, "자원봉사단체는 전국 단위의 자원봉사활동을 진흥ㆍ촉진하기 위한 다음 각 호의 활동을 하기 위하여 한국자원봉사협의회를 설립할 수 있다.\n1. 회원단체 간의 협력 및 사업 지원\n2. 자원봉사활동의 진흥을 위한 대국민 홍보 및 국제교류\n3. 자원봉사활동과 관련된 정책의 개발 및 조사ㆍ연구\n4. 자원봉사활동과 관련된 정책의 건의\n5. 자원봉사활동과 관련된 정보의 연계 및 지원\n6. 그 밖에 자원봉사활동의 진흥과 관련하여 국가 및 지방자치단체로부터 위탁받은 사업"⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«자원봉사센터» : Institution .volunteering :=
  ⟨"자원봉사센터", "제19조제1항", .optional, "국가기관 및 지방자치단체는 자원봉사센터를 설치할 수 있다. 이 경우 자원봉사센터를 법인으로 하여 운영하거나 비영리 법인에 위탁하여 운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 국가와 지방자치단체의 책무. -/
abbrev promotion (state localGov policyPrepared encouraged supported : Prop) : Prop :=
  (state ∨ localGov) → policyPrepared ∧ encouraged ∧ supported

/-- 제5조의2. 자원봉사활동의 강요 금지. -/
abbrev noCoercion (forcesIndividual forcesGroup : Prop) : Prop :=
  ¬ (forcesIndividual ∨ forcesGroup)

/-- 제9조제1항. 자원봉사활동의 진흥에 관한 국가기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound9p1 (years : Nat) : Prop := years = 5

/-- 제9조제2항. 자원봉사활동의 진흥에 관한 국가기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

end KoreanLaw.Volunteering
