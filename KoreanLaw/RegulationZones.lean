import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 규제자유특구 및 지역특화발전특구에 관한 규제특례법 -/

namespace KoreanLaw.RegulationZones

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«지역특구» : LegalTerm .regulationZones :=
  ⟨"지역특구", "제2조제1호", "“지역특구”란 제11조에 따라 지정ㆍ고시된 지역특화발전특구와 제75조에 따라 지정ㆍ고시된 규제자유특구를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역특화발전특구» : LegalTerm .regulationZones :=
  ⟨"지역특화발전특구", "제2조제2호", "“지역특화발전특구”란 지역의 특화발전을 위하여 설정된 구역으로서 제11조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«규제특례» : LegalTerm .regulationZones :=
  ⟨"규제특례", "제2조제3호", "“규제특례”란 규제(「행정규제기본법」 제2조제1항제1호에 따른 행정규제를 말한다. 이하 같다)의 완화, 규제의 일부 또는 전부에 대한 적용을 제외하거나 규제권한을 이양하는 것으로서 제2장제2절 및 제3장제3절에 규정된 사항을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«규제특례등» : LegalTerm .regulationZones :=
  ⟨"규제특례등", "제2조제4호", "“규제특례등”이란 규제특례와 제3장제2절에 규정된 사항을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지역특화발전특구계획» : LegalTerm .regulationZones :=
  ⟨"지역특화발전특구계획", "제2조제5호", "“지역특화발전특구계획”이란 지역특화발전특구의 지정ㆍ운영 및 특화사업 등에 관한 기본계획을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«특화특구토지이용계획» : LegalTerm .regulationZones :=
  ⟨"특화특구토지이용계획", "제2조제6호", "“특화특구토지이용계획”이란 특화사업에 사용되는 토지를 효율적으로 이용하기 위하여 수립하는 계획을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«특화사업» : LegalTerm .regulationZones :=
  ⟨"특화사업", "제2조제7호", "“특화사업”이란 지역특화발전특구계획에 따라 지역의 특성과 여건을 활용하여 추진하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«특화사업자» : LegalTerm .regulationZones :=
  ⟨"특화사업자", "제2조제8호", "“특화사업자”란 지역특화발전특구에서 지역특화발전특구계획에 따라 특화사업을 하는 자로서 지방자치단체와 제14조제1항에 따라 지정된 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«신기술» : LegalTerm .regulationZones :=
  ⟨"신기술", "제2조제9호", "“신기술”이란 국내외에서 최초로 개발된 기술 또는 기존 기술을 혁신적으로 개선ㆍ개량한 우수한 기술로 지역의 혁신성장 촉진에 기여하는 기술을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«혁신성장자원» : LegalTerm .regulationZones :=
  ⟨"혁신성장자원", "제2조제10호", "“혁신성장자원”이란 지역의 혁신성장을 뒷받침할 수 있는 산업 및 기업지원 인프라, 다른 지역에 비하여 비교우위에 있는 지역의 사회적ㆍ경제적 여건 및 천연자원 등 인적ㆍ물적ㆍ사회제도적 자원을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«규제자유특구계획» : LegalTerm .regulationZones :=
  ⟨"규제자유특구계획", "제2조제11호", "“규제자유특구계획”이란 규제자유특구의 명칭ㆍ위치ㆍ면적, 육성하고자 하는 지역혁신성장사업 또는 지역전략산업, 규제특례등이 적용되는 공간적 범위 등이 포함된 규제자유특구의 기본계획을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«지역혁신성장사업 또는 지역전략산업» : LegalTerm .regulationZones :=
  ⟨"지역혁신성장사업 또는 지역전략산업", "제2조제12호", "“지역혁신성장사업 또는 지역전략산업”이란 다음 각 목의 사업 또는 산업(이하 “혁신사업 또는 전략산업”이라 한다)을 말한다.\n가. 지역혁신성장사업: 지역의 혁신성장자원, 신기술을 활용하여 지역의 혁신성장을 촉진하는 사업으로서 제75조제3항에 따라 중소벤처기업부장관이 승인한 규제자유특구계획에 따라 추진하는 사업\n나. 지역전략산업: 지역별 특성에 맞는 지역발전을 위하여 육성하는 산업으로서 제75조제3항에 따라 중소벤처기업부장관이 승인한 규제자유특구계획에 포함된 산업"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«규제자유특구(규제프리존)» : LegalTerm .regulationZones :=
  ⟨"규제자유특구(규제프리존)", "제2조제13호", "“규제자유특구(규제프리존)”란 다음 각 목의 어느 하나에 해당하는 지방자치단체(이하 “비수도권 시ㆍ도등”이라 한다)에서 혁신사업 또는 전략산업을 육성하기 위하여 규제특례등이 적용되는 구역으로서 제75조제3항 및 제4항에 따라 중소벤처기업부장관이 지정ㆍ고시한 구역(이하 “규제자유특구”라 한다)을 말한다.\n가. 「수도권정비계획법」 제2조제1호에 따른 수도권(이하 “수도권”이라 한다)을 제외한 광역시ㆍ특별자치시 및 도ㆍ특별자치도\n나. 수도권을 제외한 시(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」에 따른 행정시를 포함한다)ㆍ군ㆍ구(자치구를 말한다. 이하 같다)\n다. 「지방자치법」 제199조에 따른 특별지방자치단체(특별지방자치단체를 구성하는 지방자치단체에 수도권이 포함된 경우는 제외한다)"⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«규제자유특구토지이용계획» : LegalTerm .regulationZones :=
  ⟨"규제자유특구토지이용계획", "제2조제14호", "“규제자유특구토지이용계획”이란 지역혁신성장사업 또는 지역전략산업 및 지역전략산업과 관련된 대통령령으로 정하는 사업(이하 “지역전략산업등”이라 한다)에 사용되는 토지를 효율적으로 이용하기 위하여 수립하는 계획을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«규제자유특구사업자» : LegalTerm .regulationZones :=
  ⟨"규제자유특구사업자", "제2조제15호", "“규제자유특구사업자”란 규제자유특구에서 규제자유특구계획에 따라 지역혁신성장사업 또는 지역전략산업등(이하 “혁신사업 또는 전략산업등”이라 한다)을 하는 자로서 제72조제1항 각 호에 해당하는 자와 규제자유특구계획에 포함된 자를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«실증을 위한 특례» : LegalTerm .regulationZones :=
  ⟨"실증을 위한 특례", "제2조제16호", "“실증을 위한 특례”란 혁신사업 또는 전략산업등이 다른 법령의 규정에 의하여 각종 허가ㆍ승인ㆍ인증ㆍ검증ㆍ인가 등(이하 “허가등”이라 한다)을 신청하는 것이 불가능하거나 허가등의 근거가 되는 법령에 기준ㆍ규격ㆍ요건 등이 없거나 법령에 따른 기준ㆍ규격ㆍ요건 등을 적용하는 것이 맞지 아니하여 사업시행이 어려운 경우 신기술을 활용한 새로운 제품 또는 서비스에 대한 시험ㆍ검증 등을 할 수 있도록 규제의 전부 또는 일부(대통령령으로 정하는 바에 따라 규제에 해당하는지 여부가 명확하지 아니한 경우를 포함한다)를 적용하지 않는 것을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«임시허가» : LegalTerm .regulationZones :=
  ⟨"임시허가", "제2조제17호", "“임시허가”란 혁신사업 또는 전략산업등에 대한 허가등의 근거가 되는 법령에 기준ㆍ규격ㆍ요건 등이 없거나 법령에 따른 기준ㆍ규격ㆍ요건 등을 적용하는 것이 맞지 아니한 경우로서 안전성 측면에서 검증된 경우 일정한 기간 동안 임시로 허가등을 하는 것을 말한다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«지역특화발전특구위원회» : Institution .regulationZones :=
  ⟨"지역특화발전특구위원회", "제12조제1항", .required, "다음 각 호의 사항을 심의ㆍ의결하기 위하여 중소벤처기업부에 지역특화발전특구위원회(이하 “특화특구위원회”라 한다)를 둔다.\n1. 특화특구에 관한 기본정책과 제도에 관한 사항\n2. 특화특구의 지정ㆍ지정해제에 관한 사항\n3. 특화특구계획에 관한 사항\n4. 규제특례의 적용ㆍ변경ㆍ취소에 관한 사항\n5. 특화특구와 관련하여 중앙행정기관의 장과 지방자치단체의 장 간의 의견 조정에 관한 사항\n6. 특화특구운영의 평가에 관한 사항\n7. 그 밖에 특화특구의 지정 및 운영에 필요한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제12조제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .regulationZones :=
  ⟨"실무위원회", "제12조제6항", .required, "제1항 각 호의 사항을 사전에 검토하고, 관계 행정기관의 협조사항을 정리하기 위하여 특화특구위원회에 실무위원회를 둔다."⟩

