import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 근로자퇴직급여 보장법 -/

namespace KoreanLaw.RetirementBenefits

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .retirementBenefits :=
  ⟨"근로자", "제2조제1호", "“근로자”란 「근로기준법」 제2조제1항제1호에 따른 근로자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .retirementBenefits :=
  ⟨"사용자", "제2조제2호", "“사용자”란 「근로기준법」 제2조제1항제2호에 따른 사용자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«임금» : LegalTerm .retirementBenefits :=
  ⟨"임금", "제2조제3호", "“임금”이란 「근로기준법」 제2조제1항제5호에 따른 임금을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«평균임금» : LegalTerm .retirementBenefits :=
  ⟨"평균임금", "제2조제4호", "“평균임금”이란 「근로기준법」 제2조제1항제6호에 따른 평균임금을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«급여» : LegalTerm .retirementBenefits :=
  ⟨"급여", "제2조제5호", "“급여”란 퇴직급여제도나 제25조에 따른 개인형퇴직연금제도에 의하여 근로자에게 지급되는 연금 또는 일시금을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«퇴직급여제도» : LegalTerm .retirementBenefits :=
  ⟨"퇴직급여제도", "제2조제6호", "“퇴직급여제도”란 확정급여형퇴직연금제도, 확정기여형퇴직연금제도, 중소기업퇴직연금기금제도 및 제8조에 따른 퇴직금제도를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«퇴직연금제도» : LegalTerm .retirementBenefits :=
  ⟨"퇴직연금제도", "제2조제7호", "“퇴직연금제도”란 확정급여형퇴직연금제도, 확정기여형퇴직연금제도 및 개인형퇴직연금제도를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«확정급여형퇴직연금제도» : LegalTerm .retirementBenefits :=
  ⟨"확정급여형퇴직연금제도", "제2조제8호", "“확정급여형퇴직연금제도”란 근로자가 받을 급여의 수준이 사전에 결정되어 있는 퇴직연금제도를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«확정기여형퇴직연금제도» : LegalTerm .retirementBenefits :=
  ⟨"확정기여형퇴직연금제도", "제2조제9호", "“확정기여형퇴직연금제도”란 급여의 지급을 위하여 사용자가 부담하여야 할 부담금의 수준이 사전에 결정되어 있는 퇴직연금제도를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«개인형퇴직연금제도» : LegalTerm .retirementBenefits :=
  ⟨"개인형퇴직연금제도", "제2조제10호", "“개인형퇴직연금제도”란 가입자의 선택에 따라 가입자가 납입한 일시금이나 사용자 또는 가입자가 납입한 부담금을 적립ㆍ운용하기 위하여 설정한 퇴직연금제도로서 급여의 수준이나 부담금의 수준이 확정되지 아니한 퇴직연금제도를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«가입자» : LegalTerm .retirementBenefits :=
  ⟨"가입자", "제2조제11호", "“가입자”란 퇴직연금제도 또는 중소기업퇴직연금기금제도에 가입한 사람을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«적립금» : LegalTerm .retirementBenefits :=
  ⟨"적립금", "제2조제12호", "“적립금”이란 가입자의 퇴직 등 지급사유가 발생할 때에 급여를 지급하기 위하여 사용자 또는 가입자가 납입한 부담금으로 적립된 자금을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«퇴직연금사업자» : LegalTerm .retirementBenefits :=
  ⟨"퇴직연금사업자", "제2조제13호", "“퇴직연금사업자”란 퇴직연금제도의 운용관리업무 및 자산관리업무를 수행하기 위하여 제26조에 따라 등록한 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«중소기업퇴직연금기금제도» : LegalTerm .retirementBenefits :=
  ⟨"중소기업퇴직연금기금제도", "제2조제14호", "“중소기업퇴직연금기금제도”란 중소기업(상시 100명 미만의 근로자를 사용하는 사업에 한정한다. 이하 같다) 근로자의 안정적인 노후생활 보장을 지원하기 위하여 둘 이상의 중소기업 사용자 및 근로자가 납입한 부담금 등으로 공동의 기금을 조성ㆍ운영하여 근로자에게 급여를 지급하는 제도를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«사전지정운용제도» : LegalTerm .retirementBenefits :=
  ⟨"사전지정운용제도", "제2조제15호", "“사전지정운용제도”란 가입자가 적립금의 운용방법을 스스로 선정하지 아니한 경우 사전에 지정한 운용방법으로 적립금을 운용하는 제도를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«사전지정운용방법» : LegalTerm .retirementBenefits :=
  ⟨"사전지정운용방법", "제2조제16호", "“사전지정운용방법”이란 사전지정운용제도에 따라 적립금을 운용하기 위하여 제21조의2제1항에 따라 승인을 받은 운용방법을 말한다."⟩

