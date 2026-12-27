import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군인 재해보상법 -/

namespace KoreanLaw.ServiceCompensation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«공무상 재해» : LegalTerm .serviceCompensation :=
  ⟨"공무상 재해", "제3조제1호", "“공무상 재해”란 적과의 교전이나 무장폭동 또는 반란을 진압하기 위한 직무, 생명과 신체에 대한 고도의 위험을 무릅쓴 직무 등을 포함한 군인의 공무(公務)상 부상 또는 공무상 질병이나 그로 인한 장해 및 공무상 사망을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«유족» : LegalTerm .serviceCompensation :=
  ⟨"유족", "제3조제2호", "“유족”이란 군인 또는 군인이었던 사람의 사망 당시 그가 부양하고 있던 「군인연금법」 제3조제1항제4호 및 제2항부터 제4항까지의 규정에 해당하는 사람을 말한다. 다만, 제39조에 따른 사망보상금을 지급하는 경우에는 부양 여부를 가리지 아니하고 유족으로 본다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«치유» : LegalTerm .serviceCompensation :=
  ⟨"치유", "제3조제3호", "“치유”란 부상 또는 질병이 완치되거나 치료의 효과를 더 이상 기대할 수 없고 그 증상이 고정된 상태에 이르게 된 것을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«장해» : LegalTerm .serviceCompensation :=
  ⟨"장해", "제3조제4호", "“장해”란 부상 또는 질병이 치유되었으나 정신적 또는 신체적 결손으로 인하여 노동능력이 상실되거나 감소된 상태를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«군인재해보상심의회» : Institution .serviceCompensation :=
  ⟨"군인재해보상심의회", "제5조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 국방부에 군인재해보상심의회(이하 “심의회”라 한다)를 둔다.\n1. 다음 각 목의 결정에 관한 사항\n가. 유족 중 「군인연금법」 제3조제2항 및 제3항에 따른 장해의 해당 여부\n나. 제19조제1항 단서에 따른 손해배상청구권의 전부 또는 일부 불행사 여부 및 같은 조 제2항에 따른 급여 조정에 관한 사항\n다. 제20조에 따른 공무상요양비 또는 제26조에 따른 상이연금에 관한 공무상 부상 또는 공무상 질병의 해당 여부\n라. 제20조에 따른 요양기간 연장 승인 여부\n마. 제21조에 따른 재요양 인정 여부\n바. 제27조 및 제28조에 따른 상이연금에 관한 상이등급의 결정 및 개정\n사. 제35조에 따른 순직유족연금에 관한 공무상 사망의 해당 여부\n아. 제43조에 따른 고의 또는 중과실 등에 의한 급여의 제한 여부\n2. 다른 법령에서 심의회의 심의를 거치도록 한 사항\n3. 그 밖에 군인 재해보상제도의 운영과 관련하여 대통령령으로 정하는 사항"⟩

/-- 제48조제1항. 설치 선언. -/
def «설치».«군인재해보상연금재심위원회» : Institution .serviceCompensation :=
  ⟨"군인재해보상연금재심위원회", "제48조제1항", .required, "다음 각 호의 사항을 심사하기 위하여 국방부에 군인재해보상연금재심위원회(이하 “재심위원회”라 한다)를 둔다.\n1. 제47조에 따른 심사 청구에 관한 사항\n2. 다른 법률에서 재심위원회의 심사 사항으로 정한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 심의회의 구성 등. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 공무상 재해의 인정기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제1항. 심의회의 구성 등 중 ‘20명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제3항. 심의회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제5항. 심의회의 구성 등 중 ‘3명 이상’. -/
abbrev bound6p5 (people : Nat) : Prop :=
  people ≥ 3

/-- 제10조제2항. 유족의 우선순위 등 중 ‘2명 이상’. -/
abbrev bound10p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제11조제2항. 급여의 수급자에 대한 특례 중 ‘2명 이상’. -/
abbrev bound11p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조제1항. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제4항. 급여의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 미납금의 공제지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 미납금의 공제지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 다른 법령에 따른 급여와의 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 공무상요양비 중 ‘1년 이하’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조. 상이연금 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2. 외모의 흉터로 인한 상이에 대한 상이등급 및 상이연금에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제4항. 상이등급의 개정 등 중 ‘20년 미만’. -/
abbrev bound28p4 (years : Nat) : Prop :=
  years < 20

/-- 제31조제1항. 행방불명자 등에 대한 상이연금 등 중 ‘1년 이상’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제31조제3항. 행방불명자 등에 대한 상이연금 등 중 ‘3년 이내’. -/
abbrev bound31p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제5항. 행방불명자 등에 대한 상이연금 등 중 ‘2명 이상’. -/
abbrev bound31p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제32조제1항. 상이연금의 분할 중 각 호의 결합(모두). -/
abbrev allItems32p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제32조제1항. 상이연금의 분할 중 ‘5년 이상’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제32조제2항. 상이연금의 분할 중 ‘20년 이상’. -/
abbrev bound32p2 (years : Nat) : Prop :=
  years ≥ 20

/-- 제32조제2항. 상이연금의 분할 중 ‘20년 미만’. -/
abbrev bound32p2n2 (years : Nat) : Prop :=
  years < 20

/-- 제33조제1항. 장애보상금 중 ‘6개월 이내’. -/
abbrev bound33p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조제2항. 장애보상금 중 ‘6개월 이내’. -/
abbrev bound33p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제37조제1항. 상이유족연금 및 순직유족연금의 수급권 상실 및 이전 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조. 행방불명자에게 지급할 상이유족연금 및 순직유족연금 중 ‘1년 이상’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조제1항. 사망조위금 중 ‘2명 이상’. -/
abbrev bound41p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제3항. 고의 또는 중과실 등에 의한 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 사망보상금 및 장애보상금의 급여 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조제4호. 사망보상금 및 장애보상금의 급여 제한 중 ‘1년 미만’. -/
abbrev bound45i4 (years : Nat) : Prop :=
  years < 1

/-- 제47조제2항. 심사의 청구 중 ‘90일 이내’. -/
abbrev bound47p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제48조제2항. 군인재해보상연금재심위원회 중 ‘7명 이상 15명 이내’. -/
abbrev bound48p2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제48조제4항. 군인재해보상연금재심위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제2항. 서류의 제출요구권 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation52p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제53조. 신고사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.ServiceCompensation
