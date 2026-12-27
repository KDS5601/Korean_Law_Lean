import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림조합의 구조개선에 관한 법률 -/

namespace KoreanLaw.ForestRestructuring

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조합» : LegalTerm .forestRestructuring :=
  ⟨"조합", "제2조제1호", "“조합”이란 「산림조합법」에 따라 설립된 지역조합 및 전문조합을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중앙회» : LegalTerm .forestRestructuring :=
  ⟨"중앙회", "제2조제2호", "“중앙회”란 「산림조합법」에 따라 설립된 산림조합중앙회를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«부실조합» : LegalTerm .forestRestructuring :=
  ⟨"부실조합", "제2조제3호", "“부실조합”이란 다음 각 목의 어느 하나에 해당하는 조합을 말한다.\n가. 경영상태를 실제조사한 결과 부채가 자산을 초과하거나 거액의 금융사고 또는 부실채권의 발생으로 정상적인 경영이 어려울 것이 명백한 조합으로서 제18조에 따른 기금관리위원회(이하 “기금관리위원회”라 한다)의 심의를 거쳐 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)가 결정한 조합. 이 경우 부채와 자산의 평가 및 산정은 농림축산식품부령으로 정하는 기준에 따른다.\n나. 제8호에 따른 예금등채권의 지급 또는 국가ㆍ공공단체 및 중앙회로부터의 차입금의 상환이 정지상태에 있는 조합\n다. 외부로부터의 자금지원이나 차입이 없이는 예금등채권의 지급이나 차입금의 상환이 어렵다고 기금관리위원회의 심의를 거쳐 시ㆍ도지사가 결정한 조합"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«부실우려조합» : LegalTerm .forestRestructuring :=
  ⟨"부실우려조합", "제2조제4호", "“부실우려조합”이란 경영상태가 농림축산식품부령으로 정한 기준에 미달하여 부실조합이 될 가능성이 높다고 기금관리위원회의 심의를 거쳐 시ㆍ도지사가 결정한 조합을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«사업» : LegalTerm .forestRestructuring :=
  ⟨"사업", "제2조제5호", "“사업”이란 「산림조합법」 제46조에 따른 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«예금등» : LegalTerm .forestRestructuring :=
  ⟨"예금등", "제2조제6호", "“예금등”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다. 다만, 정부 및 지방자치단체 등 대통령령으로 정하는 자로부터 거두어들인 것은 제외할 수 있다.\n가. 조합이 신용사업으로 거두어들인 예금과 적금\n나. 조합 및 중앙회가 공제사업으로 거두어들인 공제료"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«예금자등» : LegalTerm .forestRestructuring :=
  ⟨"예금자등", "제2조제7호", "“예금자등”이란 조합에 대하여 예금등채권을 가진 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«예금등채권» : LegalTerm .forestRestructuring :=
  ⟨"예금등채권", "제2조제8호", "“예금등채권”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 예금자등이 조합에 대하여 가지는 예금이나 적금의 원금ㆍ이자, 그 밖의 약정된 금전채권\n나. 예금자등이 공제계약에 따라 조합이나 중앙회에 대하여 가지는 공제금, 그 밖의 약정된 금전채권"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«보험사고» : LegalTerm .forestRestructuring :=
  ⟨"보험사고", "제2조제9호", "“보험사고”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 예금등채권의 지급정지(이하 “제1종 보험사고”라 한다)\n나. 조합의 설립인가의 취소, 해산의 인가 또는 파산선고(이하 “제2종 보험사고”라 한다)"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«자금지원» : LegalTerm .forestRestructuring :=
  ⟨"자금지원", "제2조제10호", "“자금지원”이란 제19조에 따라 기금을 관리하는 중앙회(이하 “관리기관”이라 한다)가 부실조합 또는 부실우려조합(이하 “부실조합등”이라 한다)에 대하여 재무구조의 개선을 위하여 제17조에 따라 중앙회에 설치ㆍ운용되는 상호금융예금자보호기금(이하 “기금”이라 한다)으로 다음 각 목의 어느 하나에 해당하는 지원을 하는 것을 말한다.\n가. 출연 또는 자산의 매입\n나. 채무의 보증이나 인수\n다. 자금의 대출"⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«기금관리위원회» : Institution .forestRestructuring :=
  ⟨"기금관리위원회", "제18조제1항", .required, "관리기관은 기금의 운용에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 기금관리위원회를 둔다.\n1. 기금의 조성 및 운용ㆍ관리에 관한 사항\n2. 보험금 지급에 관한 사항\n3. 부실조합등의 결정ㆍ지원 등에 관한 사항\n4. 자금의 차입에 관한 사항\n5. 기금채의 발행에 관한 사항\n6. 기금 관련 규정의 제정ㆍ개정 및 폐지에 관한 사항\n7. 그 밖에 산림청장 또는 시ㆍ도지사가 요구하거나 위원장이 필요하다고 인정하여 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조. 자료 제공의 요청. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제18조제7항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
기금관리위원회 위원으로서 공무원이 아닌 자. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 자금지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제2항. 자금지원의 원칙 중 ‘2회 이상’. -/
abbrev bound8p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제9조제2항. 경영정상화 이행약정의 체결 등 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제9조제5항. 경영정상화 이행약정의 체결 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 손해배상청구권 행사의 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제8항. 손해배상청구권 행사의 요구 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제4항. 기금관리위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 보험금의 지급 등 중 ‘2개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제37조제2항. 보험사고 등의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조. 벌칙 중 ‘2년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제44조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제44조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount44p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.ForestRestructuring
