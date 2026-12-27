import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 녹색건축물 조성 지원법 -/

namespace KoreanLaw.GreenBuildings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«녹색건축물» : LegalTerm .greenBuildings :=
  ⟨"녹색건축물", "제2조제1호", "“녹색건축물”이란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제31조에 따른 건축물과 환경에 미치는 영향을 최소화하고 동시에 쾌적하고 건강한 거주환경을 제공하는 건축물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«녹색건축물 조성» : LegalTerm .greenBuildings :=
  ⟨"녹색건축물 조성", "제2조제2호", "“녹색건축물 조성”이란 녹색건축물을 건축하거나 녹색건축물의 성능을 유지하기 위한 건축활동 또는 기존 건축물을 녹색건축물로 전환하기 위한 활동을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«건축물에너지평가사» : LegalTerm .greenBuildings :=
  ⟨"건축물에너지평가사", "제2조제3호", "“건축물에너지평가사”란 제로에너지건축물 인증평가 등 건축물의 건축ㆍ기계ㆍ전기ㆍ신재생 분야의 효율적인 에너지 관리를 위한 업무를 하는 사람으로서 제31조에 따라 자격을 취득한 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제로에너지건축물» : LegalTerm .greenBuildings :=
  ⟨"제로에너지건축물", "제2조제4호", "“제로에너지건축물”이란 건축물에 필요한 에너지 부하를 최소화하고 신에너지 및 재생에너지를 활용하여 에너지 소요량을 최소화하는 녹색건축물을 말한다."⟩

/-- 제6조의2제2항. 정의 선언. -/
def «정의».«건축물에너지관리시스템» : LegalTerm .greenBuildings :=
  ⟨"건축물에너지관리시스템", "제6조의2제2항", "제1항제14호의 “건축물에너지관리시스템”이란 건축물의 쾌적한 실내환경 유지와 효율적인 에너지 관리를 위하여 에너지 사용내역을 모니터링하여 최적화된 건축물에너지 관리방안을 제공하는 계측ㆍ제어ㆍ관리ㆍ운영 등이 통합된 시스템을 말한다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«그린리모델링 창조센터» : Institution .greenBuildings :=
  ⟨"그린리모델링 창조센터", "제29조제1항", .qualified, "국토교통부장관은 그린리모델링 대상 건축물의 지원 및 관리를 위하여 그린리모델링 창조센터를 설립하거나 그린리모델링 업무를 전문으로 하는 공공기관을 그린리모델링 창조센터로 지정할 수 있다. 다만, 그린리모델링 창조센터를 설립하고자 하는 경우에는 기획예산처장관과 사전에 협의를 하여야 한다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«건축물에너지평가사 자격심의위원회» : Institution .greenBuildings :=
  ⟨"건축물에너지평가사 자격심의위원회", "제34조제1항", .optional, "건축물에너지평가사 자격 취득 및 시험 운영과 관련한 다음 각 호의 사항을 심의하기 위하여 국토교통부에 건축물에너지평가사 자격심의위원회를 둘 수 있다.\n1. 응시자격, 시험과목 등 시험에 관한 사항\n2. 시험 선발인원의 결정에 관한 사항\n3. 시험과목의 일부 면제 대상자에 관한 사항\n4. 그 밖에 건축물에너지평가사 자격의 취득과 관련한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제29조제1항. 국토교통부장관의 그린리모델링 창조센터 설립·전문 공공기관 지정 재량과 설립 전 기획예산처장관 협의. -/
abbrev creationCenter (mayEstablish qualifiedAgency mayDesignate intendsEstablishment consulted :
    Prop) : Prop :=
  mayEstablish ∧ (qualifiedAgency → mayDesignate) ∧ (intendsEstablishment → consulted)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application5p1 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제6조제1항. 녹색건축물 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 녹색건축물 기본계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제1항. 지역녹색건축물 조성계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제4항. 건축물 에너지ㆍ온실가스 정보체계 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제5항. 건축물 에너지ㆍ온실가스 정보체계 구축 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제6항. 건축물 에너지ㆍ온실가스 정보체계 구축 등 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation10p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 에너지 절약계획서 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항제1호. 건축물에 대한 효율적인 에너지 관리와 녹색건축물 조성의 활성화 중 ‘100분의 115 이하’. -/
abbrev ratio15p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 115 * base

/-- 제15조제2항제2호. 건축물에 대한 효율적인 에너지 관리와 녹색건축물 조성의 활성화 중 ‘100분의 115 이하’. -/
abbrev ratio15p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 115 * base

/-- 제19조제1항. 인증기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제1항. 인증기관 지정의 취소 등 중 ‘1년 이내’. -/
abbrev bound19p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제1항제2호. 인증기관 지정의 취소 등 중 ‘2년 이상’. -/
abbrev bound19p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제20조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제3항. 그린리모델링 사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제3항. 그린리모델링 사업의 등록 중 ‘1년 이내’. -/
abbrev bound30p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제3항제2호. 그린리모델링 사업의 등록 중 ‘2년 이상’. -/
abbrev bound30p3i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제31조제2항. 건축물에너지평가사 자격시험 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항. 건축물에너지평가사의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제33조제1항제2호. 건축물에너지평가사의 자격취소 등 중 ‘1년 이내’. -/
abbrev bound33p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제2항. 권한의 위임 및 위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제38조제2항. 국가보고서의 작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조. 벌칙 중 ‘1년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제41조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.GreenBuildings
