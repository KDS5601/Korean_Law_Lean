import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지식재산 기본법 -/

namespace KoreanLaw.IntellectualProperty

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«지식재산» : LegalTerm .intellectualProperty :=
  ⟨"지식재산", "제3조제1호", "\"지식재산\"이란 인간의 창조적 활동 또는 경험 등에 의하여 창출되거나 발견된 지식ㆍ정보ㆍ기술, 사상이나 감정의 표현, 영업이나 물건의 표시, 생물의 품종이나 유전자원(遺傳資源), 그 밖에 무형적인 것으로서 재산적 가치가 실현될 수 있는 것을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«신지식재산» : LegalTerm .intellectualProperty :=
  ⟨"신지식재산", "제3조제2호", "\"신지식재산\"이란 경제ㆍ사회 또는 문화의 변화나 과학기술의 발전에 따라 새로운 분야에서 출현하는 지식재산을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«지식재산권» : LegalTerm .intellectualProperty :=
  ⟨"지식재산권", "제3조제3호", "\"지식재산권\"이란 법령 또는 조약 등에 따라 인정되거나 보호되는 지식재산에 관한 권리를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«공공연구기관» : LegalTerm .intellectualProperty :=
  ⟨"공공연구기관", "제3조제4호", "\"공공연구기관\"이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 국가 또는 지방자치단체가 직접 설립ㆍ운영하는 연구기관\n나. 「고등교육법」 제2조에 따른 학교\n다. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 정부출연연구기관\n라. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 과학기술분야 정부출연연구기관\n마. 「지방자치단체출연 연구원의 설립 및 운영에 관한 법률」 제2조에 따른 지방자치단체출연연구원\n바. 「특정연구기관 육성법」 제2조에 따른 특정연구기관\n사. 「산업기술혁신 촉진법」 제42조에 따른 전문생산기술연구소\n아. 「공익법인의 설립ㆍ운영에 관한 법률」 제2조에 따른 공익법인 중 지식재산의 창출이나 활용과 관련된 업무를 수행하는 기관\n자. 「공공기관의 운영에 관한 법률」 제4조에 따라 공공기관으로 지정된 기관 중 지식재산의 창출이나 활용과 관련된 업무를 수행하는 기관"⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«사업자등» : LegalTerm .intellectualProperty :=
  ⟨"사업자등", "제3조제5호", "\"사업자등\"이란 공공연구기관 외의 자로서 지식재산과 관련된 사업을 하거나 연구ㆍ지원 등의 업무를 수행하는 자를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«국가지식재산위원회» : Institution .intellectualProperty :=
  ⟨"국가지식재산위원회", "제6조제1항", .required, "지식재산에 관한 정부의 주요 정책과 계획을 심의ㆍ조정하고 그 추진상황을 점검ㆍ평가하기 위하여 국무총리 소속으로 국가지식재산위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제7조제7항. 설치 선언. -/
def «설치».«전문위원회» : Institution .intellectualProperty :=
  ⟨"전문위원회", "제7조제7항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 분야별 전문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가 등의 책무. -/
abbrev policy (state comprehensiveMeasures prepared pursued : Prop) : Prop :=
  state → comprehensiveMeasures ∧ prepared ∧ pursued

/-- 제5조제1항. 다른 법률과의 관계. -/
abbrev legislation (enactRelatedLaw amendRelatedLaw fitsPurpose fitsPrinciples : Prop) : Prop :=
  (enactRelatedLaw ∨ amendRelatedLaw) → fitsPurpose ∧ fitsPrinciples

/-- 제7조제1항. 국가지식재산위원회의 구성 및 운영 중 수치 기준 ‘40명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop := people ≤ 40

/-- 제8조제1항. 국가지식재산 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제3항. 국가지식재산 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items8p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제9조제1항. 국가지식재산 시행계획의 수립 중 주기 ‘매년’. -/
def intervalYears9p1 : Nat := 1

/-- 제15조제1항. 연차보고서 중 수치 기준 ‘3개월 이내’. -/
abbrev bound15p1 (months : Nat) : Prop := months ≤ 3

end KoreanLaw.IntellectualProperty
