import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대형가속기 구축 및 지원에 관한 법률 -/

namespace KoreanLaw.Accelerators

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대형가속기» : LegalTerm .accelerators :=
  ⟨"대형가속기", "제2조제1호", "\"대형가속기\"란 대통령령으로 정하는 일정규모의 가속기(입자 등을 빛의 속도에 가깝게 빠른 속도로 가속시키는 장치, 빔라인, 실험장치 및 부대시설로서 방사광가속기, 양성자가속기, 중이온가속기 또는 중입자가속기를 말한다)로서 국가가 구축ㆍ지원하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대형가속기 구축사업» : LegalTerm .accelerators :=
  ⟨"대형가속기 구축사업", "제2조제2호", "\"대형가속기 구축사업\"이란 대형가속기의 설치를 위하여 이를 설계ㆍ제작ㆍ건설하는 등 일련의 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대형가속기 지원사업» : LegalTerm .accelerators :=
  ⟨"대형가속기 지원사업", "제2조제3호", "\"대형가속기 지원사업\"이란 대형가속기의 기술경쟁력 향상과 관련 산업의 저변 확대 및 이용자의 연구활동 강화를 목적으로 하는 다음 각 목의 사업을 말한다.\n가. 대형가속기 운영 사업\n나. 대형가속기 빔라인 및 관련 시설을 활용하여 연구성과를 창출하는 사업\n다. 대형가속기를 활용하는 연구자 및 산업체 지원사업\n라. 그 밖에 대통령령으로 정하는 지원사업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«대형가속기 운영기관등» : LegalTerm .accelerators :=
  ⟨"대형가속기 운영기관등", "제2조제4호", "\"대형가속기 운영기관등\"이란 대형가속기를 구축ㆍ운영하는 다음 각 목의 기관ㆍ단체를 말한다.\n가. 대형가속기 구축사업을 추진하는 기관\n나. 대형가속기 운영 사업을 추진하는 기관"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제3항. 대형가속기 구축ㆍ지원사업에 대한 지방자치단체의 협력. -/
abbrev cooperation (nationalAcceleratorProject localAuthorityCooperates : Prop) : Prop :=
  nationalAcceleratorProject → localAuthorityCooperates

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 전문인력의 양성 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제11조제2항. 국유재산ㆍ공유재산의 사용ㆍ수익ㆍ대부 및 매각 등의 특례 중 ‘50년 이내’. -/
abbrev bound11p2 (years : Nat) : Prop :=
  years ≤ 50

end KoreanLaw.Accelerators
