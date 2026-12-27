import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 상속세 및 증여세법 -/

namespace KoreanLaw.InheritanceTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«상속» : LegalTerm .inheritanceTax :=
  ⟨"상속", "제2조제1호", "“상속”이란 「민법」 제5편에 따른 상속을 말하며, 다음 각 목의 것을 포함한다.\n가. 유증(遺贈)\n나. 「민법」 제562조에 따른 증여자의 사망으로 인하여 효력이 생길 증여(상속개시일 전 10년 이내에 피상속인이 상속인에게 진 증여채무 및 상속개시일 전 5년 이내에 피상속인이 상속인이 아닌 자에게 진 증여채무의 이행 중에 증여자가 사망한 경우의 그 증여를 포함한다. 이하 “사인증여”(死因贈與)라 한다)\n다. 「민법」 제1057조의2에 따른 피상속인과 생계를 같이 하고 있던 자, 피상속인의 요양간호를 한 자 및 그 밖에 피상속인과 특별한 연고가 있던 자(이하 “특별연고자”라 한다)에 대한 상속재산의 분여(分與)\n라. 「신탁법」 제59조에 따른 유언대용신탁(이하 “유언대용신탁”이라 한다)\n마. 「신탁법」 제60조에 따른 수익자연속신탁(이하 “수익자연속신탁”이라 한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«상속개시일» : LegalTerm .inheritanceTax :=
  ⟨"상속개시일", "제2조제2호", "“상속개시일”이란 피상속인이 사망한 날을 말한다. 다만, 피상속인의 실종선고로 인하여 상속이 개시되는 경우에는 실종선고일을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«상속재산» : LegalTerm .inheritanceTax :=
  ⟨"상속재산", "제2조제3호", "“상속재산”이란 피상속인에게 귀속되는 모든 재산을 말하며, 다음 각 목의 물건과 권리를 포함한다. 다만, 피상속인의 일신(一身)에 전속(專屬)하는 것으로서 피상속인의 사망으로 인하여 소멸되는 것은 제외한다.\n가. 금전으로 환산할 수 있는 경제적 가치가 있는 모든 물건\n나. 재산적 가치가 있는 법률상 또는 사실상의 모든 권리"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«상속인» : LegalTerm .inheritanceTax :=
  ⟨"상속인", "제2조제4호", "“상속인”이란 「민법」 제1000조, 제1001조, 제1003조 및 제1004조에 따른 상속인을 말하며, 같은 법 제1019조제1항에 따라 상속을 포기한 사람 및 특별연고자를 포함한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수유자» : LegalTerm .inheritanceTax :=
  ⟨"수유자", "제2조제5호", "“수유자”(受遺者)란 다음 각 목에 해당하는 자를 말한다.\n가. 유증을 받은 자\n나. 사인증여에 의하여 재산을 취득한 자\n다. 유언대용신탁 및 수익자연속신탁에 의하여 신탁의 수익권을 취득한 자"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«증여» : LegalTerm .inheritanceTax :=
  ⟨"증여", "제2조제6호", "“증여”란 그 행위 또는 거래의 명칭ㆍ형식ㆍ목적 등과 관계없이 직접 또는 간접적인 방법으로 타인에게 무상으로 유형ㆍ무형의 재산 또는 이익을 이전(移轉)(현저히 낮은 대가를 받고 이전하는 경우를 포함한다)하거나 타인의 재산가치를 증가시키는 것을 말한다. 다만, 유증, 사인증여, 유언대용신탁 및 수익자연속신탁은 제외한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«증여재산» : LegalTerm .inheritanceTax :=
  ⟨"증여재산", "제2조제7호", "“증여재산”이란 증여로 인하여 수증자에게 귀속되는 모든 재산 또는 이익을 말하며, 다음 각 목의 물건, 권리 및 이익을 포함한다.\n가. 금전으로 환산할 수 있는 경제적 가치가 있는 모든 물건\n나. 재산적 가치가 있는 법률상 또는 사실상의 모든 권리\n다. 금전으로 환산할 수 있는 모든 경제적 이익"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«거주자» : LegalTerm .inheritanceTax :=
  ⟨"거주자", "제2조제8호", "“거주자”란 국내에 주소를 두거나 183일 이상 거소(居所)를 둔 사람을 말하며, “비거주자”란 거주자가 아닌 사람을 말한다. 이 경우 주소와 거소의 정의 및 거주자와 비거주자의 판정 등에 필요한 사항은 대통령령으로 정한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«비거주자» : LegalTerm .inheritanceTax :=
  ⟨"비거주자", "제2조제8호", "“거주자”란 국내에 주소를 두거나 183일 이상 거소(居所)를 둔 사람을 말하며, “비거주자”란 거주자가 아닌 사람을 말한다. 이 경우 주소와 거소의 정의 및 거주자와 비거주자의 판정 등에 필요한 사항은 대통령령으로 정한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«수증자» : LegalTerm .inheritanceTax :=
  ⟨"수증자", "제2조제9호", "“수증자”(受贈者)란 증여재산을 받은 거주자(본점이나 주된 사무소의 소재지가 국내에 있는 비영리법인을 포함한다) 또는 비거주자(본점이나 주된 사무소의 소재지가 외국에 있는 비영리법인을 포함한다)를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«특수관계인» : LegalTerm .inheritanceTax :=
  ⟨"특수관계인", "제2조제10호", "“특수관계인”이란 본인과 친족관계, 경제적 연관관계 또는 경영지배관계 등 대통령령으로 정하는 관계에 있는 자를 말한다. 이 경우 본인도 특수관계인의 특수관계인으로 본다."⟩

