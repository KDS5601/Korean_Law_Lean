import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부가가치세법 -/

namespace KoreanLaw.ValueAddedTax

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재화» : LegalTerm .valueAddedTax :=
  ⟨"재화", "제2조제1호", "“재화”란 재산 가치가 있는 물건 및 권리를 말한다. 물건과 권리의 범위에 관하여 필요한 사항은 대통령령으로 정한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«용역» : LegalTerm .valueAddedTax :=
  ⟨"용역", "제2조제2호", "“용역”이란 재화 외에 재산 가치가 있는 모든 역무(役務)와 그 밖의 행위를 말한다. 용역의 범위에 관하여 필요한 사항은 대통령령으로 정한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .valueAddedTax :=
  ⟨"사업자", "제2조제3호", "“사업자”란 사업 목적이 영리이든 비영리이든 관계없이 사업상 독립적으로 재화 또는 용역을 공급하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«간이과세자» : LegalTerm .valueAddedTax :=
  ⟨"간이과세자", "제2조제4호", "“간이과세자”(簡易課稅者)란 제61조제1항에 따라 직전 연도의 재화와 용역의 공급에 대한 대가(부가가치세가 포함된 대가를 말한다. 이하 “공급대가”라 한다)의 합계액이 대통령령으로 정하는 금액에 미달하는 사업자로서, 제7장에 따라 간편한 절차로 부가가치세를 신고ㆍ납부하는 개인사업자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«일반과세자» : LegalTerm .valueAddedTax :=
  ⟨"일반과세자", "제2조제5호", "“일반과세자”란 간이과세자가 아닌 사업자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«과세사업» : LegalTerm .valueAddedTax :=
  ⟨"과세사업", "제2조제6호", "“과세사업”이란 부가가치세가 과세되는 재화 또는 용역을 공급하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«면세사업» : LegalTerm .valueAddedTax :=
  ⟨"면세사업", "제2조제7호", "“면세사업”이란 부가가치세가 면제되는 재화 또는 용역을 공급하는 사업을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«비거주자» : LegalTerm .valueAddedTax :=
  ⟨"비거주자", "제2조제8호", "“비거주자”란 「소득세법」 제1조의2제1항제2호에 따른 비거주자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«외국법인» : LegalTerm .valueAddedTax :=
  ⟨"외국법인", "제2조제9호", "“외국법인”이란 「법인세법」 제2조제3호에 따른 외국법인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 사업장별 등록 신청 시기. 신규 개업 전 신청과 개업일부터 20일 이내의 신청을 구분한다. -/
abbrev registration (beforeOpening : Bool) (newBusiness : Prop) (daysAfter : Nat) : Prop :=
  if beforeOpening then newBusiness else daysAfter ≤ 20

/-- 제30조. 일반 세율을 백분율로 표시한다. 영세율 적용은 별도다. -/
abbrev ordinaryRate (percent : Nat) : Prop :=
  percent = 10

/-- 제5조제1항. 통상 과세기간의 기수. 간이과세자는 연간 한 기, 일반과세자는
반기별 한 기로 한다. 신규 개업·폐업 등은 별도로 판단한다. -/
def taxablePeriod (simplified : Bool) (month : Nat) : Option Nat :=
  if month = 0 ∨ 12 < month then none
  else if simplified ∨ month ≤ 6 then some 1 else some 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제3항. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조의2제1항. 신탁 관련 제2차 납세의무 및 물적납세의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제1항. 사업자등록 중 ‘20일 이내’. -/
