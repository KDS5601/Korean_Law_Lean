import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 탄소소재 융복합기술 개발 및 기반 조성 지원에 관한 법률 -/

namespace KoreanLaw.CarbonMaterials

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«탄소소재» : LegalTerm .carbonMaterials :=
  ⟨"탄소소재", "제2조제1호", "“탄소소재”란 탄소원료(원유ㆍ가스ㆍ석탄)를 이용하여 제조한 탄소섬유, 인조흑연, 활성탄소, 카본블랙 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«탄소소재 융복합기술» : LegalTerm .carbonMaterials :=
  ⟨"탄소소재 융복합기술", "제2조제2호", "“탄소소재 융복합기술”이란 탄소소재 자체 또는 탄소소재를 플라스틱 등과 융복합한 소재의 물리적ㆍ화학적ㆍ생물학적 특성을 개선하는 기술을 말한다."⟩

/-- 제9조의2제1항. 설치 선언. -/
def «설치».«한국탄소산업진흥원» : Institution .carbonMaterials :=
  ⟨"한국탄소산업진흥원", "제9조의2제1항", .required, "탄소소재 융복합기술 육성ㆍ발전을 효율적으로 지원하기 위하여 한국탄소산업진흥원(이하 “진흥원”이라 한다)을 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의2제8항. 진흥원에 대한 민법상 재단법인 규정 준용. -/
abbrev supplementary (matterOfInstitute providedHere civilFoundationRulesApply : Prop) : Prop :=
  matterOfInstitute ∧ ¬providedHere → civilFoundationRulesApply

/-- 제15조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제13조제2항에 따라 산업통상부장관으로부터 위탁받은 업무에 종사하는 기관이나 법인ㆍ단체의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 탄소소재 융복합기술 개발활동 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 탄소소재 융복합기술정보관리전문기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제3항제4호. 탄소소재 융복합기술정보관리전문기관 중 ‘6개월 이내’. -/
abbrev bound7p3i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제3항. 탄소소재 융복합기술 전문인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.CarbonMaterials
