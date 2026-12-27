import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 금융산업의 구조개선에 관한 법률 -/

namespace KoreanLaw.FinancialRestructuring

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융기관» : LegalTerm .financialRestructuring :=
  ⟨"금융기관", "제2조제1호", "\"금융기관\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「은행법」에 따라 설립된 은행\n나. 「중소기업은행법」에 따른 중소기업은행\n다. 「자본시장과 금융투자업에 관한 법률」에 따른 투자매매업자ㆍ투자중개업자\n라. 「자본시장과 금융투자업에 관한 법률」에 따른 집합투자업자, 투자자문업자 또는 투자일임업자\n마. 「보험업법」에 따른 보험회사\n바. 「상호저축은행법」에 따른 상호저축은행\n사. 「자본시장과 금융투자업에 관한 법률」에 따른 신탁업자\n아. 「자본시장과 금융투자업에 관한 법률」에 따른 종합금융회사\n자. 「금융지주회사법」에 따른 금융지주회사\n차. 그 밖의 법률에 따라 금융업무를 하는 기관으로서 대통령령으로 정하는 기관"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«부실금융기관» : LegalTerm .financialRestructuring :=
  ⟨"부실금융기관", "제2조제2호", "\"부실금융기관\"이란 다음 각 목의 어느 하나에 해당하는 금융기관을 말한다.\n가. 경영상태를 실제 조사한 결과 부채가 자산을 초과하는 금융기관이나 거액의 금융사고 또는 부실채권의 발생으로 부채가 자산을 초과하여 정상적인 경영이 어려울 것이 명백한 금융기관으로서 금융위원회나 「예금자보호법」 제8조에 따른 예금보험위원회가 결정한 금융기관. 이 경우 부채와 자산의 평가 및 산정(算定)은 금융위원회가 미리 정하는 기준에 따른다.\n나. 「예금자보호법」 제2조제4호에 따른 예금등 채권(이하 이 조에서 \"예금등 채권\"이라 한다)의 지급이나 다른 금융기관으로부터의 차입금 상환이 정지된 금융기관\n다. 외부로부터의 지원이나 별도의 차입(정상적인 금융거래에서 발생하는 차입은 제외한다)이 없이는 예금등 채권의 지급이나 차입금의 상환이 어렵다고 금융위원회나 「예금자보호법」 제8조에 따른 예금보험위원회가 인정한 금융기관"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인수» : LegalTerm .financialRestructuring :=
  ⟨"인수", "제2조제3호", "\"인수\"란 금융기관의 주주 또는 임원이 아니거나 대통령령으로 정하는 일정 비율 이하의 주식을 가진 자 등 그 금융기관의 경영에 직접적인 책임이 있다고 인정되지 아니하는 자가 그 금융기관의 주식을 취득하여 최대주주가 되는 경우로서 그 금융기관을 사실상 지배하게 되는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«파산참가기관» : LegalTerm .financialRestructuring :=
  ⟨"파산참가기관", "제2조제4호", "\"파산참가기관\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 제1호가목부터 다목까지 및 마목부터 아목까지의 금융기관에 대하여는 「예금자보호법」에 따라 설립된 예금보험공사(이하 \"예금보험공사\"라 한다)\n나. 제1호라목 및 자목의 금융기관에 대하여는 「금융위원회의 설치 등에 관한 법률」에 따라 설립된 금융감독원(이하 \"금융감독원\"이라 한다)"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«예금채권» : LegalTerm .financialRestructuring :=
  ⟨"예금채권", "제2조제5호", "\"예금채권\"이란 금융기관이 제1호 각 목의 법률에 따라 인가ㆍ허가 등을 받아 경영하고 있는 업무의 하나로 불특정 다수인으로부터 조달한 금전에 대하여 거래상대방이 가지는 채권을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«예금자» : LegalTerm .financialRestructuring :=
  ⟨"예금자", "제2조제6호", "\"예금자\"란 금융기관에 대하여 예금채권을 가진 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«임원» : LegalTerm .financialRestructuring :=
  ⟨"임원", "제2조제7호", "\"임원\"이란 금융기관의 이사 및 감사(「상법」 또는 관계 법령에 따라 감사위원회를 설치한 경우 그 위원회의 위원을 포함한다)를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자금지원» : LegalTerm .financialRestructuring :=
  ⟨"자금지원", "제2조제8호", "\"자금지원\"이란 「한국산업은행법」에 따라 설립된 한국산업은행(이하 \"한국산업은행\"이라 한다)이 금융기관에 대하여 제23조의2에 따른 금융안정기금의 부담으로 제공하는 다음 각 목의 방법에 따른 지원을 말한다.\n가. 자금의 대출 또는 예치\n나. 자산의 매수\n다. 채무의 보증 또는 인수\n라. 출자"⟩

/-- 제9조의6제1항. 설치 선언. -/
def «설치».«자체정상화계획 및 부실정리계획 심의위원회» : Institution .financialRestructuring :=
  ⟨"자체정상화계획 및 부실정리계획 심의위원회", "제9조의6제1항", .required, "자체정상화계획 및 부실정리계획의 심의 등을 위하여 금융위원회에 자체정상화계획 및 부실정리계획 심의위원회(이하 \"심의위원회\"라 한다)를 둔다."⟩

