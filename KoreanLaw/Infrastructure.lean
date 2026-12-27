import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지속가능한 기반시설 관리 기본법 -/

namespace KoreanLaw.Infrastructure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기반시설» : LegalTerm .infrastructure :=
  ⟨"기반시설", "제2조제1호", "\"기반시설\"이란 「국토의 계획 및 이용에 관한 법률」 제2조제6호에 따른 기반시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유지관리» : LegalTerm .infrastructure :=
  ⟨"유지관리", "제2조제2호", "\"유지관리\"란 완공된 기반시설의 기능을 보전하고, 기반시설 이용자의 편의와 안전을 높이기 위하여 기반시설을 일상적으로 점검ㆍ정비하고 손상된 부분을 원상복구하며 경과시간에 따라 요구되는 기반시설의 보수ㆍ보강 등에 필요한 활동을 하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«성능개선» : LegalTerm .infrastructure :=
  ⟨"성능개선", "제2조제3호", "\"성능개선\"이란 기반시설의 주요구조부나 외부 형태를 수선ㆍ변경하여 기반시설의 가치를 증가시키고 수명을 연장시키는 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«성능평가» : LegalTerm .infrastructure :=
  ⟨"성능평가", "제2조제4호", "\"성능평가\"란 기반시설의 기능을 유지하기 위하여 요구되는 시설물의 구조적 안전성, 내구성, 사용성 등의 성능을 종합적으로 평가하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«생애주기비용» : LegalTerm .infrastructure :=
  ⟨"생애주기비용", "제2조제5호", "\"생애주기비용\"이란 기반시설의 계획, 설계, 건설, 운영, 유지관리, 성능개선, 해체, 처분 등에 이르는 생애주기 전체에 걸쳐 발생하는 총비용을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«관리주체» : LegalTerm .infrastructure :=
  ⟨"관리주체", "제2조제6호", "\"관리주체\"란 관계 법령에 따라 기반시설의 관리책임을 지는 다음 각 목의 자를 말한다.\n가. 국가ㆍ지방자치단체\n나. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관(이하 \"공공기관\"이라 한다)\n다. 「지방공기업법」에 따른 지방공기업\n라. 「사회기반시설에 대한 민간투자법」 제2조제8호에 따른 사업시행자(이하 \"민자사업자\"라 한다)\n마. 그 밖에 기반시설을 관리하는 민간관리자(이하 \"민간관리자\"라 한다)"⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«기반시설관리위원회» : Institution .infrastructure :=
  ⟨"기반시설관리위원회", "제18조제1항", .required, "국가의 기반시설 관리와 관련된 주요 정책 및 계획과 그 이행에 관한 사항을 심의하기 위하여 국무총리 소속으로 기반시설관리위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .infrastructure :=
  ⟨"분과위원회", "제19조제1항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 대통령령으로 정하는 바에 따라 위원회에 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 적용대상 중 각 호의 결합(모두). -/
abbrev items4p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제5조제1항. 국가 등의 책무. -/
abbrev policy (state localGov comprehensiveMeasures adopted implemented : Prop) : Prop :=
  (state ∨ localGov) → comprehensiveMeasures ∧ adopted ∧ implemented

/-- 제7조제1항. 다른 법률과의 관계. -/
abbrev legislation (enactRelatedLaw amendRelatedLaw fitsPurpose fitsBasicPrinciples : Prop) : Prop :=
  (enactRelatedLaw ∨ amendRelatedLaw) → fitsPurpose ∧ fitsBasicPrinciples

/-- 제8조제1항. 기반시설 관리 기본계획 중 수치 기준 ‘5년 단위’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 기반시설 관리 기본계획 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제9조제1항. 기반시설 관리계획 중 수치 기준 ‘5년 단위’. -/
abbrev bound9p1 (years : Nat) : Prop := years = 5

/-- 제9조의2제1항. 기반시설 관리실행계획의 수립ㆍ시행 중 주기 ‘매년’. -/
def intervalYears9s2p1 : Nat := 1

/-- 제18조제3항. 기반시설관리위원회 중 수치 기준 ‘10명 이상’. -/
abbrev bound18p3_1 (people : Nat) : Prop := 10 ≤ people

/-- 제18조제3항. 기반시설관리위원회 중 수치 기준 ‘30명 이내’. -/
abbrev bound18p3_2 (people : Nat) : Prop := people ≤ 30

/-- 제29조. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound29_1 (years : Nat) : Prop := years ≤ 2

/-- 제29조. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound29_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

end KoreanLaw.Infrastructure
