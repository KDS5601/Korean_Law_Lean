import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 상표법 -/

namespace KoreanLaw.Trademarks

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«상표» : LegalTerm .trademarks :=
  ⟨"상표", "제2조제1항제1호", "\"상표\"란 자기의 상품(지리적 표시가 사용되는 상품의 경우를 제외하고는 서비스 또는 서비스의 제공에 관련된 물건을 포함한다. 이하 같다)과 타인의 상품을 식별하기 위하여 사용하는 표장(標章)을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«표장» : LegalTerm .trademarks :=
  ⟨"표장", "제2조제1항제2호", "\"표장\"이란 기호, 문자, 도형, 소리, 냄새, 입체적 형상, 홀로그램ㆍ동작 또는 색채 등으로서 그 구성이나 표현방식에 상관없이 상품의 출처(出處)를 나타내기 위하여 사용하는 모든 표시를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«단체표장» : LegalTerm .trademarks :=
  ⟨"단체표장", "제2조제1항제3호", "\"단체표장\"이란 상품을 생산ㆍ제조ㆍ가공ㆍ판매하거나 서비스를 제공하는 자가 공동으로 설립한 법인이 직접 사용하거나 그 소속 단체원에게 사용하게 하기 위한 표장을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«지리적 표시» : LegalTerm .trademarks :=
  ⟨"지리적 표시", "제2조제1항제4호", "\"지리적 표시\"란 상품의 특정 품질ㆍ명성 또는 그 밖의 특성이 본질적으로 특정지역에서 비롯된 경우에 그 지역에서 생산ㆍ제조 또는 가공된 상품임을 나타내는 표시를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«동음이의어 지리적 표시» : LegalTerm .trademarks :=
  ⟨"동음이의어 지리적 표시", "제2조제1항제5호", "\"동음이의어 지리적 표시\"란 같은 상품에 대한 지리적 표시가 타인의 지리적 표시와 발음은 같지만 해당 지역이 다른 지리적 표시를 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«지리적 표시 단체표장» : LegalTerm .trademarks :=
  ⟨"지리적 표시 단체표장", "제2조제1항제6호", "\"지리적 표시 단체표장\"이란 지리적 표시를 사용할 수 있는 상품을 생산ㆍ제조 또는 가공하는 자가 공동으로 설립한 법인이 직접 사용하거나 그 소속 단체원에게 사용하게 하기 위한 표장을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«증명표장» : LegalTerm .trademarks :=
  ⟨"증명표장", "제2조제1항제7호", "\"증명표장\"이란 상품의 품질, 원산지, 생산방법 또는 그 밖의 특성을 증명하고 관리하는 것을 업(業)으로 하는 자가 타인의 상품에 대하여 그 상품이 품질, 원산지, 생산방법 또는 그 밖의 특성을 충족한다는 것을 증명하는 데 사용하는 표장을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«지리적 표시 증명표장» : LegalTerm .trademarks :=
  ⟨"지리적 표시 증명표장", "제2조제1항제8호", "\"지리적 표시 증명표장\"이란 지리적 표시를 증명하는 것을 업으로 하는 자가 타인의 상품에 대하여 그 상품이 정해진 지리적 특성을 충족한다는 것을 증명하는 데 사용하는 표장을 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«업무표장» : LegalTerm .trademarks :=
  ⟨"업무표장", "제2조제1항제9호", "\"업무표장\"이란 영리를 목적으로 하지 아니하는 업무를 하는 자가 그 업무를 나타내기 위하여 사용하는 표장을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«등록상표» : LegalTerm .trademarks :=
  ⟨"등록상표", "제2조제1항제10호", "\"등록상표\"란 상표등록을 받은 상표를 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«상표의 사용» : LegalTerm .trademarks :=
  ⟨"상표의 사용", "제2조제1항제11호", "\"상표의 사용\"이란 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 상품 또는 상품의 포장에 상표를 표시하는 행위\n나. 상품 또는 상품의 포장에 상표를 표시한 것을 양도ㆍ인도하거나 전기통신회선을 통하여 제공하는 행위 또는 이를 목적으로 전시하거나 수출ㆍ수입하는 행위\n다. 외국에서 상품 또는 상품의 포장에 상표를 표시한 것을 운송업자 등 타인을 통하여 국내에 공급하는 행위\n라. 상품에 관한 광고ㆍ정가표(定價表)ㆍ거래서류, 그 밖의 수단에 상표를 표시하고 전시하거나 널리 알리는 행위"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제84조제2항. 갱신등록신청의 통상 기간과 미신청자의 추가 기간. 기한은 달력으로 계산하여 입력. -/
abbrev renewalWindow (lastYearBeforeExpiry missedOrdinary firstSixMonthsAfter : Prop) : Prop :=
  lastYearBeforeExpiry ∨ (missedOrdinary ∧ firstSixMonthsAfter)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제2항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조. 개별대리 중 ‘2인 이상’. -/
