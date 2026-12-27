import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 혈액관리법 -/

namespace KoreanLaw.BloodManagement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«혈액» : LegalTerm .bloodManagement :=
  ⟨"혈액", "제2조제1호", "\"혈액\"이란 인체에서 채혈(採血)한 혈구(血球) 및 혈장(血漿)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«혈액관리업무» : LegalTerm .bloodManagement :=
  ⟨"혈액관리업무", "제2조제2호", "\"혈액관리업무\"란 수혈(輸血)이나 혈액제제(血液製劑)의 제조에 필요한 혈액을 채혈ㆍ검사ㆍ제조ㆍ보존ㆍ공급 또는 품질관리하는 업무를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«혈액원» : LegalTerm .bloodManagement :=
  ⟨"혈액원", "제2조제3호", "\"혈액원\"이란 혈액관리업무를 수행하기 위하여 제6조제3항에 따라 허가를 받은 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«헌혈자» : LegalTerm .bloodManagement :=
  ⟨"헌혈자", "제2조제4호", "\"헌혈자\"란 자기의 혈액을 혈액원에 무상(無償)으로 제공하는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«부적격혈액» : LegalTerm .bloodManagement :=
  ⟨"부적격혈액", "제2조제5호", "\"부적격혈액\"이란 채혈 시 또는 채혈 후에 이상이 발견된 혈액 또는 혈액제제로서 보건복지부령으로 정하는 혈액 또는 혈액제제를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«채혈금지대상자» : LegalTerm .bloodManagement :=
  ⟨"채혈금지대상자", "제2조제6호", "\"채혈금지대상자\"란 감염병 환자, 약물복용 환자 등 건강기준에 미달하는 사람으로서 헌혈을 하기에 부적합하다고 보건복지부령으로 정하는 사람을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«특정수혈부작용» : LegalTerm .bloodManagement :=
  ⟨"특정수혈부작용", "제2조제7호", "\"특정수혈부작용\"이란 수혈한 혈액제제로 인하여 발생한 부작용으로서 보건복지부령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«혈액제제» : LegalTerm .bloodManagement :=
  ⟨"혈액제제", "제2조제8호", "\"혈액제제\"란 혈액을 원료로 하여 제조한 「약사법」 제2조에 따른 의약품으로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 전혈(全血)\n나. 농축적혈구(濃縮赤血球)\n다. 신선동결혈장(新鮮凍結血漿)\n라. 농축혈소판(濃縮血小板)\n마. 그 밖에 보건복지부령으로 정하는 혈액 관련 의약품"⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«원료혈장» : LegalTerm .bloodManagement :=
  ⟨"원료혈장", "제2조제8호의2", "\"원료혈장\" 이란 혈액제제 중 혈장분획제제(혈장을 원료로 일련의 제조과정을 거쳐 얻어진 의약품)의 제조를 위하여 혈액원이 혈장분획제제 제조업자에게 공급하는 혈장을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«헌혈환급예치금» : LegalTerm .bloodManagement :=
  ⟨"헌혈환급예치금", "제2조제9호", "\"헌혈환급예치금\"이란 제14조제5항에 따라 수혈비용을 보상하거나 헌혈사업에 사용할 목적으로 혈액원이 보건복지부장관에게 예치하는 금액을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«채혈» : LegalTerm .bloodManagement :=
  ⟨"채혈", "제2조제10호", "\"채혈\"이란 수혈 등에 사용되는 혈액제제를 제조하기 위하여 헌혈자로부터 혈액을 채취하는 행위를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«채혈부작용» : LegalTerm .bloodManagement :=
  ⟨"채혈부작용", "제2조제11호", "\"채혈부작용\"이란 채혈한 후에 헌혈자에게 나타날 수 있는 혈관미주신경반응 또는 피하출혈 등 미리 예상하지 못한 부작용을 말한다."⟩

/-- 제4조의2제1항. 설치 선언. -/
def «설치».«국가헌혈추진협의회» : Institution .bloodManagement :=
  ⟨"국가헌혈추진협의회", "제4조의2제1항", .required, "제4조에 따른 책무를 수행하기 위하여 보건복지부장관 소속으로 국가헌혈추진협의회(이하 \"국가헌혈협의회\"라 한다)를 둔다."⟩

/-- 제4조의6제1항. 설치 선언. -/
def «설치».«헌혈추진협의회» : Institution .bloodManagement :=
  ⟨"헌혈추진협의회", "제4조의6제1항", .optional, "특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다) 또는 시장ㆍ군수ㆍ구청장은 헌혈 증진을 위한 홍보 및 적극적인 헌혈기부문화 조성을 위하여 지역사회의 주민ㆍ단체 또는 공공기관이 참여하는 헌혈추진협의회를 구성할 수 있다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«혈액관리위원회» : Institution .bloodManagement :=
  ⟨"혈액관리위원회", "제5조제1항", .required, "혈액관리에 관한 다음 각 호의 사항을 심의하기 위하여 보건복지부장관 소속으로 혈액관리위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 혈액관리제도의 개선 및 헌혈 추진 방안\n2. 제15조제2항에 따른 헌혈환급적립금의 활용 방안\n3. 혈액 수가(酬價)의 조정\n4. 혈액제제의 수급(需給) 및 안전성에 관한 사항\n5. 혈액원의 개설 및 혈액관리업무의 심사평가에 관한 사항\n6. 특정수혈부작용에 관한 사항\n7. 기본계획의 수립에 관한 사항\n8. 그 밖에 혈액관리에 관하여 보건복지부장관이 위원회의 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의3제1항. 헌혈 권장 등 중 ‘매년’의 주기. -/
abbrev annual4s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제4조의5제1항. 혈액관리기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle4s5p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의5제2항. 혈액관리기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems4s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조제2항. 혈액관리위원회의 설치 및 운영 중 ‘15명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조제1항. 혈액관리업무 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제1항. 혈액제제 제조관리자 등 중 ‘1명 이상’. -/
abbrev bound6s3p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조의2제1항. 특정수혈부작용 및 채혈부작용의 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의2제3항. 특정수혈부작용 및 채혈부작용의 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제3항. 헌혈환급예치금 및 헌혈환급적립금 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 권한의 위임ㆍ위탁 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 권한의 위임ㆍ위탁 등 중 ‘매년’의 주기. -/
abbrev annual17p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조의2제3항. 사업계획의 제출 등 중 ‘매년’의 주기. -/
abbrev annual17s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조의2제4항. 사업계획의 제출 등 중 ‘3개월 이내’. -/
abbrev bound17s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조의3제1항. 개설허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조. 벌칙 중 ‘5년 이하’. -/
abbrev bound18 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount18 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제19조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item11 ∨ item12

/-- 제19조. 벌칙 중 ‘2년 이하’. -/
abbrev bound19 (years : Nat) : Prop :=
  years ≤ 2

/-- 제19조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount19 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제20조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조. 벌칙 중 ‘1년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제21조제1항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제21조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제2항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount21p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제22조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare22 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.BloodManagement
