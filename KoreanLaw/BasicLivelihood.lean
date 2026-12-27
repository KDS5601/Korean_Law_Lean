import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민기초생활 보장법 -/

namespace KoreanLaw.BasicLivelihood

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수급권자» : LegalTerm .basicLivelihood :=
  ⟨"수급권자", "제2조제1호", "“수급권자”란 이 법에 따른 급여를 받을 수 있는 자격을 가진 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수급자» : LegalTerm .basicLivelihood :=
  ⟨"수급자", "제2조제2호", "“수급자”란 이 법에 따른 급여를 받는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수급품» : LegalTerm .basicLivelihood :=
  ⟨"수급품", "제2조제3호", "“수급품”이란 이 법에 따라 수급자에게 지급하거나 대여하는 금전 또는 물품을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보장기관» : LegalTerm .basicLivelihood :=
  ⟨"보장기관", "제2조제4호", "“보장기관”이란 이 법에 따른 급여를 실시하는 국가 또는 지방자치단체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«부양의무자» : LegalTerm .basicLivelihood :=
  ⟨"부양의무자", "제2조제5호", "“부양의무자”란 수급권자를 부양할 책임이 있는 사람으로서 수급권자의 1촌의 직계혈족 및 그 배우자를 말한다. 다만, 사망한 1촌의 직계혈족의 배우자는 제외한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«최저보장수준» : LegalTerm .basicLivelihood :=
  ⟨"최저보장수준", "제2조제6호", "“최저보장수준”이란 국민의 소득ㆍ지출 수준과 수급권자의 가구 유형 등 생활실태, 물가상승률 등을 고려하여 제6조에 따라 급여의 종류별로 공표하는 금액이나 보장수준을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«최저생계비» : LegalTerm .basicLivelihood :=
  ⟨"최저생계비", "제2조제7호", "“최저생계비”란 국민이 건강하고 문화적인 생활을 유지하기 위하여 필요한 최소한의 비용으로서 제20조의2제4항에 따라 보건복지부장관이 계측하는 금액을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«개별가구» : LegalTerm .basicLivelihood :=
  ⟨"개별가구", "제2조제8호", "“개별가구”란 이 법에 따른 급여를 받거나 이 법에 따른 자격요건에 부합하는지에 관한 조사를 받는 기본단위로서 수급자 또는 수급권자로 구성된 가구를 말한다. 이 경우 개별가구의 범위 등 구체적인 사항은 대통령령으로 정한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«소득인정액» : LegalTerm .basicLivelihood :=
  ⟨"소득인정액", "제2조제9호", "“소득인정액”이란 보장기관이 급여의 결정 및 실시 등에 사용하기 위하여 산출한 개별가구의 소득평가액과 재산의 소득환산액을 합산한 금액을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«차상위계층» : LegalTerm .basicLivelihood :=
  ⟨"차상위계층", "제2조제10호", "“차상위계층”이란 수급권자(제14조의2에 따라 수급권자로 보는 사람은 제외한다)에 해당하지 아니하는 계층으로서 소득인정액이 대통령령으로 정하는 기준 이하인 계층을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«기준 중위소득» : LegalTerm .basicLivelihood :=
  ⟨"기준 중위소득", "제2조제11호", "“기준 중위소득”이란 보건복지부장관이 급여의 기준 등에 활용하기 위하여 제20조제2항에 따른 중앙생활보장위원회의 심의ㆍ의결을 거쳐 고시하는 국민 가구소득의 중위값을 말한다."⟩

