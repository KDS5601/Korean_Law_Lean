import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경교육의 활성화 및 지원에 관한 법률 -/

namespace KoreanLaw.EnvironmentalEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«환경교육» : LegalTerm .environmentalEducation :=
  ⟨"환경교육", "제2조제1호", "“환경교육”이란 국민이 환경의 중요성을 이해하고, 환경을 보전하고 개선하는 데 필요한 지식ㆍ기능ㆍ태도ㆍ가치관 등을 갖추어 환경의 보전 및 개선을 실천하도록 하는 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교환경교육» : LegalTerm .environmentalEducation :=
  ⟨"학교환경교육", "제2조제2호", "“학교환경교육”이란 다음 각 목의 어느 하나에 해당하는 학교ㆍ법인에서 학생을 대상으로 실시하는 환경교육을 말한다.\n가. 「유아교육법」 제2조제2호에 따른 유치원\n나. 「초ㆍ중등교육법」 제2조에 따른 학교\n다. 「고등교육법」 제2조에 따른 학교\n라. 「한국과학기술원법」에 따른 한국과학기술원, 「광주과학기술원법」에 따른 광주과학기술원, 「대구경북과학기술원법」에 따른 대구경북과학기술원 및 「울산과학기술원법」에 따른 울산과학기술원"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사회환경교육» : LegalTerm .environmentalEducation :=
  ⟨"사회환경교육", "제2조제3호", "“사회환경교육”이란 학교환경교육을 제외한 환경교육을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«환경교육위원회» : Institution .environmentalEducation :=
  ⟨"환경교육위원회", "제8조제1항", .required, "환경교육에 관한 다음 각 호의 사항을 심의하기 위하여 기후에너지환경부장관 소속으로 환경교육위원회(이하 “위원회”라 한다)를 둔다.\n1. 국가계획의 수립\n2. 이전 국가계획에 대한 평가\n3. 환경교육의 활성화 및 지원에 관한 사항\n4. 전문인력 양성 및 지원사업에 관한 사항\n5. 제11조에 따른 환경교육 우수학교의 지정\n6. 제21조에 따른 우수 환경교육프로그램의 지정\n7. 제27조에 따른 환경교육도시의 지정\n8. 그 밖에 대통령령으로 정하는 사항"⟩

/-- 제8조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .environmentalEducation :=
  ⟨"분과위원회", "제8조제4항", .optional, "위원회는 제1항 각 호의 업무를 효율적으로 수행하기 위하여 분과위원회를 둘 수 있다. 이 경우 분과위원회의 심의는 위원회의 심의로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국가환경교육계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 국가환경교육계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 국가환경교육계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제1항. 지역환경교육계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 환경교육위원회의 설치ㆍ운영 중 ‘20명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조제2항. 공공기관에 대한 협조 요청 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 사회환경교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 환경교육사 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 환경교육사의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 환경교육사의 자격취소 등 중 ‘3년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조제1항. 환경교육사 양성기관의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 우수 환경교육프로그램의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 국가환경교육센터 및 지역환경교육센터의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 환경교육 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual30p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제2항. 환경교육 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 벌칙 중 ‘1년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제34조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제34조제3항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount34p3 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.EnvironmentalEducation
