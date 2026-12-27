import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 귀농어ㆍ귀촌 활성화 및 지원에 관한 법률 -/

namespace KoreanLaw.RuralReturn

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농어업» : LegalTerm .ruralReturn :=
  ⟨"농어업", "제2조제1호", "“농어업”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제1호의 농업과 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업 및 같은 호 마목에 따른 양식업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농어촌» : LegalTerm .ruralReturn :=
  ⟨"농어촌", "제2조제2호", "“농어촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌과 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«귀농어업인» : LegalTerm .ruralReturn :=
  ⟨"귀농어업인", "제2조제3호", "“귀농어업인”이란 농어촌 이외의 지역에 거주하는 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인과 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인이 아닌 사람이 대통령령으로 정하는 농어업인이 되기 위하여 농어촌 지역으로 이주한 사람으로서 대통령령으로 정하는 기준에 해당하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«귀촌인» : LegalTerm .ruralReturn :=
  ⟨"귀촌인", "제2조제4호", "“귀촌인”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인과 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인이 아닌 사람 중 농어촌에 자발적으로 이주한 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지원금» : LegalTerm .ruralReturn :=
  ⟨"지원금", "제2조제5호", "“지원금”이란 제15조부터 제21조까지의 규정에 따라 국가 또는 지방자치단체가 제공하는 보조, 융자, 이자차액보전, 세제혜택 등 모든 형태의 금전적 지원을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 종합계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제27조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제26조에 따라 농림축산식품부장관, 해양수산부장관, 시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장으로부터 위탁받은 업무에 종사하는 귀농어ㆍ귀촌 관련 단체의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제5항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual5p5 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 시ㆍ도계획 및 시ㆍ군ㆍ구계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle6p2 (years : Nat) : Prop :=
  years = 5

/-- 제11조제1항. 지원센터의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항제3호. 지원센터의 지정 취소 등 중 ‘1년 이상’. -/
abbrev bound11p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조의2제1항. 자료요청 및 지원정보의 확인 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation15s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제2항. 귀농어업인 및 귀촌인 등에 대한 우대지원 중 ‘40세 미만’. -/
abbrev bound16p2 (age : Nat) : Prop :=
  age < 40

/-- 제21조의2제1항. 지원금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제28조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RuralReturn
