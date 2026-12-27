import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 순환경제사회 전환 촉진법 -/

namespace KoreanLaw.CircularEconomy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«순환경제» : LegalTerm .circularEconomy :=
  ⟨"순환경제", "제2조제1호", "\"순환경제\"란 제품의 지속가능성을 높이고 버려지는 자원의 순환망을 구축하여 투입되는 자원과 에너지를 최소화하는 친환경 경제 체계를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«순환경제사회» : LegalTerm .circularEconomy :=
  ⟨"순환경제사회", "제2조제2호", "\"순환경제사회\"란 모든 사회의 구성원이 함께 노력하여 순환경제를 달성함으로써 환경 보전과 온실가스 감축을 동시에 구현하는 사회를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«순환이용» : LegalTerm .circularEconomy :=
  ⟨"순환이용", "제2조제3호", "\"순환이용\"이란 다음 각 목의 어느 하나에 해당하는 활동을 말한다.\n가. 사람의 생활이나 산업활동에서 사용된 물질 또는 물건을 다시 자원으로 재사용 및 재생이용하는 등 기후에너지환경부령으로 정하는 일련의 활동\n나. 폐기물로부터 「에너지법」 제2조제1호에 따른 에너지를 회수하거나 회수할 수 있는 상태로 만드는 활동"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«순환원료» : LegalTerm .circularEconomy :=
  ⟨"순환원료", "제2조제4호", "\"순환원료\"란 사람의 생활이나 산업활동에서 사용되었거나 사용되지 아니하고 수거된 물질 또는 물건의 전부ㆍ일부를 원형 그대로 또는 가공을 거쳐 순환이용할 수 있는 물질로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«순환자원» : LegalTerm .circularEconomy :=
  ⟨"순환자원", "제2조제5호", "\"순환자원\"이란 제21조 또는 제23조에 따라 기후에너지환경부장관이 산업통상부장관과 협의하여 인정하거나 지정ㆍ고시한 물질 또는 물건을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«자원순환» : LegalTerm .circularEconomy :=
  ⟨"자원순환", "제2조제6호", "\"자원순환\"이란 환경정책상의 목적을 달성하기 위하여 폐기물의 발생을 억제하고 발생된 폐기물을 순환이용하는 등 자원의 순환과정을 환경친화적으로 이용ㆍ관리하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«자원순환산업» : LegalTerm .circularEconomy :=
  ⟨"자원순환산업", "제2조제7호", "\"자원순환산업\"이란 폐기물을 최대한 순환이용할 수 있도록 하거나 순환경제사회로의 전환을 위하여 필요한 기술과 제도를 연구ㆍ개발하는 산업으로서 산업통상부장관과 협의하여 기후에너지환경부령으로 정하는 업종(業種)의 산업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자원순환시설» : LegalTerm .circularEconomy :=
  ⟨"자원순환시설", "제2조제8호", "\"자원순환시설\"이란 생산공정에서 폐기물의 발생을 억제하거나 폐기물을 순환이용하는 데 사용되는 시설ㆍ장비ㆍ설비 등으로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제27조제1항. 설치 선언. -/
def «설치».«순환경제 신기술ㆍ서비스심의위원회» : Institution .circularEconomy :=
  ⟨"순환경제 신기술ㆍ서비스심의위원회", "제27조제1항", .required, "기후에너지환경부장관은 제30조에 따른 실증을 위한 규제특례와 제33조에 따른 임시허가에 관한 사항을 전문적으로 심의ㆍ의결하기 위하여 순환경제 신기술ㆍ서비스심의위원회(이하 \"심의위원회\"라 한다)를 구성ㆍ운영한다. 이 경우 민간위원의 수는 위원장을 포함한 위원 수의 2분의 1 이상이어야 한다."⟩

/-- 제44조제1항. 설치 선언. -/
def «설치».«사업자단체» : Institution .circularEconomy :=
  ⟨"사업자단체", "제44조제1항", .optional, "순환경제성과관리대상자 또는 순환자원사용지정사업자는 제15조에 따른 사업자의 순환경제 성과관리나 제24조에 따른 순환자원의 사용 촉진 등과 관련된 업무를 원활하게 수행하기 위하여 사업자단체(이하 \"사업자단체\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조제1항. 순환경제기본계획의 수립ㆍ시행 중 ‘10년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 10

/-- 제10조제2항. 순환경제기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems10p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제10조제6항. 순환경제기본계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조제2항. 시행계획 및 집행계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle11p2 (years : Nat) : Prop :=
  years = 5

/-- 제12조제2항. 순환경제 통계조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 사업자의 순환경제 성과관리 및 지원 중 ‘1개월 이내’. -/
abbrev bound15p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제21조제1항. 순환자원의 인정 중 각 호의 결합(모두). -/
abbrev allItems21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제21조제3항. 순환자원의 인정 중 ‘2회 이상’. -/
abbrev bound21p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제22조제1항. 순환자원의 인정 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항. 순환자원의 인정 취소 중 ‘30일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제1항. 순환자원의 고시 중 각 호의 결합(모두). -/
abbrev allItems23p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제23조제4항. 순환자원의 고시 중 ‘매년’의 주기. -/
abbrev annual23p4 (years : Nat) : Prop :=
  years = 1

/-- 제25조제4항. 순환자원의 품질인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제4항. 순환자원의 품질인증 중 ‘1년 이내’. -/
abbrev bound25p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제4항제2호. 순환자원의 품질인증 중 ‘1년 이상’. -/
abbrev bound25p4i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조제1항. 순환경제 신기술ㆍ서비스심의위원회 중 ‘2분의 1 이상’. -/
abbrev ratio27p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제27조제2항. 순환경제 신기술ㆍ서비스심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제3항. 순환경제 신기술ㆍ서비스의 신속처리 중 ‘30일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제3항. 순환경제 신기술ㆍ서비스의 신속처리 중 ‘30일 이내’. -/
abbrev bound28p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제1항. 실증을 위한 규제특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제3항. 실증을 위한 규제특례 중 ‘30일 이내’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제4항. 실증을 위한 규제특례 중 ‘90일 이내’. -/
abbrev bound30p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제30조제10항. 실증을 위한 규제특례 중 ‘2년 이하’. -/
abbrev bound30p10 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제4항. 규제특례의 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 규제특례의 연장 등 중 ‘2년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조제9항. 규제특례의 연장 등 중 ‘30일 이내’. -/
abbrev bound32p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제1항. 임시허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제3항. 임시허가 중 ‘30일 이내’. -/
abbrev bound33p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제4항. 임시허가 중 ‘90일 이내’. -/
abbrev bound33p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제33조제9항. 임시허가 중 ‘2년 이하’. -/
abbrev bound33p9 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제9항. 임시허가 중 ‘2년 이하’. -/
abbrev bound33p9n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조제1항. 임시허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제6항. 폐기물처분부담금 중 ‘30일 이상’. -/
abbrev bound36p6 (days : Nat) : Prop :=
  days ≥ 30

/-- 제36조제10항. 폐기물처분부담금 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36p10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제11항. 폐기물처분부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제4항. 순환경제정보체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제45조제1항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제49조제2항. 규제의 존속기한 및 재검토기한 중 ‘3년마다’. -/
abbrev cycle49p2 (years : Nat) : Prop :=
  years = 3

/-- 제50조. 벌칙 중 ‘2년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.CircularEconomy
