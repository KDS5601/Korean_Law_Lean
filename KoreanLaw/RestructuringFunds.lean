import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기업구조조정투자회사법 -/

namespace KoreanLaw.RestructuringFunds

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«채권금융기관» : LegalTerm .restructuringFunds :=
  ⟨"채권금융기관", "제2조제1호", "“채권금융기관”이라 함은 당해 약정체결기업에 대하여 채권을 보유하고 있는 자로서 다음 각목의 어느 하나에 해당하는 자를 말한다.\n가. 은행법에 의하여 인가를 받은 은행(같은 법 제59조에 따라 은행으로 보는 자를 포함한다)\n나. 한국산업은행법에 의한 한국산업은행\n다. 한국수출입은행법에 의한 한국수출입은행\n라. 중소기업은행법에 의한 중소기업은행\n마. 삭제\n바. 「자본시장과 금융투자업에 관한 법률」에 따른 금융투자업자 및 종합금융회사\n사. 삭제\n아. 보험업법에 의한 보험사업자\n자. 삭제\n차. 여신전문금융업법에 의한 여신전문금융회사\n카. 상호저축은행법에 의한 상호저축은행\n타. 삭제\n파. 「한국자산관리공사 설립 등에 관한 법률」에 따른 한국자산관리공사\n하. 「농업협동조합법」에 따른 농협은행\n거. 「수산업협동조합법」에 따른 수협은행\n너. 기타 법률에 의하여 금융업무를 행하는 기관으로서 대통령령이 정하는 자"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«약정체결기업» : LegalTerm .restructuringFunds :=
  ⟨"약정체결기업", "제2조제2호", "“약정체결기업”이라 함은 재무상태가 악화되었으나 회생가능성이 있는 기업으로서 채권금융기관과의 협상과 조정의 과정을 통하여 기업개선계획을 마련하고 기업개선을 위한 약정을 체결하여 경영정상화를 도모하는 기업(조세특례제한법 제45조제1항의 규정에 의한 내국법인을 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기업구조조정투자회사» : LegalTerm .restructuringFunds :=
  ⟨"기업구조조정투자회사", "제2조제3호", "“기업구조조정투자회사”라 함은 약정체결기업의 경영정상화를 도모하는 것을 목적으로 약정체결기업에 투자하거나 약정체결자산을 매입하는 등의 방법으로 자산을 운영하여 그 수익을 주주에게 배분하는 회사로서 이 법에 의하여 설립된 회사를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«자산관리회사» : LegalTerm .restructuringFunds :=
  ⟨"자산관리회사", "제2조제4호", "“자산관리회사”라 함은 기업구조조정투자회사의 위탁을 받아 그 자산의 관리ㆍ운용 및 처분에 관한 업무를 행하는 자로서 제42조제1항의 규정에 의하여 금융감독위원회에 등록한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자산보관회사» : LegalTerm .restructuringFunds :=
  ⟨"자산보관회사", "제2조제5호", "“자산보관회사”라 함은 기업구조조정투자회사의 위탁을 받아 그 자산의 보관 및 이에 관련된 업무를 행하는 자로서 제50조제2항에 규정된 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«일반사무수탁회사» : LegalTerm .restructuringFunds :=
  ⟨"일반사무수탁회사", "제2조제6호", "“일반사무수탁회사”라 함은 기업구조조정투자회사의 위탁을 받아 동 회사의 운영에 관한 사무 등을 행하는 자로서 제52조제2항에 규정된 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«유가증권등» : LegalTerm .restructuringFunds :=
  ⟨"유가증권등", "제2조제7호", "“유가증권등”이라 함은 다음 각목의 어느 하나에 해당하는 것을 말한다.\n가. 「자본시장과 금융투자업에 관한 법률」 제4조에 따른 증권\n나. 대통령령이 정하는 금융기관이 발행ㆍ매출 또는 중개하는 어음이나 채무증서\n다. 외국환거래법에 의한 외화증권중 대통령령이 정하는 것"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«약정체결자산» : LegalTerm .restructuringFunds :=
  ⟨"약정체결자산", "제2조제8호", "“약정체결자산”이라 함은 다음 각목의 1에 해당하는 자산을 말한다.\n가. 채권금융기관이 보유하는 약정체결기업이 발행한 유가증권등과 이와 관련된 담보권\n나. 약정체결기업과 기업개선을 위한 약정을 체결한 채권금융기관의 약정체결기업에 대한 대출채권 기타 금전채권과 이와 관련된 담보권"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제2항. 이사회 업무집행 보고 주기와 최소 횟수. -/
abbrev reports (toBoard : Prop) (months count : Nat) : Prop :=
  months = 3 ∧ 1 ≤ count ∧ toBoard

/-- 제18조제2항. 감사의 직무. 해당 요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 설립방법 및 존립기간 중 ‘5년 이내’. -/
abbrev bound3p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제4조제1항. 발기인 중 ‘3인 이상’. -/
abbrev bound4p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제4조제1항. 발기인 중 ‘2인 이상’. -/
abbrev bound4p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제6조제1항. 설립등기 중 ‘2주 이내’. -/
abbrev bound6p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제9조제1항제2호. 기업구조조정투자회사의 등록요건 중 ‘5억원이상’(원 단위). -/
abbrev amount9p1i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제10조제1항. 변경등록 중 ‘2주 이내’. -/
abbrev bound10p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제12조제2호. 이사의 자격 중 ‘100분의 1 이상’. -/
abbrev ratio12i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제13조제2항. 이사의 직무 중 ‘1회 이상’. -/
abbrev bound13p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조제2항. 이사회의 직무 중 ‘1회 이상’. -/
abbrev bound15p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제15조제2항. 이사회의 직무 중 ‘매년’의 주기. -/
abbrev annual15p2 (years : Nat) : Prop :=
  years = 1

/-- 제18조제2항. 감사의 직무 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조제1항. 감사보고서 중 ‘2주 이내’. -/
abbrev bound25p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제29조. 해산보고 중 ‘30일이내’. -/
abbrev bound29 (days : Nat) : Prop :=
  days ≤ 30

/-- 제31조. 청산인의 신고 중 ‘2주 이내’. -/
abbrev bound31 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제33조제2항. 재산상태의 조사 중 ‘2주 이내’. -/
abbrev bound33p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제36조. 채권자에의 최고 중 ‘2회 이상’. -/
abbrev bound36 (times : Nat) : Prop :=
  times ≥ 2

/-- 제39조제1항. 청산인의 등기에 관한 특례 중 ‘2주 이내’. -/
abbrev bound39p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제39조제1항. 청산인의 등기에 관한 특례 중 ‘2주 이내’. -/
abbrev bound39p1n2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제42조제2항제2호. 자산관리회사의 등록 중 ‘5억원 이상’(원 단위). -/
abbrev amount42p2i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제62조. 벌칙 중 ‘5년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 5

/-- 제62조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제63조. 벌칙 중 ‘3년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제64조. 벌칙 중 ‘1년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RestructuringFunds