/-- 제16조제4항. 설치 선언. -/
def «설치».«지역자활센터협회» : Institution .basicLivelihood :=
  ⟨"지역자활센터협회", "제16조제4항", .optional, "지역자활센터는 수급자 및 차상위자에 대한 효과적인 자활 지원과 지역자활센터의 발전을 공동으로 도모하기 위하여 지역자활센터협회를 설립할 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«생활보장위원회» : Institution .basicLivelihood :=
  ⟨"생활보장위원회", "제20조제1항", .qualified, "이 법에 따른 생활보장사업의 기획ㆍ조사ㆍ실시 등에 관한 사항을 심의ㆍ의결하기 위하여 보건복지부와 시ㆍ도 및 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 각각 생활보장위원회를 둔다. 다만, 시ㆍ도 및 시ㆍ군ㆍ구에 두는 생활보장위원회는 그 기능을 담당하기에 적합한 다른 위원회가 있고 그 위원회의 위원이 제4항에 규정된 자격을 갖춘 경우에는 시ㆍ도 또는 시ㆍ군ㆍ구의 조례로 정하는 바에 따라 그 위원회가 생활보장위원회의 기능을 대신할 수 있다."⟩

/-- 제32조. 정의 선언. -/
def «정의».«보장시설» : LegalTerm .basicLivelihood :=
  ⟨"보장시설", "제32조", "이 법에서 “보장시설”이란 제7조에 규정된 급여를 실시하는 「사회복지사업법」에 따른 사회복지시설로서 다음 각 호의 시설 중 보건복지부령으로 정하는 시설을 말한다.\n1. 「장애인복지법」 제58조제1항제1호의 장애인 거주시설\n2. 「노인복지법」 제32조제1항의 노인주거복지시설 및 같은 법 제34조제1항의 노인의료복지시설\n3. 「아동복지법」 제52조제1항 및 제2항에 따른 아동복지시설 및 통합 시설\n4. 「정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률」 제22조에 따른 정신요양시설 및 같은 법 제26조에 따른 정신재활시설\n5. 「노숙인 등의 복지 및 자립지원에 관한 법률」 제16조제1항제3호 및 제4호의 노숙인재활시설 및 노숙인요양시설\n6. 「가정폭력방지 및 피해자보호 등에 관한 법률」 제7조에 따른 가정폭력피해자 보호시설\n7. 「성매매방지 및 피해자보호 등에 관한 법률」 제9조제1항에 따른 성매매피해자등을 위한 지원시설\n8. 「성폭력방지 및 피해자보호 등에 관한 법률」 제12조에 따른 성폭력피해자보호시설\n9. 「한부모가족지원법」 제19조제1항의 한부모가족복지시설\n10. 「사회복지사업법」 제2조제4호의 사회복지시설 중 결핵 및 한센병요양시설\n11. 그 밖에 보건복지부령으로 정하는 시설"⟩

/-- 제42조. 정의 선언. -/
def «정의».«보장비용» : LegalTerm .basicLivelihood :=
  ⟨"보장비용", "제42조", "이 법에서 “보장비용”이란 다음 각 호의 비용을 말한다.\n1. 이 법에 따른 보장업무에 드는 인건비와 사무비\n2. 제20조에 따른 생활보장위원회의 운영에 드는 비용\n3. 제8조, 제11조, 제12조, 제12조의3, 제13조, 제14조, 제15조, 제15조의2, 제15조의3, 제15조의10 및 제16조부터 제18조까지의 규정에 따른 급여 실시 비용\n4. 그 밖에 이 법에 따른 보장업무에 드는 비용"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제1항. 생계급여를 보장시설 또는 타인의 가정에 위탁할 수 있는 사유. -/
abbrev mayEntrust (hasHome purposeAchievable requested : Prop) : Prop :=
  ¬hasHome ∨ (hasHome ∧ ¬purposeAchievable) ∨ requested

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 최저보장수준의 결정 등 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제2항. 생계급여의 내용 등 중 ‘100분의 30 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제8조의2제1항. 부양능력 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의2제2항. 부양능력 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제12조제3항. 교육급여 중 ‘100분의 50 이상’. -/
abbrev ratio12p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제12조의3제2항. 의료급여 중 ‘100분의 40 이상’. -/
abbrev ratio12s3p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제15조의4제1항. 임원 중 ‘11명 이내’. -/
abbrev bound15s4p1 (people : Nat) : Prop :=
  people ≤ 11

