import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업전환에 따른 고용안정 지원 등에 관한 법률 -/

namespace KoreanLaw.IndustrialTransition

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«탄소중립» : LegalTerm .industrialTransition :=
  ⟨"탄소중립", "제2조제1호", "\"탄소중립\"이란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제3호에 따른 탄소중립을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«디지털전환» : LegalTerm .industrialTransition :=
  ⟨"디지털전환", "제2조제2호", "\"디지털전환\"이란 산업데이터와 「지능정보화 기본법」 제2조제4호에 따른 지능정보기술을 산업에 적용하여 산업활동 과정을 효율화하고 새로운 부가가치를 창출하여 나가는 일련의 과정을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산업전환» : LegalTerm .industrialTransition :=
  ⟨"산업전환", "제2조제3호", "\"산업전환\"이란 탄소중립 사회로의 이행 및 디지털전환 등의 직접 또는 간접적인 영향을 받아 기존 산업 또는 업종이 감소ㆍ소멸하고, 다른 산업ㆍ업종으로 전환하는 과정을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«노동전환» : LegalTerm .industrialTransition :=
  ⟨"노동전환", "제2조제4호", "\"노동전환\"이란 산업전환에 따라 직업 또는 직무가 다른 산업ㆍ업종 또는 같은 산업ㆍ업종 내의 다른 직업 또는 직무로 전환하는 과정을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«고용안정 지원» : LegalTerm .industrialTransition :=
  ⟨"고용안정 지원", "제2조제5호", "\"고용안정 지원\"이란 산업전환 및 노동전환에 대응하고 근로자의 고용안정 및 일자리 이동을 지원하기 위하여 시행하는 정책으로서 제11조제1항 각 호에 따른 지원 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .industrialTransition :=
  ⟨"근로자", "제2조제6호", "\"근로자\"란 사업주에게 고용된 사람과 취업할 의사를 가진 사람을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 고용영향 사전평가와 고용정책심의회의 긴급지원 결정에 따른 대책 수립 의무. -/
abbrev supportMeasures (assessed urgencyDecided measuresDrawnUp : Prop) : Prop :=
  assessed ∧ urgencyDecided → measuresDrawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 산업전환에 따른 고용안정 지원 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 산업전환에 따른 고용안정 지원 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제8조제1항. 고용영향 사전평가 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제8조제2항. 고용영향 사전평가 중 각 호의 결합(모두). -/
abbrev allItems8p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제3항. 고용영향 사전평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제2항. 산업전환에 따른 고용안정 등 지원체계 구축 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제13조제4항. 산업전환에 따른 고용안정 등 지원체계 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제3항. 관계 기관 간의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.IndustrialTransition
