import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농지법 -/

namespace KoreanLaw.Farmland

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농지» : LegalTerm .farmland :=
  ⟨"농지", "제2조제1호", "“농지”란 다음 각 목의 어느 하나에 해당하는 토지를 말한다.\n가. 전ㆍ답, 과수원, 그 밖에 법적 지목(地目)을 불문하고 실제로 농작물 경작지 또는 대통령령으로 정하는 다년생식물 재배지로 이용되는 토지. 다만, 「초지법」에 따라 조성된 초지 등 대통령령으로 정하는 토지는 제외한다.\n나. 가목의 토지의 개량시설과 가목의 토지에 설치하는 농축산물 생산시설로서 대통령령으로 정하는 시설의 부지\n다. 가목의 토지에 설치하는 농작업(農作業)에 필요한 편의 시설로서 화장실, 주차장 등 대통령령으로 정하는 시설의 부지"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«농업인» : LegalTerm .farmland :=
  ⟨"농업인", "제2조제2호", "“농업인”이란 농업에 종사하는 개인으로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농업법인» : LegalTerm .farmland :=
  ⟨"농업법인", "제2조제3호", "“농업법인”이란 「농어업경영체 육성 및 지원에 관한 법률」 제16조에 따라 설립된 영농조합법인과 같은 법 제19조에 따라 설립되고 업무집행권을 가진 자 중 3분의 1 이상이 농업인인 농업회사법인을 말한다.\n가. 삭제\n나. 삭제"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농업경영» : LegalTerm .farmland :=
  ⟨"농업경영", "제2조제4호", "“농업경영”이란 농업인이나 농업법인이 자기의 계산과 책임으로 농업을 영위하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«자경» : LegalTerm .farmland :=
  ⟨"자경", "제2조제5호", "“자경(自耕)”이란 농업인이 그 소유 농지에서 농작물 경작 또는 다년생식물 재배에 상시 종사하거나 농작업의 2분의 1 이상을 자기의 노동력으로 경작 또는 재배하는 것과 농업법인이 그 소유 농지에서 농작물을 경작하거나 다년생식물을 재배하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«위탁경영» : LegalTerm .farmland :=
  ⟨"위탁경영", "제2조제6호", "“위탁경영”이란 농지 소유자가 타인에게 일정한 보수를 지급하기로 약정하고 농작업의 전부 또는 일부를 위탁하여 행하는 농업경영을 말한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«농지개량» : LegalTerm .farmland :=
  ⟨"농지개량", "제2조제6호의2", "“농지개량”이란 농지의 생산성을 높이기 위하여 농지의 형질을 변경하는 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 농지의 이용가치를 높이기 위하여 농지의 구획을 정리하거나 개량시설을 설치하는 행위\n나. 농지의 토양개량이나 관개, 배수, 농업기계 이용의 개선을 위하여 해당 농지에서 객토ㆍ성토 또는 절토하거나 암석을 채굴하는 행위"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«농지의 전용» : LegalTerm .farmland :=
  ⟨"농지의 전용", "제2조제7호", "“농지의 전용”이란 농지를 농작물의 경작이나 다년생식물의 재배 등 농업생산 또는 농지개량 외의 용도로 사용하는 것을 말한다. 다만, 제1호나목 또는 다목에서 정한 용도로 사용하는 경우에는 전용(轉用)으로 보지 아니한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«주말ㆍ체험영농» : LegalTerm .farmland :=
  ⟨"주말ㆍ체험영농", "제2조제8호", "“주말ㆍ체험영농”이란 농업인이 아닌 개인이 주말 등을 이용하여 취미생활이나 여가활동으로 농작물을 경작하거나 다년생식물을 재배하는 것을 말한다."⟩

/-- 제37조의3제1항. 설치 선언. -/
def «설치».«농지관리위원회» : Institution .farmland :=
  ⟨"농지관리위원회", "제37조의3제1항", .required, "농림축산식품부장관의 다음 각 호의 사항에 대한 자문에 응하게 하기 위하여 농림축산식품부에 농지관리위원회(이하 “위원회”라 한다)를 둔다.\n1. 농지의 이용, 보전 등의 정책 수립에 관한 사항\n2. 제34조에 따른 농지전용허가 및 협의 또는 제35조에 따른 농지전용신고 사항 중 대통령령으로 정하는 규모 이상의 농지전용에 관한 사항\n3. 그 밖에 농림축산식품부장관이 필요하다고 인정하여 위원회에 부치는 사항"⟩

