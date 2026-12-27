import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업기본법 -/

namespace KoreanLaw.SmallEnterprises

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제20조의4제1항. 설치 선언. -/
def «설치».«중소기업정책심의회» : Institution .smallEnterprises :=
  ⟨"중소기업정책심의회", "제20조의4제1항", .required, "중소기업 보호ㆍ육성과 관련된 주요 정책 및 계획과 그 이행에 관한 사항을 심의ㆍ조정하기 위하여 중소벤처기업부에 중소기업정책심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제20조의4제7항. 설치 선언. -/
def «설치».«전문위원회» : Institution .smallEnterprises :=
  ⟨"전문위원회", "제20조의4제7항", .optional, "실무조정회의는 소관 사항을 전문적으로 검토하기 위하여 분과별 전문위원회를 둘 수 있다."⟩

/-- 제25조의2제1항. 설치 선언. -/
def «설치».«중소벤처기업연구원» : Institution .smallEnterprises :=
  ⟨"중소벤처기업연구원", "제25조의2제1항", .required, "정부는 중소기업ㆍ벤처기업(「벤처기업육성에 관한 특별법」 제2조제1항에 따른 벤처기업을 말한다. 이하 같다) 관련 시책의 수립 등에 필요한 조사, 연구, 교육 및 평가를 추진하기 위하여 중소벤처기업연구원(이하 “연구원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 중소기업자의 범위 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem2p1
    (item1 : Prop) -- 다음 각 목의 요건을 모두 갖추고 영리를 목적으로 사업을 하는 기업
    (item2 : Prop) -- 「사회적기업 육성법」 제2조제1호에 따른 사회적기업 중에서 대통령령으로 정하는 사회적기업
    (item3 : Prop) -- 「협동조합 기본법」 제2조에 따른 협동조합, 협동조합연합회, 사회적협동조합, 사회적협동조합연합회, 이종(異種)협동조합연합회(이 법 제2조제1항 각 호에 따른 중소기업을 회원으로 하는 경우로 한정한다) 중 대통령령으로 정하는 자
    (item4 : Prop) -- 「소비자생활협동조합법」 제2조에 따른 조합, 연합회, 전국연합회 중 대통령령으로 정하는 자
    (item5 : Prop) -- 「중소기업협동조합법」 제3조에 따른 협동조합, 사업협동조합, 협동조합연합회 중 대통령령으로 정하는 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제2조제2항. 대통령령상 구분기준에 따른 중소기업의 종류. -/
inductive EnterpriseSize where
  | small | medium
  deriving Repr, DecidableEq

/-- 제3조제1항. 지원대상의 특성을 고려한 시책 수립과 실시. -/
abbrev policy (government considersCapacityAndEnvironment tailored planned implemented : Prop) : Prop :=
  government → considersCapacityAndEnvironment ∧ tailored ∧ planned ∧ implemented

/-- 제4조제2항. 중소기업시책 실시 협력. -/
abbrev cooperation (enterpriseOperator relatedPerson cooperatesWithState cooperatesWithLocalGov : Prop) : Prop :=
  (enterpriseOperator ∨ relatedPerson) → cooperatesWithState ∧ cooperatesWithLocalGov

/-- 제4조의3. 중소기업 보호ㆍ육성 입법. -/
abbrev legislation (concernsSMEs enacting amending conformsToPurpose : Prop) : Prop :=
  concernsSMEs ∧ (enacting ∨ amending) → conformsToPurpose

/-- 제5조제1항. 창업 촉진과 성장ㆍ발전 지원. -/
abbrev startup (government startupPromotion growthSupport : Prop) : Prop :=
  government → startupPromotion ∧ growthSupport

/-- 제7조제1항. 공공조달 수주 기회 확대. -/
abbrev procurement (publicBuyer procuresGoods procuresServices measuresToIncreaseOpportunities : Prop) : Prop :=
  publicBuyer ∧ (procuresGoods ∨ procuresServices) → measuresToIncreaseOpportunities

/-- 제9조. 구조 고도화를 위한 시책. -/
abbrev restructuring (government facilitatesIncorporation facilitatesBusinessTransition facilitatesMergers : Prop) : Prop :=
  government → facilitatesIncorporation ∧ facilitatesBusinessTransition ∧ facilitatesMergers

/-- 제12조. 공제제도 확립 시책. -/
abbrev mutualAid (government promotesMutualAidSystem : Prop) : Prop :=
  government → promotesMutualAidSystem

/-- 제16조. 소기업의 경영 개선ㆍ발전 대책. -/
abbrev smallEnterprisePolicy (size : EnterpriseSize) (improvement development : Prop) : Prop :=
  size = .small → improvement ∧ development

/-- 제18조의2제1항. 중소기업 육성 재원의 지속적ㆍ안정적 확보. -/
abbrev funding (continuous stable : Prop) : Prop := continuous ∧ stable

/-- 제19조의2제1항. 중소기업 육성에 관한 종합계획 수립의 주기 중 ‘3년마다’. -/
def intervalYears19a2p1 : Nat := 3

/-- 제19조의2제3항. 중소기업 육성에 관한 종합계획 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems19a2p3
    (item1 : Prop) -- 중소기업 육성 정책의 기본목표와 추진방향
    (item2 : Prop) -- 중소기업 육성과 관련된 제도 및 법령의 개선
    (item3 : Prop) -- 중소기업의 경영 합리화와 기술 향상에 관한 사항
    (item4 : Prop) -- 중소기업의 판로 확보에 관한 사항
    (item5 : Prop) -- 중소기업 사이의 협력 증진에 관한 사항
    (item6 : Prop) -- 중소기업의 구조 고도화에 관한 사항
    (item7 : Prop) -- 공정경쟁 및 동반성장의 촉진에 관한 사항
    (item8 : Prop) -- 중소기업 인력확보의 지원에 관한 사항
    (item9 : Prop) -- 지방 소재 중소기업 등의 육성에 관한 사항
    (item10 : Prop) -- 중소기업의 청년인력 채용과 근속을 위한 근로환경 조성에 관한 사항
    (item11 : Prop) -- 그 밖에 중소기업 육성을 위하여 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제20조의4제3항. 중소기업정책심의회의 수치 요건 ‘30명 이내’. -/
abbrev bound20a4p3 (persons : Nat) : Prop := persons ≤ 30

/-- 제22조제6항. 중소기업 옴부즈만의 설치의 수치 요건 ‘30일 이내’. -/
abbrev bound22p6 (days : Nat) : Prop := days ≤ 30

/-- 제25조제3항. 전문연구평가기관의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem25p3
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 전문연구평가기관으로 지정받은 경우
    (item2 : Prop) -- 제6항에 따른 지정기준에 적합하지 아니하게 된 경우
    : Prop :=
  item1 ∨ item2

/-- 제25조제5항. 전문연구평가기관의 지정 등의 수치 요건 ‘2년 이내’. -/
abbrev bound25p5 (years : Nat) : Prop := years ≤ 2

end KoreanLaw.SmallEnterprises
