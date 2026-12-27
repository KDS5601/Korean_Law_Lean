import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 서민의 금융생활 지원에 관한 법률 -/

namespace KoreanLaw.InclusiveFinance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«금융회사» : LegalTerm .inclusiveFinance :=
  ⟨"금융회사", "제2조제1호", "\"금융회사\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「은행법」에 따른 은행\n나. 「한국산업은행법」에 따른 한국산업은행\n다. 「중소기업은행법」에 따른 중소기업은행\n라. 「보험업법」에 따른 보험회사\n마. 「농업협동조합법」에 따른 조합, 농협은행, 농협생명보험 및 농협손해보험\n바. 「수산업협동조합법」에 따른 조합 및 수협은행\n사. 「상호저축은행법」에 따른 상호저축은행\n아. 「새마을금고법」에 따른 금고\n자. 「신용협동조합법」에 따른 신용협동조합\n차. 「자본시장과 금융투자업에 관한 법률」에 따른 금융투자업자 및 종합금융회사\n카. 「우체국예금ㆍ보험에 관한 법률」에 따른 체신관서\n타. 「여신전문금융업법」에 따른 여신전문금융회사\n파. 「산림조합법」에 따른 조합\n하. 그 밖의 법률에 따라 금융 업무를 수행하는 자로서 대통령령으로 정하는 자"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«예금등» : LegalTerm .inclusiveFinance :=
  ⟨"예금등", "제2조제2호", "\"예금등\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 금융회사가 예금[「수표법」에 따라 발행된 자기앞수표(이하 \"자기앞수표\"라 한다) 발행대금을 포함한다], 적금 및 부금 등에 따라 불특정다수인으로부터 채무를 부담함으로써 조달한 금전 및 그 이자\n나. 금융회사가 보험계약에 따라 장래에 지급할 환급금, 보험금 및 계약자배당금"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«휴면예금등» : LegalTerm .inclusiveFinance :=
  ⟨"휴면예금등", "제2조제3호", "\"휴면예금등\"이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 휴면예금: 금융회사의 예금등 중에서 관련 법률의 규정 또는 당사자의 약정에 따라 채권 또는 청구권의 소멸시효가 완성된 예금등\n나. 실기주 과실(失期株 果實): 「자본시장과 금융투자업에 관한 법률」 제314조에 따라 예탁자를 통하여 투자자에게 반환된 후 투자자의 명의로 명의개서가 되지 아니하여 같은 법 제294조에 따라 설립된 한국예탁결제원(이하 \"예탁결제원\"이라 한다) 명의인 주권(이하 \"실기주\"라 한다)의 권리행사에 따라 예탁결제원이 수취하여 10년 이상 관리한 배당 등 과실(금전으로 한정하고 금전 이외의 과실을 매각한 경우에는 그 매각대금을 포함한다)"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«휴면예금등 원권리자» : LegalTerm .inclusiveFinance :=
  ⟨"휴면예금등 원권리자", "제2조제4호", "\"휴면예금등 원권리자\"란 소멸시효가 완성되어 예금등에 대한 채권 또는 청구권을 상실한 자 또는 실기주의 소유자(소유했던 자를 포함한다)로서 실기주 과실을 수령하지 못한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«서민 금융생활 지원사업» : LegalTerm .inclusiveFinance :=
  ⟨"서민 금융생활 지원사업", "제2조제5호", "\"서민 금융생활 지원사업\"이란 다음 각 목의 사업을 말한다.\n가. 저소득층의 창업, 취업, 주거, 의료 및 교육을 지원하기 위한 신용대출사업 및 신용보증사업\n나. 금융채무 불이행자의 경제적 회생을 지원하기 위한 신용대출사업 및 신용보증사업\n다. 저소득층의 보험계약 체결 및 유지를 지원하기 위한 사업\n라. 저소득층의 자산형성지원을 위한 사업\n마. 서민의 금융생활 관련 종합상담, 교육 및 정보제공\n바. 서민의 경제적 자립을 지원하기 위한 취업 지원\n사. 영세한 개인사업자의 영업을 지원하기 위한 신용대출사업\n아. 그 밖에 서민생활의 안정을 위한 사업으로서 대통령령으로 정하는 사업"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«사업수행기관» : LegalTerm .inclusiveFinance :=
  ⟨"사업수행기관", "제2조제6호", "\"사업수행기관\"이란 서민 금융생활 지원사업(제5호가목 및 나목의 신용보증사업은 제외한다)을 수행하는 자로서 재정능력 및 사업수행 능력 등을 고려하여 대통령령으로 정하는 자격을 갖춘 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«신용보증» : LegalTerm .inclusiveFinance :=
  ⟨"신용보증", "제2조제7호", "\"신용보증\"이란 개인이 부담하는 다음 각 목의 채무에 대하여 제3조에 따른 서민금융진흥원이 보증하는 것을 말한다.\n가. 개인이 금융회사로부터 자금의 대출ㆍ급부 등을 받음으로써 금융회사에 대하여 부담하는 금전채무\n나. 그 밖에 개인의 채무 중 서민 금융생활 지원의 필요성 등을 고려하여 대통령령으로 정하는 금전채무"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«금융협회» : LegalTerm .inclusiveFinance :=
  ⟨"금융협회", "제2조제8호", "\"금융협회\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「은행법」에 따른 은행 등을 회원으로 하여 설립된 협회 중 금융위원회가 정하는 협회(이하 \"은행협회\"라 한다)\n나. 「보험업법」 제175조에 따라 설립된 보험협회 중 생명보험회사로 구성된 협회 및 손해보험회사로 구성된 협회\n다. 「농업협동조합법」에 따른 중앙회\n라. 「수산업협동조합법」에 따른 중앙회\n마. 「상호저축은행법」에 따른 상호저축은행중앙회\n바. 「새마을금고법」에 따른 중앙회\n사. 「신용협동조합법」에 따른 신용협동조합중앙회\n아. 「여신전문금융업법」에 따른 여신전문금융업협회\n자. 「산림조합법」에 따른 중앙회\n차. 그 밖의 법률에 따라 금융회사를 회원으로 하여 설립된 기관으로서 대통령령으로 정하는 기관"⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«서민금융진흥원» : Institution .inclusiveFinance :=
  ⟨"서민금융진흥원", "제3조제1항", .required, "서민의 원활한 금융생활을 지원하기 위하여 서민금융진흥원(이하 \"진흥원\"이라 한다)을 설립한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«운영위원회» : Institution .inclusiveFinance :=
  ⟨"운영위원회", "제8조제1항", .required, "진흥원에 운영위원회를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«휴면예금관리위원회» : Institution .inclusiveFinance :=
  ⟨"휴면예금관리위원회", "제20조제1항", .required, "제39조에 따라 설치된 휴면예금등관리계정(이하 \"휴면계정\"이라 한다)의 관리ㆍ운용에 관한 사항을 심의ㆍ의결하기 위하여 진흥원에 휴면예금관리위원회(이하 \"관리위원회\"라 한다)를 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«서민금융협의회» : Institution .inclusiveFinance :=
  ⟨"서민금융협의회", "제29조제1항", .optional, "서민의 금융생활 관련 정책을 종합적인 관점에서 일관성 있게 수립ㆍ추진하고, 관계 중앙행정기관 및 민간기관이나 단체 간의 협의가 필요한 사항을 효율적으로 협의ㆍ조정하기 위하여 진흥원에 금융위원회, 금융감독원, 금융회사, 금융협회, 서민 금융생활 지원사업 관련 기관 및 단체 등으로 구성되는 서민금융협의회(이하 이 조에서 \"협의회\"라 한다)를 둘 수 있다."⟩

