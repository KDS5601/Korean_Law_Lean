import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농림식품과학기술 육성법 -/

namespace KoreanLaw.AgriFoodScience

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«농림식품과학기술» : LegalTerm .agriFoodScience :=
  ⟨"농림식품과학기술", "제2조제1항제1호", "“농림식품과학기술”이란 농산물과 식품의 품종개량, 재배, 사육, 채취, 운반, 가공, 상품 개발, 유통, 소비 등 생산 및 이용에 관련된 과학기술을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«농림업» : LegalTerm .agriFoodScience :=
  ⟨"농림업", "제2조제1항제2호", "“농림업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호에 따른 농업 및 대통령령으로 정하는 농림업 관련 산업을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«식품산업» : LegalTerm .agriFoodScience :=
  ⟨"식품산업", "제2조제1항제3호", "“식품산업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제8호에 규정된 산업을 말한다."⟩

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«농림식품과학기술위원회» : Institution .agriFoodScience :=
  ⟨"농림식품과학기술위원회", "제5조의2제1항", .required, "농림식품과학기술의 발전 및 육성과 관련된 다음 각 호의 사항을 심의하기 위하여 농림축산식품부장관 소속으로 농림식품과학기술위원회를 둔다.\n1. 종합계획 및 시행계획에 관한 사항\n2. 농림식품과학기술 진흥을 위한 주요 정책 수립 및 조정에 관한 사항\n3. 농림식품과학기술 연구개발사업 평가에 관한 사항\n4. 농림식품과학기술의 예산투자 방향에 관한 사항\n5. 농림식품과학기술의 성과 관리에 관한 사항\n6. 그 밖에 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«농림식품기술기획평가원» : Institution .agriFoodScience :=
  ⟨"농림식품기술기획평가원", "제8조제1항", .required, "농림식품과학기술 육성을 위한 연구개발사업의 기획ㆍ관리 및 평가를 효율적으로 지원하기 위하여 농림식품기술기획평가원(이하 “평가원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제19조의2. 신기술 인증을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

/-- 제21조. 법정 대상자의 해당 업무와 관련된 경우에 한해 형법 제129조부터 제132조까지의 공무원 의제를 적용한다. -/
abbrev briberyStatus (listedPerson withinListedDuties treatedAsOfficial : Prop)
    (criminalArticle : Nat) : Prop :=
  listedPerson ∧ withinListedDuties ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제23조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제22조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 농림식품과학기술 육성 종합계획 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조의4제1항. 신기술 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제22조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제23조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare23 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.AgriFoodScience