/-- 제18조의2제1항. 설치 선언. -/
def «설치».«적립금운용위원회» : Institution .retirementBenefits :=
  ⟨"적립금운용위원회", "제18조의2제1항", .required, "상시 300명 이상의 근로자를 사용하는 사업의 사용자는 퇴직연금제도 적립금의 합리적인 운용을 위하여 대통령령으로 정하는 바에 따라 적립금운용위원회를 구성하여야 한다."⟩

/-- 제23조의2제2항. 설치 선언. -/
def «설치».«중소기업퇴직연금기금제도운영위원회» : Institution .retirementBenefits :=
  ⟨"중소기업퇴직연금기금제도운영위원회", "제23조의2제2항", .required, "중소기업퇴직연금기금제도 운영과 관련한 주요 사항을 심의ㆍ의결하기 위하여 공단에 중소기업퇴직연금기금제도운영위원회(이하 “운영위원회”라 한다)를 둔다."⟩

/-- 제23조의2제7항. 설치 선언. -/
def «설치».«자문위원회» : Institution .retirementBenefits :=
  ⟨"자문위원회", "제23조의2제7항", .optional, "위원장은 중소기업퇴직연금기금 운용 등과 관련하여 운영위원회를 지원하기 위한 자문위원회를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 계속근로 1년 미만 및 4주 평균 주당 소정근로시간 15시간 미만의 예외.
4주간 소정근로시간의 합계를 분으로 받아 평균의 반올림을 피한다. -/
abbrev planRequired (oneYearCompleted : Prop) (scheduledMinutesInFourWeeks : Nat) : Prop :=
  oneYearCompleted ∧ 4 * 15 * 60 ≤ scheduledMinutesInFourWeeks

/-- 제4조제3항. 과반수 노동조합 유무에 따른 동의 주체 구분. -/
abbrev consent (majorityUnion unionConsent workerMajorityConsent : Prop) : Prop :=
  (majorityUnion ∧ unionConsent) ∨ (¬majorityUnion ∧ workerMajorityConsent)

/-- 제4조제4항. 제도 내용 변경 시 불리한 변경에 필요한 동의와 그 밖의 의견 청취. -/
abbrev amendment (unfavorable heard consented : Prop) : Prop :=
  (unfavorable → consented) ∧ (¬unfavorable → heard)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제14호. ‘중소기업퇴직연금기금제도’의 정의 중 ‘100명 미만’. -/
abbrev bound2i14 (people : Nat) : Prop :=
  people < 100

/-- 제4조제1항. 퇴직급여제도의 설정 중 ‘1년 미만’. -/
abbrev bound4p1 (years : Nat) : Prop :=
  years < 1

/-- 제4조제1항. 퇴직급여제도의 설정 중 ‘15시간 미만’. -/
abbrev bound4p1n2 (hours : Nat) : Prop :=
  hours < 15

/-- 제5조. 새로 성립된 사업의 퇴직급여제도 중 ‘1년 이내’. -/
abbrev bound5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제1항. 퇴직금의 지급 등 중 ‘14일 이내’. -/
abbrev bound9p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제16조제1항. 급여 지급능력 확보 등 중 ‘100분의 60 이상’. -/
abbrev ratio16p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 60 * base