/-- 제45조의2제6항. 정의 선언. -/
def «정의».«조세» : LegalTerm .inheritanceTax :=
  ⟨"조세", "제45조의2제6항", "제1항제1호 및 제3항에서 “조세”란 「국세기본법」 제2조제1호 및 제7호에 규정된 국세 및 지방세와 「관세법」에 규정된 관세를 말한다."⟩

/-- 제61조제2항. 정의 선언. -/
def «정의».«배율방법» : LegalTerm .inheritanceTax :=
  ⟨"배율방법", "제61조제2항", "제1항제1호 단서에서 “배율방법”이란 개별공시지가에 대통령령으로 정하는 배율을 곱하여 계산한 금액에 의하여 계산하는 방법을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제70조제2항. 연부연납 허가가 없는 경우 분할납부의 금액 요건과 납부기한 경과 후의 기간. -/
abbrev installment (won : Nat) (annualPlan withinTwoMonths : Prop) : Prop :=
  10_000_000 < won ∧ ¬annualPlan ∧ withinTwoMonths

/-- 제26조. 제25조의 상속세 과세표준(원)을 입력한다. 각 구간의 산출세액을
세액공제 및 끝수 처리 전의 0.01원 단위로 반환한다. -/
def inheritanceTax100 (base : Nat) : Nat :=
  if base ≤ 100_000_000 then base * 10
  else if base ≤ 500_000_000 then 10_000_000 * 100 + (base - 100_000_000) * 20
  else if base ≤ 1_000_000_000 then 90_000_000 * 100 + (base - 500_000_000) * 30
  else if base ≤ 3_000_000_000 then 240_000_000 * 100 + (base - 1_000_000_000) * 40
  else 1_040_000_000 * 100 + (base - 3_000_000_000) * 50

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제8호. ‘거주자’의 정의 중 ‘183일 이상’. -/
abbrev bound2i8 (days : Nat) : Prop :=
  days ≥ 183

