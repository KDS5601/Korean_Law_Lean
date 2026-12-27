import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 식품위생법 -/

namespace KoreanLaw.FoodSanitation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«식품» : LegalTerm .foodSanitation :=
  ⟨"식품", "제2조제1호", "“식품”이란 모든 음식물(의약으로 섭취하는 것은 제외한다)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«식품첨가물» : LegalTerm .foodSanitation :=
  ⟨"식품첨가물", "제2조제2호", "“식품첨가물”이란 식품을 제조ㆍ가공ㆍ조리 또는 보존하는 과정에서 감미(甘味), 착색(着色), 표백(漂白) 또는 산화방지 등을 목적으로 식품에 사용되는 물질을 말한다. 이 경우 기구(器具)ㆍ용기ㆍ포장을 살균ㆍ소독하는 데에 사용되어 간접적으로 식품으로 옮아갈 수 있는 물질을 포함한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«화학적 합성품» : LegalTerm .foodSanitation :=
  ⟨"화학적 합성품", "제2조제3호", "“화학적 합성품”이란 화학적 수단으로 원소(元素) 또는 화합물에 분해 반응 외의 화학 반응을 일으켜서 얻은 물질을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«기구» : LegalTerm .foodSanitation :=
  ⟨"기구", "제2조제4호", "“기구”란 다음 각 목의 어느 하나에 해당하는 것으로서 식품 또는 식품첨가물에 직접 닿는 기계ㆍ기구나 그 밖의 물건(농업과 수산업에서 식품을 채취하는 데에 쓰는 기계ㆍ기구나 그 밖의 물건 및 「위생용품 관리법」 제2조제1호에 따른 위생용품은 제외한다)을 말한다.\n가. 음식을 먹을 때 사용하거나 담는 것\n나. 식품 또는 식품첨가물을 채취ㆍ제조ㆍ가공ㆍ조리ㆍ저장ㆍ소분[(小分): 완제품을 나누어 유통을 목적으로 재포장하는 것을 말한다. 이하 같다]ㆍ운반ㆍ진열할 때 사용하는 것"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«용기ㆍ포장» : LegalTerm .foodSanitation :=
  ⟨"용기ㆍ포장", "제2조제5호", "“용기ㆍ포장”이란 식품 또는 식품첨가물을 넣거나 싸는 것으로서 식품 또는 식품첨가물을 주고받을 때 함께 건네는 물품을 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«공유주방» : LegalTerm .foodSanitation :=
  ⟨"공유주방", "제2조제5호의2", "“공유주방”이란 식품의 제조ㆍ가공ㆍ조리ㆍ저장ㆍ소분ㆍ운반에 필요한 시설 또는 기계ㆍ기구 등을 여러 영업자가 함께 사용하거나, 동일한 영업자가 여러 종류의 영업에 사용할 수 있는 시설 또는 기계ㆍ기구 등이 갖춰진 장소를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«위해» : LegalTerm .foodSanitation :=
  ⟨"위해", "제2조제6호", "“위해”란 식품, 식품첨가물, 기구 또는 용기ㆍ포장에 존재하는 위험요소로서 인체의 건강을 해치거나 해칠 우려가 있는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«영업» : LegalTerm .foodSanitation :=
  ⟨"영업", "제2조제9호", "“영업”이란 식품 또는 식품첨가물을 채취ㆍ제조ㆍ가공ㆍ조리ㆍ저장ㆍ소분ㆍ운반 또는 판매하거나 기구 또는 용기ㆍ포장을 제조ㆍ운반ㆍ판매하는 업(농업과 수산업에 속하는 식품 채취업은 제외한다. 이하 이 호에서 “식품제조업등”이라 한다)을 말한다. 이 경우 공유주방을 운영하는 업과 공유주방에서 식품제조업등을 영위하는 업을 포함한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«영업자» : LegalTerm .foodSanitation :=
  ⟨"영업자", "제2조제10호", "“영업자”란 제37조제1항에 따라 영업허가를 받은 자나 같은 조 제4항에 따라 영업신고를 한 자 또는 같은 조 제5항에 따라 영업등록을 한 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«식품위생» : LegalTerm .foodSanitation :=
  ⟨"식품위생", "제2조제11호", "“식품위생”이란 식품, 식품첨가물, 기구 또는 용기ㆍ포장을 대상으로 하는 음식에 관한 위생을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«집단급식소» : LegalTerm .foodSanitation :=
  ⟨"집단급식소", "제2조제12호", "“집단급식소”란 영리를 목적으로 하지 아니하면서 특정 다수인에게 계속하여 음식물을 공급하는 다음 각 목의 어느 하나에 해당하는 곳의 급식시설로서 대통령령으로 정하는 시설을 말한다.\n가. 기숙사\n나. 학교, 유치원, 어린이집\n다. 병원\n라. 「사회복지사업법」 제2조제4호의 사회복지시설\n마. 산업체\n바. 국가, 지방자치단체 및 「공공기관의 운영에 관한 법률」 제4조제1항에 따른 공공기관\n사. 그 밖의 후생기관 등"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«식품이력추적관리» : LegalTerm .foodSanitation :=
  ⟨"식품이력추적관리", "제2조제13호", "“식품이력추적관리”란 식품을 제조ㆍ가공단계부터 판매단계까지 각 단계별로 정보를 기록ㆍ관리하여 그 식품의 안전성 등에 문제가 발생할 경우 그 식품을 추적하여 원인을 규명하고 필요한 조치를 할 수 있도록 관리하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«식중독» : LegalTerm .foodSanitation :=
  ⟨"식중독", "제2조제14호", "“식중독”이란 식품 섭취로 인하여 인체에 유해한 미생물 또는 유독물질에 의하여 발생하였거나 발생한 것으로 판단되는 감염성 질환 또는 독소형 질환을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«집단급식소에서의 식단» : LegalTerm .foodSanitation :=
  ⟨"집단급식소에서의 식단", "제2조제15호", "“집단급식소에서의 식단”이란 급식대상 집단의 영양섭취기준에 따라 음식명, 식재료, 영양성분, 조리방법, 조리인력 등을 고려하여 작성한 급식계획서를 말한다."⟩