/-- 제16조제2항. 급여 지급능력 확보 등 중 ‘6개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제1호. 급여 종류 및 수급요건 등 중 ‘55세 이상’. -/
abbrev bound17p1i1 (age : Nat) : Prop :=
  age ≥ 55

/-- 제17조제1항제1호. 급여 종류 및 수급요건 등 중 ‘10년 이상’. -/
abbrev bound17p1i1n2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제17조제1항제1호. 급여 종류 및 수급요건 등 중 ‘5년 이상’. -/
abbrev bound17p1i1n3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제17조제2항. 급여 종류 및 수급요건 등 중 ‘14일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조제3항. 급여 종류 및 수급요건 등 중 ‘14일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제18조. 운용현황의 통지 중 ‘1회 이상’. -/
abbrev bound18 (times : Nat) : Prop :=
  times ≥ 1

/-- 제18조. 운용현황의 통지 중 ‘매년’의 주기. -/
abbrev annual18 (years : Nat) : Prop :=
  years = 1

/-- 제18조의2제1항. 적립금운용위원회 구성 등 중 ‘300명 이상’. -/
abbrev bound18s2p1 (people : Nat) : Prop :=
  people ≥ 300

/-- 제18조의2제2항. 적립금운용위원회 구성 등 중 ‘1회 이상’. -/
abbrev bound18s2p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제18조의2제2항. 적립금운용위원회 구성 등 중 ‘매년’의 주기. -/
abbrev annual18s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 부담금의 부담수준 및 납입 등 중 ‘12분의 1 이상’. -/
abbrev ratio20p1 (part base : Nat) : Prop :=
  0 < base ∧ 12 * part ≥ 1 * base

/-- 제20조제3항. 부담금의 부담수준 및 납입 등 중 ‘1회 이상’. -/
abbrev bound20p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제20조제3항. 부담금의 부담수준 및 납입 등 중 ‘100분의 40 이내’. -/
abbrev ratio20p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제20조제3항. 부담금의 부담수준 및 납입 등 중 ‘매년’의 주기. -/
abbrev annual20p3 (years : Nat) : Prop :=
  years = 1

/-- 제20조제5항. 부담금의 부담수준 및 납입 등 중 ‘14일 이내’. -/
abbrev bound20p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제21조제1항. 적립금 운용방법 및 정보제공 중 ‘1회 이상’. -/
abbrev bound21p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조제2항. 적립금 운용방법 및 정보제공 중 ‘1회 이상’. -/
abbrev bound21p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제21조의2제1항. 사전지정운용제도의 설정 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의3제4항. 사전지정운용제도의 운영 중 ‘2주 이내’. -/
abbrev bound21s3p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제23조의2제4항. 중소기업퇴직연금기금제도의 운영 중 ‘10명 이상 15명 이내’. -/
abbrev bound23s2p4 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제23조의7제1항. 부담금의 부담수준 및 납입 등 중 ‘1회 이상’. -/
abbrev bound23s7p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제23조의7제1항. 부담금의 부담수준 및 납입 등 중 ‘12분의 1 이상’. -/
abbrev ratio23s7p1 (part base : Nat) : Prop :=
  0 < base ∧ 12 * part ≥ 1 * base

/-- 제23조의7제1항. 부담금의 부담수준 및 납입 등 중 ‘매년’의 주기. -/
abbrev annual23s7p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조의7제2항. 부담금의 부담수준 및 납입 등 중 ‘14일 이내’. -/
abbrev bound23s7p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제23조의14제3항. 국가의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의15제1항. 공단의 책무 중 ‘1회 이상’. -/
abbrev bound23s15p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제23조의15제1항. 공단의 책무 중 ‘매년’의 주기. -/
abbrev annual23s15p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조의15제2항. 공단의 책무 중 ‘매년’의 주기. -/
abbrev annual23s15p2 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 개인형퇴직연금제도의 설정 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제1항. 10명 미만을 사용하는 사업에 대한 특례 중 ‘10명 미만’. -/
abbrev bound25p1 (people : Nat) : Prop :=
  people < 10