/-- 제4조제1항. 증여세 과세대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제4조제4항. 증여세 과세대상 중 ‘3개월 이내’. -/
abbrev bound4p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제4조의2제6항. 증여세 납부의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제8항. 증여세 납부의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 과세 관할 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제1항제1호. 상속세 과세가액 중 ‘10년 이내’. -/
abbrev bound13p1i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제13조제1항제2호. 상속세 과세가액 중 ‘5년 이내’. -/
abbrev bound13p1i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제14조제1항제3호. 상속재산의 가액에서 빼는 공과금 등 중 ‘10년 이내’. -/
abbrev bound14p1i3 (years : Nat) : Prop :=
  years ≤ 10

/-- 제14조제1항제3호. 상속재산의 가액에서 빼는 공과금 등 중 ‘5년 이내’. -/
abbrev bound14p1i3n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제15조제1항. 상속개시일 전 처분재산 등의 상속 추정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항제1호. 상속개시일 전 처분재산 등의 상속 추정 등 중 ‘1년 이내’. -/
abbrev bound15p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제1항제1호. 상속개시일 전 처분재산 등의 상속 추정 등 중 ‘2년 이내’. -/
abbrev bound15p1i1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제1항제1호. 상속개시일 전 처분재산 등의 상속 추정 등 중 ‘2억원 이상’(원 단위). -/
abbrev amount15p1i1 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제15조제1항제1호. 상속개시일 전 처분재산 등의 상속 추정 등 중 ‘5억원 이상’(원 단위). -/
abbrev amount15p1i1n2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제15조제1항제2호. 상속개시일 전 처분재산 등의 상속 추정 등 중 ‘1년 이내’. -/
abbrev bound15p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제1항제2호. 상속개시일 전 처분재산 등의 상속 추정 등 중 ‘2년 이내’. -/
abbrev bound15p1i2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제15조제1항제2호. 상속개시일 전 처분재산 등의 상속 추정 등 중 ‘2억원 이상’(원 단위). -/
abbrev amount15p1i2 (won : Nat) : Prop :=
  won ≥ 200000000

/-- 제15조제1항제2호. 상속개시일 전 처분재산 등의 상속 추정 등 중 ‘5억원 이상’(원 단위). -/
abbrev amount15p1i2n2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제16조제3항. 공익법인등에 출연한 재산에 대한 상속세 과세가액 불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항제2호. 공익법인등에 출연한 재산에 대한 상속세 과세가액 불산입 중 ‘3개월 이내’. -/
abbrev bound16p3i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제16조제3항제2호. 공익법인등에 출연한 재산에 대한 상속세 과세가액 불산입 중 ‘2년 이내’. -/
abbrev bound16p3i2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제3항제2호. 공익법인등에 출연한 재산에 대한 상속세 과세가액 불산입 중 ‘3년 이내’. -/
abbrev bound16p3i2n3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제4항. 공익법인등에 출연한 재산에 대한 상속세 과세가액 불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제4항제2호. 공익법인등에 출연한 재산에 대한 상속세 과세가액 불산입 중 ‘3년 이내’. -/
abbrev bound16p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제18조의2제1항. 가업상속공제 중 ‘10년 이상’. -/
abbrev bound18s2p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제18조의2제1항제1호. 가업상속공제 중 ‘10년 이상 20년 미만’. -/
abbrev bound18s2p1i1 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 20

/-- 제18조의2제1항제2호. 가업상속공제 중 ‘20년 이상 30년 미만’. -/
abbrev bound18s2p1i2 (years : Nat) : Prop :=
  years ≥ 20 ∧ years < 30

/-- 제18조의2제1항제3호. 가업상속공제 중 ‘30년 이상’. -/
abbrev bound18s2p1i3 (years : Nat) : Prop :=
  years ≥ 30

/-- 제18조의2제5항. 가업상속공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의2제5항. 가업상속공제 중 ‘5년 이내’. -/
abbrev bound18s2p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조의2제5항제1호. 가업상속공제 중 ‘100분의 40 이상’. -/
abbrev ratio18s2p5i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제18조의2제8항. 가업상속공제 중 ‘10년 이내’. -/
abbrev bound18s2p8 (years : Nat) : Prop :=
  years ≤ 10

