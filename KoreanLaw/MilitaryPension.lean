import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군인연금법 -/

namespace KoreanLaw.MilitaryPension

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항제1호. 정의 선언. -/
def «정의».«기준소득월액» : LegalTerm .militaryPension :=
  ⟨"기준소득월액", "제3조제1항제1호", "“기준소득월액”이란 기여금 및 급여 산정의 기준이 되는 것으로서 일정 기간 복무하고 얻은 소득 중 과세소득의 연지급합계액을 12개월로 평균한 금액을 말한다. 이 경우 기준소득월액에 포함하는 과세소득의 범위, 기준소득월액의 결정방법 및 적용기간 등에 관한 사항은 대통령령으로 정한다."⟩

/-- 제3조제1항제2호. 정의 선언. -/
def «정의».«평균기준소득월액» : LegalTerm .militaryPension :=
  ⟨"평균기준소득월액", "제3조제1항제2호", "“평균기준소득월액”이란 복무기간 중 매년 기준소득월액을 군인보수인상률 등을 고려하여 대통령령으로 정하는 바에 따라 급여의 사유가 발생한 날(퇴직으로 급여의 사유가 발생하거나 퇴직 후에 급여의 사유가 발생한 경우에는 퇴직한 날의 전날을 말한다. 이하 같다)의 현재가치로 환산한 후 합한 금액을 복무기간으로 나눈 금액을 말한다."⟩

/-- 제3조제1항제3호. 정의 선언. -/
def «정의».«퇴직» : LegalTerm .militaryPension :=
  ⟨"퇴직", "제3조제1항제3호", "“퇴직”이란 전역(轉役), 퇴역(退役) 및 제적(除籍)의 경우를 말한다."⟩

/-- 제3조제1항제4호. 정의 선언. -/
def «정의».«유족» : LegalTerm .militaryPension :=
  ⟨"유족", "제3조제1항제4호", "“유족”이란 군인 또는 군인이었던 사람의 사망 당시 그가 부양하고 있던 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 배우자(사실상 혼인관계에 있던 사람을 포함하며, 퇴직 후 61세 이후에 혼인한 배우자는 제외한다. 다만, 군 복무 당시 혼인관계에 있던 사람은 그러하지 아니하다. 이하 같다)\n나. 자녀(퇴직 후 61세 이후에 출생하거나 입양한 자녀는 제외하되, 퇴직 후 60세 당시의 태아는 복무 중 출생한 자녀로 본다. 이하 같다)\n다. 부모(퇴직일 이후에 입양된 경우의 부모는 제외한다)\n라. 손자녀(퇴직 후 61세 이후에 출생하거나 입양한 손자녀는 제외하되, 퇴직 후 60세 당시의 태아는 복무 중 출생한 손자녀로 본다. 이하 같다)\n마. 조부모(퇴직일 이후에 입양된 경우의 조부모는 제외한다)"⟩

/-- 제3조제1항제5호. 정의 선언. -/
def «정의».«기여금» : LegalTerm .militaryPension :=
  ⟨"기여금", "제3조제1항제5호", "“기여금”이란 급여에 드는 비용으로서 제42조에 따라 군인이 부담하는 금액을 말한다."⟩

/-- 제3조제1항제6호. 정의 선언. -/
def «정의».«부담금» : LegalTerm .militaryPension :=
  ⟨"부담금", "제3조제1항제6호", "“부담금”이란 급여에 드는 비용으로서 국가가 부담하는 금액을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제52조제3항. 급여 사유 발생일부터 기여금 반환청구권의 소멸시효. -/
abbrev prescription (unexercised extinguished : Prop) (years : Nat) : Prop :=
  unexercised ∧ 5 ≤ years → extinguished

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항제2호. ‘평균기준소득월액’의 정의 중 ‘매년’의 주기. -/
abbrev annual3p1i2 (years : Nat) : Prop :=
  years = 1

/-- 제3조제2항. 정의 중 ‘25세 미만’. -/
abbrev bound3p2 (age : Nat) : Prop :=
  age < 25

/-- 제3조제2항. 정의 중 ‘25세 이상’. -/
abbrev bound3p2n2 (age : Nat) : Prop :=
  age ≥ 25

/-- 제3조제3항. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제3항제2호. 정의 중 ‘25세 이상’. -/
abbrev bound3p3i2 (age : Nat) : Prop :=
  age ≥ 25

/-- 제5조제6항. 복무기간의 계산 중 ‘20년 미만’. -/
abbrev bound5p6 (years : Nat) : Prop :=
  years < 20

/-- 제6조제4항. 복무기간의 합산방법 중 ‘6개월 이상’. -/
abbrev bound6p4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제11조. 같은 순위자의 경합 중 ‘2명 이상’. -/
abbrev bound11 (people : Nat) : Prop :=
  people ≥ 2

/-- 제12조제2항. 급여의 수급자에 대한 특례 중 ‘2명 이상’. -/
abbrev bound12p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제13조제3항. 연금의 지급기간 및 지급시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 연금액의 조정 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조제1항. 급여의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제4항. 급여의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조. 미납금의 공제지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조제6항. 다른 법령에 따른 급여와의 조정 중 ‘20년 이상’. -/
abbrev bound20p6 (years : Nat) : Prop :=
  years ≥ 20