/-- 제25조제2항제2호. 10명 미만을 사용하는 사업에 대한 특례 중 ‘12분의 1 이상’. -/
abbrev ratio25p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 12 * part ≥ 1 * base

/-- 제25조제2항제4호. 10명 미만을 사용하는 사업에 대한 특례 중 ‘1회 이상’. -/
abbrev bound25p2i4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제25조제2항제4호. 10명 미만을 사용하는 사업에 대한 특례 중 ‘매년’의 주기. -/
abbrev annual25p2i4 (years : Nat) : Prop :=
  years = 1

/-- 제25조제3항. 10명 미만을 사용하는 사업에 대한 특례 중 ‘14일 이내’. -/
abbrev bound25p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제26조. 퇴직연금사업자의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제26조제6호. 퇴직연금사업자의 등록 중 ‘30명 이하’. -/
abbrev bound26i6 (people : Nat) : Prop :=
  people ≤ 30

/-- 제27조제1항. 퇴직연금사업자에 대한 등록취소 및 이전명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 모집업무의 위탁 중 각 호의 결합(모두). -/
abbrev allItems31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제31조제6항. 모집업무의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제6항. 모집업무의 위탁 중 ‘6개월 이내’. -/
abbrev bound31p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제2항. 사용자의 책무 중 ‘1회 이상’. -/
abbrev bound32p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제32조제2항. 사용자의 책무 중 ‘매년’의 주기. -/
abbrev annual32p2 (years : Nat) : Prop :=
  years = 1

/-- 제32조제4항. 사용자의 책무 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제5항. 사용자의 책무 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제5항제2호. 사용자의 책무 중 ‘1시간 이상’. -/
abbrev bound32p5i2 (hours : Nat) : Prop :=
  hours ≥ 1

/-- 제32조제5항제2호. 사용자의 책무 중 ‘5시간 이상’. -/
abbrev bound32p5i2n2 (hours : Nat) : Prop :=
  hours ≥ 5

/-- 제32조제5항제2호. 사용자의 책무 중 ‘3개월 이상’. -/
abbrev bound32p5i2n3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제33조제3항. 퇴직연금사업자의 책무 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제4항. 퇴직연금사업자의 책무 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제5항. 퇴직연금사업자의 책무 중 ‘1회 이상’. -/
abbrev bound33p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제33조제5항. 퇴직연금사업자의 책무 중 ‘매년’의 주기. -/
abbrev annual33p5 (years : Nat) : Prop :=
  years = 1

/-- 제33조제7항. 퇴직연금사업자의 책무 중 ‘10일 이내’. -/
abbrev bound33p7 (days : Nat) : Prop :=
  days ≤ 10

/-- 제33조제8항. 퇴직연금사업자의 책무 중 ‘매년’의 주기. -/
abbrev annual33p8 (years : Nat) : Prop :=
  years = 1

/-- 제37조제4항. 금융거래정보의 제공 요청 등 중 ‘10일 이내’. -/
abbrev bound37p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제43조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조. 벌칙 중 ‘5년 이하’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제44조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조. 벌칙 중 ‘3년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조. 벌칙 중 ‘2년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제46조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제47조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare47 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제48조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제48조제1항제3호. 과태료 중 ‘1회 이상’. -/
abbrev bound48p1i3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제48조제1항제3호. 과태료 중 ‘매년’의 주기. -/
abbrev annual48p1i3 (years : Nat) : Prop :=
  years = 1

/-- 제48조제1항제4호. 과태료 중 ‘1회 이상’. -/
abbrev bound48p1i4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제48조제1항제4호. 과태료 중 ‘매년’의 주기. -/
abbrev annual48p1i4 (years : Nat) : Prop :=
  years = 1

/-- 제48조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item1s2 item1s3 item1s4 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.RetirementBenefits