/-- 제18조의2제8항. 가업상속공제 중 ‘5년 이내’. -/
abbrev bound18s2p8n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조의2제9항. 가업상속공제 중 ‘6개월 이내’. -/
abbrev bound18s2p9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조의3제4항. 영농상속공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의3제4항. 영농상속공제 중 ‘5년 이내’. -/
abbrev bound18s3p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제18조의3제7항. 영농상속공제 중 ‘6개월 이내’. -/
abbrev bound18s3p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제4항. 배우자 상속공제 중 ‘5억원 미만’(원 단위). -/
abbrev amount19p4 (won : Nat) : Prop :=
  won < 500000000

/-- 제20조제1항. 그 밖의 인적공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항제3호. 그 밖의 인적공제 중 ‘65세 이상’. -/
abbrev bound20p1i3 (age : Nat) : Prop :=
  age ≥ 65

/-- 제20조제3항. 그 밖의 인적공제 중 ‘1년 미만’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years < 1

/-- 제22조제1항제2호. 금융재산 상속공제 중 ‘2천만원 이하’(원 단위). -/
abbrev amount22p1i2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제23조의2제1항. 동거주택 상속공제 중 각 호의 결합(모두). -/
abbrev allItems23s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제23조의2제1항제1호. 동거주택 상속공제 중 ‘10년 이상’. -/
abbrev bound23s2p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제23조의2제1항제2호. 동거주택 상속공제 중 ‘10년 이상’. -/
abbrev bound23s2p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제24조. 공제 적용의 한도 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조제2항. 상속세의 과세표준 및 과세최저한 중 ‘50만원 미만’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won < 500000

/-- 제26조. 상속세 세율 중 ‘1억원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제26조. 상속세 세율 중 ‘5억원 이하’(원 단위). -/
abbrev amount26n2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제26조. 상속세 세율 중 ‘5억원 초과’(원 단위). -/
abbrev amount26n3 (won : Nat) : Prop :=
  won > 500000000

/-- 제26조. 상속세 세율 중 ‘10억원 이하’(원 단위). -/
abbrev amount26n4 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제26조. 상속세 세율 중 ‘10억원 초과’(원 단위). -/
abbrev amount26n5 (won : Nat) : Prop :=
  won > 1000000000

/-- 제26조. 상속세 세율 중 ‘30억원 이하’(원 단위). -/
abbrev amount26n6 (won : Nat) : Prop :=
  won ≤ 3000000000

/-- 제26조. 상속세 세율 중 ‘30억원 초과’(원 단위). -/
abbrev amount26n7 (won : Nat) : Prop :=
  won > 3000000000

/-- 제28조제1항. 증여세액 공제 중 ‘5억원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제30조제1항. 단기 재상속에 대한 세액공제 중 ‘10년 이내’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘1년 이내’. -/
abbrev bound30p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘2년 이내’. -/
abbrev bound30p2i2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘3년 이내’. -/
abbrev bound30p2i2n3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘4년 이내’. -/
abbrev bound30p2i2n4 (years : Nat) : Prop :=
  years ≤ 4

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘5년 이내’. -/
abbrev bound30p2i2n5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘6년 이내’. -/
abbrev bound30p2i2n6 (years : Nat) : Prop :=
  years ≤ 6

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘7년 이내’. -/
abbrev bound30p2i2n7 (years : Nat) : Prop :=
  years ≤ 7

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘8년 이내’. -/
abbrev bound30p2i2n8 (years : Nat) : Prop :=
  years ≤ 8

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘9년 이내’. -/
abbrev bound30p2i2n9 (years : Nat) : Prop :=
  years ≤ 9

/-- 제30조제2항제2호. 단기 재상속에 대한 세액공제 중 ‘10년 이내’. -/
abbrev bound30p2i2n10 (years : Nat) : Prop :=
  years ≤ 10

