import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산업협동조합의 부실예방 및 구조개선에 관한 법률 -/

namespace KoreanLaw.FishRestructuring

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조합» : LegalTerm .fishRestructuring :=
  ⟨"조합", "제2조제1호", "“조합”이란 「수산업협동조합법」(이하 “수협법”이라 한다)에 따라 설립된 지구별 수산업협동조합, 업종별 수산업협동조합 및 수산물가공 수산업협동조합을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중앙회» : LegalTerm .fishRestructuring :=
  ⟨"중앙회", "제2조제2호", "“중앙회”란 수협법에 따라 설립된 수산업협동조합중앙회를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부실조합» : LegalTerm .fishRestructuring :=
  ⟨"부실조합", "제2조제3호", "“부실조합”이란 다음 각 목의 어느 하나에 해당하는 조합으로서 제4조에 따라 지정된 조합을 말한다.\n가. 경영 상태를 평가한 결과 부채가 자산을 초과한 조합이거나 거액의 금융사고 또는 부실채권의 발생으로 정상적인 경영이 어려울 것이 명백한 조합. 이 경우 경영 상태 평가의 방법, 부채와 자산의 평가 및 산정(算定) 기준은 해양수산부령으로 정한다.\n나. 예금등채권의 지급이나 국가, 공공단체, 중앙회 및 다른 금융기관으로부터의 차입금의 상환이 정지된 조합\n다. 외부로부터의 자금지원 또는 차입이 없이는 예금등채권의 지급이나 차입금의 상환이 어려운 조합"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«부실우려조합» : LegalTerm .fishRestructuring :=
  ⟨"부실우려조합", "제2조제4호", "“부실우려조합”이란 재무 상태가 해양수산부령으로 정하는 기준에 미달하여 부실조합이 될 가능성이 많은 조합으로서 제4조에 따라 지정된 조합을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업» : LegalTerm .fishRestructuring :=
  ⟨"사업", "제2조제5호", "“사업”이란 수협법 제60조, 제107조, 제112조, 법률 제7311호 수산업협동조합법개정법률 부칙 제9조 및 제10조에 따른 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«예금등» : LegalTerm .fishRestructuring :=
  ⟨"예금등", "제2조제6호", "“예금등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다. 다만, 정부와 지방자치단체 등 대통령령으로 정하는 자로부터 수납한 것은 제외할 수 있다.\n가. 조합이 신용사업에 의하여 수납한 예금 및 적금\n나. 조합과 중앙회가 공제사업에 의하여 수납한 공제료"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«예금자등» : LegalTerm .fishRestructuring :=
  ⟨"예금자등", "제2조제7호", "“예금자등”이란 조합 또는 중앙회에 대하여 예금등채권을 가진 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«예금등채권» : LegalTerm .fishRestructuring :=
  ⟨"예금등채권", "제2조제8호", "“예금등채권”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 예금자등이 조합에 대하여 가지는 예금과 적금의 원금ㆍ이자 또는 그 밖의 약정된 금전의 채권\n나. 예금자등이 공제계약에 의하여 조합과 중앙회에 대하여 가지는 공제금 또는 그 밖의 약정된 금전의 채권"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«보험사고» : LegalTerm .fishRestructuring :=
  ⟨"보험사고", "제2조제9호", "“보험사고”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 예금등채권의 지급정지(이하 “제1종 보험사고”라 한다)\n나. 조합의 설립인가 취소, 해산 의결 또는 파산선고(이하 “제2종 보험사고”라 한다)"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«자금지원» : LegalTerm .fishRestructuring :=
  ⟨"자금지원", "제2조제10호", "“자금지원”이란 관리기관이 기금의 부담으로 부실조합 또는 부실우려조합(이하 “부실조합등”이라 한다)의 재무구조 개선 등을 위하여 부실조합등 또는 제6조에 따라 부실조합등을 인수하거나 사업을 양수하려는 자에게 다음 각 목에 해당하는 지원을 하는 것을 말한다.\n가. 출연(出捐) 또는 자산의 매입\n나. 채무의 보증 또는 인수\n다. 자금의 대출"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«기금» : LegalTerm .fishRestructuring :=
  ⟨"기금", "제2조제11호", "“기금”이란 제20조에 따라 중앙회에 설치ㆍ운용되는 상호금융예금자보호기금을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«관리기관» : LegalTerm .fishRestructuring :=
  ⟨"관리기관", "제2조제12호", "“관리기관”이란 제22조에 따라 기금을 관리하는 중앙회를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«기금관리위원회» : LegalTerm .fishRestructuring :=
  ⟨"기금관리위원회", "제2조제13호", "“기금관리위원회”란 제21조에 따라 기금의 운용에 관한 사항을 심의ㆍ의결하기 위하여 관리기관에 설치하는 위원회를 말한다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«기금관리위원회» : Institution .fishRestructuring :=
  ⟨"기금관리위원회", "제21조제1항", .required, "관리기관은 기금 운용에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 기금관리위원회를 둔다.\n1. 기금의 조성 및 운용ㆍ관리에 관한 사항\n2. 제29조의2에 따른 기금의 적립액 목표규모의 설정 및 보험금의 지급 등에 관한 사항\n3. 부실조합등의 지정ㆍ지정 해제 및 지원 등에 관한 사항\n4. 자금 차입에 관한 사항\n5. 기금채 발행에 관한 사항\n6. 기금 관련 규정의 제정ㆍ개정 및 폐지에 관한 사항\n7. 그 밖에 해양수산부장관이 요구하거나 기금관리위원회가 필요하다고 인정하여 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조제7항. 제3항 지급 개시일부터 보험금 청구권 소멸시효. -/
abbrev limitation (unexercised extinguished : Prop) (years : Nat) : Prop :=
  unexercised ∧ 5 ≤ years → extinguished

/-- 제10조제3항. 설립인가를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의3제1항. 경영관리대상조합의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조의4제4항. 경영관리대상조합의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s4p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의3. 적기시정조치의 변경 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제1항. 자금지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 자금지원의 원칙 중 ‘2회 이상’. -/
abbrev bound8p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제9조제2항. 경영정상화 이행약정의 체결 등 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조의2제3항. 약정을 체결한 조합에 대한 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 손해배상청구권 행사의 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 보험금의 지급 등 중 ‘2개월 이내’. -/
abbrev bound30p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제32조제2항. 보험사고 등의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조. 벌칙 중 ‘2년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 벌칙 중 ‘1년 이하’. -/
abbrev bound37 (years : Nat) : Prop :=
  years ≤ 1

/-- 제37조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare38 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.FishRestructuring
