import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 예금자보호법 -/

namespace KoreanLaw.DepositProtection

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«부보금융회사» : LegalTerm .depositProtection :=
  ⟨"부보금융회사", "제2조제1호", "\"부보금융회사\"(附保金融會社)란 이 법에 따른 예금보험의 적용을 받는 자로서 다음 각 목의 어느 하나에 해당하는 금융회사를 말한다.\n가. 「은행법」 제8조제1항에 따라 인가를 받은 은행\n나. 「한국산업은행법」에 따른 한국산업은행\n다. 「중소기업은행법」에 따른 중소기업은행\n라. 「농업협동조합법」에 따른 농협은행\n마. 「수산업협동조합법」에 따라 설립된 수협은행\n바. 「은행법」 제58조제1항에 따라 인가를 받은 외국은행의 국내 지점 및 대리점(대통령령으로 정하는 외국은행의 국내 지점 및 대리점은 제외한다)\n사. 「자본시장과 금융투자업에 관한 법률」 제12조에 따라 같은 법 제3조제2항에 따른 증권을 대상으로 투자매매업ㆍ투자중개업의 인가를 받은 투자매매업자ㆍ투자중개업자(「자본시장과 금융투자업에 관한 법률」 제78조에 따른 다자간매매체결회사, 예금등이 없는 투자매매업자ㆍ투자중개업자로서 대통령령으로 정하는 자 및 「농업협동조합의 구조개선에 관한 법률」 제2조제1호에 따른 조합은 제외한다)\n아. 「자본시장과 금융투자업에 관한 법률」 제324조제1항에 따라 인가를 받은 증권금융회사\n자. 「보험업법」 제4조제1항에 따라 허가를 받은 보험회사(재보험 또는 보증보험을 주로 하는 보험회사로서 대통령령으로 정하는 보험회사는 제외한다)\n차. 「자본시장과 금융투자업에 관한 법률」에 따른 종합금융회사\n카. 「상호저축은행법」에 따른 상호저축은행 및 상호저축은행중앙회"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«예금등» : LegalTerm .depositProtection :=
  ⟨"예금등", "제2조제2호", "\"예금등\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다. 다만, 대통령령으로 그 범위를 제한할 수 있다.\n가. 제1호가목부터 바목까지의 부보금융회사(이하 \"은행\"이라 한다)가 예금ㆍ적금ㆍ부금(賦金) 등을 통하여 불특정다수인에 대하여 채무를 부담함으로써 조달한 금전과 「자본시장과 금융투자업에 관한 법률」 제103조제3항에 따라 원본(元本)이 보전(補塡)되는 금전신탁 등을 통하여 조달한 금전\n나. 제1호사목 및 아목의 부보금융회사(이하 \"투자매매업자ㆍ투자중개업자\"라 한다)가 고객으로부터 「자본시장과 금융투자업에 관한 법률」 제3조제2항에 따른 증권의 매매, 그 밖의 거래와 관련하여 예탁받은 금전(제1호아목에 따른 증권금융회사의 경우에는 「자본시장과 금융투자업에 관한 법률」 제330조제1항에 따라 예탁받은 금전을 포함한다)과 같은 법 제103조제3항에 따라 원본이 보전되는 금전신탁 등을 통하여 조달한 금전\n다. 제1호자목의 부보금융회사(이하 \"보험회사\"라 한다)가 보험계약에 따라 받은 수입보험료, 「보험업법」 제108조제1항제3호에 따른 변액보험계약에서 보험회사가 보험금 등을 최저보증하기 위하여 받은 금전 및 「자본시장과 금융투자업에 관한 법률」 제103조제3항에 따라 원본이 보전되는 금전신탁 등을 통하여 조달한 금전\n라. 제1호차목의 부보금융회사(이하 \"종합금융회사\"라 한다) 및 「금융산업의 구조개선에 관한 법률」에 따라 종합금융회사와 합병한 은행 또는 투자매매업자ㆍ투자중개업자가 「자본시장과 금융투자업에 관한 법률」 제336조제1항에 따라 어음을 발행하여 조달한 금전과 불특정다수인을 대상으로 자금을 모아 이를 유가증권에 투자하여 그 수익금을 지급하는 금융상품으로 조달한 금전\n마. 제1호카목의 부보금융회사(이하 \"상호저축은행\"이라 한다)가 계금(契金)ㆍ부금ㆍ예금 및 적금 등으로 조달한 금전. 다만, 상호저축은행중앙회의 경우에는 자기앞수표를 발행하여 조달한 금전만 해당한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«예금자등» : LegalTerm .depositProtection :=
  ⟨"예금자등", "제2조제3호", "\"예금자등\"이란 부보금융회사에 대하여 예금등 채권을 가진 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«예금등 채권» : LegalTerm .depositProtection :=
  ⟨"예금등 채권", "제2조제4호", "\"예금등 채권\"이란 예금자등이 예금등 금융거래를 하여 부보금융회사에 대하여 가지는 원금ㆍ원본ㆍ이자ㆍ이익ㆍ보험금 및 각종 지급금과 그 밖에 약정된 금전의 채권을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«부실금융회사» : LegalTerm .depositProtection :=
  ⟨"부실금융회사", "제2조제5호", "\"부실금융회사\"란 다음 각 목의 어느 하나에 해당하는 부보금융회사를 말한다.\n가. 경영상태를 실사(實査)한 결과 부채가 자산을 초과하는 부보금융회사나 거액의 금융사고 또는 부실채권의 발생으로 부채가 자산을 초과하게 되어 정상적인 경영이 어렵게 될 것이 명백한 부보금융회사로서 금융위원회 또는 제8조에 따른 예금보험위원회가 결정한 부보금융회사\n나. 예금등 채권의 지급이나 다른 금융회사로부터의 차입금 상환이 정지 상태인 부보금융회사\n다. 외부로부터의 자금지원 또는 별도의 차입(정상적인 금융거래에서 발생하는 차입은 제외한다)이 없이는 예금등 채권의 지급이나 차입금 상환이 어렵다고 금융위원회 또는 제8조에 따른 예금보험위원회가 인정한 부보금융회사"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«부실우려금융회사» : LegalTerm .depositProtection :=
  ⟨"부실우려금융회사", "제2조제6호", "\"부실우려금융회사\"란 재무구조가 취약하여 부실금융회사가 될 가능성이 매우 크다고 제8조에 따른 예금보험위원회가 결정하는 부보금융회사를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«자금지원» : LegalTerm .depositProtection :=
  ⟨"자금지원", "제2조제7호", "\"자금지원\"이란 제3조에 따라 설립된 예금보험공사가 제24조제1항에 따른 예금보험기금(이하 \"예금보험기금\"이라 한다) 또는 제26조의3제1항에 따른 예금보험기금채권상환기금(이하 \"상환기금\"이라 한다)의 부담으로 제공하는 다음 각 목의 것을 말한다.\n가. 자금의 대출 또는 예치\n나. 자산의 매수\n다. 채무의 보증 또는 인수\n라. 출자 또는 출연(出捐)"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«보험사고» : LegalTerm .depositProtection :=
  ⟨"보험사고", "제2조제8호", "\"보험사고\"란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 부보금융회사의 예금등 채권의 지급정지(이하 \"제1종 보험사고\"라 한다)\n나. 부보금융회사의 영업 인가ㆍ허가의 취소, 해산결의 또는 파산선고(이하 \"제2종 보험사고\"라 한다)"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«착오송금» : LegalTerm .depositProtection :=
  ⟨"착오송금", "제2조제9호", "\"착오송금\"이란 송금인의 착오로 수취금융회사, 수취계좌번호 등을 잘못 기재하거나 입력하여 수취인에게 자금(「전자금융거래법」 제2조제11호에 따른 전자지급수단 중 대통령령으로 정하는 것을 포함한다)이 이동된 거래를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«자금이체 금융회사등» : LegalTerm .depositProtection :=
  ⟨"자금이체 금융회사등", "제2조제10호", "\"자금이체 금융회사등\"이란 「전자금융거래법」 제2조제3호에 따른 금융회사 및 같은 조 제4호에 따른 전자금융업자 중 대통령령으로 정하는 자를 말한다."⟩

