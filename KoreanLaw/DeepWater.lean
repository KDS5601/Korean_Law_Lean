import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양심층수의 개발 및 관리에 관한 법률 -/

namespace KoreanLaw.DeepWater

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양심층수» : LegalTerm .deepWater :=
  ⟨"해양심층수", "제2조제1호", "“해양심층수”란 해양수산부령으로 정하는 수심 이하의 바다에 존재하면서 수질의 안전성을 계속 유지할 수 있는 바닷물로서 제24조제1항에 따른 수질기준에 적합한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«먹는해양심층수» : LegalTerm .deepWater :=
  ⟨"먹는해양심층수", "제2조제2호", "“먹는해양심층수”란 해양심층수를 사람이 일상적으로 먹을 수 있도록 적합하게 제조 또는 가공한 물로서 제33조제1항에 따른 수질기준에 적합한 것을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«해양심층수처리수» : LegalTerm .deepWater :=
  ⟨"해양심층수처리수", "제2조제2호의2", "“해양심층수처리수”란 해양심층수를 탈염(脫鹽), 농축(濃縮) 또는 그 밖의 방법으로 가공한 탈염수, 농축수, 미네랄농축수 및 그 밖에 해양수산부령으로 정하는 것으로서 제36조의3제1항에 따른 수질기준에 적합한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«취수해역» : LegalTerm .deepWater :=
  ⟨"취수해역", "제2조제3호", "“취수해역”이란 해양심층수를 지속적으로 취수하기에 적합한 해저지형 및 수질특성을 갖춘 해역으로서 제9조제1항에 따라 지정된 곳을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양심층수개발업» : LegalTerm .deepWater :=
  ⟨"해양심층수개발업", "제2조제4호", "“해양심층수개발업”이란 해양심층수를 취수하여 이를 저장ㆍ가공(먹는해양심층수 또는 해양심층수처리수를 제조하기 위한 가공은 제외한다)ㆍ급수 또는 판매하는 사업을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«먹는해양심층수 유통전문판매업» : LegalTerm .deepWater :=
  ⟨"먹는해양심층수 유통전문판매업", "제2조제4호의2", "“먹는해양심층수 유통전문판매업”이란 먹는해양심층수를 스스로 제조하지 아니하고 타인에게 제조를 의뢰하여 자신의 상표로 유통ㆍ판매하는 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해양심층수관련업» : LegalTerm .deepWater :=
  ⟨"해양심층수관련업", "제2조제5호", "“해양심층수관련업”이란 해양심층수개발업, 먹는해양심층수제조업, 먹는해양심층수수입업, 먹는해양심층수 유통전문판매업, 해양심층수처리수제조업 또는 해양심층수처리수수입업 등 해양심층수를 이용하는 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제1항. 해양심층수개발업 면허 유효기간. -/
abbrev validity (years : Nat) : Prop :=
  years = 10

/-- 제29조제2항. 품질관리인. 해당 요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 해양심층수기본계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 해양심층수기본계획 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조의2제2항. 해양심층수기본계획 및 연도별계획의 국회 제출 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제6항. 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조. 면허의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 허가등의 의제 중 ‘14일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제20조제3항. 사업의 승계 중 ‘1개월 이내’. -/
abbrev bound20p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제22조. 취수중단명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제23조제1항. 면허의 취소 등 중 ‘6개월 이내’. -/
abbrev bound23p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항제9호. 면허의 취소 등 중 ‘6개월 이상’. -/
abbrev bound23p1i9 (months : Nat) : Prop :=
  months ≥ 6

/-- 제23조제1항제9호. 면허의 취소 등 중 ‘3개월 이상’. -/
abbrev bound23p1i9n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제23조제1항제10호. 면허의 취소 등 중 ‘6개월 이상’. -/
abbrev bound23p1i10 (months : Nat) : Prop :=
  months ≥ 6

/-- 제27조제3항. 허가 등 중 ‘20일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제27조제6항. 허가 등 중 ‘7일 이내’. -/
abbrev bound27p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조. 허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제2항. 품질관리인 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제3항. 영업의 승계 중 ‘1개월 이내’. -/
abbrev bound31p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제32조제1항. 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제32조제1항. 허가 등의 취소 등 중 ‘6개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제2항. 허가 등의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제2항. 허가 등의 취소 등 중 ‘6개월 이내’. -/
abbrev bound32p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제39조제2항. 사용료의 부과 및 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 부담금 및 가산금의 강제징수 중 ‘30일 이내’. -/
abbrev bound41p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제41조제1항. 부담금 및 가산금의 강제징수 중 ‘20일 이내’. -/
abbrev bound41p1n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제42조제3항. 부담금증명표지 중 ‘2회 이상’. -/
abbrev bound42p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제43조제2항. 부담금증명표지의 제조자 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 면허를 받지 아니한 취수행위에 대한 취수과징금 중 ‘2배 이내’. -/
abbrev bound44p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제45조제1항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제46조제2항. 폐쇄조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제1항. 광고의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제54조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제54조. 벌칙 중 ‘5년 이하’. -/
abbrev bound54 (years : Nat) : Prop :=
  years ≤ 5

/-- 제54조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount54 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제55조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item4s2 item5 item6 item6s2 item6s3 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8

/-- 제55조. 벌칙 중 ‘3년 이하’. -/
abbrev bound55 (years : Nat) : Prop :=
  years ≤ 3

/-- 제55조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount55 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제56조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제56조. 벌칙 중 ‘1년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 1

/-- 제56조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제57조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare57 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제58조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DeepWater
