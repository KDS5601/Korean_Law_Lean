import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 세계유산의 보존ㆍ관리 및 활용에 관한 특별법 -/

namespace KoreanLaw.WorldHeritage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«세계유산» : LegalTerm .worldHeritage :=
  ⟨"세계유산", "제3조제1호", "“세계유산”이란 「세계문화유산 및 자연유산의 보호에 관한 협약」(이하 “세계유산협약”이라 한다) 제1조, 제2조 및 제11조제2항에 따라 국제연합 교육과학문화기구(이하 “유네스코”라 한다)의 세계유산목록에 등재된 유산을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«잠정목록» : LegalTerm .worldHeritage :=
  ⟨"잠정목록", "제3조제2호", "“잠정목록”이란 세계유산협약 제11조제1항에 따라 세계유산목록에 등재될 만하다고 판단하여 유네스코에 제출하여 등재된 유산의 목록을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«세계유산영향평가» : LegalTerm .worldHeritage :=
  ⟨"세계유산영향평가", "제3조제3호", "“세계유산영향평가”란 해당 사업의 시행이 세계유산의 탁월한 보편적 가치에 미치는 영향을 조사ㆍ예측ㆍ평가하여 세계유산에 대한 부정적 영향을 피하거나 제거 또는 감소시킬 수 있는 방안을 마련하는 것을 말한다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«세계유산보존협의회» : Institution .worldHeritage :=
  ⟨"세계유산보존협의회", "제18조제1항", .optional, "국가유산청장 또는 관할 시ㆍ도지사는 다음 각 호의 사항을 협의하기 위하여 세계유산별로 세계유산보존협의회(이하 “협의회”라 한다)를 구성ㆍ운영할 수 있다.\n1. 시행계획의 수립 및 재검토에 관한 사항\n2. 보존ㆍ관리 및 활용사업의 사업계획 수립 및 시행에 관한 사항\n3. 제10조에 따른 세계유산지구의 지정ㆍ변경 및 해제에 관한 사항\n4. 그 밖에 세계유산의 보존ㆍ관리 및 활용에 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제18조의2제1항. 설치 선언. -/
def «설치».«유네스코 세계유산 국제해석설명센터» : Institution .worldHeritage :=
  ⟨"유네스코 세계유산 국제해석설명센터", "제18조의2제1항", .required, "세계유산협약을 바탕으로 세계유산 해석 분야의 국제협력을 증진하고, 세계유산에 대한 대중의 이해와 접근성을 제고하기 위하여 유네스코 세계유산 국제해석설명센터(이하 “유네스코 세계유산 국제센터”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조제1항. 종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제25조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제24조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제5항. 세계유산지구의 지정 중 ‘30일 이내’. -/
abbrev bound10p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의8제3항. 세계유산영향평가지원센터의 지정ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s8p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle12p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조제2항. 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제13조제1항. 세계유산별 시행계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 5

/-- 제13조제3항. 세계유산별 시행계획의 수립ㆍ시행 중 ‘30일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제5항. 세계유산별 시행계획의 수립ㆍ시행 중 ‘2년 이내’. -/
abbrev bound13p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제6항. 세계유산별 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems13p6 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제16조제1항. 정기점검 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 세계유산정보체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제2항. 세계유산보존협의회의 구성ㆍ운영 중 ‘10명 이내’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제20조제1항. 세계유산의 국가관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조. 관계기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare25 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.WorldHeritage