abbrev bound11 (people : Nat) : Prop :=
  people ≥ 2

/-- 제13조제1항. 복수당사자의 대표 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제1항. 복수당사자의 대표 중 ‘2인 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제17조제1항. 기간의 연장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 기간의 연장 등 중 ‘30일 이내’. -/
abbrev bound17p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조제2항. 절차의 무효 중 ‘2개월 이내’. -/
abbrev bound18p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제19조. 절차의 추후 보완 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 절차의 추후 보완 중 ‘2개월 이내’. -/
abbrev bound19 (months : Nat) : Prop :=
  months ≤ 2

/-- 제22조. 절차의 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제27조. 외국인의 권리능력 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 상표등록의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제34조제1항. 상표등록을 받을 수 없는 상표 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21

/-- 제34조제2항. 상표등록을 받을 수 없는 상표 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제3항. 상표등록을 받을 수 없는 상표 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제3항. 선출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제5항. 선출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 절차의 보정 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제1항제3호. 출원공고결정 전의 보정 중 ‘30일 이내’. -/
abbrev bound40p1i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제2항. 출원공고결정 전의 보정 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제1항. 출원공고결정 후의 보정 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제44조제1항. 출원의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제6항. 출원의 변경 중 ‘30일 이내’. -/
abbrev bound44p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제45조제4항. 출원의 분할 중 ‘30일 이내’. -/
abbrev bound45p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제46조제2항. 조약에 따른 우선권 주장 중 ‘6개월 이내’. -/
abbrev bound46p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조제4항. 조약에 따른 우선권 주장 중 ‘3개월 이내’. -/
abbrev bound46p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제47조제1항. 출원 시의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제1항. 출원 시의 특례 중 ‘6개월 이내’. -/
abbrev bound47p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제2항. 출원 시의 특례 중 ‘30일 이내’. -/
abbrev bound47p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제48조제6항. 출원의 승계 및 분할이전 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 상표전문기관의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound52p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제53조제2항. 심사의 순위 및 우선심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조. 상표등록거절결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제55조제1항. 거절이유통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제6항. 손실보상청구권 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 이의신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제61조. 이의신청 이유 등의 보정 중 ‘30일 이내’. -/
abbrev bound61 (days : Nat) : Prop :=
  days ≤ 30

/-- 제72조제1항. 상표등록료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조제1항. 상표등록료를 납부할 때의 일부 지정상품의 포기 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조. 상표등록료의 미납으로 인한 출원 또는 신청의 포기 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제2항. 상표등록료의 보전 등 중 ‘1개월 이내’. -/
abbrev bound76p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제77조제1항. 상표등록료 납부 또는 보전에 의한 상표등록출원의 회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조제1항. 상표등록료 납부 또는 보전에 의한 상표등록출원의 회복 등 중 ‘2개월 이내’. -/
abbrev bound77p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제79조제1항. 상표등록료 및 수수료의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제79조제1항제2호. 상표등록료 및 수수료의 반환 중 ‘1개월 이내’. -/
abbrev bound79p1i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제82조제2항. 상표권의 설정등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조제3항. 상표권의 존속기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조제2항. 존속기간갱신등록신청 중 ‘1년 이내’. -/
abbrev bound84p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제84조제2항. 존속기간갱신등록신청 중 ‘6개월 이내’. -/
abbrev bound84p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제87조제1항. 지정상품의 추가등록거절결정 및 거절이유통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조제2항. 지정상품의 추가등록거절결정 및 거절이유통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조제3항. 지정상품의 추가등록거절결정 및 거절이유통지 중 ‘2개월 이내’. -/
abbrev bound87p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제90조제1항. 상표권의 효력이 미치지 아니하는 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제90조제2항. 상표권의 효력이 미치지 아니하는 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제99조제1항. 선사용에 따른 상표를 계속 사용할 권리 중 각 호의 결합(모두). -/
abbrev allItems99p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제106조제1항. 상표권의 소멸 중 ‘3년 이내’. -/
abbrev bound106p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제108조제1항. 침해로 보는 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제108조제2항. 침해로 보는 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제115조. 보정각하결정에 대한 심판 중 ‘3개월 이내’. -/
abbrev bound115 (months : Nat) : Prop :=
  months ≤ 3

/-- 제116조. 거절결정에 대한 심판 중 ‘3개월 이내’. -/
abbrev bound116 (months : Nat) : Prop :=
  months ≤ 3

