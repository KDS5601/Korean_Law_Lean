import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 온천법 -/

namespace KoreanLaw.HotSprings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«온천» : LegalTerm .hotSprings :=
  ⟨"온천", "제2조제1호", "\"온천\"이란 지하로부터 솟아나는 섭씨 25도 이상의 온수로서 그 성분이 대통령령으로 정하는 기준에 적합한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«온천우선이용권자» : LegalTerm .hotSprings :=
  ⟨"온천우선이용권자", "제2조제2호", "\"온천우선이용권자\"란 온천발견신고가 수리(受理)된 신고인으로서 해당 온천공(溫泉孔)이 있는 토지를 소유하고 있는 자를 말한다. 다만, 온천발견신고가 수리된 후 토지의 소유권자가 변경된 경우에는 변경된 토지소유권자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«온천종사자» : LegalTerm .hotSprings :=
  ⟨"온천종사자", "제2조제3호", "\"온천종사자\"란 온천을 공중(公衆)의 목욕용이나 음용(飮用)으로 제공하기 위하여 제16조에 따라 온천의 이용허가를 받은 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«온천전문검사기관» : LegalTerm .hotSprings :=
  ⟨"온천전문검사기관", "제2조제4호", "\"온천전문검사기관\"이란 온천과 관련한 모든 검사를 수행하기 위하여 행정안전부장관에게 등록한 기관을 말한다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«온천협회» : Institution .hotSprings :=
  ⟨"온천협회", "제27조제1항", .optional, "온천종사자는 온천의 건전한 발전과 효율적 유지관리 및 온천종사자의 권익 향상 등을 위하여 온천협회(이하 \"협회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조의2제3항. 온천발전 세부계획의 기간과 이행. -/
abbrev localPlan (consistentWithMasterPlan adopted implemented : Prop) (years : Nat) : Prop :=
  consistentWithMasterPlan ∧ years = 5 ∧ adopted ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제2항. 온천발전종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle3s2p2 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 온천공보호구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 온천공보호구역 지정절차 이행 중 ‘6개월 이내’. -/
abbrev bound6p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제3항. 온천전문검사기관의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제4항. 온천전문검사기관의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제4항. 온천전문검사기관의 등록 등 중 ‘1년 이내’. -/
abbrev bound7p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제7조제6항. 온천전문검사기관의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제6항. 온천전문검사기관의 등록 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount7p6 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제9조제4항. 보양온천의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 온천개발계획의 수립 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제2항. 온천개발계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제10조제5항제4호. 온천개발계획의 수립 중 ‘2년 이내’. -/
abbrev bound10p5i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조의2제3항. 다른 법령에 따른 인ㆍ허가등 의제 중 ‘30일 이내’. -/
abbrev bound10s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제4항. 굴착허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조의2제1항. 이행보증금의 예치 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항. 원상회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 온천의 이용허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조의2제3항. 온천이용허가 시 인ㆍ허가등 의제 중 ‘30일 이내’. -/
abbrev bound16s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제4항. 수질검사 및 성분검사 중 ‘3개월 이내’. -/
abbrev bound19p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제21조제4항. 온천발견의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제4항제3호. 온천발견의 신고 등 중 ‘3년 이내’. -/
abbrev bound21p4i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제22조제1항. 온천발견신고 수리의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제3항. 온천협회의 설립 등 중 ‘20명 이상’. -/
abbrev bound27p3 (people : Nat) : Prop :=
  people ≥ 20

/-- 제29조. 시정요구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle31s2 (years : Nat) : Prop :=
  years = 3

/-- 제32조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조. 벌칙 중 ‘2년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제33조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조. 벌칙 중 ‘1년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제35조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제37조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.HotSprings