/-- 제15조의4제4항. 임원 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s4p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 자활기업 중 각 호의 결합(모두). -/
abbrev allItems18p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제18조제2항제2호. 자활기업 중 ‘2인 이상’. -/
abbrev bound18p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조의4제1항. 자활기업의 인정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조의4제1항제5호. 자활기업의 인정취소 중 ‘2회 이상’. -/
abbrev bound18s4p1i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제18조의10제2항. 자활지원사업 통합정보전산망의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조제3항. 생활보장위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제3항. 생활보장위원회 중 ‘16명 이내’. -/
abbrev bound20p3 (people : Nat) : Prop :=
  people ≤ 16

/-- 제20조제3항제1호. 생활보장위원회 중 ‘5명 이내’. -/
abbrev bound20p3i1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제20조제3항제2호. 생활보장위원회 중 ‘5명 이내’. -/
abbrev bound20p3i2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제20조제3항제3호. 생활보장위원회 중 ‘5명 이내’. -/
abbrev bound20p3i3 (people : Nat) : Prop :=
  people ≤ 5

/-- 제20조제4항. 생활보장위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의2제1항. 기초생활보장 계획의 수립 및 평가 중 ‘3년마다’. -/
abbrev cycle20s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제20조의2제4항. 기초생활보장 계획의 수립 및 평가 중 ‘3년마다’. -/
abbrev cycle20s2p4 (years : Nat) : Prop :=
  years = 3

/-- 제22조제8항. 신청에 의한 조사 중 ‘2회 이상’. -/
abbrev bound22p8 (times : Nat) : Prop :=
  times ≥ 2

/-- 제23조제1항. 확인조사 중 ‘1회 이상’. -/
abbrev bound23p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제23조제1항. 확인조사 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제3항. 확인조사 중 ‘2회 이상’. -/
abbrev bound23p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제26조제4항. 급여의 결정 등 중 ‘30일 이내’. -/
abbrev bound26p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제4항. 급여의 결정 등 중 ‘60일 이내’. -/
abbrev bound26p4n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제27조제1항. 급여의 실시 등 중 ‘매년’의 주기. -/
abbrev annual27p1 (years : Nat) : Prop :=
  years = 1

/-- 제27조의3제1항. 급여의 대리수령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 급여의 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 시ㆍ도지사에 대한 이의신청 중 ‘90일 이내’. -/
abbrev bound38p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제38조제2항. 시ㆍ도지사에 대한 이의신청 중 ‘10일 이내’. -/
abbrev bound38p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제39조제1항. 시ㆍ도지사의 처분 등 중 ‘30일 이내’. -/
abbrev bound39p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제1항. 보건복지부장관 등에 대한 이의신청 중 ‘90일 이내’. -/
abbrev bound40p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제40조제2항. 보건복지부장관 등에 대한 이의신청 중 ‘10일 이내’. -/
abbrev bound40p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제41조제1항. 이의신청의 결정 및 통지 중 ‘30일 이내’. -/
abbrev bound41p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제2항. 보장비용의 부담 구분 중 ‘매년’의 주기. -/
abbrev annual43p2 (years : Nat) : Prop :=
  years = 1

/-- 제43조제3항. 보장비용의 부담 구분 중 ‘매년’의 주기. -/
abbrev annual43p3 (years : Nat) : Prop :=
  years = 1

/-- 제43조의2제1호. 교육급여 보장비용 부담의 특례 중 ‘100분의 40 이상’. -/
abbrev ratio43s2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제43조의2제2호. 교육급여 보장비용 부담의 특례 중 ‘100분의 40 이상’. -/
abbrev ratio43s2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제43조의2제3호. 교육급여 보장비용 부담의 특례 중 ‘100분의 40 미만’. -/
abbrev ratio43s2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 40 * base

/-- 제48조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound48p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제48조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제48조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제49조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조. 벌칙 중 ‘1년 이하’. -/
abbrev bound49 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound49s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount50 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제50조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조의2제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount50s2p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.BasicLivelihood
