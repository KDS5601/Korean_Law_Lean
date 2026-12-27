import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해상풍력 보급 촉진 및 산업 육성에 관한 특별법 -/

namespace KoreanLaw.OffshoreWind

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해상풍력발전사업» : LegalTerm .offshoreWind :=
  ⟨"해상풍력발전사업", "제2조제1호", "“해상풍력발전사업”이란 「공유수면 관리 및 매립에 관한 법률」 제2조제1호가목에 따른 바다이거나 같은 호 나목에 따른 바닷가 중 「해양조사와 해양정보 활용에 관한 법률」 제2조제3호가목에 따른 수심(같은 법 제8조제1항제2호에 따른 기본수준면을 기준으로 측량한 것을 말한다)이 존재하는 해역에서 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호나목의 풍력을 이용하는 발전사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해상풍력발전시설» : LegalTerm .offshoreWind :=
  ⟨"해상풍력발전시설", "제2조제2호", "“해상풍력발전시설”이란 해상풍력발전설비, 송전 및 변전을 위한 해상풍력발전사업용 시설과 그 부대시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해상풍력산업» : LegalTerm .offshoreWind :=
  ⟨"해상풍력산업", "제2조제3호", "“해상풍력산업”이란 해상풍력발전시설의 설계ㆍ건설ㆍ운영ㆍ정비ㆍ해체ㆍ수출 또는 관련 부품의 제조ㆍ공급 등과 관련된 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해상풍력발전 예비지구» : LegalTerm .offshoreWind :=
  ⟨"해상풍력발전 예비지구", "제2조제4호", "“해상풍력발전 예비지구”(이하 “예비지구”라 한다)란 풍황, 환경 및 주민피해 최소화 등 해상풍력발전시설의 설치에 필요한 조건이 우수하여 해상풍력발전지구로의 지정이 고려되는 지역으로서 제14조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기본설계» : LegalTerm .offshoreWind :=
  ⟨"기본설계", "제2조제5호", "“기본설계”란 예비지구에 해상풍력발전시설을 설치하기 위하여 입지정보ㆍ풍황 등을 기반으로 한 해상풍력발전시설의 배치, 해상풍력발전기의 용량 및 전력계통(「전기사업법」 제2조제14호에 따른 전력계통을 말한다. 이하 같다) 연계 등을 정한 기초 설계를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해상풍력발전지구» : LegalTerm .offshoreWind :=
  ⟨"해상풍력발전지구", "제2조제6호", "“해상풍력발전지구”(이하 “발전지구”라 한다)란 해상풍력발전시설을 집단으로 설치ㆍ운영하기 위하여 제19조에 따라 지정ㆍ고시된 지구를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«해상풍력발전사업자» : LegalTerm .offshoreWind :=
  ⟨"해상풍력발전사업자", "제2조제7호", "“해상풍력발전사업자”란 발전지구에서 해상풍력발전사업을 시행하는 자로서 제24조제1항에 따라 선정된 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«개발실시계획» : LegalTerm .offshoreWind :=
  ⟨"개발실시계획", "제2조제8호", "“개발실시계획”(이하 “실시계획”이라 한다)이란 해상풍력발전사업자가 발전지구에서 해상풍력발전사업을 시행하기 위하여 제25조에 따라 수립하는 시행계획을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«풍황» : LegalTerm .offshoreWind :=
  ⟨"풍황", "제2조제9호", "“풍황(風況)”이란 특정지역의 풍력자원을 계산하기 위하여 필요한 평균풍속, 주(主)풍향, 풍력밀도 및 난류강도 등의 제반 정보를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«해상풍력발전위원회» : Institution .offshoreWind :=
  ⟨"해상풍력발전위원회", "제6조제1항", .required, "해상풍력발전에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 해상풍력발전위원회(이하 “위원회”라 한다)를 둔다.\n1. 제14조 및 제15조에 따른 예비지구의 지정ㆍ변경지정 및 지정해제에 관한 사항\n2. 제16조에 따른 기본설계의 확정 및 변경에 관한 사항\n3. 제19조 및 제21조에 따른 발전지구의 지정ㆍ변경지정 및 지정해제에 관한 사항\n4. 제24조에 따른 해상풍력발전사업자의 선정 및 선정 취소에 관한 사항\n5. 제25조 및 제28조에 따른 실시계획의 승인ㆍ변경승인 및 승인취소에 관한 사항\n6. 제25조제2항에 따른 실시계획의 작성에 필요한 자료 제공에 관한 사항\n7. 이 법에 따른 결정ㆍ허가ㆍ인가ㆍ지정ㆍ승인ㆍ신고ㆍ협의ㆍ지정해제에 관한 사항\n8. 해상풍력발전시설의 설치 및 발전지구의 조성과 관련된 관계 행정기관의 이견 조정에 관한 사항\n9. 예비지구ㆍ발전지구의 지정 및 해상풍력발전사업과 관련한 분쟁조정에 관한 사항\n10. 해상풍력발전사업 및 해상풍력발전시설의 설치 등과 관련한 법률ㆍ제도 및 정책의 개선에 관한 사항\n11. 그 밖에 위원장이 필요하다고 인정하여 위원회에 부치는 사항"⟩