/-- 제117조제1항. 상표등록의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제118조제1항. 존속기간갱신등록의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제1항. 상표등록의 취소심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제119조제1항제3호. 상표등록의 취소심판 중 ‘3년 이상’. -/
abbrev bound119p1i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제119조제1항제6호. 상표등록의 취소심판 중 ‘5년 이내’. -/
abbrev bound119p1i6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제119조제3항. 상표등록의 취소심판 중 ‘3년 이내’. -/
abbrev bound119p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제124조제1항. 공동심판의 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem124p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제124조제1항. 공동심판의 청구 등 중 ‘2인 이상’. -/
abbrev bound124p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제127조제1항. 심판청구서 등의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem127p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제127조제5항. 심판청구서 등의 각하 중 ‘7일 이내’. -/
abbrev bound127p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제134조. 심판관의 제척 중 각 호의 결합(어느 하나). -/
abbrev anyItem134 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제137조제2항. 제척 또는 기피의 소명 중 ‘3일 이내’. -/
abbrev bound137p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제149조제5항. 심결 중 ‘20일 이내’. -/
abbrev bound149p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제155조. 심사 또는 이의신청 절차의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem155 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제159조제1항. 재심의 청구기간 중 ‘30일 이내’. -/
abbrev bound159p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제160조. 재심에 의하여 회복한 상표권의 효력 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem160 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제162조제3항. 심결 등에 대한 소 중 ‘30일 이내’. -/
abbrev bound162p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제167조. 국제출원 중 각 호의 결합(어느 하나). -/
abbrev anyItem167 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제168조제1항. 국제출원인의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem168p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제168조제2항. 국제출원인의 자격 중 각 호의 결합(모두). -/
abbrev allItems168p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제168조제2항. 국제출원인의 자격 중 ‘2인 이상’. -/
abbrev bound168p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제175조제1항. 수수료의 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem175p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제183조제1항. 국내등록상표가 있는 경우의 국제상표등록출원의 효과 중 각 호의 결합(모두). -/
abbrev allItems183p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item4

/-- 제183조제3항. 국내등록상표가 있는 경우의 국제상표등록출원의 효과 중 각 호의 결합(어느 하나). -/
abbrev anyItem183p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제189조제1항. 출원 시 및 우선심사의 특례 중 ‘30일 이내’. -/
abbrev bound189p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제205조제2항. 국제등록 소멸 후의 상표등록출원의 특례 중 각 호의 결합(모두). -/
abbrev allItems205p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제205조제2항제1호. 국제등록 소멸 후의 상표등록출원의 특례 중 ‘3개월 이내’. -/
abbrev bound205p2i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제206조제2항. 마드리드 의정서 폐기 후의 상표등록출원의 특례 중 ‘3개월 이내’. -/
abbrev bound206p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제206조제2항. 마드리드 의정서 폐기 후의 상표등록출원의 특례 중 ‘2년 이내’. -/
abbrev bound206p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제207조. 심사의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem207 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제209조제3항. 상품분류전환등록의 신청 중 ‘6개월 이내’. -/
abbrev bound209p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제210조제1항. 상품분류전환등록의 거절결정 및 거절이유의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem210p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제210조제2항. 상품분류전환등록의 거절결정 및 거절이유의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem210p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제210조제3항. 상품분류전환등록의 거절결정 및 거절이유의 통지 중 ‘2개월 이내’. -/
abbrev bound210p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제213조제1항. 상품분류전환등록이 없는 경우 등의 상표권의 소멸 중 각 호의 결합(어느 하나). -/
abbrev anyItem213p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제214조제1항. 상품분류전환등록의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem214p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제216조제1항. 상표등록출원ㆍ심사ㆍ심판 등에 관한 서류의 반출과 공개 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem216p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제224조제1항. 거짓 표시의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem224p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제230조. 침해죄 중 ‘7년 이하’. -/
abbrev bound230 (years : Nat) : Prop :=
  years ≤ 7

/-- 제230조. 침해죄 중 ‘1억원 이하’(원 단위). -/
abbrev amount230 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제231조제1항. 비밀유지명령 위반죄 중 ‘5년 이하’. -/
abbrev bound231p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제231조제1항. 비밀유지명령 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount231p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제232조제1항. 위증죄 중 ‘5년 이하’. -/
abbrev bound232p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제232조제1항. 위증죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount232p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제233조. 거짓 표시의 죄 중 ‘3년 이하’. -/
abbrev bound233 (years : Nat) : Prop :=
  years ≤ 3

/-- 제233조. 거짓 표시의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount233 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제234조. 거짓 행위의 죄 중 ‘3년 이하’. -/
abbrev bound234 (years : Nat) : Prop :=
  years ≤ 3

/-- 제234조. 거짓 행위의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount234 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제235조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare235 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제235조제1호. 양벌규정 중 ‘3억원 이하’(원 단위). -/
abbrev amount235i1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제235조제2호. 양벌규정 중 ‘6천만원 이하’(원 단위). -/
abbrev amount235i2 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제237조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem237p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제237조제1항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount237p1 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.Trademarks
