import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농수산자조금의 조성 및 운용에 관한 법률 -/

namespace KoreanLaw.FarmCheckoff

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농수산물» : LegalTerm .farmCheckoff :=
  ⟨"농수산물", "제2조제1호", "“농수산물”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제6호가목에 따른 농산물과 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업활동 및 같은 호 마목에 따른 양식업활동으로부터 생산되는 산물을 말한다. 다만, 「축산자조금의 조성 및 운용에 관한 법률」 제2조제1호에 따른 축산물은 제외한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농수산업자» : LegalTerm .farmCheckoff :=
  ⟨"농수산업자", "제2조제2호", "“농수산업자”란 다음 각 목의 자를 말한다.\n가. 「농업ㆍ농촌 및 식품산업 기본법」 제3조제2호에 따른 농업인 또는 「수산업ㆍ어촌 발전 기본법」 제3조제3호에 따른 어업인\n나. 「농업ㆍ농촌 및 식품산업 기본법」 제3조제3호에 따른 농업경영체와 「수산업ㆍ어촌 발전 기본법」 제3조제4호에 따른 어업경영체\n다. 「농업ㆍ농촌 및 식품산업 기본법」 제3조제4호에 따른 생산자단체와 「수산업ㆍ어촌 발전 기본법」 제3조제5호에 따른 생산자단체\n라. 그 밖에 농수산자조금의 효율적인 조성ㆍ운용 및 거출금의 공정한 분담을 위하여 필요하다고 인정되어 농수산물의 품목별로 농림축산식품부령 또는 해양수산부령으로 정하는 자"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자조금단체» : LegalTerm .farmCheckoff :=
  ⟨"자조금단체", "제2조제3호", "“자조금단체”란 제4호에 따른 농수산자조금의 조성 및 운용을 위하여 「민법」 제32조에 따라 설립된 비영리법인으로서 농수산업자의 전부 또는 일부를 회원으로 하는 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농수산자조금» : LegalTerm .farmCheckoff :=
  ⟨"농수산자조금", "제2조제4호", "“농수산자조금”(이하 “자조금”이라 한다)이란 자조금단체가 농수산물의 소비촉진, 품질향상, 자율적인 수급조절 등을 도모하기 위하여 농수산업자가 납부하는 금액을 주요 재원으로 하여 조성ㆍ운용하는 자금을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«의무거출금» : LegalTerm .farmCheckoff :=
  ⟨"의무거출금", "제2조제5호", "“의무거출금”이란 농수산업자가 의무적으로 납부하는 자금을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«임의거출금» : LegalTerm .farmCheckoff :=
  ⟨"임의거출금", "제2조제6호", "“임의거출금”이란 농수산업자가 자발적으로 납부하는 자금을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«의무농수산자조금» : LegalTerm .farmCheckoff :=
  ⟨"의무농수산자조금", "제2조제7호", "“의무농수산자조금”이란 의무거출금을 주요 재원으로 하여 설치된 자조금을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«임의농수산자조금» : LegalTerm .farmCheckoff :=
  ⟨"임의농수산자조금", "제2조제8호", "“임의농수산자조금”이란 임의거출금을 주요 재원으로 하여 설치된 자조금을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«의무자조금단체» : LegalTerm .farmCheckoff :=
  ⟨"의무자조금단체", "제2조제9호", "“의무자조금단체”란 의무농수산자조금을 설치한 자조금단체를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«임의자조금단체» : LegalTerm .farmCheckoff :=
  ⟨"임의자조금단체", "제2조제10호", "“임의자조금단체”란 임의농수산자조금을 설치한 자조금단체를 말한다."⟩

/-- 제13조. 설치 선언. -/
def «설치».«의무자조금관리위원회» : Institution .farmCheckoff :=
  ⟨"의무자조금관리위원회", "제13조", .required, "의무자조금단체는 의무자조금의 효과적인 운용을 위하여 의무자조금관리위원회를 둔다."⟩

