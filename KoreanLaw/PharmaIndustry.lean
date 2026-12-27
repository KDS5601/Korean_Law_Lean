import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 제약산업 육성 및 지원에 관한 특별법 -/

namespace KoreanLaw.PharmaIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«제약산업» : LegalTerm .pharmaIndustry :=
  ⟨"제약산업", "제2조제1호", "\"제약산업\"이란 「약사법」 제2조제4호에 따른 의약품을 연구개발ㆍ제조ㆍ가공ㆍ보관ㆍ유통하는 것과 관련된 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«제약기업» : LegalTerm .pharmaIndustry :=
  ⟨"제약기업", "제2조제2호", "\"제약기업\"이란 국내에서 제약산업과 관련된 경제활동을 하는 다음 각 목의 어느 하나에 해당하는 기업을 말한다.\n가. 「약사법」 제31조에 따라 의약품 제조업 허가 또는 제조판매품목허가를 받거나 제조판매품목신고를 한 기업\n나. 외국계 제약기업으로서 「약사법」 제42조에 따라 의약품 수입품목허가를 받거나 수입품목신고를 한 기업\n다. 「벤처기업육성에 관한 특별법」 제2조의2에 따른 벤처기업 중 신약 연구개발을 전문으로 하는 기업\n라. 신약 연구개발 등을 전문적으로 수행하기 위하여 조직, 인력 등 대통령령으로 정하는 기준을 충족하는 기업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«혁신형 제약기업» : LegalTerm .pharmaIndustry :=
  ⟨"혁신형 제약기업", "제2조제3호", "\"혁신형 제약기업\"이란 다음 각 목의 어느 하나에 해당하는 기업으로서 제7조에 따라 보건복지부장관으로부터 인증을 받은 제약기업을 말한다.\n가. 신약 연구개발 등에 대통령령으로 정하는 규모 이상의 투자를 하는 제약기업\n나. 국내에서 대통령령으로 정하는 규모 이상의 신약 연구개발 투자실적이 있거나 신약 연구개발을 수행하고 있는 외국계 제약기업"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«제약산업육성ㆍ지원위원회» : Institution .pharmaIndustry :=
  ⟨"제약산업육성ㆍ지원위원회", "제6조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 보건복지부장관 소속으로 제약산업육성ㆍ지원위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 종합계획 및 시행계획의 수립ㆍ시행에 관한 사항\n2. 혁신형 제약기업 인증, 인증 취소 및 지위승계에 관한 사항\n3. 그 밖에 제약산업 육성 및 지원 등에 관하여 대통령령으로 정하는 사항"⟩

/-- 제6조제3항. 설치 선언. -/
def «설치».«제약산업육성ㆍ지원실무위원회» : Institution .pharmaIndustry :=
  ⟨"제약산업육성ㆍ지원실무위원회", "제6조제3항", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 제약산업육성ㆍ지원실무위원회(이하 \"실무위원회\"라 한다)를 둘 수 있다. 이 경우 실무위원회의 위원장은 보건복지부에서 보건산업정책을 담당하는 자로 한다."⟩

/-- 제18조의2제1항. 설치 선언. -/
def «설치».«임상시험지원센터» : Institution .pharmaIndustry :=
  ⟨"임상시험지원센터", "제18조의2제1항", .optional, "보건복지부장관은 의약품 임상시험 기반 조성과 국내외 투자유치를 위하여 다음 각 호의 업무를 수행하는 임상시험지원센터를 설치ㆍ운영할 수 있다.\n1. 임상시험 기반 구축 등 국내외 임상시험 관련 지원 사업\n2. 임상시험 활성화를 위한 제도의 조사ㆍ연구\n3. 임상시험 관련 전문인력의 양성, 인증 및 지원\n4. 임상시험 관련 정보의 수집ㆍ분석 및 제공\n5. 그 밖에 보건복지부장관이 필요하다고 인정하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 제1항제1호에 따른 인증 취소일부터 3년 미경과 시 인증 금지. -/
abbrev certification (cancelledForFraud threeYearsPassed certified : Prop) : Prop :=
  cancelledForFraud ∧ ¬threeYearsPassed → ¬certified

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 제약산업육성ㆍ지원종합계획 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 제약산업육성ㆍ지원종합계획 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제1항. 제약산업육성ㆍ지원시행계획 중 ‘매년’의 주기. -/
abbrev annual5p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 제약산업육성ㆍ지원위원회 중 ‘15명 이내’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제8조제2항. 인증의 유효기간 중 ‘3년마다’. -/
abbrev cycle8p2 (years : Nat) : Prop :=
  years = 3

/-- 제9조제1항. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의2제2항. 임상시험지원센터의 설치ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조. 벌칙 중 ‘1년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare24 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제25조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.PharmaIndustry
