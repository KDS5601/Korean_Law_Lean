import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업융합 촉진법 -/

namespace KoreanLaw.IndustrialConvergence

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산업융합» : LegalTerm .industrialConvergence :=
  ⟨"산업융합", "제2조제1호", "“산업융합”이란 산업 간, 기술과 산업 간, 기술 간의 창의적인 결합과 복합화를 통하여 기존 산업을 혁신하거나 새로운 사회적ㆍ시장적 가치가 있는 산업을 창출하는 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산업융합 신제품» : LegalTerm .industrialConvergence :=
  ⟨"산업융합 신제품", "제2조제2호", "“산업융합 신제품”이란 산업융합의 성과로 만들어진 제품으로서 경제적ㆍ기술적 파급효과가 크고 성능과 품질이 우수한 제품을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«융합 신산업» : LegalTerm .industrialConvergence :=
  ⟨"융합 신산업", "제2조제3호", "“융합 신산업”이란 산업융합을 통하여 새롭게 창출된 산업 부문 중에서 시장성, 파급효과, 성장 잠재력과 국민경제 발전에 대한 기여도가 높은 새로운 산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관계 중앙행정기관» : LegalTerm .industrialConvergence :=
  ⟨"관계 중앙행정기관", "제2조제4호", "“관계 중앙행정기관”이란 산업융합과 관련되는 사무를 관장하는 중앙행정기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소관 중앙행정기관» : LegalTerm .industrialConvergence :=
  ⟨"소관 중앙행정기관", "제2조제5호", "“소관 중앙행정기관”이란 산업융합 신제품과 관련된 개별 법령상의 각종 허가ㆍ승인ㆍ인증ㆍ검증ㆍ인가 등을 관장하는 중앙행정기관을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«제조자등» : LegalTerm .industrialConvergence :=
  ⟨"제조자등", "제2조제6호", "“제조자등”이란 산업융합 신제품을 제조ㆍ판매ㆍ설치 또는 운행 등을 하려는 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«규제» : LegalTerm .industrialConvergence :=
  ⟨"규제", "제2조제7호", "“규제”란 「행정규제기본법」 제2조제1항제1호의 행정규제를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«산업융합 서비스» : LegalTerm .industrialConvergence :=
  ⟨"산업융합 서비스", "제2조제8호", "“산업융합 서비스”란 산업융합의 성과를 활용하여 기존 서비스의 경쟁력 및 효율성을 획기적으로 향상시키거나 새로운 시장을 창출하는 서비스를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«실증을 위한 규제특례» : LegalTerm .industrialConvergence :=
  ⟨"실증을 위한 규제특례", "제2조제9호", "“실증을 위한 규제특례”란 산업융합 신제품 또는 산업융합 서비스(이하 “산업융합 신제품ㆍ서비스”라 한다)가 다른 법령에 따라 허가ㆍ승인ㆍ인증ㆍ검증ㆍ인가 등(이하 “허가등”이라 한다)을 신청하는 것이 불가능하거나 허가등의 근거가 되는 법령에 기준ㆍ규격ㆍ요건 등이 없거나 법령에 따른 기준ㆍ규격ㆍ요건 등을 적용하는 것이 맞지 아니하여 사업 시행이 어려운 경우 해당 신제품 또는 서비스에 대한 시험ㆍ검증 등을 하기 위하여 규제의 전부 또는 일부를 적용하지 않도록 하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«임시허가» : LegalTerm .industrialConvergence :=
  ⟨"임시허가", "제2조제10호", "“임시허가”란 산업융합 신제품ㆍ서비스에 대한 허가등의 근거가 되는 법령에 기준ㆍ규격ㆍ요건 등이 없거나 법령에 따른 기준ㆍ규격ㆍ요건 등을 적용하는 것이 맞지 아니한 경우로서 안전성 측면에서 검증된 경우 일정한 기간 동안 임시로 허가등을 하는 것을 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«산업융합 규제특례심의위원회» : Institution .industrialConvergence :=
  ⟨"산업융합 규제특례심의위원회", "제8조제1항", .required, "제10조의3에 따른 실증을 위한 규제특례 및 제10조의6에 따른 임시허가에 관한 사항 등 산업융합 관련 정책을 심의ㆍ조정하기 위하여 산업통상부장관 소속으로 산업융합 규제특례심의위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제8조제10항. 설치 선언. -/
