import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 녹색융합클러스터의 조성 및 육성에 관한 법률 -/

namespace KoreanLaw.GreenClusters

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«녹색융합클러스터» : LegalTerm .greenClusters :=
  ⟨"녹색융합클러스터", "제2조제1호", "“녹색융합클러스터”란 녹색산업과 녹색연관산업의 집적 및 융복합을 촉진하고 그와 관련한 연구개발, 실증화 등을 지원하기 위하여 조성된 지역으로서 제9조에 따라 지정된 구역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«녹색산업» : LegalTerm .greenClusters :=
  ⟨"녹색산업", "제2조제2호", "“녹색산업”이란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제17호에 따른 녹색산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«녹색연관산업» : LegalTerm .greenClusters :=
  ⟨"녹색연관산업", "제2조제3호", "“녹색연관산업”이란 녹색산업과 전ㆍ후방산업 연관효과가 크거나 융복합화를 통한 고도화의 가능성이 높은 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«녹색혁신산업» : LegalTerm .greenClusters :=
  ⟨"녹색혁신산업", "제2조제4호", "“녹색혁신산업”이란 녹색융합클러스터에서 중점적으로 육성하려는 녹색산업과 녹색연관산업으로서 제15조에 따라 지정된 산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«녹색혁신기업» : LegalTerm .greenClusters :=
  ⟨"녹색혁신기업", "제2조제5호", "“녹색혁신기업”이란 녹색혁신산업과 관련하여 제17조에 따라 지정된 기업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 녹색융합클러스터 기본계획의 수립 및 변경 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 녹색융합클러스터 기본계획의 수립 및 변경 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조. 기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제9조제4항. 녹색융합클러스터의 조성계획 수립과 지정 중 ‘14일 이상’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≥ 14

/-- 제11조. 녹색융합클러스터 조성계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems11 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제12조제1항. 녹색융합클러스터의 조성계획 변경 및 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항. 녹색혁신기업의 지정 및 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 전문연구기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 전문인력의 양성 중 각 호의 결합(모두). -/
abbrev allItems19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제19조제5항. 전문인력의 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 실험원료 공급 특례 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제22조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.GreenClusters