/-- 제18조제2항. 설치 선언. -/
def «설치».«안전성심사위원회» : Institution .foodSanitation :=
  ⟨"안전성심사위원회", "제18조제2항", .required, "식품의약품안전처장은 제1항에 따른 유전자변형식품등의 안전성 심사를 위하여 식품의약품안전처에 유전자변형식품등 안전성심사위원회(이하 “안전성심사위원회”라 한다)를 둔다."⟩

/-- 제57조. 설치 선언. -/
def «설치».«식품위생심의위원회» : Institution .foodSanitation :=
  ⟨"식품위생심의위원회", "제57조", .required, "식품의약품안전처장의 자문에 응하여 다음 각 호의 사항을 조사ㆍ심의하기 위하여 식품의약품안전처에 식품위생심의위원회를 둔다.\n1. 식중독 방지에 관한 사항\n2. 농약ㆍ중금속 등 유독ㆍ유해물질 잔류 허용 기준에 관한 사항\n3. 식품등의 기준과 규격에 관한 사항\n4. 그 밖에 식품위생에 관한 중요 사항"⟩

/-- 제64조제1항. 설치 선언. -/
def «설치».«한국식품산업협회» : Institution .foodSanitation :=
  ⟨"한국식품산업협회", "제64조제1항", .required, "식품산업의 발전과 식품위생의 향상을 위하여 한국식품산업협회(이하 “협회”라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제58조제3항. 식품위생심의위원회 임기. 보궐위원은 전임 잔여기간, 그 밖의 공무원은 재직기간. -/
abbrev councilTerm (replacement official : Bool) (remaining office months : Nat) : Prop :=
  months = (if replacement then remaining else if official then office else 24)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 위해식품등의 판매 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제6조. 기준ㆍ규격이 정하여지지 아니한 화학적 합성품 등의 판매 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의3제3항. 농약 등의 잔류허용기준 설정 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조의4제1항. 식품등의 기준 및 규격 관리계획 등 중 ‘5년마다’. -/
abbrev cycle7s4p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조의4제2항. 식품등의 기준 및 규격 관리계획 등 중 각 호의 결합(모두). -/
abbrev allItems7s4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제7조의4제4항. 식품등의 기준 및 규격 관리계획 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의2제1항. 유전자변형식품등의 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제2항. 소비자 등의 위생검사등 요청 중 ‘14일 이내’. -/
abbrev bound16p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제17조제1항. 위해식품등에 대한 긴급대응 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 위해식품등에 대한 긴급대응 중 각 호의 결합(모두). -/
abbrev allItems17p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제17조제9항. 위해식품등에 대한 긴급대응 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제3항. 유전자변형식품등의 안전성 심사 등 중 ‘20명 이내’. -/
abbrev bound18p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제18조제4항. 유전자변형식품등의 안전성 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의4제1항. 검사명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s4p1 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제22조제2항. 출입ㆍ검사ㆍ수거 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의3. 영업소 등에 대한 비대면 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제5항. 소비자식품위생감시원 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제12항. 영업허가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제12항. 영업허가 등 중 ‘3일 이내’. -/
abbrev bound37p12 (days : Nat) : Prop :=
  days ≤ 3