def «설치».«전문위원회» : Institution .industrialConvergence :=
  ⟨"전문위원회", "제8조제10항", .required, "다음 각 호의 사항을 처리하기 위하여 위원회에 전문위원회(이하 “전문위원회”라 한다)를 둔다.\n1. 종전에 위원회의 심의를 거쳐 실증을 위한 규제특례를 부여받거나 임시허가를 받은 것과 내용ㆍ방식ㆍ형태 등이 실질적으로 동일하거나 유사한 산업융합 신제품ㆍ서비스에 대한 실증을 위한 규제특례 및 임시허가에 관한 사항의 심의\n2. 실증을 위한 규제특례 및 임시허가 등과 관련한 소관 기관의 조정\n3. 위원회가 위임하는 업무의 검토ㆍ조정ㆍ처리\n4. 그 밖에 위원회 업무의 효율적인 수행ㆍ지원을 위하여 필요한 사항"⟩

/-- 제8조의2제1항. 설치 선언. -/
def «설치».«갈등조정위원회» : Institution .industrialConvergence :=
  ⟨"갈등조정위원회", "제8조의2제1항", .optional, "규제특례심의위원회는 산업융합 신제품ㆍ서비스의 등장에 따라 기존 사업자 등과 갈등 해결이 필요한 경우 사안별로 갈등조정위원회를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 산업융합발전 기본계획의 수립ㆍ시행 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 산업융합발전 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 산업융합발전 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제3항. 산업융합 규제특례심의위원회 중 ‘25명 이내’. -/
abbrev bound8p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제10조제5항. 산업융합촉진 옴부즈만 등 중 ‘30일 이내’. -/
abbrev bound10p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의2제3항. 규제 신속확인 중 ‘30일 이내’. -/
abbrev bound10s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의2제3항. 규제 신속확인 중 ‘30일 이내’. -/
abbrev bound10s2p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의3제1항. 실증을 위한 규제특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의3제3항. 실증을 위한 규제특례 중 ‘30일 이내’. -/
abbrev bound10s3p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의3제4항. 실증을 위한 규제특례 중 ‘90일 이내’. -/
abbrev bound10s3p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제10조의3제8항제1호. 실증을 위한 규제특례 중 ‘15일 이내’. -/
abbrev bound10s3p8i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제10조의3제11항. 실증을 위한 규제특례 중 ‘2년 이하’. -/
abbrev bound10s3p11 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조의3제11항. 실증을 위한 규제특례 중 ‘4년 이하’. -/
abbrev bound10s3p11n2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제10조의4제7항. 실증을 위한 규제특례의 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s4p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조의4제7항제4호. 실증을 위한 규제특례의 관리 및 감독 등 중 ‘2년 이내’. -/
abbrev bound10s4p7i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조의5제1항. 실증을 위한 규제특례의 연장 등 중 ‘2년 이하’. -/
abbrev bound10s5p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조의5제9항. 실증을 위한 규제특례의 연장 등 중 ‘30일 이내’. -/
abbrev bound10s5p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의6제1항. 임시허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의6제3항. 임시허가 중 ‘30일 이내’. -/
abbrev bound10s6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의6제4항. 임시허가 중 ‘90일 이내’. -/
abbrev bound10s6p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제10조의6제7항제1호. 임시허가 중 ‘15일 이내’. -/
abbrev bound10s6p7i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제10조의6제10항. 임시허가 중 ‘2년 이하’. -/
abbrev bound10s6p10 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조의6제10항. 임시허가 중 ‘3년 이하’. -/
abbrev bound10s6p10n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조의6제10항. 임시허가 중 ‘2년 이하’. -/
abbrev bound10s6p10n3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조의7제1항. 임시허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s7p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의7제1항제3호. 임시허가의 취소 중 ‘2년 이내’. -/
abbrev bound10s7p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제11조제1항. 산업융합 신제품의 적합성 인증의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제2항. 산업융합 신제품의 적합성 인증의 신청 중 ‘10일 이내’. -/
abbrev bound11p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제1항. 적합성 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 적합성 인증의 거부 등에 대한 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제15조제2항. 적합성 인증의 거부 등에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제6항. 산업융합지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조제6항제2호. 산업융합지원센터의 지정 등 중 ‘6개월 이상’. -/
abbrev bound26p6i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제27조. 대학 교원 등의 휴직에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 적용 시 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 벌칙 중 ‘3년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 3

/-- 제38조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.IndustrialConvergence
