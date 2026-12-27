import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 축산물 위생관리법 -/

namespace KoreanLaw.LivestockHygiene

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가축» : LegalTerm .livestockHygiene :=
  ⟨"가축", "제2조제1호", "“가축”이란 소, 말, 양(염소 등 산양을 포함한다. 이하 같다), 돼지(사육하는 멧돼지를 포함한다. 이하 같다), 닭, 오리, 그 밖에 식용(食用)을 목적으로 하는 동물로서 대통령령으로 정하는 동물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«축산물» : LegalTerm .livestockHygiene :=
  ⟨"축산물", "제2조제2호", "“축산물”이란 식육ㆍ포장육ㆍ원유(原乳)ㆍ식용란(食用卵)ㆍ식육가공품ㆍ유가공품ㆍ알가공품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«식육» : LegalTerm .livestockHygiene :=
  ⟨"식육", "제2조제3호", "“식육(食肉)”이란 식용을 목적으로 하는 가축의 지육(枝肉), 정육(精肉), 내장, 그 밖의 부분을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«포장육» : LegalTerm .livestockHygiene :=
  ⟨"포장육", "제2조제4호", "“포장육”이란 판매(불특정다수인에게 무료로 제공하는 경우를 포함한다. 이하 같다)를 목적으로 식육을 절단[세절(細切) 또는 분쇄(粉碎)를 포함한다]하여 포장한 상태로 냉장하거나 냉동한 것으로서 화학적 합성품 등의 첨가물이나 다른 식품을 첨가하지 아니한 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«원유» : LegalTerm .livestockHygiene :=
  ⟨"원유", "제2조제5호", "“원유”란 판매 또는 판매를 위한 처리ㆍ가공을 목적으로 하는 착유(搾乳) 상태의 우유와 양유(羊乳)를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«식용란» : LegalTerm .livestockHygiene :=
  ⟨"식용란", "제2조제6호", "“식용란”이란 식용을 목적으로 하는 가축의 알로서 총리령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«집유» : LegalTerm .livestockHygiene :=
  ⟨"집유", "제2조제7호", "“집유(集乳)”란 원유를 수집, 여과, 냉각 또는 저장하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«식육가공품» : LegalTerm .livestockHygiene :=
  ⟨"식육가공품", "제2조제8호", "“식육가공품”이란 판매를 목적으로 하는 햄류, 소시지류, 베이컨류, 건조저장육류, 양념육류, 그 밖에 식육을 원료로 하여 가공한 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«유가공품» : LegalTerm .livestockHygiene :=
  ⟨"유가공품", "제2조제9호", "“유가공품”이란 판매를 목적으로 하는 우유류, 저지방우유류, 분유류, 조제유류(調製乳類), 발효유류, 버터류, 치즈류, 그 밖에 원유 등을 원료로 하여 가공한 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«알가공품» : LegalTerm .livestockHygiene :=
  ⟨"알가공품", "제2조제10호", "“알가공품”이란 판매를 목적으로 하는 난황액(卵黃液), 난백액(卵白液), 전란분(全卵粉), 그 밖에 알을 원료로 하여 가공한 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«작업장» : LegalTerm .livestockHygiene :=
  ⟨"작업장", "제2조제11호", "“작업장”이란 도축장, 집유장, 축산물가공장, 식용란선별포장장, 식육포장처리장 또는 축산물보관장을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«기립불능» : LegalTerm .livestockHygiene :=
  ⟨"기립불능", "제2조제12호", "“기립불능(起立不能)”이란 일어서거나 걷지 못하는 증상을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«축산물가공품이력추적관리» : LegalTerm .livestockHygiene :=
  ⟨"축산물가공품이력추적관리", "제2조제13호", "“축산물가공품이력추적관리”란 축산물가공품(식육가공품, 유가공품 및 알가공품을 말한다. 이하 같다)을 가공단계부터 판매단계까지 단계별로 정보를 기록ㆍ관리하여 그 축산물가공품의 안전성 등에 문제가 발생할 경우 그 축산물가공품의 이력을 추적하여 원인을 규명하고 필요한 조치를 할 수 있도록 관리하는 것을 말한다."⟩

/-- 제3조의2제1항. 설치 선언. -/
def «설치».«축산물위생심의위원회» : Institution .livestockHygiene :=
  ⟨"축산물위생심의위원회", "제3조의2제1항", .required, "식품의약품안전처장의 자문에 응하여 축산물 위생에 관한 주요 사항 등을 조사ㆍ심의하기 위하여 식품의약품안전처에 축산물위생심의위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제3조의2제7항. 설치 선언. -/
def «설치».«분과위원회» : Institution .livestockHygiene :=
  ⟨"분과위원회", "제3조의2제7항", .optional, "위원회의 효율적인 운영을 위하여 위원회에 전문 분야별로 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조의3제2항. 등록자의 변경사유 발생일부터 식품의약품안전처장 신고 기한. -/
abbrev change (registered changed reported : Prop) (monthsFromCause : Nat) : Prop :=
  registered ∧ changed → reported ∧ monthsFromCause ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제3항. 축산물위생심의위원회의 설치 등 중 ‘30명 이상 50명 이하’. -/
abbrev bound3s2p3 (people : Nat) : Prop :=
  people ≥ 30 ∧ people ≤ 50

/-- 제3조의2제5항. 축산물위생심의위원회의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제10항. 안전관리인증기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의3제1항. 안전관리인증기준의 준수 여부 평가 등 중 ‘1회 이상’. -/
abbrev bound9s3p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제9조의3제2항. 안전관리인증기준의 준수 여부 평가 등 중 ‘1회 이상’. -/
abbrev bound9s3p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제9조의4. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제9조의4제4호. 인증의 취소 등 중 ‘2개월 이상’. -/
abbrev bound9s4i4 (months : Nat) : Prop :=
  months ≥ 2

