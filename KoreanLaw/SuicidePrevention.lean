import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자살예방 및 생명존중문화 조성을 위한 법률 -/

namespace KoreanLaw.SuicidePrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조의2제1호. 정의 선언. -/
def «정의».«자살위험자» : LegalTerm .suicidePrevention :=
  ⟨"자살위험자", "제2조의2제1호", "“자살위험자”란 자살의 위험에 노출되거나 노출될 가능성이 있다고 판단되는 자를 말한다."⟩

/-- 제2조의2제2호. 정의 선언. -/
def «정의».«자살위해물건» : LegalTerm .suicidePrevention :=
  ⟨"자살위해물건", "제2조의2제2호", "“자살위해물건”이란 자살 수단으로 빈번하게 사용되고 있거나 가까운 장래에 자살 수단으로 빈번하게 사용될 위험이 상당한 것으로서 제10조의2에 따른 자살예방정책위원회의 심의를 거쳐 보건복지부장관이 고시하는 물건을 말한다."⟩

/-- 제2조의2제3호. 정의 선언. -/
def «정의».«자살유발정보» : LegalTerm .suicidePrevention :=
  ⟨"자살유발정보", "제2조의2제3호", "“자살유발정보”란 자살을 적극적으로 부추기거나 자살행위를 돕는 데 활용되는 다음 각 목의 정보를 말한다.\n가. 자살동반자 모집정보\n나. 자살에 대한 구체적인 방법을 제시하는 정보\n다. 자살을 실행하거나 유도하는 내용을 담은 문서, 사진 또는 동영상 등의 정보\n라. 자살위해물건의 판매 또는 활용에 관한 정보\n마. 그 밖에 위 각 목에 준하는 정보로서 명백히 자살 유발을 목적으로 하는 정보"⟩

/-- 제2조의2제4호. 정의 선언. -/
def «정의».«생명지킴이» : LegalTerm .suicidePrevention :=
  ⟨"생명지킴이", "제2조의2제4호", "“생명지킴이”란 자살을 할 위험성이 높은 사람을 발견하여 자살예방센터 등 전문기관에 의뢰ㆍ연계하는 사람으로 보건복지부장관이 인정하는 교육을 수료한 사람을 말한다."⟩

/-- 제2조의2제5호. 정의 선언. -/
def «정의».«자살예방사업» : LegalTerm .suicidePrevention :=
  ⟨"자살예방사업", "제2조의2제5호", "“자살예방사업”이란 다음 각 호의 사업을 말한다.\n가. 생명존중문화 조성\n나. 자살예방 상담ㆍ교육 및 홍보\n다. 자살예방 전문인력 양성\n라. 자살예방체계 구축\n마. 자살위험자 발견 및 사후관리\n바. 자살실태조사 및 심리부검\n사. 자살시도자 및 그 가족, 자살자의 유족에 대한 지원 및 사후관리\n아. 그 밖에 자살예방을 위하여 보건복지부장관이 필요하다고 인정하는 사업"⟩

/-- 제10조의2제1항. 설치 선언. -/
def «설치».«자살예방정책위원회» : Institution .suicidePrevention :=
  ⟨"자살예방정책위원회", "제10조의2제1항", .required, "자살예방정책에 관한 중요 사항을 심의하기 위하여 국무총리 소속으로 자살예방정책위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제10조의2제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .suicidePrevention :=
  ⟨"실무위원회", "제10조의2제6항", .required, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 실무위원회를 둔다."⟩

/-- 제12조의4제1항. 설치 선언. -/
def «설치».«한국생명존중희망재단» : Institution .suicidePrevention :=
  ⟨"한국생명존중희망재단", "제12조의4제1항", .required, "보건복지부장관은 자살예방 및 생명존중문화 조성 관련 사업을 효율적으로 수행하기 위하여 한국생명존중희망재단(이하 “재단”이라 한다)을 설립한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«자살예방센터» : Institution .suicidePrevention :=
  ⟨"자살예방센터", "제13조제1항", .optional, "다음 각 호의 업무를 수행하기 위하여 시ㆍ도지사 및 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다)은 자살예방센터를 설치ㆍ운영할 수 있다.\n1. 자살 관련 상담\n2. 자살위기 상시현장출동 및 대응\n3. 자살시도자 사후관리\n4. 자살자의 유족 지원 및 관리\n5. 자살예방 홍보 및 교육\n6. 자살예방 관련 종사인력에 대한 교육ㆍ훈련\n7. 자살예방 및 자살자의 유족 지원을 위하여 보건복지부장관이 필요하다고 인정하는 업무\n8. 그 밖에 자살예방 및 자살자의 유족 지원을 위하여 해당 지방자치단체의 장이 필요하다고 인정하는 업무"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 자살예방기본계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제10조제2항. 계획수립의 협조. 해당 협조요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제12조의4제3항. 재단의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 자살예방기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 자살예방기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제8조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조제2항. 계획수립의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제3항. 자살예방정책위원회 중 ‘25명 이내’. -/
abbrev bound10s2p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제11조제1항. 자살실태조사 중 ‘5년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 5

/-- 제11조제2항. 자살실태조사 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제11조제3항. 자살실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의2제1항. 자살시도자 등의 사후관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제3항. 자살시도자 등의 사후관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의2제6항. 자살시도자 등의 사후관리 중 ‘매년’의 주기. -/
abbrev annual12s2p6 (years : Nat) : Prop :=
  years = 1

/-- 제12조의3제2항. 형사사법정보의 제공 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 자살예방의 날 중 ‘매년’의 주기. -/
abbrev annual16p1 (years : Nat) : Prop :=
  years = 1

/-- 제17조제4항. 자살예방 상담ㆍ교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의2제2항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation24s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제25조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound25p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound25p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제4항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25p4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제26조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제26조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.SuicidePrevention
