import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공유재산 및 물품 관리법 -/

namespace KoreanLaw.PublicProperty

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공유재산» : LegalTerm .publicProperty :=
  ⟨"공유재산", "제2조제1호", "“공유재산”이란 지방자치단체의 부담, 기부채납(寄附採納)이나 법령에 따라 지방자치단체 소유로 된 제4조제1항 각 호의 재산을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«물품» : LegalTerm .publicProperty :=
  ⟨"물품", "제2조제2호", "“물품”이란 지방자치단체가 소유하는 동산(動産)과 지방자치단체가 사용하기 위하여 보관하는 동산 중 다음 각 목의 것을 제외한 동산을 말한다.\n가. 현금\n나. 유가증권\n다. 제4조에 따른 공유재산"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기부채납» : LegalTerm .publicProperty :=
  ⟨"기부채납", "제2조제3호", "“기부채납”이란 지방자치단체 외의 자가 제4조제1항 각 호에 해당하는 재산의 소유권을 무상으로 지방자치단체에 이전하여 지방자치단체가 이를 취득하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«관리» : LegalTerm .publicProperty :=
  ⟨"관리", "제2조제4호", "“관리”란 공유재산 및 물품의 취득ㆍ운용과 유지ㆍ보존을 위한 모든 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해당 지방자치단체» : LegalTerm .publicProperty :=
  ⟨"해당 지방자치단체", "제2조제5호", "“해당 지방자치단체”란 공유재산 또는 물품을 소유한 지방자치단체를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«처분» : LegalTerm .publicProperty :=
  ⟨"처분", "제2조제6호", "“처분”이란 공유재산 및 물품의 매각, 교환, 양여(讓與), 신탁, 현물 출자 등의 방법으로 공유재산 및 물품의 소유권이 해당 지방자치단체 외의 자에게 이전되는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«사용허가» : LegalTerm .publicProperty :=
  ⟨"사용허가", "제2조제7호", "“사용허가”란 제5조제2항에 따른 행정재산을 해당 지방자치단체 외의 자가 일정 기간 유상이나 무상으로 사용ㆍ수익할 수 있도록 허용하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«대부계약» : LegalTerm .publicProperty :=
  ⟨"대부계약", "제2조제8호", "“대부계약”이란 제5조제3항에 따른 일반재산 또는 물품을 해당 지방자치단체 외의 자가 일정 기간 유상이나 무상으로 사용ㆍ수익할 수 있도록 체결하는 계약을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«변상금» : LegalTerm .publicProperty :=
  ⟨"변상금", "제2조제9호", "“변상금”이란 사용허가나 대부계약 없이 공유재산 또는 물품을 사용ㆍ수익하거나 점유한 자(사용허가나 대부계약 기간이 끝난 후 다시 사용허가나 대부계약 없이 공유재산 또는 물품을 계속 사용ㆍ수익하거나 점유한 자를 포함한다. 이하 “무단점유자”라 한다)에게 부과하는 금액을 말한다."⟩

/-- 제5조제2항. 정의 선언. -/
def «정의».«행정재산» : LegalTerm .publicProperty :=
  ⟨"행정재산", "제5조제2항", "“행정재산”이란 다음 각 호의 재산을 말한다.\n1. 공용재산\n해당 지방자치단체가 사무용, 사업용 및 공무원의 거주용으로 사용하거나 사용하기로 결정한 재산과 사용을 목적으로 건설 중인 재산\n2. 공공용재산\n해당 지방자치단체가 공공용으로 사용하거나 사용하기로 결정한 재산과 사용을 목적으로 건설 중인 재산\n3. 기업용재산\n해당 지방자치단체가 경영하는 기업용 또는 그 기업에 종사하는 직원의 거주용으로 사용하거나 사용하기로 결정한 재산과 사용을 목적으로 건설 중인 재산\n4. 보존용재산\n법령ㆍ조례ㆍ규칙이나 그 밖에 필요에 따라 지방자치단체가 보존하고 있거나 보존하기로 결정한 재산"⟩

/-- 제5조제3항. 정의 선언. -/
def «정의».«일반재산» : LegalTerm .publicProperty :=
  ⟨"일반재산", "제5조제3항", "“일반재산”이란 행정재산 외의 모든 공유재산을 말한다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«공유재산심의회» : Institution .publicProperty :=
  ⟨"공유재산심의회", "제16조제1항", .required, "공유재산의 관리 및 처분에 관하여 지방자치단체의 장이 자문하기 위하여 각 지방자치단체에 공유재산심의회를 둔다."⟩

/-- 제18조의3제1항. 설치 선언. -/
def «설치».«공유재산정책협의회» : Institution .publicProperty :=
  ⟨"공유재산정책협의회", "제18조의3제1항", .required, "공유재산의 관리ㆍ처분에 관한 다음 각 호의 사항을 협의ㆍ조정하기 위하여 행정안전부에 공유재산정책협의회(이하 “협의회”라 한다)를 둔다.\n1. 공유재산에 관한 중요 정책방향에 관한 사항\n2. 공유재산 관련 법령 및 제도의 신설 및 폐지에 관한 중요 사항\n3. 기타 공유재산에 관한 협의ㆍ조정이 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제2항. 공유재산 중 행정재산에는 민법 제245조의 점유취득시효를 적용하지 않는다.