/-- 제38조제1항. 영업허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제38조제2항. 영업허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제2항. 영업 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제3항. 영업 승계 중 ‘1개월 이내’. -/
abbrev bound39p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제39조제4항. 영업 승계 중 ‘3일 이내’. -/
abbrev bound39p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제41조제1항. 식품위생교육 중 ‘매년’의 주기. -/
abbrev annual41p1 (years : Nat) : Prop :=
  years = 1

/-- 제41조제4항. 식품위생교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조의2제5항. 위생관리책임자 중 ‘3일 이내’. -/
abbrev bound41s2p5 (days : Nat) : Prop :=
  days ≤ 3

/-- 제41조의2제8항. 위생관리책임자 중 ‘매년’의 주기. -/
abbrev annual41s2p8 (years : Nat) : Prop :=
  years = 1

/-- 제44조제2항. 영업자 등의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조의2제6항. 식품접객업소의 위생등급 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제8항. 식품안전관리인증기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p8 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제8항제2호. 식품안전관리인증기준 중 ‘2개월 이상’. -/
abbrev bound48p8i2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제48조의3제1항. 식품안전관리인증기준적용업소에 대한 조사ㆍ평가 등 중 ‘1회 이상’. -/
abbrev bound48s3p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제48조의4제3항. 식품안전관리인증기준의 교육훈련기관 지정 등 중 ‘1개월 이내’. -/
abbrev bound48s4p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제48조의4제8항. 식품안전관리인증기준의 교육훈련기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s4p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의5제1항. 교육훈련기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조의5제1항. 교육훈련기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound48s5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조의5제1항제2호. 교육훈련기관의 지정취소 등 중 ‘1년 이상’. -/
abbrev bound48s5p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제48조의5제2항. 교육훈련기관의 지정취소 등 중 ‘3년 이내’. -/
abbrev bound48s5p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제3항. 식품이력추적관리 등록기준 등 중 ‘1개월 이내’. -/
abbrev bound49p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제49조제5항. 식품이력추적관리 등록기준 등 중 ‘3년마다’. -/
abbrev cycle49p5 (years : Nat) : Prop :=
  years = 3

/-- 제49조제5항. 식품이력추적관리 등록기준 등 중 ‘2년마다’. -/
abbrev cycle49p5n2 (years : Nat) : Prop :=
  years = 2

/-- 제49조제8항. 식품이력추적관리 등록기준 등 중 ‘40일 이내’. -/
abbrev bound49p8 (days : Nat) : Prop :=
  days ≤ 40

/-- 제49조제8항. 식품이력추적관리 등록기준 등 중 ‘15일 이내’. -/
abbrev bound49p8n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제49조의2제2항. 식품이력추적관리정보의 기록ㆍ보관 등 중 ‘2년 이상’. -/
abbrev bound49s2p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제49조의3제3항. 식품이력추적관리시스템의 구축 등 중 ‘1년 이상’. -/
abbrev bound49s3p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제51조제1항제2호. 조리사 중 ‘100명 미만’. -/
abbrev bound51p1i2 (people : Nat) : Prop :=
  people < 100

/-- 제52조제1항제2호. 영양사 중 ‘100명 미만’. -/
abbrev bound52p1i2 (people : Nat) : Prop :=
  people < 100

/-- 제54조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 교육 중 ‘1년마다’. -/
abbrev cycle56p1 (years : Nat) : Prop :=
  years = 1

/-- 제58조제1항. 심의위원회의 조직과 운영 중 ‘100명 이내’. -/
abbrev bound58p1 (people : Nat) : Prop :=
  people ≤ 100

