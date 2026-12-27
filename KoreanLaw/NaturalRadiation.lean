import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생활주변방사선 안전관리법 -/

namespace KoreanLaw.NaturalRadiation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생활주변방사선» : LegalTerm .naturalRadiation :=
  ⟨"생활주변방사선", "제2조제1호", "“생활주변방사선”이란 다음 각 목의 방사선을 말한다.\n가. 원료물질, 공정부산물(工程副産物) 및 가공제품에 포함된 천연방사성핵종(天然放射性核種)에서 방출되는 방사선. 다만, 「원자력안전법」에 따라 관리되는 핵물질에서 방출되는 방사선은 제외한다.\n나. 태양 또는 우주로부터 지구 대기권으로 입사(入射)되는 방사선(이하 “우주방사선”이라 한다)\n다. 지구표면의 암석 또는 토양에서 방출되는 방사선(이하 “지각방사선”이라 한다)\n라. 국내 또는 외국에서 수집되어 판매되거나 재활용되는 고철(이하 “재활용고철”이라 한다)에 포함된 방사성물질에서 방출되는 방사선"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«원료물질» : LegalTerm .naturalRadiation :=
  ⟨"원료물질", "제2조제2호", "“원료물질”이란 우라늄 235, 우라늄 238, 토륨 232와 라돈 220 및 라돈 222 등 각각의 붕괴계열 내의 핵종 또는 포타슘 40 등 천연방사성핵종이 포함된 물질로서 「원자력안전위원회의 설치 및 운영에 관한 법률」 제3조에 따른 원자력안전위원회(이하 “원자력안전위원회”라 한다)가 정하여 고시하는 방사능 농도와 수량을 초과하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공정부산물» : LegalTerm .naturalRadiation :=
  ⟨"공정부산물", "제2조제3호", "“공정부산물”이란 원료물질 또는 그 밖의 물질을 취급하는 시설에서 부수적으로 발생하는 물질로서 원자력안전위원회가 정하여 고시하는 방사능 농도를 초과하는 천연방사성핵종이 포함된 물질을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가공제품» : LegalTerm .naturalRadiation :=
  ⟨"가공제품", "제2조제4호", "“가공제품”이란 원료물질 또는 공정부산물을 가공하거나 이를 원료로 하여 제조된 제품을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 생활주변방사선방호 종합계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 생활주변방사선방호 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 생활주변방사선방호 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8

/-- 제6조제1항. 연도별 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 안전지침의 작성ㆍ배포 등 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제1항. 원료물질ㆍ공정부산물 취급자 및 가공제품 제조업자의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제3항. 취급자 및 등록제조업자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound10p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제1항. 결함 가공제품에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제4항. 결함 가공제품에 대한 조치 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의3제2항. 승무원의 건강영향조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제1항. 유의물질에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 생활주변방사선 안전관리 실태 조사 및 분석 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 보고 및 검사 중 ‘1년 이상 3년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 3

/-- 제29조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item1s2 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2

/-- 제29조. 벌칙 중 ‘3년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item3s3 item3s4 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item5

/-- 제31조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 item4 item5 item5s2 item7 item7s2 item7s3 item7s4 item8 item8s2 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10

/-- 제31조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제31조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount31p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.NaturalRadiation