/-- 제31조제1항제2호. 증여재산가액 계산의 일반원칙 중 ‘3억원 이상’(원 단위). -/
abbrev amount31p1i2 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제31조제1항제2호. 증여재산가액 계산의 일반원칙 중 ‘100분의 30 이상’. -/
abbrev ratio31p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제31조제1항제3호. 증여재산가액 계산의 일반원칙 중 ‘3억원 이상’(원 단위). -/
abbrev amount31p1i3 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제31조제1항제3호. 증여재산가액 계산의 일반원칙 중 ‘100분의 30 이상’. -/
abbrev ratio31p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제33조제1항. 신탁이익의 증여 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제2항. 합병에 따른 이익의 증여 중 ‘2명 이상’. -/
abbrev bound38p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제39조제1항. 증자에 따른 이익의 증여 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 증자에 따른 이익의 증여 중 ‘2명 이상’. -/
abbrev bound39p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제39조의3제1항. 현물출자에 따른 이익의 증여 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의3제2항. 현물출자에 따른 이익의 증여 중 ‘2명 이상’. -/
abbrev bound39s3p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제40조제1항. 전환사채 등의 주식전환 등에 따른 이익의 증여 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조의3제1항. 주식등의 상장 등에 따른 이익의 증여 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의3제1항. 주식등의 상장 등에 따른 이익의 증여 중 ‘5년 이내’. -/
abbrev bound41s3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조의3제1항제2호. 주식등의 상장 등에 따른 이익의 증여 중 ‘100분의 25 이상’. -/
abbrev ratio41s3p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제41조의3제2항. 주식등의 상장 등에 따른 이익의 증여 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의3제2항제2호. 주식등의 상장 등에 따른 이익의 증여 중 ‘3년 이내’. -/
abbrev bound41s3p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조의3제3항. 주식등의 상장 등에 따른 이익의 증여 중 ‘3개월 이내’. -/
abbrev bound41s3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제41조의3제8항. 주식등의 상장 등에 따른 이익의 증여 중 ‘5년 이내’. -/
abbrev bound41s3p8 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조의4제2항. 금전 무상대출 등에 따른 이익의 증여 중 ‘1년 이상’. -/
abbrev bound41s4p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조의4제2항. 금전 무상대출 등에 따른 이익의 증여 중 ‘매년’의 주기. -/
abbrev annual41s4p2 (years : Nat) : Prop :=
  years = 1

/-- 제41조의5제1항. 합병에 따른 상장 등 이익의 증여 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조의5제1항. 합병에 따른 상장 등 이익의 증여 중 ‘5년 이내’. -/
abbrev bound41s5p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제1항. 재산사용 및 용역제공 등에 따른 이익의 증여 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제2항. 재산사용 및 용역제공 등에 따른 이익의 증여 중 ‘1년 이상’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제42조제2항. 재산사용 및 용역제공 등에 따른 이익의 증여 중 ‘매년’의 주기. -/
abbrev annual42p2 (years : Nat) : Prop :=
  years = 1

/-- 제42조의3제1항. 재산 취득 후 재산가치 증가에 따른 이익의 증여 중 ‘5년 이내’. -/
abbrev bound42s3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조제2항. 증여세 과세특례 중 ‘1년 이내’. -/
abbrev bound43p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조제2항. 배우자 등에게 양도한 재산의 증여 추정 중 ‘3년 이내’. -/
abbrev bound44p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제44조제3항. 배우자 등에게 양도한 재산의 증여 추정 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제45조의4제1항. 특수관계법인으로부터 제공받은 사업기회로 발생한 이익의 증여 의제 중 ‘100분의 30 이상’. -/
abbrev ratio45s4p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제45조의5제1항. 특정법인과의 거래를 통한 이익의 증여 의제 중 ‘100분의 30 이상’. -/
abbrev ratio45s5p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제46조. 비과세되는 증여재산 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제47조제2항. 증여세 과세가액 중 ‘10년 이내’. -/
abbrev bound47p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조제2항. 증여세 과세가액 중 ‘1천만원 이상’(원 단위). -/
abbrev amount47p2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제48조제2항제1호. 공익법인등이 출연받은 재산에 대한 과세가액 불산입등 중 ‘3년 이내’. -/
abbrev bound48p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제2항제1호. 공익법인등이 출연받은 재산에 대한 과세가액 불산입등 중 ‘1년 이내’. -/
abbrev bound48p2i1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조제3항. 공익법인등이 출연받은 재산에 대한 과세가액 불산입등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제8항. 공익법인등이 출연받은 재산에 대한 과세가액 불산입등 중 ‘5명 미만’. -/
abbrev bound48p8 (people : Nat) : Prop :=
  people < 5

