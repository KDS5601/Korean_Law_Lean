import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대규모유통업에서의 거래 공정화에 관한 법률 -/

namespace KoreanLaw.LargeRetail

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대규모유통업자» : LegalTerm .largeRetail :=
  ⟨"대규모유통업자", "제2조제1호", "“대규모유통업자”란 소비자가 사용하는 상품을 다수의 사업자로부터 납품받아 판매하는 자(「가맹사업거래의 공정화에 관한 법률」 제2조제2호의 “가맹본부”를 포함한다) 중 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 직전 사업연도의 소매업종 매출액(기업회계기준상 순액법에 의하여 수익을 인식하는 사업자의 경우에는 총매출액을 말하며, 가맹본부의 경우 소매업종 매출액과 가맹점사업자에게 판매한 상품매출액을 합산한 금액을 말한다. 다만, 직전 사업연도의 사업기간이 1년 미만인 경우에는 그 기간 동안의 매출액을 12개월로 환산한 금액으로 한다. 이하 같다)이 1천억원 이상인 자\n나. 매장면적(매장의 바닥면적에 100분의 95를 곱하여 산출된 면적을 말한다. 이하 같다)의 합계가 3천제곱미터 이상인 점포를 소매업에 사용하는 자"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«납품업자» : LegalTerm .largeRetail :=
  ⟨"납품업자", "제2조제2호", "“납품업자”란 거래형태에 상관없이 대규모유통업자가 판매할 상품을 대규모유통업자에게 공급(대규모유통업자가 판매한 상품을 소비자에게 직접 공급하는 경우를 포함한다)하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«매장임차인» : LegalTerm .largeRetail :=
  ⟨"매장임차인", "제2조제3호", "“매장임차인”이란 대규모유통업자로부터 매장의 일부를 임차하여 소비자가 사용하는 상품의 판매에 사용하고 그 대가를 대규모유통업자에게 지급하는 형태의 거래를 하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«직매입거래» : LegalTerm .largeRetail :=
  ⟨"직매입거래", "제2조제4호", "“직매입거래”란 대규모유통업자가 매입한 상품 중 판매되지 아니한 상품에 대한 판매책임을 부담하고 납품업자로부터 상품을 매입하는 형태의 거래를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«특약매입거래» : LegalTerm .largeRetail :=
  ⟨"특약매입거래", "제2조제5호", "“특약매입거래”란 대규모유통업자가 매입한 상품 중 판매되지 아니한 상품을 반품할 수 있는 조건으로 납품업자로부터 상품을 외상 매입하고 상품판매 후 일정률이나 일정액의 판매수익을 공제한 상품판매대금을 납품업자에게 지급하는 형태의 거래를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«위ㆍ수탁거래» : LegalTerm .largeRetail :=
  ⟨"위ㆍ수탁거래", "제2조제6호", "“위ㆍ수탁거래”란 대규모유통업자가 납품업자가 납품한 상품을 자기 명의로 판매하고 상품판매 후 일정률이나 일정액의 수수료를 공제한 상품판매대금을 납품업자에게 지급하는 형태의 거래를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«반품» : LegalTerm .largeRetail :=
  ⟨"반품", "제2조제7호", "“반품”이란 대규모유통업자가 납품받은 상품을 되돌려 주거나 납품업자의 다른 상품과 바꾸는 등 형식에 상관없이 납품받은 상품을 납품업자에게 실질적으로 되돌려 주는 모든 행위를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«판매촉진행사» : LegalTerm .largeRetail :=
  ⟨"판매촉진행사", "제2조제8호", "“판매촉진행사”란 명칭이나 형식에 상관없이 상품에 대한 수요를 늘려 판매를 증진시킬 목적으로 행하는 모든 행사 또는 활동을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«판매장려금» : LegalTerm .largeRetail :=
  ⟨"판매장려금", "제2조제9호", "“판매장려금”이란 명칭에 상관없이 직매입거래에서 상품의 판매촉진을 위하여 연간거래 기본계약에 명시된 조건에 따라 납품업자가 대규모유통업자에게 지급하는 경제적 이익을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«신선농ㆍ수ㆍ축산물» : LegalTerm .largeRetail :=
  ⟨"신선농ㆍ수ㆍ축산물", "제2조제10호", "“신선농ㆍ수ㆍ축산물”이란 시간이 지남에 따라 부패하기 쉬운 특성을 지닌 신선상태의 농산물ㆍ수산물ㆍ축산물로서 건조ㆍ염장 등 가공을 하지 아니한 것을 말한다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«대규모유통업거래 분쟁조정협의회» : Institution .largeRetail :=
  ⟨"대규모유통업거래 분쟁조정협의회", "제20조제1항", .required, "대규모유통업자와 납품업자등 사이의 분쟁을 조정하기 위하여 「독점규제 및 공정거래에 관한 법률」 제72조제1항에 따른 한국공정거래조정원(이하 이 조에서 “조정원”이라 한다)에 대규모유통업거래 분쟁조정협의회(이하 “협의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조. 제1호의 대규모유통업자 요건. 직전 사업연도 환산 매출액(원)과 소매점 바닥면적 합계(㎡). -/
abbrev largeRetailer (sellsFromMultipleSuppliers : Prop) (annualSales floorArea : Nat) : Prop :=
  sellsFromMultipleSuppliers ∧ (100000000000 ≤ annualSales ∨ 3000 * 100 ≤ 95 * floorArea)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2. 대규모유통업자의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제1항. 적용제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제5항. 서면의 교부 및 서류의 보존 등 중 ‘15일 이내’. -/
abbrev bound6p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제8조제1항. 상품판매대금 등의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제1항. 상품판매대금 등의 지급 중 ‘40일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 40

/-- 제8조제2항. 상품판매대금 등의 지급 중 ‘60일 이내’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제8조제3항. 상품판매대금 등의 지급 중 ‘100분의 40 이내’. -/
abbrev ratio8p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 40 * base

/-- 제14조제1항. 경영정보 제공 요구 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 매장 설비비용의 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 매장 설비비용의 보상 중 ‘1년 미만’. -/
abbrev bound16 (years : Nat) : Prop :=
  years < 1

/-- 제17조. 불이익 제공행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제18조. 보복조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제4항. 분쟁조정협의회의 설치 및 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제6항. 조정의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제5항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제6항. 조정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의3제1항. 포상금의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의3제3항. 포상금의 환수 중 ‘30일 이내’. -/
abbrev bound29s3p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제2항. 시정권고 중 ‘10일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제34조의2제3항. 동의의결 중 각 호의 결합(모두). -/
abbrev allItems34s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제34조의4제1항. 이행강제금 중 ‘200만원 이하’(원 단위). -/
abbrev amount34s4p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제37조제4항. 관계 행정기관의 장의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation37p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제39조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound39p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제3항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 ‘1억원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제41조제1항. 과태료 중 ‘2억원 이하’(원 단위). -/
abbrev amount41p1n2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제41조제2항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p2n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제3항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p3n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount41p3n3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제41조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount41p5 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.LargeRetail
