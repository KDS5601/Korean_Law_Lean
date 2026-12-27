import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장기등 이식에 관한 법률 -/

namespace KoreanLaw.OrganTransplant

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제4조제1호. 정의 선언. -/
def «정의».«장기등» : LegalTerm .organTransplant :=
  ⟨"장기등", "제4조제1호", "“장기등”이란 사람의 내장이나 그 밖에 손상되거나 정지된 기능을 회복하기 위하여 이식이 필요한 조직으로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 신장ㆍ간장ㆍ췌장ㆍ심장ㆍ폐\n나. 말초혈(조혈모세포를 이식할 목적으로 채취하는 경우에 한정한다)ㆍ골수ㆍ안구\n다. 뼈ㆍ피부ㆍ근육ㆍ신경ㆍ혈관 등으로 구성된 복합조직으로서의 손ㆍ팔 또는 발ㆍ다리\n라. 제8조제2항제4호에 따라 장기등이식윤리위원회의 심의를 거쳐 보건복지부장관이 결정ㆍ고시한 것\n마. 그 밖에 사람의 내장 또는 조직 중 기능회복을 위하여 적출ㆍ이식할 수 있는 것으로서 대통령령으로 정하는 것"⟩

/-- 제4조제2호. 정의 선언. -/
def «정의».«장기등기증자» : LegalTerm .organTransplant :=
  ⟨"장기등기증자", "제4조제2호", "“장기등기증자”란 다른 사람의 장기등의 기능회복을 위하여 대가 없이 자신의 특정한 장기등을 제공하는 사람으로서 제14조에 따라 등록한 사람을 말한다."⟩

/-- 제4조제3호. 정의 선언. -/
def «정의».«장기등기증희망자» : LegalTerm .organTransplant :=
  ⟨"장기등기증희망자", "제4조제3호", "“장기등기증희망자”란 본인이 장래에 뇌사 또는 사망할 때(말초혈 또는 골수의 경우에는 살아있을 때를 포함한다) 장기등을 기증하겠다는 의사표시를 한 사람으로서 제15조에 따라 등록한 사람을 말한다."⟩

/-- 제4조제4호. 정의 선언. -/
def «정의».«장기등이식대기자» : LegalTerm .organTransplant :=
  ⟨"장기등이식대기자", "제4조제4호", "“장기등이식대기자”란 자신의 장기등의 기능회복을 목적으로 다른 사람의 장기등을 이식받기 위하여 제14조에 따라 등록한 사람을 말한다."⟩

/-- 제4조제5호. 정의 선언. -/
def «정의».«살아있는 사람» : LegalTerm .organTransplant :=
  ⟨"살아있는 사람", "제4조제5호", "“살아있는 사람”이란 사람 중에서 뇌사자를 제외한 사람을 말하고, “뇌사자”란 이 법에 따른 뇌사판정기준 및 뇌사판정절차에 따라 뇌 전체의 기능이 되살아날 수 없는 상태로 정지되었다고 판정된 사람을 말한다."⟩

/-- 제4조제6호. 정의 선언. -/
def «정의».«가족» : LegalTerm .organTransplant :=
  ⟨"가족", "제4조제6호", "“가족” 또는 “유족”이란 살아있는 사람ㆍ뇌사자 또는 사망한 자의 다음 각 목의 어느 하나에 해당하는 사람을 말한다. 다만, 14세 미만인 사람은 제외한다.\n가. 배우자\n나. 직계비속\n다. 직계존속\n라. 형제자매\n마. 가목부터 라목까지에 해당하는 가족 또는 유족이 없는 경우에는 4촌 이내의 친족"⟩

/-- 제4조제6호. 정의 선언. -/
def «정의».«유족» : LegalTerm .organTransplant :=
  ⟨"유족", "제4조제6호", "“가족” 또는 “유족”이란 살아있는 사람ㆍ뇌사자 또는 사망한 자의 다음 각 목의 어느 하나에 해당하는 사람을 말한다. 다만, 14세 미만인 사람은 제외한다.\n가. 배우자\n나. 직계비속\n다. 직계존속\n라. 형제자매\n마. 가목부터 라목까지에 해당하는 가족 또는 유족이 없는 경우에는 4촌 이내의 친족"⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«장기등이식윤리위원회» : Institution .organTransplant :=
  ⟨"장기등이식윤리위원회", "제8조제1항", .required, "장기등의 적출 및 이식과 뇌사판정 등에 관한 주요사항을 심의하기 위하여 보건복지부에 장기등이식윤리위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제9조제3항. 설치 선언. -/
def «설치».«전문위원회» : Institution .organTransplant :=
  ⟨"전문위원회", "제9조제3항", .optional, "위원회는 위원회를 효율적으로 운영하기 위하여 분야별로 전문위원회를 둘 수 있다."⟩

/-- 제16조제2항. 설치 선언. -/
def «설치».«뇌사판정위원회» : Institution .organTransplant :=
  ⟨"뇌사판정위원회", "제16조제2항", .required, "뇌사판정업무를 하려는 의료기관은 제1항에 따른 통보 전까지 보건복지부령으로 정하는 시설ㆍ장비ㆍ인력 등을 갖추고, 해당 의료기관에 뇌사판정위원회를 설치하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조제4항. 제1항부터 제3항까지의 동의자가 수술 개시 전에 철회할 수 있는 요건. -/
