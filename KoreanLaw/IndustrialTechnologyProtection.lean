import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업기술의 유출방지 및 보호에 관한 법률 -/

namespace KoreanLaw.IndustrialTechnologyProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산업기술» : LegalTerm .industrialTechnologyProtection :=
  ⟨"산업기술", "제2조제1호", "\"산업기술\"이라 함은 제품 또는 용역의 개발ㆍ생산ㆍ보급 및 사용에 필요한 제반 방법 내지 기술상의 정보 중에서 행정기관의 장(해당 업무가 위임 또는 위탁된 경우에는 그 위임 또는 위탁받은 기관이나 법인ㆍ단체의 장을 말한다)이 산업경쟁력 제고나 유출방지 등을 위하여 이 법 또는 다른 법률이나 이 법 또는 다른 법률에서 위임한 명령(대통령령ㆍ총리령ㆍ부령에 한정한다. 이하 이 조에서 같다)에 따라 지정ㆍ고시ㆍ공고ㆍ인증하는 다음 각 목의 어느 하나에 해당하는 기술을 말한다.\n가. 제9조에 따라 고시된 국가핵심기술\n나. 「산업발전법」 제5조에 따라 고시된 첨단기술의 범위에 속하는 기술\n다. 「산업기술혁신 촉진법」 제15조의2에 따라 지정된 신기술\n라. 삭제\n마. 「환경기술 및 환경산업 지원법」 제7조에 따라 인증된 신기술\n바. 「건설기술 진흥법」 제14조에 따라 지정ㆍ고시된 새로운 건설기술\n사. 「보건의료기술 진흥법」 제8조에 따라 인증된 보건신기술\n아. 「뿌리산업 진흥과 첨단화에 관한 법률」 제14조에 따라 지정된 핵심 뿌리기술\n자. 「소재ㆍ부품ㆍ장비산업 경쟁력 강화 및 공급망 안정화를 위한 특별조치법」 제12조에 따라 선정된 핵심전략기술\n차. 「해양수산과학기술 육성법」 제17조에 따라 인증된 해양수산신기술\n카. 그 밖의 법률 또는 해당 법률에서 위임한 명령에 따라 지정ㆍ고시ㆍ공고ㆍ인증하는 기술 중 산업통상부장관이 관보에 고시하는 기술"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국가핵심기술» : LegalTerm .industrialTechnologyProtection :=
  ⟨"국가핵심기술", "제2조제2호", "\"국가핵심기술\"이라 함은 국내외 시장에서 차지하는 기술적ㆍ경제적 가치가 높거나 관련 산업의 성장잠재력이 높아 해외로 유출될 경우에 국가의 안전보장 및 국민경제의 발전에 중대한 악영향을 줄 우려가 있는 기술로서 제9조의 규정에 따라 지정된 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가연구개발사업» : LegalTerm .industrialTechnologyProtection :=
  ⟨"국가연구개발사업", "제2조제3호", "\"국가연구개발사업\"이라 함은 「과학기술기본법」 제11조의 규정에 따라 관계중앙행정기관의 장이 추진하는 연구개발사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«대상기관» : LegalTerm .industrialTechnologyProtection :=
  ⟨"대상기관", "제2조제4호", "\"대상기관\"이란 산업기술을 보유한 기업ㆍ연구기관ㆍ전문기관ㆍ대학 등을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«산업기술보호위원회» : Institution .industrialTechnologyProtection :=
  ⟨"산업기술보호위원회", "제7조제1항", .required, "산업기술의 유출방지 및 보호에 관한 다음 각 호의 사항을 심의하기 위하여 산업통상부장관 소속으로 산업기술보호위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 종합계획의 수립 및 시행에 관한 사항\n2. 제9조의 규정에 따른 국가핵심기술의 지정ㆍ변경 및 해제에 관한 사항\n3. 제11조의 규정에 따른 국가핵심기술의 수출 등에 관한 사항\n4. 제11조의2에 따른 국가핵심기술을 보유하는 대상기관의 해외인수ㆍ합병등에 관한 사항\n5. 그 밖에 산업기술의 유출방지 및 보호를 위하여 필요한 것으로서 대통령령으로 정하는 사항"⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .industrialTechnologyProtection :=
  ⟨"전문위원회", "제7조제5항", .required, "산업기술의 유출방지 및 보호에 관한 다음 각 호의 사항을 사전에 전문적으로 검토하기 위하여 위원회에 분야별 전문위원회를 둔다.\n1. 위원회의 심의사항에 대한 사전검토\n2. 대통령령으로 정하는 바에 따라 위원회로부터 위임받은 사항\n3. 그 밖에 산업기술의 유출방지 및 보호를 위하여 필요한 실무적 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«산업기술보호협회» : Institution .industrialTechnologyProtection :=
  ⟨"산업기술보호협회", "제16조제1항", .optional, "대상기관은 산업기술의 유출방지 및 보호에 관한 시책을 효율적으로 추진하기 위하여 산업통상부장관의 인가를 받아 산업기술보호협회(이하 \"협회\"라 한다)를 설립할 수 있다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«산업기술분쟁조정위원회» : Institution .industrialTechnologyProtection :=
  ⟨"산업기술분쟁조정위원회", "제23조제1항", .required, "산업기술의 유출에 대한 분쟁을 신속하게 조정하기 위하여 산업통상부장관 소속하에 산업기술분쟁조정위원회(이하 \"조정위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 종합계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제5조제4항. 종합계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 시행계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제2항. 산업기술보호위원회의 설치 등 중 ‘25인 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제7조제2항. 산업기술보호위원회의 설치 등 중 ‘5인 이상’. -/