/-- 제48조제8항. 공익법인등이 출연받은 재산에 대한 과세가액 불산입등 중 ‘2개월 이내’. -/
abbrev bound48p8n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제48조제11항. 공익법인등이 출연받은 재산에 대한 과세가액 불산입등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p11 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제49조제1항. 공익법인등의 주식등의 보유기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제1항제1호. 공익법인등의 주식등의 보유기준 중 ‘100분의 20 이하’. -/
abbrev ratio49p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제50조제1항. 공익법인등의 세무확인 및 회계감사의무 중 ‘2명 이상’. -/
abbrev bound50p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제50조의2제1항. 공익법인등의 전용계좌 개설ㆍ사용 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조의2제3항. 공익법인등의 전용계좌 개설ㆍ사용 의무 중 ‘3개월 이내’. -/
abbrev bound50s2p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제50조의2제3항. 공익법인등의 전용계좌 개설ㆍ사용 의무 중 ‘5억원 미만’(원 단위). -/
abbrev amount50s2p3 (won : Nat) : Prop :=
  won < 500000000

/-- 제50조의3제1항. 공익법인등의 결산서류등의 공시의무 중 ‘4개월 이내’. -/
abbrev bound50s3p1 (months : Nat) : Prop :=
  months ≤ 4

/-- 제50조의3제2항. 공익법인등의 결산서류등의 공시의무 중 ‘1개월 이내’. -/
abbrev bound50s3p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제52조의2제1항. 장애인이 증여받은 재산의 과세가액 불산입 중 각 호의 결합(모두). -/
abbrev allItems52s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제52조의2제2항. 장애인이 증여받은 재산의 과세가액 불산입 중 각 호의 결합(모두). -/
abbrev allItems52s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제52조의2제4항. 장애인이 증여받은 재산의 과세가액 불산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem52s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제52조의2제4항제1호. 장애인이 증여받은 재산의 과세가액 불산입 중 ‘1개월 이내’. -/
abbrev bound52s2p4i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조. 증여재산 공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조. 증여재산 공제 중 ‘10년 이내’. -/
abbrev bound53 (years : Nat) : Prop :=
  years ≤ 10

/-- 제53조의2제1항. 혼인ㆍ출산 증여재산 공제 중 ‘2년 이내’. -/
abbrev bound53s2p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제53조의2제2항. 혼인ㆍ출산 증여재산 공제 중 ‘2년 이내’. -/
abbrev bound53s2p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제53조의2제5항. 혼인ㆍ출산 증여재산 공제 중 ‘3개월 이내’. -/
abbrev bound53s2p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제53조의2제6항. 혼인ㆍ출산 증여재산 공제 중 ‘2년 이내’. -/
abbrev bound53s2p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제55조제1항. 증여세의 과세표준 및 과세최저한 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제2항. 증여세의 과세표준 및 과세최저한 중 ‘50만원 미만’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won < 500000

/-- 제61조제1항. 부동산 등의 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제61조제1항제2호. 부동산 등의 평가 중 ‘1회 이상’. -/
abbrev bound61p1i2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제61조제1항제2호. 부동산 등의 평가 중 ‘매년’의 주기. -/
abbrev annual61p1i2 (years : Nat) : Prop :=
  years = 1