abbrev mayWithdraw (consented surgeryStarted : Prop) : Prop :=
  consented ∧ ¬surgeryStarted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제6호. ‘가족’ 또는 ‘유족’의 정의 중 ‘14세 미만’. -/
abbrev bound4i6 (age : Nat) : Prop :=
  age < 14

/-- 제6조의2제1항. 생명나눔 주간 지정 및 공원 조성 등 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 장기등의 매매행위 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의2제1항. 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조의2제2항. 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조의2제3항. 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual7s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 위원회의 구성과 운영 중 ‘15명 이상 20명 이하’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제11조제1항. 장기등의 적출ㆍ이식의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 장기등의 적출ㆍ이식의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제4항. 장기등의 적출ㆍ이식의 금지 등 중 ‘16세 이상’. -/
abbrev bound11p4 (age : Nat) : Prop :=
  age ≥ 16

/-- 제12조제3항. 장기등의 기증에 관한 동의 중 ‘2명 이상’. -/
abbrev bound12p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조제3항. 뇌사판정의료기관 및 뇌사판정위원회 중 ‘2명 이상’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제16조제3항. 뇌사판정의료기관 및 뇌사판정위원회 중 ‘1명 이상’. -/
abbrev bound16p3n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제16조제3항. 뇌사판정의료기관 및 뇌사판정위원회 중 ‘4명 이상 6명 이하’. -/
abbrev bound16p3n3 (people : Nat) : Prop :=
  people ≥ 4 ∧ people ≤ 6

/-- 제17조제3항. 뇌사추정자의 신고 및 뇌사판정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 뇌사판정 등 중 ‘2명 이상’. -/
abbrev bound18p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제2항. 뇌사판정 등 중 ‘2명 이상’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제2항. 뇌사판정 등 중 ‘1명 이상’. -/
abbrev bound18p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제19조제2항. 뇌사판정대상자관리전문기관 중 각 호의 결합(모두). -/
abbrev allItems19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제22조제1항. 장기등의 적출 요건 중 ‘16세 이상’. -/
abbrev bound22p1 (age : Nat) : Prop :=
  age ≥ 16

/-- 제22조제1항. 장기등의 적출 요건 중 ‘16세 미만’. -/
abbrev bound22p1n2 (age : Nat) : Prop :=
  age < 16

/-- 제22조제3항. 장기등의 적출 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제3항제2호. 장기등의 적출 요건 중 ‘16세 미만’. -/
abbrev bound22p3i2 (age : Nat) : Prop :=
  age < 16

/-- 제26조제3항. 이식대상자 선정 등 중 ‘16세 이상’. -/
abbrev bound26p3 (age : Nat) : Prop :=
  age ≥ 16

/-- 제26조제3항. 이식대상자 선정 등 중 ‘20세 미만’. -/
abbrev bound26p3n2 (age : Nat) : Prop :=
  age < 20

/-- 제27조. 뇌사판정 의사의 장기등의 적출 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조의2. 국외 장기등 이식자에 대한 관리 중 ‘30일 이내’. -/
abbrev bound27s2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조. 기록의 열람 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의2제2항. 장기등 기증ㆍ적출ㆍ이식 통계의 작성ㆍ관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 비밀의 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 비밀의 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 장기등기증자 등에 대한 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제1항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 지정취소 등 중 ‘1년 이내’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제2항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제2항. 지정취소 등 중 ‘3년 이내’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제3항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제3항. 지정취소 등 중 ‘1년 이내’. -/
abbrev bound36p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조제5항. 지정취소 등 중 ‘1년 이내’. -/
abbrev bound36p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제44조제1항. 벌칙 중 ‘2년 이상’. -/
abbrev bound44p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제44조제1항제4호. 벌칙 중 ‘16세 이상’. -/
abbrev bound44p1i4 (age : Nat) : Prop :=
  age ≥ 16

/-- 제44조제2항. 벌칙 중 ‘5년 이상’. -/
abbrev bound44p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제45조제1항. 벌칙 중 ‘2년 이상’. -/
abbrev bound45p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제45조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound45p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제45조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount45p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제45조제3항. 벌칙 중 ‘7년 이하’. -/
abbrev bound45p3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제45조제3항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount45p3 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제46조제1항. 벌칙 중 ‘1년 이상’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조제2항. 벌칙 중 ‘2년 이상’. -/
abbrev bound46p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제46조제3항. 벌칙 중 ‘5년 이상’. -/
abbrev bound46p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제47조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound47p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제47조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount47p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제47조제2항. 벌칙 중 ‘7년 이하’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제47조제2항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제47조제3항. 벌칙 중 ‘10년 이하’. -/
abbrev bound47p3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조제3항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount47p3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제48조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제48조. 벌칙 중 ‘5년 이하’. -/
abbrev bound48 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제49조. 벌칙 중 ‘3년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount49 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제50조. 벌칙 중 ‘2년 이하’. -/
abbrev bound50 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제51조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound51 (years : Nat) : Prop :=
  years ≤ 10

/-- 제52조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare52 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제53조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제53조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제53조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount53p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제53조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount53p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.OrganTransplant
