import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 법률구조법 -/

namespace KoreanLaw.LegalAid

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«법률구조» : LegalTerm .legalAid :=
  ⟨"법률구조", "제2조", "이 법에서 \"법률구조\"란 제1조의 목적을 달성하기 위하여 법률상담, 변호사나 「공익법무관에 관한 법률」에서 정한 공익법무관(이하 \"공익법무관\"이라 한다)에 의한 소송대리(訴訟代理), 그 밖에 법률 사무에 관한 모든 지원을 하는 것을 말한다."⟩

/-- 제8조. 설치 선언. -/
def «설치».«대한법률구조공단» : Institution .legalAid :=
  ⟨"대한법률구조공단", "제8조", .required, "법률구조를 효율적으로 추진하기 위하여 대한법률구조공단(이하 \"공단\"이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 법률구조의 지원 형태. -/
abbrev assistance (consultation representation otherLegalSupport : Prop) : Prop :=
  consultation ∨ representation ∨ otherLegalSupport

/-- 제3조. 법인의 등록 의무. -/
abbrev registration (corporation intendsLegalAid meetsRequirements registeredWithMinister : Prop) : Prop :=
  corporation ∧ intendsLegalAid → meetsRequirements ∧ registeredWithMinister

/-- 제4조. 정부 보조금 지급 사유. -/
abbrev subsidy (registeredCorporation legalAidCorporation deemedNecessary withinBudget : Prop) : Prop :=
  (registeredCorporation ∨ legalAidCorporation) ∧ deemedNecessary ∧ withinBudget

/-- 제7조제2항. 수수료 등의 징수 금지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem7p2
    (item1 : Prop) -- 「국가유공자 등 예우 및 지원에 관한 법률」 제6조제1항에 따라 등록된 국가유공자 및 그 유족
    (item2 : Prop) -- 「독립유공자예우에 관한 법률」 제6조제1항에 따라 등록된 독립유공자와 그 유족 또는 가족
    (item3 : Prop) -- 「5ㆍ18민주유공자예우 및 단체설립에 관한 법률」 제7조제1항에 따라 등록된 5ㆍ18민주유공자
    (item4 : Prop) -- 「국민기초생활 보장법」 제2조제2호에 따른 수급자
    (item5 : Prop) -- 「아동복지법」 제3조제4호에 따른 보호대상아동
    (item6 : Prop) -- 「기초연금법」 제3조에 따른 기초연금 수급권자
    (item7 : Prop) -- 「장애인복지법」 제2조제2항에 따른 장애인
    (item8 : Prop) -- 「한부모가족지원법」 제5조 및 제5조의2에 따른 보호대상자
    (item9 : Prop) -- 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인과 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인
    (item10 : Prop) -- 「수산업법」 제2조제14호에 따른 어획물운반업종사자
    (item11 : Prop) -- 그 밖에 대통령령으로 정하는 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제9조. 대한법률구조공단의 법인격. -/
def hasCorporatePersonality : Bool := true

/-- 제11조제1항. 정관 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems11p1
    (item1 : Prop) -- 설립 목적
    (item2 : Prop) -- 명칭
    (item3 : Prop) -- 주된 사무소, 지부 및 출장소에 관한 사항
    (item4 : Prop) -- 임직원에 관한 사항
    (item5 : Prop) -- 이사회에 관한 사항
    (item6 : Prop) -- 업무에 관한 사항
    (item7 : Prop) -- 재산과 회계에 관한 사항
    (item8 : Prop) -- 공고에 관한 사항
    (item9 : Prop) -- 정관의 변경에 관한 사항
    (item10 : Prop) -- 내부 규정의 제정ㆍ개정 및 폐지에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제13조제1항. 공단 임원 정수. -/
abbrev officers (directors chairs auditors : Nat) : Prop :=
  chairs = 1 ∧ 1 ≤ directors ∧ directors ≤ 14 ∧ auditors = 1

/-- 제13조제3항. 임원 및 그 임기의 임기 연수. -/
def termYears13p3 : Nat := 3

/-- 제14조제1항. 이사장 직무. -/
abbrev presidentDuties (representation overallManagement : Prop) : Prop :=
  representation ∧ overallManagement

/-- 제15조. 임원의 결격사유 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem15
    (item1 : Prop) -- 대한민국 국민이 아닌 자
    (item2 : Prop) -- 「국가공무원법」 제33조 각 호의 어느 하나에 해당하는 자
    : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 임원의 당연퇴직. -/
abbrev retirement (disqualification retired : Prop) : Prop := disqualification → retired

/-- 제16조제2항. 임원의 해임 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem16p2
    (item1 : Prop) -- 신체장애나 정신장애로 직무수행이 매우 곤란하게 되거나 불가능하게 된 경우
    (item2 : Prop) -- 고의 또는 중대한 과실로 공단에 손실을 입힌 경우
    (item3 : Prop) -- 직무상 의무를 위반하거나 그 밖에 임원으로서 적합하지 못한 비행(非行)을 한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 법률구조위원 위촉. -/
abbrev appointment (neededForLitigation attorney : Prop) : Prop :=
  neededForLitigation ∧ attorney

/-- 제29조제2항. 사업계획 및 예산안. -/
abbrev businessPlan (plan budget submittedBeforeYear approved : Prop) : Prop :=
  plan ∧ budget ∧ submittedBeforeYear ∧ approved

/-- 제29조제3항. 실적과 결산서의 다음 사업연도 제출 기한. -/
abbrev accounts (month : Nat) : Prop := 1 ≤ month ∧ month ≤ 4

/-- 제37조. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound37 (years : Nat) : Prop := years ≤ 1

end KoreanLaw.LegalAid
