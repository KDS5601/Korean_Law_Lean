import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방공무원 보건안전 및 복지 기본법 -/

namespace KoreanLaw.FirefighterWelfare

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소방활동» : LegalTerm .firefighterWelfare :=
  ⟨"소방활동", "제2조제1호", "\"소방활동\"이란 「소방기본법」 제16조제1항의 소방활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소방활동재해» : LegalTerm .firefighterWelfare :=
  ⟨"소방활동재해", "제2조제2호", "\"소방활동재해\"란 소방공무원이 화재진압, 구조ㆍ구급 등 소방활동 중 유해인자에 노출되거나 그 밖의 소방업무로 인하여 사망 또는 부상하거나 질병에 걸리는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소방공무원» : LegalTerm .firefighterWelfare :=
  ⟨"소방공무원", "제2조제3호", "\"소방공무원\"이란 「소방공무원법」의 적용을 받는 소방공무원을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소방관서» : LegalTerm .firefighterWelfare :=
  ⟨"소방관서", "제2조제4호", "\"소방관서\"란 중앙ㆍ지방 소방학교, 중앙119구조단, 소방본부, 소방서를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소방업무» : LegalTerm .firefighterWelfare :=
  ⟨"소방업무", "제2조제5호", "\"소방업무\"란 「소방기본법」 제3조의 화재 예방ㆍ경계ㆍ진압 및 조사와 화재, 재난ㆍ재해, 그 밖의 위급한 상황에서의 구조ㆍ구급 등의 업무를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«복지시설» : LegalTerm .firefighterWelfare :=
  ⟨"복지시설", "제2조제6호", "\"복지시설\"이란 소방공무원의 복지를 증진하기 위하여 소방청장 또는 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사가 운영하는 다음 각 목의 시설을 말한다.\n가. 소방관서 매점, 식당, 주유소\n나. 수련원, 보육시설\n다. 가목에 따른 시설에 부수되는 시설"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«체력단련시설» : LegalTerm .firefighterWelfare :=
  ⟨"체력단련시설", "제2조제7호", "\"체력단련시설\"이란 소방공무원의 체력을 향상하고 유지시키기 위하여 설치된 시설을 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«소방공무원 보건안전 및 복지 정책심의위원회» : Institution .firefighterWelfare :=
  ⟨"소방공무원 보건안전 및 복지 정책심의위원회", "제9조제1항", .required, "소방공무원에 대한 보건안전 및 복지에 관한 정책수립과 그 시행 등에 관한 사항을 심의하기 위하여 소방청에 소방공무원 보건안전 및 복지 정책심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제9조제6항. 설치 선언. -/
def «설치».«분과위원회» : Institution .firefighterWelfare :=
  ⟨"분과위원회", "제9조제6항", .optional, "위원회는 소관 사무를 전문적으로 심의하기 위하여 분야별로 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국가 등의 책무. -/
abbrev conditions (state localGov healthSafetyAndWelfareConditions : Prop) : Prop :=
  (state ∨ localGov) → healthSafetyAndWelfareConditions

/-- 제4조제1항. 소방관서의 장의 의무. -/
abbrev prevention (fireAgencyHead compliesWithSafetyStandards : Prop) : Prop :=
  fireAgencyHead → compliesWithSafetyStandards

/-- 제7조제1항. 소방공무원 보건안전 및 복지 기본계획 등의 수립ㆍ시행 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 소방공무원 보건안전 및 복지 기본계획 등의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제3항. 소방공무원 보건안전 및 복지 기본계획 등의 수립ㆍ시행 중 주기 ‘매년’. -/
def intervalYears7p3 : Nat := 1

/-- 제7조제5항. 소방공무원 보건안전 및 복지 기본계획 등의 수립ㆍ시행 중 수치 기준 ‘5년마다’. -/
abbrev bound7p5 (years : Nat) : Prop := years = 5

/-- 제8조제1항. 소방공무원 보건안전 및 복지 집행계획의 수립ㆍ시행 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제9조제2항. 소방공무원 보건안전 및 복지 정책심의위원회 중 수치 기준 ‘15명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop := people ≤ 15

/-- 제18조제2항. 질병소견자에 대한 소방업무 수행의 제한 중 수치 기준 ‘7일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop := days ≤ 7

end KoreanLaw.FirefighterWelfare