abbrev bound7p2n2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제9조의2제3항. 국가핵심기술 해당 여부 판정 등 중 ‘30일 이내’. -/
abbrev bound9s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제1항. 국가핵심기술 보유기관 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의3제1항. 국가핵심기술 보유기관 등록 등 중 ‘30일 이내’. -/
abbrev bound9s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의3제2항. 국가핵심기술 보유기관 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의3제2항. 국가핵심기술 보유기관 등록 등 중 ‘30일 이내’. -/
abbrev bound9s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조의4제2항. 국가핵심기술의 정보 비공개 중 ‘20일 이내’. -/
abbrev bound9s4p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제11조제8항. 국가핵심기술의 수출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제9항. 국가핵심기술의 수출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조의2제3항. 국가핵심기술을 보유하는 대상기관의 해외인수ㆍ합병등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조의2제10항. 국가핵심기술을 보유하는 대상기관의 해외인수ㆍ합병등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제11항. 국가핵심기술을 보유하는 대상기관의 해외인수ㆍ합병등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p11 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제11조의3제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount11s3p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제11조의3제2항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound11s3p2 (times : Nat) : Prop :=
  times ≤ 2

/-- 제14조. 산업기술의 유출 및 침해행위 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제17조제2항. 산업기술보호를 위한 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의2제1항. 국회 자료제출 중 ‘매년’의 주기. -/
abbrev annual17s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제2항. 산업기술분쟁조정위원회 중 ‘15인 이내’. -/
abbrev bound23p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제23조제3항. 산업기술분쟁조정위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제6항. 산업기술분쟁조정위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes23p6 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제24조제1항. 조정부 중 ‘5인 이내’. -/
abbrev bound24p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제25조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제34조. 비밀유지의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item2s2 item2s3 item3 item3s2 item3s3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제36조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제36조제1항. 벌칙 중 ‘65억원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 6500000000

/-- 제36조제2항. 벌칙 중 ‘15년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 15

/-- 제36조제2항. 벌칙 중 ‘30억원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 3000000000

/-- 제36조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound36p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제36조제3항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount36p3 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제36조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제4항. 벌칙 중 ‘3억원 이하’(원 단위). -/
abbrev amount36p4 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제36조제6항. 벌칙 중 ‘5년 이하’. -/
abbrev bound36p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제6항. 벌칙 중 ‘10년 이하’. -/
abbrev bound36p6n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제36조제6항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount36p6 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조의2제1항. 비밀유지명령 위반죄 중 ‘5년 이하’. -/
abbrev bound36s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조의2제1항. 비밀유지명령 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount36s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제37조제1항. 예비ㆍ음모 중 ‘3년 이하’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조제1항. 예비ㆍ음모 중 ‘3천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제37조제2항. 예비ㆍ음모 중 ‘2년 이하’. -/
abbrev bound37p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제37조제2항. 예비ㆍ음모 중 ‘2천만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제39조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.IndustrialTechnologyProtection