/-- 제20조의2제1항. 설치 선언. -/
def «설치».«지역협의회» : Institution .regulationZones :=
  ⟨"지역협의회", "제20조의2제1항", .optional, "특화특구관할지방자치단체의 장 및 관할 시ㆍ도지사는 특화특구에 관한 다음 각 호의 사항을 협의하기 위하여 지역협의회를 둘 수 있다.\n1. 관할 특화특구의 특화사업 및 규제특례 이행상황 점검\n2. 관할 특화특구 간 특화사업 중복 여부\n3. 관할 특화특구 간 연계ㆍ협업 및 발전 방안\n4. 제23조에 따른 특화특구운영의 성과에 관한 보고서의 제출\n5. 제25조에 따른 특화특구의 구조고도화계획의 수립"⟩

/-- 제77조제1항. 설치 선언. -/
def «설치».«규제자유특구위원회» : Institution .regulationZones :=
  ⟨"규제자유특구위원회", "제77조제1항", .required, "규제자유특구계획의 승인, 규제자유특구 지정 등에 관한 사항을 심의ㆍ의결하기 위하여 규제자유특구위원회를 둔다."⟩

/-- 제79조제2항. 설치 선언. -/
def «설치».«특구혁신기획단» : Institution .regulationZones :=
  ⟨"특구혁신기획단", "제79조제2항", .required, "중소벤처기업부장관은 규제자유특구위원회와 심의위원회의 업무지원을 위하여 중소벤처기업부 소속으로 특구혁신기획단을 둔다."⟩

