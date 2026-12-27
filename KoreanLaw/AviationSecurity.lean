import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항공보안법 -/

namespace KoreanLaw.AviationSecurity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«운항중» : LegalTerm .aviationSecurity :=
  ⟨"운항중", "제2조제1호", "\"운항중\"이란 승객이 탑승한 후 항공기의 모든 문이 닫힌 때부터 내리기 위하여 문을 열 때까지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공항운영자» : LegalTerm .aviationSecurity :=
  ⟨"공항운영자", "제2조제2호", "\"공항운영자\"란 「항공사업법」 제2조제34호에 따른 공항운영자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«항공운송사업자» : LegalTerm .aviationSecurity :=
  ⟨"항공운송사업자", "제2조제3호", "\"항공운송사업자\"란 「항공사업법」 제7조에 따라 면허를 받은 국내항공운송사업자 및 국제항공운송사업자, 같은 법 제10조에 따라 등록을 한 소형항공운송사업자 및 같은 법 제54조에 따라 허가를 받은 외국인 국제항공운송업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«항공기취급업체» : LegalTerm .aviationSecurity :=
  ⟨"항공기취급업체", "제2조제4호", "\"항공기취급업체\"란 「항공사업법」 제44조에 따라 항공기취급업을 등록한 업체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«항공기정비업체» : LegalTerm .aviationSecurity :=
  ⟨"항공기정비업체", "제2조제5호", "\"항공기정비업체\"란 「항공사업법」 제42조에 따라 항공기정비업을 등록한 업체를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공항상주업체» : LegalTerm .aviationSecurity :=
  ⟨"공항상주업체", "제2조제6호", "\"공항상주업체\"란 공항에서 영업을 할 목적으로 공항운영자와 시설이용 계약을 맺은 개인 또는 법인을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«항공기내보안요원» : LegalTerm .aviationSecurity :=
  ⟨"항공기내보안요원", "제2조제7호", "\"항공기내보안요원\"이란 항공기 내의 불법방해행위를 방지하는 직무를 담당하는 사법경찰관리 또는 그 직무를 위하여 항공운송사업자가 지명하는 사람을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«불법방해행위» : LegalTerm .aviationSecurity :=
  ⟨"불법방해행위", "제2조제8호", "\"불법방해행위\"란 항공기의 안전운항을 저해할 우려가 있거나 운항을 불가능하게 하는 행위로서 다음 각 목의 행위를 말한다.\n가. 지상에 있거나 운항중인 항공기를 납치하거나 납치를 시도하는 행위\n나. 항공기 또는 공항에서 사람을 인질로 삼는 행위\n다. 항공기, 공항 및 항행안전시설을 파괴하거나 손상시키는 행위\n라. 항공기, 항행안전시설 및 제12조에 따른 보호구역(이하 \"보호구역\"이라 한다)에 무단 침입하거나 운영을 방해하는 행위\n마. 범죄의 목적으로 항공기 또는 보호구역 내로 제21조에 따른 무기 등 위해물품(危害物品)을 반입하는 행위\n바. 지상에 있거나 운항중인 항공기의 안전을 위협하는 거짓 정보를 제공하는 행위 또는 공항 및 공항시설 내에 있는 승객, 승무원, 지상근무자의 안전을 위협하는 거짓 정보를 제공하는 행위\n사. 사람을 사상(死傷)에 이르게 하거나 재산 또는 환경에 심각한 손상을 입힐 목적으로 항공기를 이용하는 행위\n아. 그 밖에 이 법에 따라 처벌받는 행위"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«보안검색» : LegalTerm .aviationSecurity :=
  ⟨"보안검색", "제2조제9호", "\"보안검색\"이란 불법방해행위를 하는 데에 사용될 수 있는 무기 또는 폭발물 등 위험성이 있는 물건들을 탐지 및 수색하기 위한 행위를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«항공보안검색요원» : LegalTerm .aviationSecurity :=
  ⟨"항공보안검색요원", "제2조제10호", "\"항공보안검색요원\"이란 승객, 휴대물품, 위탁수하물, 항공화물 또는 보호구역에 출입하려고 하는 사람 등에 대하여 보안검색을 하는 사람을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«장비운영자» : LegalTerm .aviationSecurity :=
  ⟨"장비운영자", "제2조제11호", "\"장비운영자\"란 제15조, 제16조, 제17조 및 제17조의4에 따라 보안검색을 실시하기 위하여 항공보안장비를 설치ㆍ운영하는 공항운영자, 항공운송사업자, 화물터미널운영자, 상용화주 및 그 밖에 국토교통부령으로 정하는 자를 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«항공보안협의회» : Institution .aviationSecurity :=
  ⟨"항공보안협의회", "제7조제1항", .required, "항공보안에 관련되는 다음 각 호의 사항을 협의하기 위하여 국토교통부에 항공보안협의회를 둔다.\n1. 항공보안에 관한 계획의 협의\n2. 관계 행정기관 간 업무 협조\n3. 제10조제2항에 따른 자체 보안계획의 승인을 위한 협의\n4. 그 밖에 항공보안을 위하여 항공보안협의회의 장이 필요하다고 인정하는 사항. 다만, 「국가정보원법」 제4조에 따른 대테러에 관한 사항은 제외한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«지방항공보안협의회» : Institution .aviationSecurity :=
  ⟨"지방항공보안협의회", "제8조제1항", .required, "지방항공청장은 관할 공항별로 항공보안에 관한 사항을 협의하기 위하여 지방항공보안협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 항공보안 기본계획 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항. 항공보안 기본계획 중 ‘매년’의 주기. -/