/-- 제44조. 설치 선언. -/
def «설치».«농지위원회» : Institution .farmland :=
  ⟨"농지위원회", "제44조", .qualified, "농지의 취득 및 이용의 효율적인 관리를 위해 시ㆍ구ㆍ읍ㆍ면에 각각 농지위원회를 둔다. 다만, 해당 지역 내의 농지가 농림축산식품부령으로 정하는 면적 이하이거나, 농지위원회의 효율적 운영을 위하여 필요한 경우 시ㆍ군의 조례로 정하는 바에 따라 그 행정구역 안에 권역별로 설치할 수 있다."⟩

/-- 제45조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .farmland :=
  ⟨"분과위원회", "제45조제3항", .optional, "농지위원회의 효율적 운영을 위하여 필요한 경우에는 각 10명 이내의 위원으로 구성되는 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조의2제1항. 제23조제1항제8호는 적용 대상에서 제외한다. -/
def minimumYears (designated : Bool) : Nat := if designated then 5 else 3

/-- 제24조의2제2항. 적용 대상 임대차의 약정기간과 간주기간.
제3항의 불가피한 사유나 임차인의 유효 주장으로 짧은 약정을 유지할 수 있다.
기간을 약정하지 않은 경우에는 유지할 약정이 없다. -/
def durationYears (designated : Bool) (agreed : Option Nat)
    (tenantAsserts unavoidableUnderDecree : Bool) : Nat :=
  match agreed with
  | none => minimumYears designated
  | some n =>
    if tenantAsserts || unavoidableUnderDecree then n else max n (minimumYears designated)

/-- 제24조의2제3항. 대통령령상 불가피한 사유가 있는 임대인은 단기 약정을 할 수 있다. -/
abbrev shorterByLandlord (designated : Bool) (years : Nat) (unavoidableUnderDecree : Prop) :=
  years < minimumYears designated ∧ unavoidableUnderDecree

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제3호. ‘농업법인’의 정의 중 ‘3분의 1 이상’. -/
abbrev ratio2i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제2조제5호. ‘자경(自耕)’의 정의 중 ‘2분의 1 이상’. -/
abbrev ratio2i5 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제6조제2항. 농지 소유 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10

/-- 제7조의2. 금지 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조. 농지의 위탁경영 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항. 농업경영에 이용하지 아니하는 농지 등의 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item4s2 item4s3 item5 item5s2 item5s3 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7

/-- 제10조제1항. 농업경영에 이용하지 아니하는 농지 등의 처분 중 ‘1년 이내’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제1항제5호. 농업경영에 이용하지 아니하는 농지 등의 처분 중 ‘2년 이내’. -/
abbrev bound10p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제10조제3항. 농업경영에 이용하지 아니하는 농지 등의 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조제4항. 농업경영에 이용하지 아니하는 농지 등의 처분 중 ‘1개월 이내’. -/
abbrev bound10p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제11조제1항. 처분명령과 매수 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 처분명령과 매수 청구 중 ‘6개월 이내’. -/
abbrev bound11p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제2항. 처분명령과 매수 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조제1항. 처분명령의 유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제4항. 처분명령의 유예 중 ‘매년’의 주기. -/
abbrev annual12p4 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 담보 농지의 취득 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제1항. 담보 농지의 취득 중 ‘2회 이상’. -/
abbrev bound13p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제15조. 농지이용증진사업의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제4항. 농지이용증진사업 시행계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems17p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제20조제5항. 대리경작자의 지정 등 중 ‘1개월 이내’. -/
abbrev bound20p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제20조제6항. 대리경작자의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 농지 소유의 세분화 방지 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제3항. 농지 소유의 세분화 방지 중 ‘7인 이하’. -/
abbrev bound22p3 (people : Nat) : Prop :=
  people ≤ 7

/-- 제23조제1항. 농지의 임대차 또는 사용대차 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제23조제1항제5호. 농지의 임대차 또는 사용대차 중 ‘3년 이상’. -/
abbrev bound23p1i5 (years : Nat) : Prop :=
  years ≥ 3

/-- 제23조제1항제6호. 농지의 임대차 또는 사용대차 중 ‘3년 이상’. -/
abbrev bound23p1i6 (years : Nat) : Prop :=
  years ≥ 3

/-- 제23조제1항제8호. 농지의 임대차 또는 사용대차 중 ‘8개월 이내’. -/
abbrev bound23p1i8 (months : Nat) : Prop :=
  months ≤ 8

