import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 취업 후 학자금 상환 특별법 -/

namespace KoreanLaw.StudentLoanRepayment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«취업 후 상환 학자금대출» : LegalTerm .studentLoanRepayment :=
  ⟨"취업 후 상환 학자금대출", "제3조제1호", "“취업 후 상환 학자금대출”이란 대학생에게 학자금을 대출하고 그 원리금은 소득이 발생한 후에 소득수준에 따라 상환하도록 하는 대출을 말한다."⟩

/-- 제3조제1호의2. 정의 선언. -/
def «정의».«전환대출» : LegalTerm .studentLoanRepayment :=
  ⟨"전환대출", "제3조제1호의2", "“전환대출”이란 「한국장학재단 설립 등에 관한 법률」 제6조에 따른 한국장학재단(이하 “한국장학재단”이라 한다)이 같은 법 제2조제3호에 따른 일반 상환 학자금대출 또는 같은 조 제4호에 따른 신용보증(이하 “기대출”이라 한다)을 받은 사람에게 이미 대출받은 학자금을 상환하도록 하는 학자금대출을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«고등교육기관» : LegalTerm .studentLoanRepayment :=
  ⟨"고등교육기관", "제3조제2호", "“고등교육기관”이란 다음 각 목을 말한다.\n가. 「고등교육법」 제2조에 따른 학교\n나. 「평생교육법」 제31조제4항에 따른 전공대학과 같은 법 제33조제3항에 따른 원격대학형태의 평생교육시설\n다. 「국민 평생 직업능력 개발법」 제2조제5호에 따른 기능대학"⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«학자금» : LegalTerm .studentLoanRepayment :=
  ⟨"학자금", "제3조제3호", "“학자금”이란 고등교육기관에서 교육을 받는 데에 필요한 등록금과 숙식비ㆍ교재구입비ㆍ어학연수비 및 교통비 등의 생활비를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«대학생» : LegalTerm .studentLoanRepayment :=
  ⟨"대학생", "제3조제4호", "“대학생”이란 고등교육기관에 재학(입학 또는 복학 예정인 경우를 포함한다)하고 있는 학생(외국인은 제외한다)으로 전문학사학위 과정ㆍ학사학위 과정ㆍ전문기술석사학위 과정ㆍ석사학위 과정 또는 박사학위 과정을 이수하는 사람 중 대통령령으로 정하는 사람을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«금융회사등» : LegalTerm .studentLoanRepayment :=
  ⟨"금융회사등", "제3조제5호", "“금융회사등”이란 「은행법」 제2조제1항제2호에 따른 은행과 그 밖에 대통령령으로 정하는 기관을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«채무자» : LegalTerm .studentLoanRepayment :=
  ⟨"채무자", "제3조제6호", "“채무자”란 취업 후 상환 학자금대출에 대하여 상환의무를 부담하는 자를 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«상환기준소득» : LegalTerm .studentLoanRepayment :=
  ⟨"상환기준소득", "제3조제7호", "“상환기준소득”이란 채무자가 상환개시(상환유예 후 상환 재개시를 포함한다)의무를 부담하는 기준이 되는 소득금액을 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«최소부담의무상환액» : LegalTerm .studentLoanRepayment :=
  ⟨"최소부담의무상환액", "제3조제8호", "“최소부담의무상환액”이란 채무자의 소득금액이 상환기준소득 이상일 경우 채무자가 반드시 상환하여야 하는 최소한의 의무상환금액을 말한다."⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«졸업» : LegalTerm .studentLoanRepayment :=
  ⟨"졸업", "제3조제9호", "“졸업”이란 학칙으로 정하는 바에 따라 교육과정을 마치는 경우를 말하며, 그 구체적인 기준은 교육부장관이 정하여 고시한다."⟩

/-- 제3조제10호. 정의 선언. -/
def «정의».«장기미상환자» : LegalTerm .studentLoanRepayment :=
  ⟨"장기미상환자", "제3조제10호", "“장기미상환자”란 졸업 후 일정 기간이 경과할 때까지의 상환액이 대출원리금의 일정 비율 미만인 채무자를 말하며, 구체적인 경과기간별 대출원리금의 상환 비율은 대통령령으로 정한다."⟩

/-- 제3조제11호. 정의 선언. -/
def «정의».«해외이주» : LegalTerm .studentLoanRepayment :=
  ⟨"해외이주", "제3조제11호", "“해외이주”란 「해외이주법」 제4조에 따라 해외로 이주하는 경우를 말한다."⟩

