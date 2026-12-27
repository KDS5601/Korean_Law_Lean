import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 생활물류서비스산업발전법 -/

namespace KoreanLaw.ParcelDelivery

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생활물류서비스» : LegalTerm .parcelDelivery :=
  ⟨"생활물류서비스", "제2조제1호", "“생활물류서비스”란 「물류정책기본법」 제2조제1항제1호에 따른 물류에 관한 활동으로서 소비자의 요청에 따라 소형ㆍ경량 위주의 화물을 집화, 포장, 보관, 분류 등의 과정을 거쳐 배송하는 서비스 및 이륜자동차를 이용하여 직접 배송하거나 정보통신망 등을 활용하여 이를 중개하는 서비스를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생활물류서비스산업» : LegalTerm .parcelDelivery :=
  ⟨"생활물류서비스산업", "제2조제2호", "“생활물류서비스산업”이란 생활물류서비스 활동을 통하여 경제적 또는 사회적 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«생활물류서비스사업» : LegalTerm .parcelDelivery :=
  ⟨"생활물류서비스사업", "제2조제3호", "“생활물류서비스사업”이란 생활물류서비스를 유상으로 제공하는 사업으로서 다음 각 목의 사업을 말한다.\n가. 택배서비스사업: 「화물자동차 운수사업법」 제3조제1항에 따라 허가받은 화물자동차 운송사업을 위한 화물자동차를 이용하여 집화, 분류 등의 과정을 거쳐 화물을 배송하는 사업\n나. 소화물배송대행서비스사업: 「자동차관리법」 제3조제1항제5호에 따른 이륜자동차, 「드론 활용의 촉진 및 기반조성에 관한 법률」 제2조제1항제1호에 따른 드론(이하 “드론”이라 한다) 또는 「지능형 로봇 개발 및 보급 촉진법」 제2조제4호의2에 따른 실외이동로봇(이하 “실외이동로봇”이라 한다)을 이용하여 화물을 직접 배송하거나 정보통신망 등을 활용하여 이를 중개하는 사업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«생활물류서비스사업자» : LegalTerm .parcelDelivery :=
  ⟨"생활물류서비스사업자", "제2조제4호", "“생활물류서비스사업자”란 생활물류서비스사업을 영위하는 자로서 다음 각 목의 사업자를 말한다.\n가. 택배서비스사업자: 「화물자동차 운수사업법」 제3조제1항에 따라 화물자동차 운송사업의 허가를 받은 후 제5조제1항에 따라 택배서비스사업을 등록한 자\n나. 소화물배송대행서비스인증사업자: 제17조제1항에 따라 소화물배송대행서비스사업자인증을 받은 자"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«영업점» : LegalTerm .parcelDelivery :=
  ⟨"영업점", "제2조제5호", "“영업점”이란 택배서비스사업자 또는 소화물배송대행서비스인증사업자와 계약을 체결하고, 일정한 구역을 할당받아 해당 구역 내에서 화물의 집화, 배송 등 생활물류서비스에 관한 업무를 위탁받아 처리하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«생활물류서비스종사자» : LegalTerm .parcelDelivery :=
  ⟨"생활물류서비스종사자", "제2조제6호", "“생활물류서비스종사자”란 생활물류서비스사업에 종사하는 사람으로서 다음 각 목의 사람을 말한다.\n가. 택배서비스종사자: 택배서비스사업자 또는 영업점 등과 택배서비스 운송 위탁계약이나 근로계약 등을 통하여 화물의 집화, 배송 등의 업무에 종사하는 사람\n나. 소화물배송대행서비스종사자: 소화물배송대행서비스인증사업자 또는 영업점과 운송 위탁계약이나 근로계약 등을 통하여 화물의 배송 등의 업무에 종사하는 사람"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«생활물류시설» : LegalTerm .parcelDelivery :=
  ⟨"생활물류시설", "제2조제7호", "“생활물류시설”이란 「물류시설의 개발 및 운영에 관한 법률」 제2조제1호에 따른 물류시설 중 화물의 집화, 하역, 분류, 보관, 배송 등을 위하여 생활물류서비스사업에 이용되는 시설을 말한다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«소화물배송대행서비스인증사업자 관련 협회» : Institution .parcelDelivery :=
  ⟨"소화물배송대행서비스인증사업자 관련 협회", "제40조제1항", .optional, "소화물배송대행서비스인증사업자는 생활물류서비스산업의 건전한 발전 및 공동의 이익을 도모하기 위하여 필요한 경우 소화물배송대행서비스인증사업자 관련 협회(이하 “사업자협회”라 한다)를 설립할 수 있다."⟩