/-- 제24조의2제1항. 임대차 기간 중 ‘3년 이상’. -/
abbrev bound24s2p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제24조의2제1항. 임대차 기간 중 ‘5년 이상’. -/
abbrev bound24s2p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제31조의3제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual31s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조제1항. 농지의 전용허가ㆍ협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제34조제2항. 농지의 전용허가ㆍ협의 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제35조제1항. 농지전용신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 농지의 타용도 일시사용허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제36조의2제1항. 농지의 타용도 일시사용신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의2제4항. 농지의 타용도 일시사용신고 등 중 ‘10일 이내’. -/
abbrev bound36s2p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제37조제1항. 농지전용허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제2항. 농지전용허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제37조의3제2항. 농지관리위원회의 설치ㆍ운영 중 ‘20명 이내’. -/
abbrev bound37s3p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제38조제1항. 농지보전부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item2s2 item3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item5

/-- 제38조제2항. 농지보전부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제5항. 농지보전부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p5 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제38조제6항. 농지보전부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제8항. 농지보전부담금 중 ‘10일 이내’. -/
abbrev bound38p8 (days : Nat) : Prop :=
  days ≤ 10

/-- 제38조제8항. 농지보전부담금 중 ‘30일 이내’. -/
abbrev bound38p8n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조제10항. 농지보전부담금 중 ‘100만원 미만’(원 단위). -/
abbrev amount38p10 (won : Nat) : Prop :=
  won < 1000000

/-- 제38조제12항. 농지보전부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p12 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 전용허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제39조제1항제4호. 전용허가의 취소 등 중 ‘2년 이상’. -/
abbrev bound39p1i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제39조제1항제4호. 전용허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound39p1i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제39조제2항. 전용허가의 취소 등 중 ‘2년 이내’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제2항. 전용허가의 취소 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation39p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제40조제1항. 용도변경의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 농지의 지목 변경 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제41조제2항. 농지의 지목 변경 제한 중 ‘60일 이내’. -/
abbrev bound41p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제42조제1항. 원상회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조. 농지전용허가의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 농지위원회의 구성 중 ‘10명 이상 20명 이하’. -/
abbrev bound45p1 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제45조제2항. 농지위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제3항. 농지위원회의 구성 중 ‘10명 이내’. -/
abbrev bound45p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제47조제1항. 농지 관리 기본방침의 수립 등 중 ‘10년마다’. -/
abbrev cycle47p1 (years : Nat) : Prop :=
  years = 10

/-- 제47조제1항. 농지 관리 기본방침의 수립 등 중 ‘5년마다’. -/
abbrev cycle47p1n2 (years : Nat) : Prop :=
  years = 5

/-- 제47조제2항. 농지 관리 기본방침의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems47p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제47조제4항. 농지 관리 기본방침의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제48조제1항. 농지 관리 기본계획 및 실천계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle48p1 (years : Nat) : Prop :=
  years = 10

/-- 제48조제1항. 농지 관리 기본계획 및 실천계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle48p1n2 (years : Nat) : Prop :=
  years = 5

/-- 제48조제2항. 농지 관리 기본계획 및 실천계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle48p2 (years : Nat) : Prop :=
  years = 5

/-- 제48조제3항. 농지 관리 기본계획 및 실천계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems48p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제48조제5항. 농지 관리 기본계획 및 실천계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제49조의2. 농지이용 정보 등 변경신청 중 ‘60일 이내’. -/
abbrev bound49s2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제52조. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item1s2 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제54조제2항. 농지의 소유 등에 관한 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation54p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제54조제3항. 농지의 소유 등에 관한 조사 중 ‘1회 이상’. -/
abbrev bound54p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제54조제3항. 농지의 소유 등에 관한 조사 중 ‘매년’의 주기. -/
abbrev annual54p3 (years : Nat) : Prop :=
  years = 1

/-- 제54조의2제1항. 농지정보의 관리 및 운영 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation54s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제55조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제57조. 벌칙 중 ‘5년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound58p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제58조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound58p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조. 벌칙 중 ‘5년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제60조. 벌칙 중 ‘3년 이하’. -/
abbrev bound60 (years : Nat) : Prop :=
  years ≤ 3

/-- 제60조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount60 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제60조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound60s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제60조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount60s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제61조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount61 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제62조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare62 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제63조제1항. 이행강제금 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제5항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual63p5 (years : Nat) : Prop :=
  years = 1

/-- 제63조제7항. 이행강제금 중 ‘30일 이내’. -/
abbrev bound63p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제64조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제64조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제64조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.Farmland
