import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인 건강권 및 의료접근성 보장에 관한 법률 -/

namespace KoreanLaw.DisabilityHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«장애인» : LegalTerm .disabilityHealth :=
  ⟨"장애인", "제3조제1호", "“장애인”이란 「장애인복지법」 제2조에 따른 장애인을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«건강권» : LegalTerm .disabilityHealth :=
  ⟨"건강권", "제3조제2호", "“건강권”이란 질병 예방, 치료 및 재활, 영양개선, 재활운동, 보건교육 및 건강생활의 실천 등에 관한 제반 여건의 조성을 통하여 최선의 건강상태를 유지할 권리를 말하며, 보건과 의료서비스를 제공받을 권리를 포함한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«장애인 건강보건관리» : LegalTerm .disabilityHealth :=
  ⟨"장애인 건강보건관리", "제3조제3호", "“장애인 건강보건관리”란 장애 유무, 장애 유형 및 정도, 성별 등의 특성에 따라 장애인과 비장애인 간 또는 장애인 간 건강수준의 격차가 발생하지 아니하도록 보건의료 접근성을 향상하는 등 장애인의 건강권 보장을 위한 제반 보건의료활동을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«장애인 건강보건관리사업» : LegalTerm .disabilityHealth :=
  ⟨"장애인 건강보건관리사업", "제3조제4호", "“장애인 건강보건관리사업”이란 장애인을 위한 건강검진, 주기별 질환관리, 진료 및 재활, 건강증진사업 등 장애인 건강보건관리를 위한 각종 활동 및 지원 사업을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«재활의료» : LegalTerm .disabilityHealth :=
  ⟨"재활의료", "제3조제5호", "“재활의료”란 손상이나 질병으로 인한 장애의 최소화 및 장애인(손상이나 질병 발생 후 완전한 회복이 어려워 일정기간 내에 장애인이 될 것으로 예상되는 사람을 포함한다)의 기능 회복과 유지를 위하여 필요한 의료행위를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«재활의료기관» : LegalTerm .disabilityHealth :=
  ⟨"재활의료기관", "제3조제6호", "“재활의료기관”이란 「의료법」 제3조제2항제3호에 따른 병원급 의료기관 중에서 재활의료를 행할 목적으로 제18조제1항에 따라 지정된 병원을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«어린이 재활의료기관» : LegalTerm .disabilityHealth :=
  ⟨"어린이 재활의료기관", "제3조제7호", "“어린이 재활의료기관”이란 어린이에 대한 재활의료를 행할 목적으로 제18조의2제1항에 따라 지정된 의료기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제2항. 장애를 이유로 한 차별대우 금지. -/
abbrev treatment (disabledPerson healthManagementDiscrimination healthcareDiscrimination : Prop) :
    Prop :=
  disabledPerson → ¬healthManagementDiscrimination ∧ ¬healthcareDiscrimination

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 장애인 건강보건관리종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 장애인 건강보건관리종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제3항. 장애인 건강보건관리종합계획의 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 장애인 건강보건통계사업 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 장애인 건강권 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의2제1항. 의료비의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제2항. 재활의료기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의2제2항. 어린이 재활의료기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의4제3항. 장애친화 산부인과 운영 의료기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 장애인보건의료센터의 지정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 비용 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제24조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조. 벌칙 중 ‘3년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 3

/-- 제27조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DisabilityHealth