/-- 제40조의2제1항. 설치 선언. -/
def «설치».«소화물배송대행서비스종사자 관련 협회» : Institution .parcelDelivery :=
  ⟨"소화물배송대행서비스종사자 관련 협회", "제40조의2제1항", .optional, "소화물배송대행서비스종사자는 생활물류서비스 관련 업무의 건전한 발전과 공동의 이익을 도모하기 위하여 필요한 경우 소화물배송대행서비스종사자 관련 협회(이하 “종사자협회”라 한다)를 설립할 수 있다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .parcelDelivery :=
  ⟨"공제조합", "제41조제1항", .optional, "소화물배송대행서비스인증사업자는 상호 간의 협동조직을 통하여 조합원이 자주적인 경제 활동을 영위할 수 있도록 지원하고 조합원의 사업용 운송수단의 사고로 생긴 손해를 배상하기 위하여 대통령령으로 정하는 바에 따라 국토교통부장관의 인가를 받아 공제조합(이하 “공제조합”이라 한다)을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제4항. 국토교통부장관의 제3항 신고 수리 여부 통지. -/
abbrev notice (received reporterInformed : Prop) (daysFromReceipt : Nat) : Prop :=
  received → reporterInformed ∧ daysFromReceipt ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조. 택배서비스사업 등록증 대여 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 택배서비스 운송 위탁계약의 갱신 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 택배서비스 운송 위탁계약의 갱신 중 ‘6년 이하’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 6

/-- 제10조제3항. 택배서비스 운송 위탁계약의 갱신 중 ‘15일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제11조제1항. 택배서비스 운송 위탁계약의 해지 중 ‘60일 이상’. -/
abbrev bound11p1 (days : Nat) : Prop :=
  days ≥ 60

/-- 제11조제1항. 택배서비스 운송 위탁계약의 해지 중 ‘2회 이상’. -/
abbrev bound11p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제13조제2항. 택배서비스사업자의 지위승계 중 ‘6개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제3항. 택배서비스사업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제13조제4항. 택배서비스사업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound13p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 택배서비스사업의 휴업 및 폐업 신고 중 ‘30일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제1항. 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제15조제1항제6호. 등록의 취소 중 ‘3개월 이내’. -/
abbrev bound15p1i6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제2항. 인증심사대행기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제5항. 인증심사대행기관 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조의2제1항. 소화물배송대행서비스사업 종사의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의3제2항. 종사제한 확인을 위한 범죄경력조회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조의5제4항. 소화물배송대행서비스종사자등의 보험 가입 확인 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19s5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조의5제5항. 소화물배송대행서비스종사자등의 보험 가입 확인 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19s5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제1항. 생활물류서비스산업 발전 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle20p1 (years : Nat) : Prop :=
  years = 5

/-- 제20조제2항. 생활물류서비스산업 발전 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems20p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제22조제3항. 실태조사 및 통계의 작성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제2항. 전문인력 육성 및 관리 등 중 각 호의 결합(모두). -/
abbrev allItems26p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조제5항. 전문인력 육성 및 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제5항제2호. 전문인력 육성 및 관리 등 중 ‘3개월 이상’. -/
abbrev bound26p5i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제29조제2항. 생활물류시설의 설치 등 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제2항. 서비스약관 중 ‘30일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제7항. 생활물류서비스에 대한 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제44조제1항. 보고와 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제2항. 보고와 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조. 벌칙 중 ‘2년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제50조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item9s4 item9s5 item9s6 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item9s4 ∨ item9s5 ∨ item9s6 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제51조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제51조제1항제9호의2. 과태료 중 ‘1개월 이내’. -/
abbrev bound51p1i9s2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제51조제1항제9호의4. 과태료 중 ‘1개월 이내’. -/
abbrev bound51p1i9s4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제51조제1항제9호의5. 과태료 중 ‘1개월 이내’. -/
abbrev bound51p1i9s5 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.ParcelDelivery
