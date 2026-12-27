import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 의료기기산업 육성 및 혁신의료기기 지원법 -/

namespace KoreanLaw.DeviceIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«의료기기산업» : LegalTerm .deviceIndustry :=
  ⟨"의료기기산업", "제2조제1호", "\"의료기기산업\"이란 「의료기기법」 제2조제1항에 따른 의료기기를 연구개발ㆍ제조ㆍ수입ㆍ수리 및 유통하는 것과 관련된 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«의료기기기업» : LegalTerm .deviceIndustry :=
  ⟨"의료기기기업", "제2조제2호", "\"의료기기기업\"이란 국내에서 의료기기산업과 관련된 경제활동을 하는 다음 각 목의 어느 하나에 해당하는 기업을 말한다.\n가. 「의료기기법」 제6조에 따라 의료기기 제조업허가를 받고, 제조하려는 의료기기에 대하여 제조허가 또는 제조인증을 받거나 제조신고를 한 기업\n나. 「의료기기법」 제15조에 따라 의료기기 수입업허가를 받고, 수입하려는 의료기기에 대하여 수입허가 또는 수입인증을 받거나 수입신고를 한 기업\n다. 「벤처기업육성에 관한 특별법」 제2조의2에 따른 벤처기업 중 의료기기 연구개발을 전문으로 하는 기업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«혁신형 의료기기기업» : LegalTerm .deviceIndustry :=
  ⟨"혁신형 의료기기기업", "제2조제3호", "\"혁신형 의료기기기업\"이란 다음 각 목의 어느 하나에 해당하는 기업으로서 제10조에 따라 보건복지부장관으로부터 인증을 받은 의료기기기업을 말한다.\n가. 의료기기의 연구개발 등에 대통령령으로 정하는 규모 이상의 투자를 한 의료기기기업\n나. 국내에서 대통령령으로 정하는 규모 이상의 의료기기 연구개발 투자실적이 있거나 의료기기 연구개발을 수행하고 있는 「외국인투자 촉진법」 제2조제1항제6호에 따른 외국인투자기업인 의료기기기업\n다. 제21조에 따라 지정된 혁신의료기기를 연구개발 및 생산하는 의료기기기업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«혁신의료기기» : LegalTerm .deviceIndustry :=
  ⟨"혁신의료기기", "제2조제4호", "\"혁신의료기기\"란 「의료기기법」 제2조제1항에 따른 의료기기 중 정보통신기술, 생명공학기술, 로봇기술 등 기술집약도가 높고 혁신 속도가 빠른 분야의 첨단 기술의 적용이나 사용방법의 개선 등을 통하여 기존의 의료기기나 치료법에 비하여 안전성ㆍ유효성을 현저히 개선하였거나 개선할 것으로 예상되는 의료기기로서 제21조에 따라 식품의약품안전처장으로부터 지정을 받은 의료기기를 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«의료기기산업육성ㆍ지원위원회» : Institution .deviceIndustry :=
  ⟨"의료기기산업육성ㆍ지원위원회", "제8조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 보건복지부장관 소속으로 의료기기산업육성ㆍ지원위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 종합계획 및 시행계획의 수립ㆍ시행에 관한 사항\n2. 혁신형 의료기기기업에 대한 인증, 인증 취소 및 지위 승계에 관한 사항\n3. 혁신의료기기군의 지정에 관한 사항\n4. 그 밖에 의료기기산업의 육성 및 지원 등에 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제8조제7항. 설치 선언. -/
def «설치».«실무위원회» : Institution .deviceIndustry :=
  ⟨"실무위원회", "제8조제7항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 실무위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조제3항. 혁신의료기기 지정 신청 수령일부터 결정기한. -/
abbrev designation (received decided : Prop) (days : Nat) : Prop :=
  received → decided ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제7조제2항. 시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 의료기기산업육성ㆍ지원위원회 중 ‘15명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제4항. 의료기기산업육성ㆍ지원위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 3

/-- 제12조제2항. 인증의 유효기간 중 ‘3년마다’. -/
abbrev cycle12p2 (years : Nat) : Prop :=
  years = 3

/-- 제13조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항제3호. 인증의 취소 중 ‘3개월 이상’. -/
abbrev bound13p1i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제20조제2항. 혁신의료기기군의 지정 중 ‘3년마다’. -/
abbrev cycle20p2 (years : Nat) : Prop :=
  years = 3

/-- 제21조제3항. 혁신의료기기의 지정 및 취소 중 ‘30일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제5항. 혁신의료기기의 지정 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 시판 후 조사 중 ‘5년 이내’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조제2항. 시판 후 조사 중 ‘6개월 이내’. -/
abbrev bound23p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2항. 혁신의료기기소프트웨어 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제3항. 전문인력 양성 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제3항제2호. 전문인력 양성 중 ‘3개월 이상’. -/
abbrev bound31p3i2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제33조제2항. 의료기기산업 종합지원센터 중 ‘매년’의 주기. -/
abbrev annual33p2 (years : Nat) : Prop :=
  years = 1

/-- 제36조제2항. 조사 및 관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조제1항. 제조허가등의 취소와 업무의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제38조제1항. 과징금처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제39조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 벌칙 중 ‘1년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제46조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare46 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제47조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DeviceIndustry
