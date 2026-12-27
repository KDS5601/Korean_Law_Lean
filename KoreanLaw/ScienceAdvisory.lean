import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가과학기술자문회의법 -/

namespace KoreanLaw.ScienceAdvisory

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .scienceAdvisory :=
  ⟨"소위원회", "제6조제1항", .optional, "자문회의에서 위임한 사항을 처리하거나, 자문사항에 대한 사전 검토를 위하여 소위원회를 둘 수 있다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .scienceAdvisory :=
  ⟨"운영위원회", "제7조제1항", .required, "심의회의는 그 심의사항(제3항 및 제4항에 따른 심의사항은 제외한다)에 관한 사전 검토 및 실무적인 자문과 대통령령으로 정하는 바에 따라 심의회의가 위임한 안건을 심의하기 위하여 운영위원회를 둔다."⟩

/-- 제7조제2항. 설치 선언. -/
def «설치».«전문위원회» : Institution .scienceAdvisory :=
  ⟨"전문위원회", "제7조제2항", .optional, "운영위원회는 안건을 효율적으로 검토하기 위하여 필요한 경우에는 분야별로 전문위원회를 둘 수 있다."⟩

/-- 제7조제3항. 설치 선언. -/
def «설치».«특별위원회» : Institution .scienceAdvisory :=
  ⟨"특별위원회", "제7조제3항", .optional, "심의회의는 소관사항 중 특별한 사안에 관한 사전 검토, 실무적 자문 및 심의회의로부터 위임받은 특별한 사항을 심의하는 특별위원회를 둘 수 있다. 이 경우 특별위원회의 사전 검토 및 실무적 자문을 거친 사안은 운영위원회의 사전 검토 및 실무적 자문을 거친 것으로 본다."⟩

/-- 제7조제4항. 설치 선언. -/
def «설치».«지방과학기술진흥협의회» : Institution .scienceAdvisory :=
  ⟨"지방과학기술진흥협의회", "제7조제4항", .required, "다음 각 호의 사항을 심의하기 위하여 대통령령으로 정하는 바에 따라 심의회의에 지방과학기술진흥협의회를 둔다.\n1. 「과학기술기본법」 제8조제1항 및 제3항에 따른 지방과학기술진흥종합계획과 연도별 시행계획의 수립에 관한 사항\n2. 중앙행정기관이나 지방자치단체가 지방과학기술진흥을 위하여 추진하는 시책 또는 사업의 조정에 관한 사항\n3. 지방과학기술 관련 국가연구개발사업 예산의 효율적 운영에 관한 사항\n4. 지방자치단체 간 과학기술의 교류와 협력에 관한 사항\n5. 그 밖에 지방과학기술진흥협의회의 위원장이 회의에 의제로 부치는 사항"⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«기초연구진흥협의회» : Institution .scienceAdvisory :=
  ⟨"기초연구진흥협의회", "제7조제5항", .required, "기초연구 투자에 관한 분석과 정책방향 등을 포함한 다음 각 호의 사항을 심의하기 위하여 대통령령으로 정하는 바에 따라 심의회의에 기초연구진흥협의회를 둔다.\n1. 「기초연구진흥 및 기술개발지원에 관한 법률」 제5조에 따른 기초연구진흥종합계획의 사전 심의ㆍ조정에 관한 사항\n2. 중앙행정기관 간의 기초연구의 역할 정립 및 중복투자 조정에 관한 사항\n3. 매년 국가연구개발사업 예산 중 기초연구비의 비율 산정에 관한 사항\n4. 그 밖에 기초연구의 진흥에 필요한 사항으로서 과학기술정보통신부장관이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제7항. 국가과학기술자문회의 회의록 작성·보존과 비공개 사유. -/
abbrev minutes (recorded kept exempt disclosed : Prop) : Prop :=
  recorded ∧ kept ∧ (¬exempt → disclosed)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 구성 중 ‘30명 이내’. -/
abbrev bound3p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제5조제3항. 회의 중 ‘20명 이하’. -/
abbrev bound5p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제5조제4항. 회의 중 ‘20명 이하’. -/
abbrev bound5p4 (people : Nat) : Prop :=
  people ≤ 20

/-- 제5조제5항. 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes5p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제7조제5항제3호. 심의회의의 운영위원회 등 중 ‘매년’의 주기. -/
abbrev annual7p5i3 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.ScienceAdvisory
