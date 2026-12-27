import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공중보건 위기대응 의료제품의 개발 촉진 및 긴급 공급을 위한 특별법 -/

namespace KoreanLaw.CrisisMedicalProducts

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«의료제품» : LegalTerm .crisisMedicalProducts :=
  ⟨"의료제품", "제2조제1호", "\"의료제품\"이란 「약사법」에 따른 의약품(「첨단재생의료 및 첨단바이오의약품 안전 및 지원에 관한 법률」에 따른 첨단바이오의약품을 포함한다)과 의약외품 및 「의료기기법」에 따른 의료기기(「체외진단의료기기법」에 따른 체외진단의료기기를 포함한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공중보건 위기상황» : LegalTerm .crisisMedicalProducts :=
  ⟨"공중보건 위기상황", "제2조제2호", "\"공중보건 위기상황\"이란 「감염병의 예방 및 관리에 관한 법률」에 따른 감염병의 대유행(대유행이 현저히 우려되는 감염병의 발생을 포함한다. 이하 같다) 또는 탄저균ㆍ독성화학물질 등 생화학무기의 사용 등으로 인한 질병의 발생이나 「원자력시설 등의 방호 및 방사능 방재 대책법」 제2조제1항제6호부터 제8호까지에 따른 핵물질 위협, 방사선비상, 방사능재난 등으로 국민의 생명ㆍ신체가 심각한 피해를 입거나 입을 수 있어 국가가 긴급하게 대처할 필요가 있는 상황을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공중보건 위기대응 의료제품» : LegalTerm .crisisMedicalProducts :=
  ⟨"공중보건 위기대응 의료제품", "제2조제3호", "\"공중보건 위기대응 의료제품\"이란 공중보건 위기상황에서 다음 각 목의 어느 하나에 해당하는 질병 또는 상해(傷害)를 진단ㆍ치료ㆍ경감ㆍ처치 또는 예방하기 위하여 사용될 수 있는 의료제품으로 식품의약품안전처장의 지정을 받은 것을 말한다.\n가. 「감염병의 예방 및 관리에 관한 법률」 제2조제1호에 따른 감염병\n나. 탄저균ㆍ독성화학물질 등 생화학무기의 사용 등으로 인하여 발생하는 질병 또는 상해\n다. 「원자력시설 등의 방호 및 방사능 방재 대책법」 제2조제6호부터 제8호까지에 따른 핵물질 위협, 방사선비상, 방사능재난 등으로 발생하는 질병 또는 상해\n라. 가목부터 다목까지에 준하는 질병 또는 상해로서 공중보건에 심각한 위해(危害)를 끼칠 우려가 있다고 관계 중앙행정기관의 장 또는 식품의약품안전처장이 인정하는 질병 또는 상해"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«비임상시험» : LegalTerm .crisisMedicalProducts :=
  ⟨"비임상시험", "제2조제4호", "\"비임상시험\"이란 「약사법」 제2조제16호에 따른 시험, 「의료기기법」 제10조의2제1항에 따른 시험 또는 체외진단의료기기의 분석적 성능을 확인하기 위한 성능시험을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«임상시험» : LegalTerm .crisisMedicalProducts :=
  ⟨"임상시험", "제2조제5호", "\"임상시험\"이란 「약사법」 제2조제15호에 따른 시험 또는「의료기기법」 제10조제1항에 따른 시험(「체외진단의료기기법」 제2조제3호에 따른 임상적 성능시험을 포함한다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«치료적 확증 임상시험» : LegalTerm .crisisMedicalProducts :=
  ⟨"치료적 확증 임상시험", "제2조제6호", "\"치료적 확증 임상시험\"이란 의약품의 안전성과 유효성을 확증하기 위한 임상시험을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«치료적 탐색 임상시험» : LegalTerm .crisisMedicalProducts :=
  ⟨"치료적 탐색 임상시험", "제2조제7호", "\"치료적 탐색 임상시험\"이란 환자군에서 치료적 유효성을 탐색하여 가능한 용량을 설정하고 치료적 확증 임상시험을 위한 시험설계, 평가항목, 평가방법 등을 마련하기 위한 임상시험을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«공중보건 위기대응 의료제품 안전관리ㆍ공급위원회» : Institution .crisisMedicalProducts :=
  ⟨"공중보건 위기대응 의료제품 안전관리ㆍ공급위원회", "제5조제1항", .required, "다음 각 호의 사항을 심의하고 식품의약품안전처장의 자문에 응하기 위하여 식품의약품안전처에 공중보건 위기대응 의료제품 안전관리ㆍ공급위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 위기대응 의료제품에 대한 안전관리ㆍ공급체계 및 제도의 발전에 관한 사항\n2. 위기대응 의료제품의 개발 지원ㆍ촉진 등에 관한 사항\n3. 위기대응 의료제품(제6조에 따른 예비 위기대응 의료제품을 포함한다)에 대한 지정 및 지정취소, 허가 및 허가취소, 양도ㆍ양수 등에 대한 심의와 자문에 관한 사항\n4. 위기대응 의료제품의 긴급사용승인에 관한 사항\n5. 위기대응 의료제품의 부작용 보고 결과에 따른 계속 사용 여부 결정에 관한 사항\n6. 위기대응 의료제품의 긴급 생산ㆍ수입명령, 유통개선조치 및 비축 등에 관한 사항\n7. 그 밖에 위기대응 의료제품의 개발 및 공급과 관련하여 관계 중앙행정기관의 장 또는 식품의약품안전처장이 심의 또는 자문을 요청하는 사항"⟩

/-- 제5조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .crisisMedicalProducts :=
  ⟨"분과위원회", "제5조제4항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 분야별 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제3항. 예비 위기대응 의료제품 지정 신청 수령일부터 결정기한. -/
abbrev preliminaryDesignation (received decided : Prop) (days : Nat) : Prop :=
  received → decided ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 공중보건 위기대응 의료제품 안전관리ㆍ공급위원회 중 ‘30명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제6조제3항. 예비 위기대응 의료제품의 지정 중 ‘30일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제6조제4항. 예비 위기대응 의료제품의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 우선심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조. 동시심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 긴급사용승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제5항. 긴급사용승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제1항. 부작용 등의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제2항. 위기대응 의료제품의 지정ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제4항. 위기대응 의료제품의 지정ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 긴급 생산ㆍ수입명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제1항. 제조허가등의 취소와 업무의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제2항. 제조허가등의 취소와 업무의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 과징금 처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제28조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 위기대응 의료제품 정보시스템의 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제32조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제33조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조의2제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound33s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조의2제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.CrisisMedicalProducts