/-- 제3조. 설치 선언. -/
def «설치».«예금보험공사» : Institution .depositProtection :=
  ⟨"예금보험공사", "제3조", .required, "이 법에 따른 예금보험제도 등을 효율적으로 운영하기 위하여 예금보험공사를 설립한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«예금보험위원회» : Institution .depositProtection :=
  ⟨"예금보험위원회", "제8조제1항", .required, "공사에 예금보험위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제21조의5제1항. 설치 선언. -/
def «설치».«정보보호심의위원회» : Institution .depositProtection :=
  ⟨"정보보호심의위원회", "제21조의5제1항", .required, "공사는 제21조의3 및 제21조의4에 따른 자료 및 정보의 제공 요구와 그 활용의 적정성 및 이와 관련하여 제기된 이의사항 등을 심의하기 위하여 정보보호심의위원회(이하 \"심의위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제9조의3제1항. 위원의 신분보장 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제4항. 운영 중 ‘3분의 2 이상’. -/
abbrev ratio10p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제1항. 임원 중 ‘5명 이내’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제11조제1항. 임원 중 ‘7명 이내’. -/
abbrev bound11p1n2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제13조. 임원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 임직원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제7항. 부보금융회사에 대한 자료제출 요구 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의2제1항. 손해배상청구권의 대위행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제7항. 손해배상청구권의 대위행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의2제8항. 손해배상청구권의 대위행사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s2p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조의4제6항. 상호저축은행 구조조정 특별계정의 설치 등 중 ‘매년’의 주기. -/
abbrev annual24s4p6 (years : Nat) : Prop :=
  years = 1