abbrev annual9p3 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 보호구역에의 출입허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 생체정보를 활용한 본인 일치 여부 확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제8항. 승객 등의 검색 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제8항제3호. 승객 등의 검색 등 중 ‘3개월 이내’. -/
abbrev bound15p8i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조의2. 환승 승객 등에 대한 보안검색의 면제 중 각 호의 결합(모두). -/
abbrev allItems17s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제17조의5제1항. 상용화주의 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 기장 등의 권한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 승객의 협조의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제23조제7항. 승객의 협조의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p7 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제27조의2. 항공보안장비 성능 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조의5제1항. 시험기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제27조의5제1항. 시험기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound27s5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제4항. 교육훈련 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제4항제3호. 교육훈련 등 중 ‘2년 이상’. -/
abbrev bound28p4i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제33조제2항. 항공보안 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조의2제4항. 항공보안 자율신고 중 ‘10일 이내’. -/
abbrev bound33s2p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제33조의2제5항. 항공보안 자율신고 중 ‘10일 이내’. -/
abbrev bound33s2p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제35조의2제2항. 항공보안정보체계의 구축 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 항공기 파손죄 중 ‘5년 이상’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제39조제2항. 항공기 파손죄 중 ‘7년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제40조제1항. 항공기 납치죄 등 중 ‘7년 이상’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≥ 7

/-- 제40조제4항. 항공기 납치죄 등 중 ‘5년 이하’. -/
abbrev bound40p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 항공시설 파손죄 중 ‘10년 이하’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제41조제2항. 항공시설 파손죄 중 ‘7년 이상’. -/
abbrev bound41p2 (years : Nat) : Prop :=
  years ≥ 7

/-- 제42조. 항공기 항로 변경죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제43조. 직무집행방해죄 중 ‘10년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 10

/-- 제44조. 항공기 위험물건 탑재죄 중 ‘2년 이상 5년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 5

/-- 제44조. 항공기 위험물건 탑재죄 중 ‘2천만원 이상’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≥ 20000000

/-- 제44조. 항공기 위험물건 탑재죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제45조. 공항운영 방해죄 중 ‘5년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 5

/-- 제45조. 공항운영 방해죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제46조제1항. 항공기 내 폭행죄 등 중 ‘10년 이하’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제46조제2항. 항공기 내 폭행죄 등 중 ‘5년 이하’. -/
abbrev bound46p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조. 항공기 점거 및 농성죄 중 ‘3년 이하’. -/
abbrev bound47 (years : Nat) : Prop :=
  years ≤ 3

/-- 제47조. 항공기 점거 및 농성죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount47 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제48조. 운항 방해정보 제공죄 중 ‘3년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조. 운항 방해정보 제공죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제49조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제49조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제50조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound50p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p4 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제50조제4항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제5항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p5 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제6항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50p6 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제50조제7항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제7항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조제8항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제8항. 벌칙 중 ‘5백만원 이하’(원 단위). -/
abbrev amount50p8 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제50조제9항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount50p9 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제50조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3s2 item4 item5 item5s2 item6 item6s2 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제51조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제51조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.AviationSecurity