abbrev bound8p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제8조제5항. 사업자등록 중 ‘20일 이내’. -/
abbrev bound8p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제8조제9항. 사업자등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 재화 공급의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 재화 공급의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제9항. 재화 공급의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 용역의 공급 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조. 재화의 수입 중 각 호의 결합(어느 하나). -/
abbrev anyItem13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 부수 재화 및 부수 용역의 공급 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 부수 재화 및 부수 용역의 공급 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 용역의 공급시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 재화 및 용역의 공급시기의 특례 중 ‘7일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제17조제3항. 재화 및 용역의 공급시기의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제3항제1호. 재화 및 용역의 공급시기의 특례 중 ‘30일 이내’. -/
abbrev bound17p3i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제3항제2호. 재화 및 용역의 공급시기의 특례 중 ‘30일 이내’. -/
abbrev bound17p3i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조제1항. 용역의 공급장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 외화 획득 재화 또는 용역의 공급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제4항. 과세표준 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제9항제2호. 과세표준 중 ‘100분의 30 이상’. -/
abbrev ratio29p9i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제29조제10항. 과세표준 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제3항. 세금계산서 발급시기 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 수입세금계산서 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 영수증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제1항제8호. 공제하지 아니하는 매입세액 중 ‘20일 이내’. -/
abbrev bound39p1i8 (days : Nat) : Prop :=
  days ≤ 20

/-- 제42조제1항. 면세농산물등 의제매입세액 공제특례 중 ‘2억원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제46조제3항. 신용카드 등의 사용에 따른 세액공제 등 중 각 호의 결합(모두). -/
abbrev allItems46p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제48조제1항. 예정신고와 납부 중 ‘25일 이내’. -/
abbrev bound48p1 (days : Nat) : Prop :=
  days ≤ 25

/-- 제48조제3항. 예정신고와 납부 중 ‘1천원 미만’(원 단위). -/
abbrev amount48p3 (won : Nat) : Prop :=
  won < 1000

/-- 제48조제3항제1호. 예정신고와 납부 중 ‘50만원 미만’(원 단위). -/
abbrev amount48p3i1 (won : Nat) : Prop :=
  won < 500000

/-- 제52조제1항. 대리납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항. 국외사업자의 용역등 공급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조의2제1항. 전자적 용역을 공급하는 국외사업자의 사업자등록 및 납부 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조의2제1항. 전자적 용역을 공급하는 국외사업자의 사업자등록 및 납부 등에 관한 특례 중 ‘20일 이내’. -/
abbrev bound53s2p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제53조의2제2항. 전자적 용역을 공급하는 국외사업자의 사업자등록 및 납부 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조의2제2항. 전자적 용역을 공급하는 국외사업자의 사업자등록 및 납부 등에 관한 특례 중 ‘20일 이내’. -/
abbrev bound53s2p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제53조의2제8항. 전자적 용역을 공급하는 국외사업자의 사업자등록 및 납부 등에 관한 특례 중 ‘60일 이내’. -/
abbrev bound53s2p8 (days : Nat) : Prop :=
  days ≤ 60

/-- 제54조제5항. 세금계산서합계표의 제출 중 ‘25일 이내’. -/
abbrev bound54p5 (days : Nat) : Prop :=
  days ≤ 25

/-- 제57조제1항. 결정과 경정 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조의2제1항. 수시부과의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조제1항. 환급 중 ‘30일 이내’. -/
abbrev bound59p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제59조제1항. 환급 중 ‘15일 이내’. -/
abbrev bound59p1n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제59조제2항. 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제60조제2항. 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조제3항. 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제60조제5항. 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제6항. 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제7항. 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조제2항. 간이과세의 적용 범위 중 ‘1개월 미만’. -/
abbrev bound61p2 (months : Nat) : Prop :=
  months < 1

/-- 제66조제1항. 예정부과와 납부 중 ‘25일 이내’. -/
abbrev bound66p1 (days : Nat) : Prop :=
  days ≤ 25

/-- 제66조제1항제1호. 예정부과와 납부 중 ‘50만원 미만’(원 단위). -/
abbrev amount66p1i1 (won : Nat) : Prop :=
  won < 500000

/-- 제68조의2제2항. 간이과세자에 대한 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조의2제3항. 간이과세자에 대한 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조제3항. 간이과세자에 대한 납부의무의 면제 중 ‘1개월 미만’. -/
abbrev bound69p3 (months : Nat) : Prop :=
  months < 1

/-- 제73조제1항. 납세관리인 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제1항제2호. 납세관리인 중 ‘6개월 이상’. -/
abbrev bound73p1i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제75조제1항. 자료제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제76조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount76p1 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.ValueAddedTax