/-- 제99조. 설치 선언. -/
def «설치».«지방통합심의위원회» : Institution .regulationZones :=
  ⟨"지방통합심의위원회", "제99조", .required, "제98조제1항 각 호에 따른 사업인ㆍ허가 절차와 관련한 다음 각 호의 사항을 심의하기 위하여 국토교통부와 시ㆍ도에 중앙통합심의위원회와 지방통합심의위원회를 각각 둔다.\n1. 제98조제1항 각 호에 따른 사업인ㆍ허가와 관련된 사항\n2. 관계 행정기관의 이견 조정에 관한 사항\n3. 그 밖에 제98조제1항 각 호의 지정권자(제98조제1항 각 호의 법률에 따라 사업을 지정하는 자를 말한다. 이하 같다)가 필요하다고 인정하여 위원회의 회의에 부치는 사항"⟩

/-- 제99조. 설치 선언. -/
def «설치».«중앙통합심의위원회» : Institution .regulationZones :=
  ⟨"중앙통합심의위원회", "제99조", .required, "제98조제1항 각 호에 따른 사업인ㆍ허가 절차와 관련한 다음 각 호의 사항을 심의하기 위하여 국토교통부와 시ㆍ도에 중앙통합심의위원회와 지방통합심의위원회를 각각 둔다.\n1. 제98조제1항 각 호에 따른 사업인ㆍ허가와 관련된 사항\n2. 관계 행정기관의 이견 조정에 관한 사항\n3. 그 밖에 제98조제1항 각 호의 지정권자(제98조제1항 각 호의 법률에 따라 사업을 지정하는 자를 말한다. 이하 같다)가 필요하다고 인정하여 위원회의 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제77조제2항. 규제자유특구위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 40

/-- 제77조제8항. 규제자유특구위원회. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 주민 등의 의견청취 중 ‘20일 이상’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≥ 20

/-- 제8조제2항. 특화사업자의 지정신청 중 ‘30일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제1항. 지역특화발전특구계획 중 각 호의 결합(모두). -/
abbrev allItems9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제9조제2항. 지역특화발전특구계획 중 ‘2년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조제3항. 특화특구의 지정 등 중 ‘14일 이상’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≥ 14

/-- 제12조제2항. 지역특화발전특구위원회 설치 및 운영 중 ‘10명 이내’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제15조제1항. 규제특례의 적용에 대한 조사, 지정해제 요청 중 ‘1회 이상’. -/
abbrev bound15p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제16조제2항. 특화특구의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제16조제2항제4호. 특화특구의 지정해제 등 중 ‘2년 이내’. -/
abbrev bound16p2i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제2항제7호. 특화특구의 지정해제 등 중 ‘1년 이내’. -/
abbrev bound16p2i7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항. 특화특구 운영의 보고 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 특화특구운영의 평가 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 특화특구운영의 평가 중 ‘180일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 180