/-- 제61조제1항제3호. 부동산 등의 평가 중 ‘1회 이상’. -/
abbrev bound61p1i3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제61조제1항제3호. 부동산 등의 평가 중 ‘매년’의 주기. -/
abbrev annual61p1i3 (years : Nat) : Prop :=
  years = 1

/-- 제63조제1항. 유가증권 등의 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제2항. 유가증권 등의 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제3항. 유가증권 등의 평가 중 ‘3년 이내’. -/
abbrev bound63p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조. 저당권 등이 설정된 재산 평가의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제1항. 상속세 과세표준신고 중 ‘6개월 이내’. -/
abbrev bound67p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제67조제5항. 상속세 과세표준신고 중 ‘30일 이내’. -/
abbrev bound67p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제68조제1항. 증여세 과세표준신고 중 ‘3개월 이내’. -/
abbrev bound68p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제70조제1항. 자진납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제70조제2항. 자진납부 중 ‘2개월 이내’. -/
abbrev bound70p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제71조제4항. 연부연납 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조. 연부연납 가산금 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조의2제1항. 가업상속에 대한 상속세의 납부유예 중 각 호의 결합(모두). -/
abbrev allItems72s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제72조의2제3항. 가업상속에 대한 상속세의 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem72s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조의2제3항제1호. 가업상속에 대한 상속세의 납부유예 중 ‘100분의 40 이상’. -/
abbrev ratio72s2p3i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제72조의2제4항. 가업상속에 대한 상속세의 납부유예 중 ‘6개월 이내’. -/
abbrev bound72s2p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제72조의2제5항. 가업상속에 대한 상속세의 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem72s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조의2제6항. 가업상속에 대한 상속세의 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem72s2p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제1항. 물납 중 각 호의 결합(모두). -/
abbrev allItems73p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제73조의2제1항. 문화유산 등에 대한 물납 중 각 호의 결합(모두). -/
abbrev allItems73s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제74조제1항. 지정문화유산 등에 대한 상속세의 징수유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제74조제6항. 지정문화유산 등에 대한 상속세의 징수유예 중 ‘매년’의 주기. -/
abbrev annual74p6 (years : Nat) : Prop :=
  years = 1

/-- 제76조제5항. 결정ㆍ경정 중 ‘30억원 이상’(원 단위). -/
abbrev amount76p5 (won : Nat) : Prop :=
  won ≥ 3000000000

/-- 제77조. 과세표준과 세액의 결정 통지 중 ‘2명 이상’. -/
abbrev bound77 (people : Nat) : Prop :=
  people ≥ 2

/-- 제78조제4항. 가산세 등 중 ‘매년’의 주기. -/
abbrev annual78p4 (years : Nat) : Prop :=
  years = 1

/-- 제78조제5항. 가산세 등 중 ‘100만원 미만’(원 단위). -/
abbrev amount78p5 (won : Nat) : Prop :=
  won < 1000000

/-- 제78조제6항. 가산세 등 중 ‘매년’의 주기. -/
abbrev annual78p6 (years : Nat) : Prop :=
  years = 1

/-- 제78조제9항. 가산세 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조제10항. 가산세 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조제13항. 가산세 등 중 ‘1개월 이내’. -/
abbrev bound78p13 (months : Nat) : Prop :=
  months ≤ 1

/-- 제78조제15항. 가산세 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제1항. 경정 등의 청구 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제1항. 경정 등의 청구 특례 중 ‘6개월 이내’. -/
abbrev bound79p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제79조제2항. 경정 등의 청구 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조제2항. 경정 등의 청구 특례 중 ‘3개월 이내’. -/
abbrev bound79p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제80조제2항. 자료의 제공 중 ‘매년’의 주기. -/
abbrev annual80p2 (years : Nat) : Prop :=
  years = 1

/-- 제82조제1항. 지급명세서 등의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제1항. 금융재산 일괄 조회 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조. 질문ㆍ조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제1항. 납세자별 재산 과세자료의 수집ㆍ관리 중 ‘매년’의 주기. -/
abbrev annual85p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.InheritanceTax
