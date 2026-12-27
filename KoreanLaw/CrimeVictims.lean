import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 범죄피해자 보호법 -/

namespace KoreanLaw.CrimeVictims

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항제1호. 정의 선언. -/
def «정의».«범죄피해자» : LegalTerm .crimeVictims :=
  ⟨"범죄피해자", "제3조제1항제1호", "\"범죄피해자\"란 타인의 범죄행위로 피해를 당한 사람과 그 배우자(사실상의 혼인관계를 포함한다), 직계친족 및 형제자매를 말한다."⟩

/-- 제3조제1항제2호. 정의 선언. -/
def «정의».«범죄피해자 보호ㆍ지원» : LegalTerm .crimeVictims :=
  ⟨"범죄피해자 보호ㆍ지원", "제3조제1항제2호", "\"범죄피해자 보호ㆍ지원\"이란 범죄피해자의 손실 복구, 정당한 권리 행사 및 복지 증진에 기여하는 행위를 말한다. 다만, 수사ㆍ변호 또는 재판에 부당한 영향을 미치는 행위는 포함되지 아니한다."⟩

/-- 제3조제1항제3호. 정의 선언. -/
def «정의».«범죄피해자 지원법인» : LegalTerm .crimeVictims :=
  ⟨"범죄피해자 지원법인", "제3조제1항제3호", "\"범죄피해자 지원법인\"이란 범죄피해자 보호ㆍ지원을 주된 목적으로 설립된 비영리법인을 말한다."⟩

/-- 제3조제1항제4호. 정의 선언. -/
def «정의».«구조대상 범죄피해» : LegalTerm .crimeVictims :=
  ⟨"구조대상 범죄피해", "제3조제1항제4호", "\"구조대상 범죄피해\"란 대한민국의 영역 안에서 또는 대한민국의 영역 밖에 있는 대한민국의 선박이나 항공기 안에서 행하여진 사람의 생명 또는 신체를 해치는 죄에 해당하는 행위(「형법」 제9조, 제10조제1항, 제12조, 제22조제1항에 따라 처벌되지 아니하는 행위를 포함하며, 같은 법 제20조 또는 제21조제1항에 따라 처벌되지 아니하는 행위 및 과실에 의한 행위는 제외한다)로 인하여 사망하거나 장해 또는 중상해를 입은 것을 말한다."⟩

/-- 제3조제1항제5호. 정의 선언. -/
def «정의».«장해» : LegalTerm .crimeVictims :=
  ⟨"장해", "제3조제1항제5호", "\"장해\"란 범죄행위로 입은 부상이나 질병이 치료(그 증상이 고정된 때를 포함한다)된 후에 남은 신체의 장해로서 대통령령으로 정하는 경우를 말한다."⟩

/-- 제3조제1항제6호. 정의 선언. -/
def «정의».«중상해» : LegalTerm .crimeVictims :=
  ⟨"중상해", "제3조제1항제6호", "\"중상해\"란 범죄행위로 인하여 신체나 그 생리적 기능에 손상을 입은 것으로서 대통령령으로 정하는 경우를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«범죄피해자보호위원회» : Institution .crimeVictims :=
  ⟨"범죄피해자보호위원회", "제15조제1항", .required, "범죄피해자 보호ㆍ지원에 관한 기본계획 및 주요 사항 등을 심의하기 위하여 법무부장관 소속으로 범죄피해자보호위원회(이하 \"보호위원회\"라 한다)를 둔다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«범죄피해구조본부심의회» : Institution .crimeVictims :=
  ⟨"범죄피해구조본부심의회", "제24조제1항", .required, "구조금 지급 및 제21조제2항에 따른 손해배상청구권 대위에 관한 사항을 심의ㆍ결정하기 위하여 각 지방공소청에 범죄피해구조심의회(이하 \"지구심의회\"라 한다)를 두고 법무부에 범죄피해구조본부심의회(이하 \"본부심의회\"라 한다)를 둔다."⟩

/-- 제42조제1항. 설치 선언. -/
def «설치».«형사조정위원회» : Institution .crimeVictims :=
  ⟨"형사조정위원회", "제42조제1항", .required, "제41조에 따른 형사조정을 담당하기 위하여 지방공소청 및 지청에 형사조정위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항. 기본계획 수립 중 ‘5년마다’. -/
abbrev cycle12p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조제2항. 기본계획 수립 중 각 호의 결합(모두). -/
abbrev allItems12p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제13조제2항. 연도별 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual13p2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제3항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 범죄피해자보호위원회 중 ‘20명 이내’. -/
abbrev bound15p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제16조. 구조금의 지급요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 구조금의 종류 등 중 ‘2명 이상’. -/
abbrev bound17p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제3항. 구조금의 종류 등 중 ‘2명 이상’. -/
abbrev bound17p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제1항. 유족의 범위 및 순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제4항. 유족의 범위 및 순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 구조금을 지급하지 아니할 수 있는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제3항. 구조금을 지급하지 아니할 수 있는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제19조제4항. 구조금을 지급하지 아니할 수 있는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 구조금액 중 ‘24개월 이상 48개월 이하’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≥ 24 ∧ months ≤ 48

/-- 제22조제2항. 구조금액 중 ‘2개월 이상 48개월 이하’. -/
abbrev bound22p2 (months : Nat) : Prop :=
  months ≥ 2 ∧ months ≤ 48

/-- 제23조. 외국인에 대한 구조 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의3제2항. 금융정보등의 제공 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의3제3항. 금융정보등의 제공 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제1항. 구조금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제2항. 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 형사조정위원회 중 ‘2명 이상’. -/
abbrev bound42p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제46조의2. 경찰관서의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation46s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound47p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조. 벌칙 중 ‘1년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare49 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제50조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.CrimeVictims
