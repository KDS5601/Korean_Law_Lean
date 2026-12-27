import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공익사업을 위한 토지 등의 취득 및 보상에 관한 법률 -/

namespace KoreanLaw.LandCompensation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«토지등» : LegalTerm .landCompensation :=
  ⟨"토지등", "제2조제1호", "“토지등”이란 제3조 각 호에 해당하는 토지ㆍ물건 및 권리를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공익사업» : LegalTerm .landCompensation :=
  ⟨"공익사업", "제2조제2호", "“공익사업”이란 제4조 각 호의 어느 하나에 해당하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업시행자» : LegalTerm .landCompensation :=
  ⟨"사업시행자", "제2조제3호", "“사업시행자”란 공익사업을 수행하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«토지소유자» : LegalTerm .landCompensation :=
  ⟨"토지소유자", "제2조제4호", "“토지소유자”란 공익사업에 필요한 토지의 소유자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관계인» : LegalTerm .landCompensation :=
  ⟨"관계인", "제2조제5호", "“관계인”이란 사업시행자가 취득하거나 사용할 토지에 관하여 지상권ㆍ지역권ㆍ전세권ㆍ저당권ㆍ사용대차 또는 임대차에 따른 권리 또는 그 밖에 토지에 관한 소유권 외의 권리를 가진 자나 그 토지에 있는 물건에 관하여 소유권이나 그 밖의 권리를 가진 자를 말한다. 다만, 제22조에 따른 사업인정의 고시가 된 후에 권리를 취득한 자는 기존의 권리를 승계한 자를 제외하고는 관계인에 포함되지 아니한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«가격시점» : LegalTerm .landCompensation :=
  ⟨"가격시점", "제2조제6호", "“가격시점”이란 제67조제1항에 따른 보상액 산정(算定)의 기준이 되는 시점을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«사업인정» : LegalTerm .landCompensation :=
  ⟨"사업인정", "제2조제7호", "“사업인정”이란 공익사업을 토지등을 수용하거나 사용할 사업으로 결정하는 것을 말한다."⟩

/-- 제49조. 설치 선언. -/
def «설치».«중앙토지수용위원회» : Institution .landCompensation :=
  ⟨"중앙토지수용위원회", "제49조", .required, "토지등의 수용과 사용에 관한 재결을 하기 위하여 국토교통부에 중앙토지수용위원회를 두고, 특별시ㆍ광역시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)에 지방토지수용위원회를 둔다."⟩

/-- 제49조. 설치 선언. -/
def «설치».«지방토지수용위원회» : Institution .landCompensation :=
  ⟨"지방토지수용위원회", "제49조", .required, "토지등의 수용과 사용에 관한 재결을 하기 위하여 국토교통부에 중앙토지수용위원회를 두고, 특별시ㆍ광역시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다)에 지방토지수용위원회를 둔다."⟩

/-- 제82조제1항. 설치 선언. -/
def «설치».«보상협의회» : Institution .landCompensation :=
  ⟨"보상협의회", "제82조제1항", .qualified, "공익사업이 시행되는 해당 지방자치단체의 장은 필요한 경우에는 다음 각 호의 사항을 협의하기 위하여 보상협의회를 둘 수 있다. 다만, 대통령령으로 정하는 규모 이상의 공익사업을 시행하는 경우에는 대통령령으로 정하는 바에 따라 보상협의회를 두어야 한다.\n1. 보상액 평가를 위한 사전 의견수렴에 관한 사항\n2. 잔여지의 범위 및 이주대책 수립에 관한 사항\n3. 해당 사업지역 내 공공시설의 이전 등에 관한 사항\n4. 토지소유자나 관계인 등이 요구하는 사항 중 지방자치단체의 장이 필요하다고 인정하는 사항\n5. 그 밖에 지방자치단체의 장이 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 공익사업 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제4조의2제3항. 토지등의 수용ㆍ사용에 관한 특례의 제한 중 ‘5년마다’. -/
