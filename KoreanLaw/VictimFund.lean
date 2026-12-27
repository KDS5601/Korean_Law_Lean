import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 범죄피해자보호기금법 -/

namespace KoreanLaw.VictimFund

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«범죄피해자» : LegalTerm .victimFund :=
  ⟨"범죄피해자", "제2조", "이 법에서 “범죄피해자”, “범죄피해자 보호ㆍ지원” 및 “범죄피해자 지원법인”이란 각각 「범죄피해자 보호법」 제3조에 따른 범죄피해자, 범죄피해자 보호ㆍ지원 및 범죄피해자 지원법인을 말한다."⟩

/-- 제2조. 정의 선언. -/
def «정의».«범죄피해자 보호ㆍ지원» : LegalTerm .victimFund :=
  ⟨"범죄피해자 보호ㆍ지원", "제2조", "이 법에서 “범죄피해자”, “범죄피해자 보호ㆍ지원” 및 “범죄피해자 지원법인”이란 각각 「범죄피해자 보호법」 제3조에 따른 범죄피해자, 범죄피해자 보호ㆍ지원 및 범죄피해자 지원법인을 말한다."⟩

/-- 제2조. 정의 선언. -/
def «정의».«범죄피해자 지원법인» : LegalTerm .victimFund :=
  ⟨"범죄피해자 지원법인", "제2조", "이 법에서 “범죄피해자”, “범죄피해자 보호ㆍ지원” 및 “범죄피해자 지원법인”이란 각각 「범죄피해자 보호법」 제3조에 따른 범죄피해자, 범죄피해자 보호ㆍ지원 및 범죄피해자 지원법인을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«범죄피해자보호기금운용심의회» : Institution .victimFund :=
  ⟨"범죄피해자보호기금운용심의회", "제7조제1항", .required, "기금의 관리ㆍ운용에 관한 다음 각 호의 사항을 심의하기 위하여 법무부에 범죄피해자보호기금운용심의회(이하 “심의회”라 한다)를 둔다.\n1. 기금의 관리 및 운용에 관한 주요 정책\n2. 「국가재정법」 제66조에 따른 기금운용계획안의 수립\n3. 「국가재정법」 제70조제2항에 따른 주요항목 지출금액의 변경\n4. 「국가재정법」 제85조의6제1항에 따른 기금 성과보고서 및 같은 법 제73조에 따른 기금 결산보고서의 작성\n5. 「국가재정법」 제79조에 따른 자산운용지침의 제정 및 개정\n6. 기금의 관리ㆍ운용에 관한 중요 사항으로서 대통령령으로 정하는 사항과 그 밖에 심의회의 위원장이 필요하다고 인정하여 부의하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제16조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 기금의 조성 중 ‘100분의 6 이상’. -/
abbrev ratio4p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 6 * base

/-- 제6조. 기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제2항. 범죄피해자보호기금운용심의회 중 ‘2분의 1 이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제16조. 벌칙 중 ‘5년 이하’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제17조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare17 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.VictimFund