/-- 제24조의4제7항. 상호저축은행 구조조정 특별계정의 설치 등 중 ‘매년’의 주기. -/
abbrev annual24s4p7 (years : Nat) : Prop :=
  years = 1

/-- 제26조제1항. 차입 중 ‘1년 이내’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제1항. 보험료의 납부 등 중 ‘매년’의 주기. -/
abbrev annual30p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제2항. 보험료의 납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의3제1항. 예금보험기금채권상환특별기여금 중 ‘매년’의 주기. -/
abbrev annual30s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조제2항. 보험금의 계산 등 중 ‘1억원 이상’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≥ 100000000

/-- 제33조제2항. 보험사고 등의 통지 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제1항. 지급의 결정 중 ‘2개월 이내’. -/
abbrev bound34p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제36조의4제1항. 임원의 선임 및 권한 등 중 ‘2명 이내’. -/
abbrev bound36s4p1 (people : Nat) : Prop :=
  people ≤ 2

/-- 제36조의5제5항. 정리금융회사의 업무 범위 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation36s5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조의7제1항. 정리금융회사의 영업기간 등 중 ‘5년 이내’. -/
abbrev bound36s7p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조제1항. 부보금융회사에 대한 자금지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의3제1항. 채권양도의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의5제2항. 공평한 손실분담의 원칙 등 중 각 호의 결합(모두). -/
abbrev allItems38s5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제38조의5제6항. 공평한 손실분담의 원칙 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s5p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의6제1항. 경매에 관한 통지 또는 송달의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의4. 벌칙 중 ‘5년 이하’. -/
abbrev bound39s4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제39조의4. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount39s4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조. 벌칙 중 ‘2년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조. 벌칙 중 ‘1년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.DepositProtection