/-- 제27조제1항. 특화특구에 대한 수요조사 등 중 ‘1회 이상’. -/
abbrev bound27p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제30조제2항. 「초ㆍ중등교육법」에 관한 특례 중 ‘5년 이내’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제1항. 「장사 등에 관한 법률」에 관한 특례 중 ‘2개월 이상’. -/
abbrev bound43p1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제44조제2항. 「국토의 계획 및 이용에 관한 법률」에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제1항. 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제59조제2항. 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」에 관한 특례 중 ‘3분의 2 이상’. -/
abbrev ratio59p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제59조제2항. 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」에 관한 특례 중 ‘2분의 1 이상’. -/
abbrev ratio59p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제65조제4항. 특화특구의 인허가등의 의제 중 ‘20일 이내’. -/
abbrev bound65p4 (days : Nat) : Prop :=
  days ≤ 20

/-- 제74조제2항. 규제자유특구계획의 수립 중 ‘30일 이상’. -/
abbrev bound74p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제75조제2항. 규제자유특구의 지정 등 중 ‘30일 이내’. -/
abbrev bound75p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제75조제5항. 규제자유특구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제2항. 규제자유특구위원회 중 ‘40명 이내’. -/
abbrev bound77p2 (people : Nat) : Prop :=
  people ≤ 40

/-- 제77조제8항. 규제자유특구위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation77p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제79조제4항. 규제자유특구규제특례등심의위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation79p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제82조제1항. 규제자유특구의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제4항. 규제의 신속확인 중 ‘30일 이내’. -/
abbrev bound85p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제85조제7항. 규제의 신속확인 중 ‘30일 이내’. -/
abbrev bound85p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제86조제1항. 실증을 위한 특례의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제3항. 실증을 위한 특례의 신청 등 중 ‘30일 이내’. -/
abbrev bound86p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제86조제3항. 실증을 위한 특례의 신청 등 중 ‘90일 이내’. -/
abbrev bound86p3n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제87조제6항. 실증을 위한 특례 관리 등 중 ‘60일 이내’. -/
abbrev bound87p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제87조제11항. 실증을 위한 특례 관리 등 중 ‘30일 이내’. -/
abbrev bound87p11 (days : Nat) : Prop :=
  days ≤ 30

/-- 제89조제1항. 실증특례의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제90조제1항. 임시허가의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제4항. 임시허가의 신청 등 중 ‘30일 이내’. -/
abbrev bound90p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제90조제4항. 임시허가의 신청 등 중 ‘90일 이내’. -/
abbrev bound90p4n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제90조제11항. 임시허가의 신청 등 중 ‘3년 이하’. -/
abbrev bound90p11 (years : Nat) : Prop :=
  years ≤ 3

/-- 제91조제1항. 임시허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제92조제2항. 「연구개발특구의 육성에 관한 특별법」에 관한 특례 중 ‘5년 이내’. -/
abbrev bound92p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제102조제1항. 「환경영향평가법」 등의 적용 특례 중 ‘30일 이내’. -/
abbrev bound102p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제102조제2항. 「환경영향평가법」 등의 적용 특례 중 ‘45일 이내’. -/
abbrev bound102p2 (days : Nat) : Prop :=
  days ≤ 45

/-- 제102조제4항. 「환경영향평가법」 등의 적용 특례 중 ‘2회 이하’. -/
abbrev bound102p4 (times : Nat) : Prop :=
  times ≤ 2

/-- 제109조제3항. 「대도시권 광역교통 관리에 관한 특별법」에 관한 특례 중 ‘30일 이내’. -/
abbrev bound109p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제110조제1항. 「산업입지 및 개발에 관한 법률」에 관한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio110p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제122조. 「유전자변형생물체의 국가간 이동 등에 관한 법률」에 관한 특례 중 ‘30일 이내’. -/
abbrev bound122 (days : Nat) : Prop :=
  days ≤ 30

/-- 제127조. 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」에 관한 특례 중 ‘20년 이내’. -/
abbrev bound127 (years : Nat) : Prop :=
  years ≤ 20

/-- 제127조. 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」에 관한 특례 중 ‘20년 이내’. -/
abbrev bound127n2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제128조. 「자연공원법」에 관한 특례 중 ‘90일 이내’. -/
abbrev bound128 (days : Nat) : Prop :=
  days ≤ 90

/-- 제141조의4. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem141s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제142조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem142 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제142조. 벌칙 중 ‘3년 이하’. -/
abbrev bound142 (years : Nat) : Prop :=
  years ≤ 3

/-- 제142조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount142 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제143조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem143p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제143조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount143p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RegulationZones