/-- 제9조의4제5호. 인증의 취소 등 중 ‘2회 이상’. -/
abbrev bound9s4i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제9조의4제7호. 인증의 취소 등 중 ‘2개월 이상’. -/
abbrev bound9s4i7 (months : Nat) : Prop :=
  months ≥ 2

/-- 제9조의5제3항. 안전관리인증기준의 교육훈련기관 지정 등 중 ‘1개월 이내’. -/
abbrev bound9s5p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조의5제8항. 안전관리인증기준의 교육훈련기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의6제1항. 교육훈련기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s6p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제9조의6제1항. 교육훈련기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound9s6p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의6제1항제2호. 교육훈련기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound9s6p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제9조의6제2항. 교육훈련기관의 지정취소 등 중 ‘3년 이내’. -/
abbrev bound9s6p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조제5항. 축산물의 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제1항. 가축 등의 출하 전 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의2제3항. 가축 등의 출하 전 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 출입ㆍ검사ㆍ수거 중 ‘1회 이상’. -/
abbrev bound19p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제19조의2제2항. 소비자 등의 위생검사등 요청 중 ‘14일 이내’. -/
abbrev bound19s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제21조제1항. 영업의 종류 및 시설기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제22조제2항. 영업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항. 영업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제22조제7항. 영업의 허가 중 ‘8일 이내’. -/
abbrev bound22p7 (days : Nat) : Prop :=
  days ≤ 8

/-- 제22조제7항. 영업의 허가 중 ‘7일 이내’. -/
abbrev bound22p7n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제24조제3항. 영업의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제4항. 영업의 신고 중 ‘3일 이내’. -/
abbrev bound24p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제26조제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제3항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제3항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제3항제1호. 허가의 취소 등 중 ‘6개월 이상’. -/
abbrev bound27p3i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제28조제1항. 영업정지 등의 처분을 갈음하여 부과하는 과징금 처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제28조제5항. 영업정지 등의 처분을 갈음하여 부과하는 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조의2제1항. 위해 축산물 판매 등에 따른 과징금 부과 등 중 ‘2배 이하’. -/
abbrev bound28s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제28조의2제1항제2호. 위해 축산물 판매 등에 따른 과징금 부과 등 중 ‘2개월 이상’. -/
abbrev bound28s2p1i2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제30조제1항. 위생교육 중 ‘매년’의 주기. -/
abbrev annual30p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제3항. 위생교육 중 ‘매년’의 주기. -/
abbrev annual30p3 (years : Nat) : Prop :=
  years = 1

/-- 제30조의2제3항. 위생교육에 관한 교육기관의 지정 등 중 ‘1개월 이내’. -/
abbrev bound30s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제30조의2제8항. 위생교육에 관한 교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의3제1항. 위생교육기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조의3제1항. 위생교육기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound30s3p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조의3제1항제2호. 위생교육기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound30s3p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제31조의3제2항. 축산물가공품이력추적관리의 등록 등 중 ‘1개월 이내’. -/
abbrev bound31s3p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제31조의4제1항. 축산물가공품이력추적관리 정보의 기록 등 중 ‘2년 이상’. -/
abbrev bound31s4p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제31조의4제6항. 축산물가공품이력추적관리 정보의 기록 등 중 ‘3년마다’. -/
abbrev cycle31s4p6 (years : Nat) : Prop :=
  years = 3

/-- 제31조의4제6항. 축산물가공품이력추적관리 정보의 기록 등 중 ‘2년마다’. -/
abbrev cycle31s4p6n2 (years : Nat) : Prop :=
  years = 2

/-- 제31조의5제3항. 축산물가공품이력추적관리시스템의 운영 등 중 ‘1년 이상’. -/
abbrev bound31s5p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제33조제1항. 판매 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제36조제1항. 압류ㆍ폐기 또는 회수 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item5 item6 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item5 ∨ item6 ∨ item8

/-- 제37조제1항. 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 폐쇄조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item12 item13 item14 item15 item15s2 item16 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item15s2 ∨ item16

/-- 제43조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조의2. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제45조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제45조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제45조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제45조제2항. 벌칙 중 ‘5년 이내’. -/
abbrev bound45p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조제2항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound45p2n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제45조제2항. 벌칙 중 ‘4배 이상 10배 이하’. -/
abbrev bound45p2n3 (multiple : Nat) : Prop :=
  multiple ≥ 4 ∧ multiple ≤ 10

/-- 제45조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p4 (item1 item1s2 item2 item3 item4 item4s2 item5 item5s2 item7 item8 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item7 ∨ item8 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제45조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound45p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제45조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제45조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p5 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제5항. 벌칙 중 ‘2년 이하’. -/
abbrev bound45p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조제5항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount45p5 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제45조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p6 (item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item11s2 item12 : Prop) : Prop :=
  item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item12

/-- 제45조제6항. 벌칙 중 ‘1년 이하’. -/
abbrev bound45p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제45조제6항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount45p6 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item1s2 item1s3 item2 item3 item4 item6 item9 item10 item10s2 item10s3 item10s4 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item9 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item10s4 ∨ item11

/-- 제47조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p3 (item1s2 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제47조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제47조제3항제2호의2. 과태료 중 ‘1개월 이내’. -/
abbrev bound47p3i2s2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제47조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount47p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.LivestockHygiene