abbrev cycle4s2p3 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항. 사업 준비를 위한 출입의 허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 보상계획의 열람 등 중 ‘20인 이하’. -/
abbrev bound15p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제15조제2항. 보상계획의 열람 등 중 ‘14일 이상’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제21조제5항. 협의 및 의견청취 등 중 ‘30일 이내’. -/
abbrev bound21p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제6항. 협의 및 의견청취 등 중 ‘14일 이내’. -/
abbrev bound21p6 (days : Nat) : Prop :=
  days ≤ 14

/-- 제23조제1항. 사업인정의 실효 중 ‘1년 이내’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 재결의 신청 중 ‘1년 이내’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제2항. 재결 신청의 청구 중 ‘60일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제31조제1항. 열람 중 ‘14일 이상’. -/
abbrev bound31p1 (days : Nat) : Prop :=
  days ≥ 14

/-- 제35조. 재결기간 중 ‘14일 이내’. -/
abbrev bound35 (days : Nat) : Prop :=
  days ≤ 14

/-- 제40조제2항. 보상금의 지급 또는 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제1항. 인도 또는 이전의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제1항. 중앙토지수용위원회 중 ‘20명 이내’. -/
abbrev bound52p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제52조제4항. 중앙토지수용위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제4항제1호. 중앙토지수용위원회 중 ‘15년 이상’. -/
abbrev bound52p4i1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제52조제4항제2호. 중앙토지수용위원회 중 ‘5년 이상’. -/
abbrev bound52p4i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제52조제4항제3호. 중앙토지수용위원회 중 ‘2년 이상’. -/
abbrev bound52p4i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제52조제6항. 중앙토지수용위원회 중 ‘10명 이상 20명 이내’. -/
abbrev bound52p6 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제53조제1항. 지방토지수용위원회 중 ‘20명 이내’. -/
abbrev bound53p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제53조제4항. 지방토지수용위원회 중 ‘10명 이상 20명 이내’. -/
abbrev bound53p4 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제54조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 신분 보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제3항. 현금보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제63조제6항. 현금보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제6항제2호. 현금보상 등 중 ‘2년 이상’. -/
abbrev bound63p6i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제63조제7항. 현금보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제8항. 현금보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제8항. 현금보상 등 중 ‘1억원 이상’(원 단위). -/
abbrev amount63p8 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제72조. 사용하는 토지의 매수청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제1호. 사용하는 토지의 매수청구 등 중 ‘3년 이상’. -/
abbrev bound72i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제78조제5항. 이주대책의 수립 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제2항제2호. 보상협의회 중 ‘5년 이상’. -/
abbrev bound82p2i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제83조제3항. 이의의 신청 중 ‘30일 이내’. -/
abbrev bound83p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제84조제2항. 이의신청에 대한 재결 중 ‘30일 이내’. -/
abbrev bound84p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제85조제1항. 행정소송의 제기 중 ‘90일 이내’. -/
abbrev bound85p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제85조제1항. 행정소송의 제기 중 ‘60일 이내’. -/
abbrev bound85p1n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제87조. 법정이율에 따른 가산지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem87 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조의2제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount89s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제89조의2제3항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound89s2p3 (times : Nat) : Prop :=
  times ≤ 2

/-- 제91조제1항. 환매권 중 ‘10년 이내’. -/
abbrev bound91p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제91조제2항. 환매권 중 ‘5년 이내’. -/
abbrev bound91p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제91조제2항. 환매권 중 ‘6년 이내’. -/
abbrev bound91p2n2 (years : Nat) : Prop :=
  years ≤ 6

/-- 제93조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound93p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제93조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount93p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제93조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound93s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제93조의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount93s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제95조. 벌칙 중 ‘2년 이하’. -/
abbrev bound95 (years : Nat) : Prop :=
  years ≤ 2

/-- 제95조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount95 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제95조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem95s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound95s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제95조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount95s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제96조. 벌칙 중 ‘1년 이하’. -/
abbrev bound96 (years : Nat) : Prop :=
  years ≤ 1

/-- 제96조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제97조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount97 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제98조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare98 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제99조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제99조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount99p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.LandCompensation