/-- 제20조제7항. 다른 법령에 따른 급여와의 조정 중 ‘20년 미만’. -/
abbrev bound20p7 (years : Nat) : Prop :=
  years < 20

/-- 제21조제1항. 퇴역연금 또는 퇴역연금일시금 등 중 ‘20년 이상’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제21조제2항. 퇴역연금 또는 퇴역연금일시금 등 중 ‘1년 미만’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years < 1

/-- 제21조제3항. 퇴역연금 또는 퇴역연금일시금 등 중 ‘1년 미만’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years < 1

/-- 제21조제4항. 퇴역연금 또는 퇴역연금일시금 등 중 ‘1년 미만’. -/
abbrev bound21p4 (years : Nat) : Prop :=
  years < 1

/-- 제22조제1항. 분할연금 수급권자 등 중 각 호의 결합(모두). -/
abbrev allItems22p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제22조제1항. 분할연금 수급권자 등 중 ‘5년 이상’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제22조제3항. 분할연금 수급권자 등 중 ‘5년 이내’. -/
abbrev bound22p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제3항. 분할연금 청구의 특례 등 중 ‘5년 이내’. -/
abbrev bound25p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제1항. 퇴역연금일시금 등의 분할 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 퇴역연금일시금 등의 분할 중 ‘5년 이상’. -/
abbrev bound26p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제26조제2항. 퇴역연금일시금 등의 분할 중 ‘5년 이내’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제27조제1항. 퇴역연금의 지급정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘50만원 미만’(원 단위). -/
abbrev amount27p3 (won : Nat) : Prop :=
  won < 500000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘50만원 이상’(원 단위). -/
abbrev amount27p3n2 (won : Nat) : Prop :=
  won ≥ 500000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘100만원 미만’(원 단위). -/
abbrev amount27p3n3 (won : Nat) : Prop :=
  won < 1000000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘50만원 초과’(원 단위). -/
abbrev amount27p3n4 (won : Nat) : Prop :=
  won > 500000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount27p3n5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘150만원 미만’(원 단위). -/
abbrev amount27p3n6 (won : Nat) : Prop :=
  won < 1500000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘100만원 초과’(원 단위). -/
abbrev amount27p3n7 (won : Nat) : Prop :=
  won > 1000000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘150만원 이상’(원 단위). -/
abbrev amount27p3n8 (won : Nat) : Prop :=
  won ≥ 1500000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘200만원 미만’(원 단위). -/
abbrev amount27p3n9 (won : Nat) : Prop :=
  won < 2000000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘150만원 초과’(원 단위). -/
abbrev amount27p3n10 (won : Nat) : Prop :=
  won > 1500000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘200만원 이상’(원 단위). -/
abbrev amount27p3n11 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제27조제3항. 퇴역연금의 지급정지 등 중 ‘200만원 초과’(원 단위). -/
abbrev amount27p3n12 (won : Nat) : Prop :=
  won > 2000000

/-- 제27조제4항. 퇴역연금의 지급정지 등 중 ‘5명 이상’. -/
abbrev bound27p4 (people : Nat) : Prop :=
  people ≥ 5

/-- 제28조제1항. 퇴직일시금 중 ‘20년 미만’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years < 20

/-- 제28조제2항. 퇴직일시금 중 ‘5년 이상 20년 미만’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≥ 5 ∧ years < 20

/-- 제28조제3항. 퇴직일시금 중 ‘1개월 이상’. -/
abbrev bound28p3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제28조제3항. 퇴직일시금 중 ‘5년 미만’. -/
abbrev bound28p3n2 (years : Nat) : Prop :=
  years < 5

/-- 제28조제3항. 퇴직일시금 중 ‘1년 미만’. -/
abbrev bound28p3n3 (years : Nat) : Prop :=
  years < 1

/-- 제29조제1항. 행방불명자 등에 대한 퇴직급여 등 중 ‘1년 이상’. -/
abbrev bound29p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조제3항. 행방불명자 등에 대한 퇴직급여 등 중 ‘3년 이내’. -/
abbrev bound29p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제29조제5항. 행방불명자 등에 대한 퇴직급여 등 중 ‘2명 이상’. -/
abbrev bound29p5 (people : Nat) : Prop :=
  people ≥ 2

/-- 제31조. 행방불명자에게 지급할 퇴역유족연금 중 ‘1년 이상’. -/
abbrev bound31 (years : Nat) : Prop :=
  years ≥ 1

/-- 제32조제1항. 퇴역유족연금의 수급권 상실 및 이전 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항. 퇴역유족연금부가금 중 ‘20년 이상’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제35조제1항. 퇴직유족일시금 중 ‘20년 미만’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years < 20

/-- 제36조제1항. 퇴역유족연금특별부가금 중 ‘20년 이상’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제36조제1항. 퇴역유족연금특별부가금 중 ‘3년 이내’. -/
abbrev bound36p1n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조제1항. 퇴직수당 중 ‘1년 이상’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제38조제1항. 형벌 등에 의한 급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 비용 부담의 원칙 중 ‘5년마다’. -/
abbrev cycle41p1 (years : Nat) : Prop :=
  years = 5

/-- 제48조제3항. 책임준비금의 적립 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제2항. 기금의 관리ㆍ운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제2항. 심사의 청구 중 ‘90일 이내’. -/
abbrev bound51p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제54조제2항. 서류의 제출요구권 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation54p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제55조. 신고사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.MilitaryPension