/-- 제3조제12호. 정의 선언. -/
def «정의».«해외유학» : LegalTerm .studentLoanRepayment :=
  ⟨"해외유학", "제3조제12호", "“해외유학”이란 외국의 교육기관ㆍ연구기관 또는 연수기관에서 6개월 이상의 기간에 걸쳐 수학하거나 학문ㆍ기술을 연구 또는 연수하는 것을 말한다."⟩

/-- 제3조제13호. 정의 선언. -/
def «정의».«원천공제의무자» : LegalTerm .studentLoanRepayment :=
  ⟨"원천공제의무자", "제3조제13호", "“원천공제의무자”란 「소득세법」 제127조에 따른 원천징수의무자 중 채무자에게 제24조부터 제26조까지의 소득을 지급하는 자로서 그 채무자로부터 취업 후 상환 학자금대출 원리금을 원천공제하여 국세청에 납입하여야 하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제2항. 학위과정별 연령 기준과 국민연금 외 소득 부재, 소득인정액 상한을 모두 충족할 때의 의무 면제. -/
abbrev exemption (graduateLoan : Bool) (age prescribedAge income limit : Nat) (otherIncome : Prop) :
    Prop :=
  age ≥ (if graduateLoan then prescribedAge else 65) ∧ ¬otherIncome ∧ income ≤ limit

/-- 제16조제3항. 교육부장관이 상환의 전부 또는 일부를 면제할 수 있는 사유. -/
abbrev discretionaryRelief (dead disabled unableDueToDisability : Prop) : Prop :=
  dead ∨ (disabled ∧ unableDueToDisability)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제12호. ‘해외유학’의 정의 중 ‘6개월 이상’. -/
abbrev bound3i12 (months : Nat) : Prop :=
  months ≥ 6

/-- 제11조제2항. 대출 금리 중 ‘매년’의 주기. -/
abbrev annual11p2 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 채무자의 신고의무 중 ‘1회 이상’. -/
abbrev bound15p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제16조의2제1항. 이자의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제2항. 이자의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제16조의2제2항제6호. 이자의 면제 중 ‘100분의 130 이하’. -/
abbrev ratio16s2p2i6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 130 * base

/-- 제16조의2제2항제6호. 이자의 면제 중 ‘100분의 130 이하’. -/
abbrev ratio16s2p2i6n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 130 * base

/-- 제16조의2제2항제7호. 이자의 면제 중 ‘100분의 200 이하’. -/
abbrev ratio16s2p2i7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 200 * base

/-- 제16조의2제2항제7호. 이자의 면제 중 ‘100분의 200 이하’. -/
abbrev ratio16s2p2i7n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 200 * base

/-- 제18조제5항. 대출원리금의 상환원칙 중 ‘매년’의 주기. -/
abbrev annual18p5 (years : Nat) : Prop :=
  years = 1

/-- 제18조제7항. 대출원리금의 상환원칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제6항. 해외이주자에 대한 특례 중 ‘10일 이내’. -/
abbrev bound20p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제23조제1항. 종합소득자의 대출원리금 상환 등 중 ‘3개월 이내’. -/
abbrev bound23p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조제2항. 종합소득자의 대출원리금 상환 등 중 ‘3개월 이내’. -/
abbrev bound23p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제23조제5항. 종합소득자의 대출원리금 상환 등 중 ‘30일 이내’. -/
abbrev bound23p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제27조제1항. 양도소득이 있는 자의 대출원리금 상환 등 중 ‘3개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제27조제2항. 양도소득이 있는 자의 대출원리금 상환 등 중 ‘3개월 이내’. -/
abbrev bound27p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제27조제4항. 양도소득이 있는 자의 대출원리금 상환 등 중 ‘30일 이내’. -/
abbrev bound27p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제1항. 상속재산가액 또는 증여재산가액이 있는 자의 대출원리금 상환 등 중 ‘3개월 이내’. -/
abbrev bound28p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제28조제2항. 상속재산가액 또는 증여재산가액이 있는 자의 대출원리금 상환 등 중 ‘3개월 이내’. -/
abbrev bound28p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제28조제4항. 상속재산가액 또는 증여재산가액이 있는 자의 대출원리금 상환 등 중 ‘30일 이내’. -/
abbrev bound28p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제2항. 소멸시효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제2항. 중복 지원의 방지 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation39p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제8항. 중복 지원의 방지 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation39p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조. 벌칙 중 ‘3년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount43 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제44조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount44p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제44조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount44p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.StudentLoanRepayment