/-- 제24조. 설치 선언. -/
def «설치».«임의자조금위원회» : Institution .farmCheckoff :=
  ⟨"임의자조금위원회", "제24조", .required, "임의자조금단체는 다음 각 호의 사항을 심의ㆍ의결하기 위하여 임의자조금위원회를 둔다.\n1. 임의자조금의 폐지\n2. 임의거출금의 금액\n3. 임의자조금의 자금운용계획 수립ㆍ변경과 결산\n4. 그 밖에 위원장이 중요하다고 인정하여 임의자조금위원회의 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제5항. 의무자조금관리위원회의 구성 등의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 의무자조금의 설치 중 ‘3분의 2 이상’. -/
abbrev ratio6p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제6조제1항. 의무자조금의 설치 중 ‘3분의 2 이상’. -/
abbrev ratio6p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제6조제2항. 의무자조금의 설치 중 ‘10일 이내’. -/
abbrev bound6p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조제1항. 의무거출금의 산정기준 및 한도 중 ‘100분의 1 이내’. -/
abbrev ratio8p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

/-- 제9조제2항. 총회의 설치 등 중 ‘2명 이상 5명 이하’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≥ 2 ∧ people ≤ 5

/-- 제10조제1항. 총회의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제1항. 총회의 운영 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항제2호. 총회의 운영 중 ‘4분의 1 이상’. -/
abbrev ratio10p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제10조제2항. 총회의 운영 중 ‘3분의 2 이상’. -/
abbrev ratio10p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조제2항. 총회의 운영 중 ‘3분의 2 이상’. -/
abbrev ratio10p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제4호. 총회의 의결사항 중 ‘10분의 2 이하’. -/
abbrev ratio11i4 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 2 * base

/-- 제14조제1항. 의무자조금관리위원회의 구성 등 중 ‘11명 이상 21명 이하’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≥ 11 ∧ people ≤ 21

/-- 제14조제5항. 의무자조금관리위원회의 구성 등 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes14p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제15조제1항. 의무자조금관리위원회 위원장의 해임 중 ‘4분의 1 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제15조제2항. 의무자조금관리위원회 위원장의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제5항. 의무자조금의 운용 및 관리 중 ‘10분의 2 이하’. -/
abbrev ratio17p5 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≤ 2 * base

/-- 제21조제1항. 의무자조금의 폐지 중 ‘10분의 1 이상’. -/
abbrev ratio21p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제21조제2항. 의무자조금의 폐지 중 ‘10일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조제3항. 의무자조금의 폐지 중 ‘60일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제21조제4항. 의무자조금의 폐지 중 ‘2분의 1 이상’. -/
abbrev ratio21p4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제21조제5항. 의무자조금의 폐지 중 ‘10일 이내’. -/
abbrev bound21p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조의2제1항. 생산ㆍ유통 자율조절 중 ‘3분의 2 이상’. -/
abbrev ratio21s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조. 임의자조금의 설치 중 ‘100분의 10 이상’. -/
abbrev ratio22 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제25조제1항. 임의자조금위원회의 구성 및 운영 중 ‘15명 이하’. -/
abbrev bound25p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제25조제5항. 임의자조금위원회의 구성 및 운영 중 ‘3분의 2 이상’. -/
abbrev ratio25p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제25조제5항. 임의자조금위원회의 구성 및 운영 중 ‘3분의 2 이상’. -/
abbrev ratio25p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제25조제5항. 임의자조금위원회의 구성 및 운영 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes25p5 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제27조제1항. 임의자조금의 폐지 중 ‘100분의 5 이상’. -/
abbrev ratio27p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제28조제1항. 통계 및 통계자료의 작성ㆍ관리 등 중 ‘매년’의 주기. -/
abbrev annual28p1 (years : Nat) : Prop :=
  years = 1

/-- 제28조제2항. 통계 및 통계자료의 작성ㆍ관리 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 자조금 운용 평가 중 ‘2년마다’. -/
abbrev cycle31p1 (years : Nat) : Prop :=
  years = 2

/-- 제31조제2항. 자조금 운용 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조. 벌칙 중 ‘3년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제37조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7

/-- 제37조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.FarmCheckoff