/-- 제58조제2항. 심의위원회의 조직과 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조제2항. 심의위원회의 조직과 운영 중 ‘3분의 1 이상’. -/
abbrev ratio58p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제58조제2항. 심의위원회의 조직과 운영 중 ‘3분의 1 이상’. -/
abbrev ratio58p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제59조제4항. 설립 중 ‘30일 이내’. -/
abbrev bound59p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제70조의8제5항. 건강 위해가능 영양성분 관리 주관기관 설립ㆍ지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s8p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조제1항. 위해식품등의 공표 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item10s2 item12 item13 item14 item14s2 item14s3 item15 item15s2 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item10s2 ∨ item12 ∨ item13 ∨ item14 ∨ item14s2 ∨ item14s3 ∨ item15 ∨ item15s2 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제75조제1항. 허가취소 등 중 ‘6개월 이내’. -/
abbrev bound75p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제75조제3항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조제3항제1호. 허가취소 등 중 ‘6개월 이상’. -/
abbrev bound75p3i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제76조제1항. 품목 제조정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p1 (item1 item2 item3s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3s2 ∨ item5

/-- 제76조제1항. 품목 제조정지 등 중 ‘6개월 이내’. -/
abbrev bound76p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제80조제1항. 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제80조제1항. 면허취소 등 중 ‘6개월 이내’. -/
abbrev bound80p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제81조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item1s3 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1s3 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제82조제1항. 영업정지 등의 처분에 갈음하여 부과하는 과징금 처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제82조제7항. 영업정지 등의 처분에 갈음하여 부과하는 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제7항. 영업정지 등의 처분에 갈음하여 부과하는 과징금 처분 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation82p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제83조제1항. 위해식품등의 판매 등에 따른 과징금 부과 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제1항. 위해식품등의 판매 등에 따른 과징금 부과 등 중 ‘2배 이하’. -/
abbrev bound83p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제83조제1항제1호. 위해식품등의 판매 등에 따른 과징금 부과 등 중 ‘2개월 이상’. -/
abbrev bound83p1i1 (months : Nat) : Prop :=
  months ≥ 2

/-- 제86조제1항. 식중독에 관한 조사 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조제2항제2호. 집단급식소 중 ‘144시간 이상’. -/
abbrev bound88p2i2 (hours : Nat) : Prop :=
  hours ≥ 144

/-- 제88조제4항. 집단급식소 중 ‘3일 이내’. -/
abbrev bound88p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제92조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem92 (item1 item1s2 item2 item3s3 item5 item6 item6s2 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3s3 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9

/-- 제93조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem93p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제93조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound93p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제93조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem93p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제93조제2항. 벌칙 중 ‘1년 이상’. -/
abbrev bound93p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제93조제3항. 벌칙 중 ‘2배 이상 5배 이하’. -/
abbrev bound93p3 (multiple : Nat) : Prop :=
  multiple ≥ 2 ∧ multiple ≤ 5

/-- 제93조제4항. 벌칙 중 ‘5년 이내’. -/
abbrev bound93p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제94조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제94조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound94p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제94조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount94p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제94조제2항. 벌칙 중 ‘5년 이내’. -/
abbrev bound94p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제94조제2항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound94p2n2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제94조제3항. 벌칙 중 ‘4배 이상 10배 이하’. -/
abbrev bound94p3 (multiple : Nat) : Prop :=
  multiple ≥ 4 ∧ multiple ≤ 10

/-- 제95조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item1 item1s2 item2s2 item3 item3s2 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5

/-- 제95조. 벌칙 중 ‘5년 이하’. -/
abbrev bound95 (years : Nat) : Prop :=
  years ≤ 5

/-- 제95조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount95 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제96조. 벌칙 중 ‘3년 이하’. -/
abbrev bound96 (years : Nat) : Prop :=
  years ≤ 3

/-- 제96조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount96 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제97조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem97 (item1 item2 item4 item5 item6 item6s2 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제97조. 벌칙 중 ‘3년 이하’. -/
abbrev bound97 (years : Nat) : Prop :=
  years ≤ 3

/-- 제97조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount97 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제98조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem98 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제98조. 벌칙 중 ‘1년 이하’. -/
abbrev bound98 (years : Nat) : Prop :=
  years ≤ 1

/-- 제98조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount98 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제100조. 양벌규정 중 ‘5천만원 이하’(원 단위). -/
abbrev amount100 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제100조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare100 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제101조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제101조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount101p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제101조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p2 (item1 item1s3 item3 item5s2 item6 item8 : Prop) : Prop :=
  item1 ∨ item1s3 ∨ item3 ∨ item5s2 ∨ item6 ∨ item8

/-- 제101조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount101p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제101조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p3 (item1 item1s2 item1s3 item1s4 item1s5 item2s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item2s2 ∨ item4 ∨ item5 ∨ item6

/-- 제101조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount101p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제101조제3항제4호. 과태료 중 ‘1개월 이내’. -/
abbrev bound101p3i4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제101조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제101조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount101p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FoodSanitation
