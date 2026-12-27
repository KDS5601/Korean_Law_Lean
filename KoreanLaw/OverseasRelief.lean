import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해외긴급구호에 관한 법률 -/

namespace KoreanLaw.OverseasRelief

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해외재난» : LegalTerm .overseasRelief :=
  ⟨"해외재난", "제2조제1호", "“해외재난”이란 대한민국의 영역 밖에서 발생한 다음 각 목의 어느 하나에 해당하는 것을 포함하여 신체 및 재산상의 대규모 피해를 주는 재난을 말한다.\n가. 지진, 홍수, 태풍 및 그 밖에 이에 준하는 자연현상으로 인하여 발생하는 재난\n나. 전쟁, 분쟁, 테러, 감염병 등 정치적ㆍ사회적 위기로 인하여 인구의 상당수가 사망, 질병, 생활환경 파괴 위험에 노출되어 발생하는 재난\n다. 그 밖의 가목과 나목에 준하는 재해 또는 사고"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해외긴급구호» : LegalTerm .overseasRelief :=
  ⟨"해외긴급구호", "제2조제2호", "“해외긴급구호”란 해외재난에 의하여 발생한 피해의 감소ㆍ복구 또는 인명구조ㆍ의료구호 등 정부 차원에서 피해국을 긴급히 지원하는 모든 활동을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«민ㆍ관합동 해외긴급구호협의회» : Institution .overseasRelief :=
  ⟨"민ㆍ관합동 해외긴급구호협의회", "제8조제1항", .required, "정부는 대통령령으로 정하는 대규모 해외재난과 관련하여 해외긴급구호의 원활한 수행에 필요한 기본적 사항을 심의ㆍ의결하기 위하여 민ㆍ관합동 해외긴급구호협의회(이하 “협의회”라 한다)를 설치ㆍ운영하여야 한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«해외긴급구호본부» : Institution .overseasRelief :=
  ⟨"해외긴급구호본부", "제10조제1항", .optional, "외교부장관은 협의회 의결의 신속한 이행에 필요한 조치를 취하기 위하여 해외긴급구호가 종료될 때까지 해외긴급구호본부(이하 “구호본부”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 해외긴급구호기본대책의 수립 등. 2년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 2 ∧ drawnUp

/-- 제17조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
외교부장관이 제16조에 따라 위탁한 업무에 종사하는 법인 또는 단체의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 해외긴급구호기본대책의 수립 등 중 ‘2년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 2

/-- 제6조제3항. 해외긴급구호기본대책의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조의3제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.OverseasRelief
