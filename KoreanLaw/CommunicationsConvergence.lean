import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정보통신 진흥 및 융합 활성화 등에 관한 특별법 -/

namespace KoreanLaw.CommunicationsConvergence

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«정보통신» : LegalTerm .communicationsConvergence :=
  ⟨"정보통신", "제2조제1항제1호", "\"정보통신\"이란 「전기통신사업법」 제2조제2호에 따른 전기통신설비 또는 컴퓨터 등을 이용하거나 활용한 정보의 수집ㆍ가공ㆍ저장ㆍ처리ㆍ검색ㆍ송신ㆍ수신 및 서비스 제공 등과 관련되는 기기ㆍ기술ㆍ서비스 및 산업 등 일련의 활동과 수단을 말하며, 다음 각 목의 것을 포함한다.\n가. 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제2호에 따른 정보통신서비스\n나. 「방송통신발전 기본법」 제2조제5호에 따른 방송통신서비스\n다. 「정보통신산업 진흥법」 제2조제2호에 따른 정보통신산업\n라. 「문화산업진흥 기본법」 제2조제5호에 따른 디지털콘텐츠의 제작ㆍ유통 등과 관련된 기술ㆍ서비스 및 산업\n마. 양자(量子)역학적 효과를 기반으로 하는 양자암호 및 통신, 양자센서 및 소자, 양자컴퓨터 등을 가능하게 하는 기술(이하 \"양자정보통신기술\"이라 한다)"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«정보통신융합» : LegalTerm .communicationsConvergence :=
  ⟨"정보통신융합", "제2조제1항제2호", "\"정보통신융합\"이란 정보통신 간 또는 정보통신과 다른 산업 간에 기술 또는 서비스의 결합 또는 복합을 통하여 새로운 사회적ㆍ시장적 가치를 창출하는 창의적이고 혁신적인 활동 및 현상을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .communicationsConvergence :=
  ⟨"중소기업", "제2조제1항제3호", "\"중소기업\"이란 「중소기업기본법」 제2조제1항에 따른 중소기업을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«벤처» : LegalTerm .communicationsConvergence :=
  ⟨"벤처", "제2조제1항제4호", "\"벤처\"란 「벤처기업육성에 관한 특별법」 제2조제1항에 따른 벤처기업 및 「1인 창조기업 육성에 관한 법률」 제2조에 따른 1인 창조기업을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«사업화» : LegalTerm .communicationsConvergence :=
  ⟨"사업화", "제2조제1항제5호", "\"사업화\"란 정보통신 관련 연구 또는 기술을 활용하여 개발ㆍ제조ㆍ제작된 기술, 제품 및 서비스를 영리를 목적으로 판매ㆍ유통ㆍ제공하는 등 경영활동으로 연결시키거나 경영활동을 하는 단체 또는 조직을 형성하는 일련의 과정을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«소프트웨어» : LegalTerm .communicationsConvergence :=
  ⟨"소프트웨어", "제2조제1항제6호", "\"소프트웨어\"란 「소프트웨어 진흥법」 제2조제1호에 따른 소프트웨어를 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«디지털콘텐츠» : LegalTerm .communicationsConvergence :=
  ⟨"디지털콘텐츠", "제2조제1항제7호", "\"디지털콘텐츠\"란 「문화산업진흥 기본법」 제2조제5호에 따른 디지털콘텐츠를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«디지털콘텐츠사업자» : LegalTerm .communicationsConvergence :=
  ⟨"디지털콘텐츠사업자", "제2조제1항제8호", "\"디지털콘텐츠사업자\"란 영리를 목적으로 디지털콘텐츠의 제작ㆍ복제ㆍ전송ㆍ유통 등의 경제활동을 영위하는 자를 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«정보통신장비» : LegalTerm .communicationsConvergence :=
  ⟨"정보통신장비", "제2조제1항제9호", "\"정보통신장비\"란 정보통신 관련 장치ㆍ기계ㆍ기구(器具)ㆍ부품ㆍ선로(線路) 및 그 밖의 필요한 설비를 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .communicationsConvergence :=
  ⟨"공공기관", "제2조제1항제10호", "\"공공기관\"이란 다음 각 목의 기관을 말한다.\n가. 「공공기관의 운영에 관한 법률」 제4조에 따른 법인ㆍ단체 또는 기관\n나. 「지방공기업법」에 따른 지방공사 및 지방공단\n다. 특별법에 따라 설립된 특수법인\n라. 그 밖에 대통령령으로 정하는 법인ㆍ단체 또는 기관"⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«정보통신 전략위원회» : Institution .communicationsConvergence :=
  ⟨"정보통신 전략위원회", "제7조제1항", .required, "정보통신 진흥 및 융합 활성화에 관한 정책을 심의ㆍ의결하기 위하여 국무총리 소속으로 정보통신 전략위원회(이하 \"전략위원회\"라 한다)를 둔다."⟩

/-- 제7조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .communicationsConvergence :=
  ⟨"실무위원회", "제7조제5항", .required, "정보통신 진흥 및 융합 활성화 관련 법ㆍ제도 개선 업무를 효율적으로 지원하기 위하여 전략위원회에 실무위원회를 둔다."⟩

/-- 제7조제6항. 설치 선언. -/
def «설치».«전문위원회_제7조제6항» : Institution .communicationsConvergence :=
  ⟨"전문위원회", "제7조제6항", .optional, "전략위원회 및 실무위원회를 지원하기 위하여 기술 및 법률 등 전문가로 구성된 전문위원회를 둘 수 있다."⟩

