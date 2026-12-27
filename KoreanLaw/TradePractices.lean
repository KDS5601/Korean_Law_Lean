import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 불공정무역행위 조사 및 산업피해구제에 관한 법률 -/

namespace KoreanLaw.TradePractices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«무역» : LegalTerm .tradePractices :=
  ⟨"무역", "제2조제1호", "“무역”이란 「대외무역법」 제2조제1호에 따른 무역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물품등» : LegalTerm .tradePractices :=
  ⟨"물품등", "제2조제2호", "“물품등”이란 「대외무역법」 제2조제1호에 따른 물품등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«덤핑» : LegalTerm .tradePractices :=
  ⟨"덤핑", "제2조제3호", "“덤핑”이란 「관세법」 제51조에 따른 덤핑을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보조금등» : LegalTerm .tradePractices :=
  ⟨"보조금등", "제2조제4호", "“보조금등”이란 「관세법」 제57조에 따른 보조금 또는 장려금을 말한다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«무역위원회» : Institution .tradePractices :=
  ⟨"무역위원회", "제27조제1항", .required, "불공정무역행위에 대한 조사ㆍ판정, 수입 증가ㆍ덤핑ㆍ보조금등으로 인한 국내산업 피해의 조사ㆍ판정, 산업경쟁력 영향조사 등에 관한 업무를 수행하기 위하여 산업통상부에 무역위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제2항. 무역위원회 이의신청 결정기간과 부득이한 사정에 따른 연장. -/
abbrev decision (days extra : Nat) (unavoidable : Prop) : Prop :=
  extra ≤ 30 ∧ days ≤ 60 + extra ∧ (0 < extra → unavoidable)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 불공정무역행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조제2항. 불공정무역행위의 조사신청 및 조사개시 결정 중 ‘2년 이내’. -/
abbrev bound5p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제5조제3항. 불공정무역행위의 조사신청 및 조사개시 결정 중 ‘20일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제7조제3항. 잠정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제4항. 잠정조치 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 판정 및 통지 등 중 ‘6개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제2항. 판정 및 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount11p3 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제13조제4항. 과징금 징수 및 체납처분 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의3제1항. 결손처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제1항제1호. 이의신청 특례 중 ‘14일 이내’. -/
abbrev bound14p1i1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제14조제1항제2호. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound14p1i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제14조의2제6항. 지식재산권침해물품등의 확인 중 ‘2년 이내’. -/
abbrev bound14s2p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조의2제6항. 지식재산권침해물품등의 확인 중 ‘2년 이내’. -/
abbrev bound14s2p6n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조의3제1항. 포상금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의3제1항. 포상금의 지급 중 ‘100분의 10 이내’. -/
abbrev ratio14s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제16조제1항. 국내산업 피해의 조사 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제2항. 국내산업 피해의 조사 중 ‘4개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 4

/-- 제17조제1항. 세이프가드조치 등의 건의 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 세이프가드조치 등의 건의 중 ‘1개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조제1항. 세이프가드조치 등의 시행 및 해제 중 ‘1개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제19조제3항. 세이프가드조치 등의 시행 및 해제 중 ‘1년 이상’. -/
abbrev bound19p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제5항. 세이프가드조치 등의 시행 및 해제 중 ‘2년 미만’. -/
abbrev bound19p5 (years : Nat) : Prop :=
  years < 2

/-- 제19조제5항. 세이프가드조치 등의 시행 및 해제 중 ‘180일 이내’. -/
abbrev bound19p5n2 (days : Nat) : Prop :=
  days ≤ 180

/-- 제19조제5항제2호. 세이프가드조치 등의 시행 및 해제 중 ‘5년 이내’. -/
abbrev bound19p5i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제19조제5항제2호. 세이프가드조치 등의 시행 및 해제 중 ‘2회 이내’. -/
abbrev bound19p5i2n2 (times : Nat) : Prop :=
  times ≤ 2

/-- 제22조의2제1항. 세계무역기구의 특정 회원국에 대한 특별세이프가드조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조의2제3항. 세계무역기구의 특정 회원국에 대한 특별세이프가드조치 중 ‘200일 이내’. -/
abbrev bound22s2p3 (days : Nat) : Prop :=
  days ≤ 200

/-- 제22조의5제3항. 자유무역협정으로 인한 특정물품의 수입증가에 대한 무역피해지원조치 중 ‘1개월 이내’. -/
abbrev bound22s5p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제29조제1항. 무역위원회의 구성 등 중 ‘9명 이내’. -/
abbrev bound29p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제29조제3항. 무역위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제3항제1호. 무역위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound29p3i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제29조제3항제2호. 무역위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound29p3i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제29조제3항제3호. 무역위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound29p3i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제31조. 위원의 신분 보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 회의의 의사 및 의결정족수 중 ‘2분의 1 이상’. -/
abbrev ratio32 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제34조제1항. 위원의 제척ㆍ기피 또는 회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제1항. 조사단의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제40조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제40조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조의3. 과실범 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40s3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount42p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.TradePractices