/-- 제23조의9제5항. 정의 선언. -/
def «정의».«감독상 필요한 조치» : LegalTerm .financialRestructuring :=
  ⟨"감독상 필요한 조치", "제23조의9제5항", "제4항에서 \"감독상 필요한 조치\"란 다음 각 호의 것을 말한다.\n1. 해당 위반행위에 대한 시정명령\n2. 피지원기관의 임원에 대한 주의ㆍ경고 요구\n3. 피지원기관의 직원에 대한 문책 요구\n4. 피지원기관 임원의 직무정지 또는 그 임원의 직무를 대행하는 관리인의 선임\n5. 그 밖에 제1호부터 제4호까지의 규정에 준하는 조치로서 피지원기관을 감독하기 위하여 필요하다고 인정되는 조치"⟩

/-- 제24조제2항. 정의 선언. -/
def «정의».«기업집단» : LegalTerm .financialRestructuring :=
  ⟨"기업집단", "제24조제2항", "제1항에서 \"기업집단\"이란 「독점규제 및 공정거래에 관한 법률」 제2조제11호에 따른 기업집단을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제2항. 합병·전환 등기 미완료에 따른 인가 실효. 불가피한 사유를 인정하여 연장한 기한을 반영한다. -/
abbrev expires (registered elapsedSixMonths validExtension extendedTimeElapsed : Prop) : Prop :=
  ¬registered ∧ elapsedSixMonths ∧ (validExtension → extendedTimeElapsed)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제3항. 합병ㆍ전환에 관한 절차의 간소화 등 중 ‘10일 이상’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≥ 10

/-- 제7조제2항. 인가사항 실행의 보고 및 인가의 실효 중 ‘6개월 이내’. -/
abbrev bound7p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제2항. 합병 또는 전환에 따른 업무계속 등 중 ‘3년 이내’. -/
abbrev bound9p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조제2항. 합병 또는 전환에 따른 업무계속 등 중 ‘3년 이내’. -/
abbrev bound9p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조의2제1항. 금융체계상 중요한 금융기관의 선정 중 ‘매년’의 주기. -/
abbrev annual9s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조의3제2항. 금융체계상 중요한 금융기관의 자체정상화계획 작성ㆍ제출 중 ‘3개월 이내’. -/
abbrev bound9s3p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조의4제2항. 자체정상화계획의 평가 등 중 ‘3개월 이내’. -/
abbrev bound9s4p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조의7제1항. 심의위원회의 심의 및 금융위원회의 승인 등 중 ‘2개월 이내’. -/
abbrev bound9s7p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제11조제4항. 적기시정조치의 이행을 위한 지원조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제4항. 적기시정조치의 이행을 위한 지원조치 등 중 ‘1년 이내’. -/
abbrev bound11p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조제5항. 적기시정조치의 이행을 위한 지원조치 등 중 ‘3년 이내’. -/
abbrev bound11p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제11조제6항. 적기시정조치의 이행을 위한 지원조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제5항. 부실금융기관에 대한 정부등의 출자 등 중 ‘10일 이상’. -/
abbrev bound12p5 (days : Nat) : Prop :=
  days ≥ 10

/-- 제12조제6항. 부실금융기관에 대한 정부등의 출자 등 중 ‘5일 이상’. -/
abbrev bound12p6 (days : Nat) : Prop :=
  days ≥ 5

/-- 제12조제6항. 부실금융기관에 대한 정부등의 출자 등 중 ‘1개월 이내’. -/
abbrev bound12p6n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제12조제7항제2호. 부실금융기관에 대한 정부등의 출자 등 중 ‘10일 이내’. -/
abbrev bound12p7i2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제8항. 부실금융기관에 대한 정부등의 출자 등 중 ‘2개월 이내’. -/
abbrev bound12p8 (months : Nat) : Prop :=
  months ≤ 2

/-- 제12조제9항. 부실금융기관에 대한 정부등의 출자 등 중 ‘30일 이내’. -/
abbrev bound12p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제9항. 부실금융기관에 대한 정부등의 출자 등 중 ‘100분의 30 이상’. -/
abbrev ratio12p9 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제13조. 의결권 없는 주식의 발행에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의2. 주식병합 등 자본금 감소절차의 간소화 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제2항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound14p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제2항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound14p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조의7제2항. 자료제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14s7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조의9제1항. 금융체계상 중요한 금융기관의 적격금융거래에 대한 일시정지 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의9제4항. 금융체계상 중요한 금융기관의 적격금융거래에 대한 일시정지 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s9p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 예금자표의 작성 및 열람 중 ‘2주 이상’. -/
abbrev bound20p2 (weeks : Nat) : Prop :=
  weeks ≥ 2

/-- 제23조의9제4항. 금융기능제고계획 이행 점검 및 감독상 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항. 다른 회사의 주식소유한도 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제1항제1호. 다른 회사의 주식소유한도 중 ‘100분의 20 이상’. -/
abbrev ratio24p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제24조제1항제2호. 다른 회사의 주식소유한도 중 ‘100분의 5 이상’. -/
abbrev ratio24p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제24조제1항제3호. 다른 회사의 주식소유한도 중 ‘100분의 10 이상’. -/
abbrev ratio24p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제24조제1항제4호. 다른 회사의 주식소유한도 중 ‘100분의 15 이상’. -/
abbrev ratio24p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제24조의2제1항. 시정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조의2. 벌칙 중 ‘10년 이하’. -/
abbrev bound26s2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제26조의2. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount26s2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조. 벌칙 중 ‘1년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 item22 item23 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21 ∨ item22 ∨ item23

/-- 제28조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조제1항제4호. 과태료 중 ‘3년 이내’. -/
abbrev bound28p1i4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제1항제13호. 과태료 중 ‘3년 이내’. -/
abbrev bound28p1i13 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.FinancialRestructuring