/-- 제10조의2제1항. 설치 선언. -/
def «설치».«신기술ㆍ서비스심의위원회» : Institution .communicationsConvergence :=
  ⟨"신기술ㆍ서비스심의위원회", "제10조의2제1항", .required, "과학기술정보통신부장관은 제37조에 따른 임시허가와 제38조의2에 따른 실증을 위한 규제특례에 관한 사항을 전문적으로 심의ㆍ의결하기 위하여 신기술ㆍ서비스심의위원회(이하 \"심의위원회\"라 한다)를 구성ㆍ운영한다."⟩

/-- 제10조의2제3항. 설치 선언. -/
def «설치».«전문위원회_제10조의2제3항» : Institution .communicationsConvergence :=
  ⟨"전문위원회", "제10조의2제3항", .required, "다음 각 호의 사항을 처리하기 위하여 심의위원회에 전문위원회(이하 \"전문위원회\"라 한다)를 둔다.\n1. 종전에 심의위원회의 심의ㆍ의결을 거쳐 제37조제3항에 따라 임시허가를 받거나 제38조의2제3항에 따라 실증을 위한 규제특례로 지정된 것과 내용ㆍ방식ㆍ형태 등이 실질적으로 동일하거나 유사한 경우로서 대통령령으로 정하는 경우의 정보통신융합등 기술ㆍ서비스에 대한 임시허가 및 실증을 위한 규제특례에 관한 사항의 심의ㆍ의결\n2. 심의위원회 상정 전 안건의 적격성 판단\n3. 심의위원회가 위임하는 업무의 검토ㆍ조정ㆍ처리\n4. 그 밖에 심의위원회 업무의 효율적인 수행ㆍ지원을 위하여 필요한 사항"⟩

/-- 제31조제3항. 설치 선언. -/
def «설치».«글로벌협의체» : Institution .communicationsConvergence :=
  ⟨"글로벌협의체", "제31조제3항", .optional, "과학기술정보통신부장관은 정보통신 진흥 및 융합 활성화를 위하여 정보통신 관련 해외 전문가로 구성되는 글로벌협의체를 구성할 수 있다. 이 경우 과학기술정보통신부장관은 글로벌협의체의 구성 및 운영에 필요한 경비를 지원할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획의 수립 및 시행 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 기본계획의 수립 및 시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제5조제4항. 기본계획의 수립 및 시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 실행계획의 수립 및 시행 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 실행계획의 수립 및 시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 정보통신 전략위원회의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제2항. 정보통신 전략위원회의 설치 등 중 ‘25명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 25

/-- 제7조제2항제1호. 정보통신 전략위원회의 설치 등 중 ‘15년 이상’. -/
abbrev bound7p2i1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제7조제2항제2호. 정보통신 전략위원회의 설치 등 중 ‘15년 이상’. -/
abbrev bound7p2i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제7조제2항제3호. 정보통신 전략위원회의 설치 등 중 ‘15년 이상’. -/
abbrev bound7p2i3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제7조제2항제4호. 정보통신 전략위원회의 설치 등 중 ‘15년 이상’. -/
abbrev bound7p2i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제8조제2항. 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제2항. 신기술ㆍ서비스심의위원회 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제2항. 신기술ㆍ서비스심의위원회 운영 등 중 ‘2분의 1 이상’. -/
abbrev ratio10s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제11조제2항. 국내 전문인력의 양성 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조의2제1항. 산업기능요원 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual12s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 해외 우수 인력의 발굴ㆍ육성 중 각 호의 결합(모두). -/
abbrev allItems13p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제15조제1항. 유망 기술ㆍ서비스 등의 지정 등 중 ‘매년’의 주기. -/
abbrev annual15p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제5항. 기술ㆍ서비스 등의 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 소프트웨어 융합의 촉진 중 각 호의 결합(모두). -/
abbrev allItems25p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제28조제3항. 공공부문의 정보통신장비 구축사업 중 ‘매년’의 주기. -/
abbrev annual28p3 (years : Nat) : Prop :=
  years = 1

/-- 제28조제4항. 공공부문의 정보통신장비 구축사업 중 ‘매년’의 주기. -/
abbrev annual28p4 (years : Nat) : Prop :=
  years = 1

/-- 제36조제3항. 신규 정보통신융합등 기술ㆍ서비스의 신속처리 중 ‘30일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제3항. 신규 정보통신융합등 기술ㆍ서비스의 신속처리 중 ‘30일 이내’. -/
abbrev bound36p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제1항. 임시허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제4항제1호. 임시허가 중 ‘15일 이내’. -/
abbrev bound37p4i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제37조제6항. 임시허가 중 ‘2년 이하’. -/
abbrev bound37p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조제1항. 임시허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항제5호. 임시허가의 취소 중 ‘2년 이내’. -/
abbrev bound38p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의2제1항. 실증을 위한 규제특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의2제4항. 실증을 위한 규제특례 중 ‘2년 이하’. -/
abbrev bound38s2p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의2제5항. 실증을 위한 규제특례 중 ‘30일 이내’. -/
abbrev bound38s2p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조의2제5항. 실증을 위한 규제특례 중 ‘90일 이내’. -/
abbrev bound38s2p5n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제38조의2제7항제1호. 실증을 위한 규제특례 중 ‘15일 이내’. -/
abbrev bound38s2p7i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제38조의4제1항. 실증을 위한 규제특례 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조의4제1항제5호. 실증을 위한 규제특례 지정의 취소 중 ‘2년 이내’. -/
abbrev bound38s4p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의5제1항. 실증을 위한 규제특례의 연장 등 중 ‘2년 이하’. -/
abbrev bound38s5p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의5제9항. 실증을 위한 규제특례의 연장 등 중 ‘30일 이내’. -/
abbrev bound38s5p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item1s2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제44조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제44조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제45조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare45 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CommunicationsConvergence
