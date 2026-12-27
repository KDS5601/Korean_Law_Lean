import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농업협동조합의 구조개선에 관한 법률 -/

namespace KoreanLaw.FarmRestructuring

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조합» : LegalTerm .farmRestructuring :=
  ⟨"조합", "제2조제1호", "“조합”이란 「농업협동조합법」(이하 “농협법”이라 한다)에 따라 설립된 조합으로서 제11호에 따른 기금에 보험료를 납입하는 조합을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중앙회» : LegalTerm .farmRestructuring :=
  ⟨"중앙회", "제2조제2호", "“중앙회”란 농협법에 따라 설립된 농업협동조합중앙회를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부실조합» : LegalTerm .farmRestructuring :=
  ⟨"부실조합", "제2조제3호", "“부실조합”이란 다음 각 목의 어느 하나에 해당하는 조합을 말한다.\n가. 경영상태를 실제 조사한 결과 부채가 자산을 초과하거나 거액의 금융사고 또는 부실채권의 발생으로 정상적인 경영이 어려울 것이 명백한 조합으로서 기금관리위원회의 심의를 거쳐 농림축산식품부장관이 결정한 조합. 이 경우 부채와 자산의 평가 및 산정은 농림축산식품부장관이 정하는 기준에 따른다.\n나. 제8호에 따른 예금등채권의 지급이나 중앙회로부터의 차입금(借入金) 상환이 정지상태에 있는 조합\n다. 중앙회로부터의 자금지원 또는 차입이 없이는 예금등채권의 지급이나 차입금의 상환이 어려운 조합으로서 기금관리위원회의 심의를 거쳐 농림축산식품부장관이 결정한 조합"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«부실우려조합» : LegalTerm .farmRestructuring :=
  ⟨"부실우려조합", "제2조제4호", "“부실우려조합”이란 재무구조가 취약하여 부실조합이 될 가능성이 높은 조합으로서 기금관리위원회의 심의를 거쳐 농림축산식품부장관이 결정한 조합을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업» : LegalTerm .farmRestructuring :=
  ⟨"사업", "제2조제5호", "“사업”이란 농협법 제57조ㆍ제106조ㆍ제111조 및 법률 제6018호 농업협동조합법 부칙 제14조에 따른 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«예금등» : LegalTerm .farmRestructuring :=
  ⟨"예금등", "제2조제6호", "“예금등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다. 다만, 정부 등 대통령령으로 정하는 자로부터 수입(收入)한 것은 제외할 수 있다.\n가. 조합이 신용사업으로 수입한 예금 및 적금\n나. 삭제\n다. 조합이 고객으로부터 「자본시장과 금융투자업에 관한 법률」 제3조제2항에 따른 증권의 매매, 그 밖의 거래와 관련하여 예탁받은 금전"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«예금자등» : LegalTerm .farmRestructuring :=
  ⟨"예금자등", "제2조제7호", "“예금자등”이란 조합에 대하여 제8호에 따른 예금등채권을 가진 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«예금등채권» : LegalTerm .farmRestructuring :=
  ⟨"예금등채권", "제2조제8호", "“예금등채권”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 예금자등이 조합에 대하여 가지는 예금등의 원금ㆍ이자, 그 밖의 약정된 금전의 채권\n나. 삭제"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«보험사고» : LegalTerm .farmRestructuring :=
  ⟨"보험사고", "제2조제9호", "“보험사고”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 예금등채권의 지급정지\n나. 조합 설립인가의 취소, 해산의 인가 또는 파산선고"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«자금지원» : LegalTerm .farmRestructuring :=
  ⟨"자금지원", "제2조제10호", "“자금지원”이란 관리기관이 기금의 부담으로 부실조합 또는 부실우려조합 등에 대하여 재무구조의 개선을 위하여 다음 각 목에 해당하는 지원을 하는 것을 말한다.\n가. 출연(出捐) 또는 자산의 매입\n나. 채무의 보증 또는 인수\n다. 자금의 대출"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«기금» : LegalTerm .farmRestructuring :=
  ⟨"기금", "제2조제11호", "“기금”이란 제11조에 따라 중앙회에 설치ㆍ운용되는 상호금융예금자보호기금을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«관리기관» : LegalTerm .farmRestructuring :=
  ⟨"관리기관", "제2조제12호", "“관리기관”이란 제14조에 따라 기금을 관리하는 중앙회를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«기금관리위원회» : LegalTerm .farmRestructuring :=
  ⟨"기금관리위원회", "제2조제13호", "“기금관리위원회”란 제15조에 따라 기금의 운용에 관한 사항을 심의ㆍ의결하기 위하여 관리기관에 설치하는 기금관리위원회를 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«기금관리위원회» : Institution .farmRestructuring :=
  ⟨"기금관리위원회", "제15조제1항", .required, "관리기관은 기금의 운용에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 기금관리위원회를 둔다.\n1. 기금의 조성 및 운용ㆍ관리에 관한 사항\n2. 제17조에 따른 보험금 지급에 관한 사항\n3. 부실조합등의 결정ㆍ지원 등에 관한 사항\n4. 자금의 차입에 관한 사항\n5. 기금채의 발행에 관한 사항\n6. 기금 관련 규정의 제정ㆍ개정 및 폐지에 관한 사항\n7. 그 밖에 농림축산식품부장관이 요구하거나 기금관리위원회가 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제5항. 지급 개시일부터 예금자등의 보험금 청구권 소멸시효. -/
abbrev prescription (unexercised extinguished : Prop) (years : Nat) : Prop :=
  unexercised ∧ 5 ≤ years → extinguished

/-- 제6조제3항. 설립인가를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 보험금의 지급 등 중 ‘2개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제18조제2항. 보험사고 등의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 손해배상청구권의 행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 자금지원의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 자금지원의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제2항. 자금지원의 원칙 중 ‘2회 이상’. -/
abbrev bound27p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제28조제2항. 경영정상화 이행약정의 체결 중 각 호의 결합(모두). -/
abbrev allItems28p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제28조제5항. 경영정상화 이행약정의 체결 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제36조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount36p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.FarmRestructuring