그 밖의 재산은 민법상 요건과 다른 제한을 별도로 확인한다. -/
abbrev acquisitivePrescription (administrativeProperty civilRequirements otherBar : Prop) : Prop :=
  ¬administrativeProperty ∧ civilRequirements ∧ ¬otherBar

/-- 제67조제1항. 물품 관리 공무원이 취급 물품을 지방자치단체로부터 양수하는 경우의 금지 범위. -/
abbrev acquisitionBarred (managing handlesItem fromLocalGovernment decreeException : Prop) : Prop :=
  managing ∧ handlesItem ∧ fromLocalGovernment ∧ ¬decreeException

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의3제1항. 공유재산 관리 등의 분석ㆍ진단 등 중 ‘매년’의 주기. -/
abbrev annual6s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 중기공유재산관리계획 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제3항. 중기공유재산관리계획 중 각 호의 결합(모두). -/
abbrev allItems10p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제10조제4항. 중기공유재산관리계획 중 ‘매년’의 주기. -/
abbrev annual10p4 (years : Nat) : Prop :=
  years = 1

/-- 제10조의2제1항. 공유재산관리계획 중 ‘매년’의 주기. -/
abbrev annual10s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조. 용도의 변경 또는 폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 공유재산심의회 중 ‘7명 이상 15명 이하’. -/
abbrev bound16p3 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제18조의2제3항. 공유재산관리기금 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조의3제2항. 공유재산정책협의회 중 ‘20명 이내’. -/
abbrev bound18s3p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제18조의3제3항. 공유재산정책협의회 중 ‘2분의 1 이상’. -/
abbrev ratio18s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제18조의4제3항. 공유재산 전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의4제3항. 공유재산 전문기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound18s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제2항. 처분 등의 제한 중 ‘10년 이내’. -/
abbrev bound19p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제21조제1항. 사용허가기간 중 ‘5년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제21조제4항. 사용허가기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 사용료 중 ‘매년’의 주기. -/
abbrev annual22p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제1항. 사용료의 조정 중 ‘100분의 5 이상’. -/
abbrev ratio23p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제24조제1항. 사용료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제1항. 사용허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제3항. 행정재산의 관리위탁 중 ‘매년’의 주기. -/
abbrev annual27p3 (years : Nat) : Prop :=
  years = 1

/-- 제31조제4항. 대부기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 대부료 중 ‘매년’의 주기. -/
abbrev annual32p1 (years : Nat) : Prop :=
  years = 1

/-- 제33조제1항. 대부료의 조정 중 ‘100분의 5 이상’. -/
abbrev ratio33p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제34조제1항. 대부료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제1항. 대부계약의 해지ㆍ해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제36조제1항. 일반재산의 매각 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제1항. 매각계약의 해지ㆍ해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 교환 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조제1항. 양여 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제2항. 양여 중 ‘10년 이내’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제41조제1항. 양여계약의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제4항제1호. 신탁개발 중 ‘5년 이내’. -/
abbrev bound42p4i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제4항제2호. 신탁개발 중 ‘30년 이내’. -/
abbrev bound42p4i2 (years : Nat) : Prop :=
  years ≤ 30

/-- 제43조의2제4항. 일반재산의 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의3제4항제1호. 위탁개발 중 ‘5년 이내’. -/
abbrev bound43s3p4i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조의3제4항제2호. 위탁개발 중 ‘30년 이내’. -/
abbrev bound43s3p4i2 (years : Nat) : Prop :=
  years ≤ 30

/-- 제43조의3제4항제3호. 위탁개발 중 ‘5년 이내’. -/
abbrev bound43s3p4i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제43조의3제4항제3호. 위탁개발 중 ‘30년 이내’. -/
abbrev bound43s3p4i3n2 (years : Nat) : Prop :=
  years ≤ 30

/-- 제43조의8. 지식재산 사용료 또는 대부료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조의9제1항. 지식재산의 사용허가등 기간 중 ‘5년 이내’. -/
abbrev bound43s9p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조제2항. 대장과 실태조사 중 ‘매년’의 주기. -/
abbrev annual44p2 (years : Nat) : Prop :=
  years = 1

/-- 제44조의2제1항. 공유재산 총조사 중 ‘5년마다’. -/
abbrev cycle44s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제47조제1항. 공유재산의 현황 작성 등 중 ‘매년’의 주기. -/
abbrev annual47p1 (years : Nat) : Prop :=
  years = 1

/-- 제60조제1항. 재물조사 등 중 ‘1년마다’. -/
abbrev cycle60p1 (years : Nat) : Prop :=
  years = 1

/-- 제62조. 물품의 현황 작성 등 중 ‘매년’의 주기. -/
abbrev annual62 (years : Nat) : Prop :=
  years = 1

/-- 제78조제1항. 불용품의 양여 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제85조. 은닉된 공유재산의 자진 반환자에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조. 은닉된 공유재산의 자진 반환자에 대한 특례 중 ‘12년 이하’. -/
abbrev bound85 (years : Nat) : Prop :=
  years ≤ 12

/-- 제92조. 공유재산 및 물품 운영상황의 공개 등 중 ‘1회 이상’. -/
abbrev bound92 (times : Nat) : Prop :=
  times ≥ 1

/-- 제99조. 벌칙 중 ‘2년 이하’. -/
abbrev bound99 (years : Nat) : Prop :=
  years ≤ 2

/-- 제99조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount99 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.PublicProperty