/-- 제29조의2제3항. 설치 선언. -/
def «설치».«서민금융통합지원센터운영협의회» : Institution .inclusiveFinance :=
  ⟨"서민금융통합지원센터운영협의회", "제29조의2제3항", .required, "서민금융통합지원센터의 운영에 관한 사항을 협의ㆍ조정하기 위하여 진흥원에 서민금융통합지원센터운영협의회를 둔다."⟩

/-- 제56조제1항. 설치 선언. -/
def «설치».«신용회복위원회» : Institution .inclusiveFinance :=
  ⟨"신용회복위원회", "제56조제1항", .required, "개인채무자의 채무조정 지원 등을 위하여 신용회복위원회(이하 \"위원회\"라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 서민금융진흥원 운영위원회 위원장 수와 위원장 포함 총원. -/
abbrev committee (chairs total : Nat) : Prop :=
  chairs = 1 ∧ total = 11

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems7p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제10조제4항. 운영위원회의 운영 중 ‘3분의 1 이상’. -/
abbrev ratio10p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제10조제5항. 운영위원회의 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes10p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제11조제1항. 임원 중 ‘6명 이내’. -/
abbrev bound11p1 (people : Nat) : Prop :=
  people ≤ 6

/-- 제13조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조. 임원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 관리위원회의 운영 중 ‘3분의 1이상’. -/
abbrev ratio21p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제22조. 관리위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 관리위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제4항. 사업연도 및 예산ㆍ결산 중 ‘3개월 이내’. -/
abbrev bound30p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제50조제3항. 보증관계의 성립 중 ‘60일 이내’. -/
abbrev bound50p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제51조. 채권자의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제54조제3항. 구상권의 행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems59p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제64조. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조. 위원의 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제1항. 위원회의 회의 중 ‘3분의 1 이상’. -/
abbrev ratio66p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제66조제2항. 위원회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes66p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제69조제3항. 업무계획서 등의 제출 등 중 ‘3개월 이내’. -/
abbrev bound69p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제71조제2항. 채무조정의 신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제81조제3항. 자료제공의 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation81p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제85조. 벌칙 중 ‘2년 이하’. -/
abbrev bound85 (years : Nat) : Prop :=
  years ≤ 2

/-- 제85조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount85 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제86조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제86조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InclusiveFinance