/-- 제7조제9항. 설치 선언. -/
def «설치».«실무위원회» : Institution .offshoreWind :=
  ⟨"실무위원회", "제7조제9항", .required, "위원회는 다음 각 호의 사항을 효율적으로 수행하기 위하여 실무위원회를 둔다. 이 경우 제2호에 따른 실무위원회의 심의ㆍ의결은 위원회의 심의ㆍ의결로 본다.\n1. 위원회에서 심의할 안건에 대한 검토ㆍ조정\n2. 제6조제1항 각 호의 사항 중 대통령령으로 정하는 경미한 사항의 심의ㆍ의결"⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«민관협의회_제17조제1항» : Institution .offshoreWind :=
  ⟨"민관협의회", "제17조제1항", .qualified, "시ㆍ도지사(예비지구가 동일한 「지방자치법」 제2조제1항제1호에 따른 지방자치단체의 관할 구역 내 두 개 이상의 같은 항 제2호에 따른 지방자치단체의 관할 해역에 걸쳐 있는 경우) 또는 시장ㆍ군수ㆍ구청장(예비지구가 단일한 「지방자치법」 제2조제1항제2호에 따른 지방자치단체의 관할 해역에 위치한 경우)은 다음 각 호의 사항을 협의하기 위하여 어업인단체, 주민대표, 관계 전문가, 송전선로 경과지 주민대표 등 이해관계자가 참여하는 민관협의회를 구성ㆍ운영하여야 한다. 다만, 예비지구가 「배타적 경제수역 및 대륙붕에 관한 법률」에 따른 배타적 경제수역에 위치하거나, 두 개 이상의 「지방자치법」 제2조제1항제1호에 따른 지방자치단체 관할 해역에 걸쳐 있는 경우 기후에너지환경부장관은 해양수산부장관과 협의 후 위원회의 심의ㆍ의결을 거쳐 민관협의회를 구성ㆍ운영하는 시ㆍ도지사를 결정한다.\n1. 기본설계안에 관한 사항\n2. 발전지구의 지정ㆍ변경지정ㆍ지정해제에 관한 사항\n3. 예비지구 및 발전지구의 인근 주민 또는 어업인을 포함한 주민참여 이익공유 사업의 구성ㆍ운영에 관한 사항\n4. 수산업 및 지역경제 활성화에 관한 사항\n5. 그 밖에 이해관계자 수용성 확보에 필요한 사항"⟩

/-- 제17조제2항. 설치 선언. -/
def «설치».«민관협의회_제17조제2항» : Institution .offshoreWind :=
  ⟨"민관협의회", "제17조제2항", .required, "시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장은 제16조제5항에 따른 통보를 받은 날부터 3개월 이내에 대통령령으로 정하는 바에 따라 민관협의회를 구성ㆍ운영하여야 한다. 이 경우 기후에너지환경부장관은 대통령령으로 정하는 바에 따라 필요한 지원을 할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제7항. 위촉위원 임기ㆍ연임과 대체 위원의 잔여 임기. 월 단위인 경우. -/
abbrev tenure (replacement renewable : Prop) (months remaining : Nat) : Prop :=
  ((¬replacement → months = 24) ∧ renewable) ∧ (replacement → months = remaining)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 위원회 구성ㆍ운영 중 ‘25명 이내’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≤ 25

/-- 제7조제8항. 위원회 구성ㆍ운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p8 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제8조제1항. 위원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 위원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제4항. 해상풍력전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 해상풍력입지정보망의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 예비지구의 지정 등 중 각 호의 결합(모두). -/
abbrev allItems14p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제16조제2항. 기본설계의 수립ㆍ확정 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 민관협의회 구성ㆍ운영 중 ‘3개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제3항. 민관협의회 구성ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제1항. 발전지구의 지정 중 각 호의 결합(모두). -/
abbrev allItems19p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제19조제5항. 발전지구의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제3항. 해상풍력발전사업자의 선정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제3항제5호. 해상풍력발전사업자의 선정 등 중 ‘2년 이내’. -/
abbrev bound24p3i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조제3항제6호. 해상풍력발전사업자의 선정 등 중 ‘3년 이내’. -/
abbrev bound24p3i6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제7항. 실시계획의 승인 등 중 ‘14일 이상’. -/
abbrev bound25p7 (days : Nat) : Prop :=
  days ≥ 14

/-- 제27조제3항. 다른 법률에 따른 인허가등의 의제 중 ‘30일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제1항. 실시계획의 승인취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항제2호. 실시계획의 승인취소 중 ‘3년 이내’. -/
abbrev bound28p1i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제1항. 착공 등 신고 중 ‘3개월 이상’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제38조제3항. 전문연구기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 해양 입지정보 등의 유출 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조. 비밀준수의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제49조제1항. 벌칙 중 ‘2억원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제49조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound49p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound49p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound49p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제6항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount49p6 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조. 양벌 규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.OffshoreWind
