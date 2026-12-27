import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업 사업전환 촉진에 관한 특별법 -/

namespace KoreanLaw.SmeConversion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업자» : LegalTerm .smeConversion :=
  ⟨"중소기업자", "제2조제1호", "“중소기업자”란 「중소기업기본법」 제2조에 따른 중소기업자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업전환» : LegalTerm .smeConversion :=
  ⟨"사업전환", "제2조제2호", "“사업전환”이란 다음 각 목의 어느 하나에 해당하는 경우를 말한다.\n가. 중소기업자가 운영하고 있는 업종의 사업을 그만두고 새로운 업종의 사업을 운영하는 경우\n나. 중소기업자가 운영하고 있는 사업의 규모를 줄이거나 유지하면서 새로이 추가된 업종의 사업비중이 대통령령으로 정하는 비중 이상으로 늘어나는 경우\n다. 중소기업자가 운영하고 있는 사업을 유지하면서 신사업 분야에서 기존의 제품ㆍ서비스와 차별화되는 새로운 제품ㆍ서비스를 추가하거나 새로운 제공방식을 도입하는 경우로서 해당 사업비중이 대통령령으로 정하는 기준에 해당하는 경우"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«신사업 분야» : LegalTerm .smeConversion :=
  ⟨"신사업 분야", "제2조제3호", "“신사업 분야”란 미래 유망업종 등 중소기업의 경쟁력을 강화하고 산업구조 고도화에 기여할 것으로 예상되는 분야로 다음 각 목의 어느 하나에 해당하는 분야를 말한다.\n가. 「규제자유특구 및 지역특화발전특구에 관한 규제특례법」 제2조제12호가목에 따른 지역혁신성장사업을 통하여 육성하려는 분야\n나. 「금융혁신지원 특별법」 제2조제4호에 따른 혁신금융서비스를 제공하는 사업 분야\n다. 「산업융합 촉진법」 제2조제2호에 따른 산업융합 신제품을 생산하거나 같은 조 제7호에 따른 산업융합 서비스를 제공하는 사업 분야\n라. 「정보통신 진흥 및 융합 활성화 등에 관한 특별법」 제2조제1항제2호에 따른 정보통신융합 기술ㆍ서비스를 활용하는 사업 분야\n마. 「조세특례제한법」 제10조제1항제1호 각 목 외의 부분에 따른 신성장ㆍ원천기술을 활용한 사업 분야\n바. 그 밖에 대통령령으로 정하는 사업 분야"⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«사업전환심의위원회» : Institution .smeConversion :=
  ⟨"사업전환심의위원회", "제5조제1항", .required, "중소기업의 사업전환에 관한 다음 각 호의 사항을 심의하기 위하여 중소벤처기업부에 사업전환심의위원회(이하 “심의위원회”라 한다)를 둔다.\n1. 사업전환촉진계획의 수립\n2. 제29조의3에 따른 사업전환 선도기업의 선정\n3. 그 밖에 사업전환과 관련하여 중소벤처기업부장관이 회의에 부치는 사항"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«중소기업사업전환지원센터» : Institution .smeConversion :=
  ⟨"중소기업사업전환지원센터", "제6조제1항", .optional, "중소벤처기업부장관은 중소기업자의 사업전환을 효율적으로 지원하기 위하여 중소기업지원기관이나 단체를 지정하여 중소기업사업전환지원센터(이하 “지원센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 중소기업사업전환촉진계획의 수립ㆍ시행. 2년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 2 ∧ drawnUp ∧ implemented

/-- 제31조제2항. 승인을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 중소기업사업전환촉진계획의 수립ㆍ시행 중 ‘2년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 2

/-- 제5조제2항. 사업전환심의위원회 중 ‘10명 이내’. -/
abbrev bound5p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제6조제4항. 중소기업사업전환지원센터의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제6항. 중소기업사업전환지원센터의 설치 등 중 ‘2년 이내’. -/
abbrev bound6p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제7조제1항. 사업전환 실태조사 중 ‘2년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 2

/-- 제7조제2항. 사업전환 실태조사 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조제3항. 사업전환 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의2제1항. 공동사업전환계획의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 주식교환 중 ‘100분의 10 이상’. -/
abbrev ratio12p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제12조제5항. 주식교환 중 ‘1년 이상’. -/
abbrev bound12p5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조제6항. 주식교환 중 ‘6개월 이내’. -/
abbrev bound12p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제1항. 반대주주의 주식매수청구권 중 ‘10일 이내’. -/
abbrev bound13p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제13조제2항. 반대주주의 주식매수청구권 중 ‘2개월 이내’. -/
abbrev bound13p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제13조제2항. 반대주주의 주식매수청구권 중 ‘6개월 이내’. -/
abbrev bound13p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제3항. 주식교환의 특례 중 ‘2주 이내’. -/
abbrev bound16p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제16조제4항. 주식교환의 특례 중 ‘2주 이내’. -/
abbrev bound16p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제16조제4항. 주식교환의 특례 중 ‘100분의 20 이상’. -/
abbrev ratio16p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제18조제1항. 합병절차의 간소화 등 중 ‘1주 이내’. -/
abbrev bound18p1 (weeks : Nat) : Prop :=
  weeks ≤ 1

/-- 제18조제1항. 합병절차의 간소화 등 중 ‘10일 이상’. -/
abbrev bound18p1n2 (days : Nat) : Prop :=
  days ≥ 10

/-- 제18조제5항. 합병절차의 간소화 등 중 ‘2개월 이내’. -/
abbrev bound18p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제18조의2제1항. 간이합병의 특례 중 ‘100분의 90 이상’. -/
abbrev ratio18s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제20조제3항. 다른 주식회사의 영업양수의 특례 중 ‘2주 이내’. -/
abbrev bound20p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제20조제4항. 다른 주식회사의 영업양수의 특례 중 ‘2주 이내’. -/
abbrev bound20p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제20조제4항. 다른 주식회사의 영업양수의 특례 중 ‘100분의 20 이상’. -/
abbrev ratio20p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제31조제1항. 사업전환계획 및 공동사업전환계획 승인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항제4호. 사업전환계획 및 공동사업전환계획 승인의 취소 중 ‘6개월 이내’. -/
abbrev bound31p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.SmeConversion
