import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 택시운송사업의 발전에 관한 법률 -/

namespace KoreanLaw.TaxiDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«택시운송사업» : LegalTerm .taxiDevelopment :=
  ⟨"택시운송사업", "제2조제1호", "“택시운송사업”이란 「여객자동차 운수사업법」 제3조제1항제2호에 따른 구역(區域) 여객자동차운송사업 중 다음 각 목의 여객자동차운송사업을 말한다.\n가. 일반택시운송사업: 운행계통을 정하지 아니하고 국토교통부령으로 정하는 사업구역에서 1개의 운송계약에 따라 국토교통부령으로 정하는 자동차를 사용하여 여객을 운송하는 사업\n나. 개인택시운송사업: 운행계통을 정하지 아니하고 국토교통부령으로 정하는 사업구역에서 1개의 운송계약에 따라 국토교통부령으로 정하는 자동차 1대를 사업자가 직접 운전(사업자의 질병 등 국토교통부령으로 정하는 사유가 있는 경우는 제외한다)하여 여객을 운송하는 사업"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«택시운송사업면허» : LegalTerm .taxiDevelopment :=
  ⟨"택시운송사업면허", "제2조제2호", "“택시운송사업면허”란 택시운송사업을 경영하기 위하여 「여객자동차 운수사업법」 제4조제1항에 따라 받은 면허를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«택시운송사업자» : LegalTerm .taxiDevelopment :=
  ⟨"택시운송사업자", "제2조제3호", "“택시운송사업자”란 택시운송사업면허를 받아 택시운송사업을 경영하는 자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«택시운수종사자» : LegalTerm .taxiDevelopment :=
  ⟨"택시운수종사자", "제2조제4호", "“택시운수종사자”란 「여객자동차 운수사업법」 제24조에 따른 운전업무 종사자격을 갖추고 택시운송사업의 운전업무에 종사하는 사람을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«택시운수종사자단체» : LegalTerm .taxiDevelopment :=
  ⟨"택시운수종사자단체", "제2조제4호의2", "“택시운수종사자단체”란 택시운수종사자가 조직하는 단체로서 대통령령으로 정하는 바에 따라 등록한 단체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«택시공영차고지» : LegalTerm .taxiDevelopment :=
  ⟨"택시공영차고지", "제2조제5호", "“택시공영차고지”란 택시운송사업에 제공되는 차고지(車庫地)로서 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)이 설치한 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«택시공동차고지» : LegalTerm .taxiDevelopment :=
  ⟨"택시공동차고지", "제2조제6호", "“택시공동차고지”란 택시운송사업에 제공되는 차고지로서 2인 이상의 일반택시운송사업자가 공동으로 설치 또는 임차하거나 「여객자동차 운수사업법」 제53조에 따른 조합 또는 같은 법 제59조에 따른 연합회가 설치 또는 임차한 차고지를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«택시정책위원회» : Institution .taxiDevelopment :=
  ⟨"택시정책위원회", "제5조제1항", .optional, "국토교통부장관은 택시운송사업에 관한 중요 정책 등에 관한 사항을 심의하기 위하여 필요한 경우 택시정책위원회(이하 “위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«감차위원회» : Institution .taxiDevelopment :=
  ⟨"감차위원회", "제11조제1항", .required, "제10조제1항제3호의 사업구역을 관할하는 시ㆍ도지사는 소속 시장ㆍ군수의 의견을 들어 다음 각 호의 사항을 포함한 사업구역별 감차계획을 수립하고 시행하여야 한다. 이 경우 시ㆍ도지사와 소속 시장ㆍ군수는 택시운송사업자의 감차보상금 산정 등 감차에 관한 사항을 심의하기 위하여 대통령령으로 정하는 바에 따라 소속 공무원, 택시운송사업자, 전문가 등으로 구성된 감차위원회를 둔다.\n1. 과잉 공급 규모\n2. 연도별 감차 규모\n3. 감차보상금의 수준\n4. 연도별 감차소요 금액\n5. 연도별 감차재원 규모\n6. 그 밖에 감차계획에 관하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제11조제2항. 2009년 11월 28일 이후 면허 개인택시의 감차보상 포함과 감차위원회의 세부사항 결정. -/
abbrev compensation (individualTaxi licensedFromNov282009 included committeeDeterminesDetails :
    Prop) : Prop :=
  (individualTaxi ∧ licensedFromNov282009 → included) ∧ committeeDeterminesDetails

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제6호. ‘택시공동차고지’의 정의 중 ‘2인 이상’. -/
abbrev bound2i6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제5조제3항. 택시정책위원회 중 ‘10명 이내’. -/
abbrev bound5p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제6조제2항. 택시운송사업 발전 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 재정 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제7조제2항. 재정 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 사업구역별 택시 총량의 산정 등 중 ‘5년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 5

/-- 제11조의2제1항. 택시운수종사자 소정근로시간 등의 산정 특례 중 ‘40시간 이상’. -/
abbrev bound11s2p1 (hours : Nat) : Prop :=
  hours ≥ 40

/-- 제12조제4항. 운송비용 전가 금지 등 중 ‘2회 이상’. -/
abbrev bound12p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제13조제3항. 택시 운행정보의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제3항. 택시 운행정보의 관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제1항. 택시운수종사자의 준수사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제2항. 택시운수종사자의 준수사항 등 중 ‘6개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항. 택시운송사업면허의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조제1항. 택시운송사업면허의 취소 등 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 과태료 중 ‘1백만원 이하’(원 단위). -/
abbrev amount23p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.TaxiDevelopment
