import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공공단체등 위탁선거에 관한 법률 -/

namespace KoreanLaw.EntrustedElections

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«공공단체등» : LegalTerm .entrustedElections :=
  ⟨"공공단체등", "제3조제1호", "“공공단체등”이란 다음 각 목의 어느 하나에 해당하는 단체를 말한다.\n가. 「농업협동조합법」, 「수산업협동조합법」, 「산림조합법」 및 「신용협동조합법」에 따른 조합 및 중앙회와 「새마을금고법」에 따른 금고 및 중앙회\n나. 「중소기업협동조합법」에 따른 중소기업중앙회 및 「도시 및 주거환경정비법」에 따른 조합과 조합설립추진위원회\n다. 그 밖의 법령에 따라 임원 등의 선출을 위한 선거의 관리를 선거관리위원회에 위탁하여야 하거나 위탁할 수 있는 단체[「공직선거법」 제57조의4(당내경선사무의 위탁)에 따른 당내경선 또는 「정당법」 제48조의2(당대표경선사무의 위탁)에 따른 당대표경선을 위탁하는 정당을 제외한다]\n라. 그 밖에 가목부터 다목까지의 규정에 준하는 단체로서 임원 등의 선출을 위한 선거의 관리를 선거관리위원회에 위탁하려는 단체"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«위탁단체» : LegalTerm .entrustedElections :=
  ⟨"위탁단체", "제3조제2호", "“위탁단체”란 임원 등의 선출을 위한 선거의 관리를 선거관리위원회에 위탁하는 공공단체등을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«관할위원회» : LegalTerm .entrustedElections :=
  ⟨"관할위원회", "제3조제3호", "“관할위원회”란 위탁단체의 주된 사무소 소재지를 관할하는 「선거관리위원회법」에 따른 구ㆍ시ㆍ군선거관리위원회(세종특별자치시선거관리위원회를 포함한다)를 말한다. 다만, 법령에서 관할위원회를 지정하는 경우에는 해당 선거관리위원회를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«위탁선거» : LegalTerm .entrustedElections :=
  ⟨"위탁선거", "제3조제4호", "“위탁선거”란 관할위원회가 공공단체등으로부터 선거의 관리를 위탁받은 선거를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«선거인» : LegalTerm .entrustedElections :=
  ⟨"선거인", "제3조제5호", "“선거인”이란 해당 위탁선거의 선거권이 있는 자로서 선거인명부에 올라 있는 자를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«공직선거등» : LegalTerm .entrustedElections :=
  ⟨"공직선거등", "제3조제6호", "“공직선거등”이란 다음 각 목의 어느 하나에 해당하는 선거 또는 투표를 말한다.\n가. 「공직선거법」에 따른 대통령선거, 국회의원선거, 지방의회의원 및 지방자치단체의 장의 선거, 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 및 「세종특별자치시 설치 등에 관한 특별법」에 따른 지방의회의원 및 지방자치단체의 장의 선거\n나. 「지방교육자치에 관한 법률」, 「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 및 「세종특별자치시 설치 등에 관한 특별법」에 따른 교육감 및 교육의원 선거\n다. 「국민투표법」에 따른 국민투표\n라. 「주민투표법」에 따른 주민투표\n마. 「주민소환에 관한 법률」에 따른 주민소환투표"⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«동시조합장선거» : LegalTerm .entrustedElections :=
  ⟨"동시조합장선거", "제3조제7호", "“동시조합장선거”란 「농업협동조합법」, 「수산업협동조합법」 및 「산림조합법」에 따라 관할위원회에 위탁하여 동시에 실시하는 임기만료에 따른 조합장선거를 말하고, “동시이사장선거”란 「새마을금고법」 및 「신용협동조합법」에 따라 관할위원회에 위탁하여 동시에 실시하는 임기만료에 따른 이사장선거를 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«정관등» : LegalTerm .entrustedElections :=
  ⟨"정관등", "제3조제8호", "“정관등”이란 위탁단체의 정관, 규약, 규정, 준칙, 그 밖에 위탁단체의 조직 및 활동 등을 규율하는 자치규범을 말한다."⟩

/-- 제13조제2항. 정의 선언. -/
def «정의».«선거기간» : LegalTerm .entrustedElections :=
  ⟨"선거기간", "제13조제2항", "“선거기간”이란 후보자등록마감일의 다음 날부터 선거일까지를 말한다."⟩

/-- 제23조. 정의 선언. -/
def «정의».«선거운동» : LegalTerm .entrustedElections :=
  ⟨"선거운동", "제23조", "이 법에서 “선거운동”이란 당선되거나 되게 하거나 되지 못하게 하기 위한 행위를 말한다. 다만, 다음 각 호의 어느 하나에 해당하는 행위는 선거운동으로 보지 아니한다.\n1. 선거에 관한 단순한 의견개진 및 의사표시\n2. 입후보와 선거운동을 위한 준비행위"⟩

/-- 제32조. 정의 선언. -/
def «정의».«기부행위» : LegalTerm .entrustedElections :=
  ⟨"기부행위", "제32조", "이 법에서 “기부행위”란 다음 각 호의 어느 하나에 해당하는 사람이나 기관ㆍ단체ㆍ시설을 대상으로 금전ㆍ물품 또는 그 밖의 재산상 이익을 제공하거나 그 이익제공의 의사를 표시하거나 그 제공을 약속하는 행위를 말한다.\n1. 선거인[선거인명부를 작성하기 전에는 그 선거인명부에 오를 자격이 있는 자(해당 위탁단체에 가입되어 해당 법령이나 정관등에 따라 위탁선거의 선거권이 있는 자 및 해당 위탁단체에 가입 신청을 한 자를 말한다)를 포함한다. 이하 이 조에서 같다]이나 그 가족(선거인의 배우자, 선거인 또는 그 배우자의 직계존비속과 형제자매, 선거인의 직계존비속 및 형제자매의 배우자를 말한다. 이하 같다)\n2. 선거인이나 그 가족이 설립ㆍ운영하고 있는 기관ㆍ단체ㆍ시설"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제25조제5항. 제출한 선거공보의 철회 금지와 후보자의 정정 예외. -/
abbrev submittedBulletin (withdrawn corrected byCandidate typo violation byDeadline : Prop) : Prop
    :=
  ¬withdrawn ∧ (corrected → byCandidate ∧ (typo ∨ violation) ∧ byDeadline)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조. 임의위탁선거의 위탁관리 결정ㆍ통지 중 ‘7일 이내’. -/
abbrev bound9 (days : Nat) : Prop :=
  days ≤ 7

/-- 제15조제1항. 선거인명부의 작성 등 중 ‘5일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제19조제1항. 등록무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의2제7항. 예비후보자 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 전화를 이용한 선거운동 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 정보통신망을 이용한 선거운동 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제3항. 정보통신망을 이용한 선거운동 중 ‘3일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제30조의3제3항. 선거운동을 위한 휴대전화 가상번호의 제공 중 ‘3일 이내’. -/
abbrev bound30s3p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제30조의3제5항. 선거운동을 위한 휴대전화 가상번호의 제공 중 ‘7일 이내’. -/
abbrev bound30s3p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제30조의3제6항. 선거운동을 위한 휴대전화 가상번호의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의3제9항. 선거운동을 위한 휴대전화 가상번호의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조. 지위를 이용한 선거운동금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조. 기부행위의 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 기부행위로 보지 아니하는 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제2항. 기부행위로 보지 아니하는 행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 선거일 후 답례금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제4항. 동시조합장선거ㆍ동시이사장선거의 투표소의 설치 등 중 ‘2회 이상’. -/
abbrev bound41p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제45조제1항. 투표ㆍ개표의 참관 중 ‘2명 이내’. -/
abbrev bound45p1 (people : Nat) : Prop :=
  people ≤ 2

/-- 제45조제1항. 투표ㆍ개표의 참관 중 ‘2명 이내’. -/
abbrev bound45p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제58조. 매수 및 이해유도죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조. 매수 및 이해유도죄 중 ‘3년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조. 매수 및 이해유도죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제59조. 기부행위의 금지ㆍ제한 등 위반죄 중 ‘3년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조. 기부행위의 금지ㆍ제한 등 위반죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제61조제1항. 허위사실 공표죄 중 ‘3년 이하’. -/
abbrev bound61p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제61조제1항. 허위사실 공표죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제61조제2항. 허위사실 공표죄 중 ‘5년 이하’. -/
abbrev bound61p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제61조제2항. 허위사실 공표죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount61p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제61조제2항. 허위사실 공표죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount61p2n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제62조. 후보자 등 비방죄 중 ‘2년 이하’. -/
abbrev bound62 (years : Nat) : Prop :=
  years ≤ 2

/-- 제62조. 후보자 등 비방죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount62 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제63조제1항. 사위등재죄 중 ‘1년 이하’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조제1항. 사위등재죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제2항. 사위등재죄 중 ‘3년 이하’. -/
abbrev bound63p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조제2항. 사위등재죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제64조제1항. 사위투표죄 중 ‘1년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조제1항. 사위투표죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조제2항. 사위투표죄 중 ‘3년 이하’. -/
abbrev bound64p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제65조. 선거사무관계자나 시설 등에 대한 폭행ㆍ교란죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조. 선거사무관계자나 시설 등에 대한 폭행ㆍ교란죄 중 ‘1년 이상 7년 이하’. -/
abbrev bound65 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 7

/-- 제65조. 선거사무관계자나 시설 등에 대한 폭행ㆍ교란죄 중 ‘1천만원 이상’(원 단위). -/
abbrev amount65 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제65조. 선거사무관계자나 시설 등에 대한 폭행ㆍ교란죄 중 ‘7천만원 이하’(원 단위). -/
abbrev amount65n2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제66조제1항. 각종 제한규정 위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제66조제1항. 각종 제한규정 위반죄 중 ‘3년 이하’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제1항. 각종 제한규정 위반죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제66조제2항. 각종 제한규정 위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item1s2 item2 item3 item4 item5 item7 item7s2 item7s3 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제66조제2항. 각종 제한규정 위반죄 중 ‘2년 이하’. -/
abbrev bound66p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제66조제2항. 각종 제한규정 위반죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제67조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare67 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제68조제1항. 과태료의 부과ㆍ징수 등 중 ‘300만원 이하’(원 단위). -/
abbrev amount68p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제68조제2항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조제2항. 과태료의 부과ㆍ징수 등 중 ‘100만원 이하’(원 단위). -/
abbrev amount68p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제68조제3항. 과태료의 부과ㆍ징수 등 중 ‘10배 이상 50배 이하’. -/
abbrev bound68p3 (multiple : Nat) : Prop :=
  multiple ≥ 10 ∧ multiple ≤ 50

/-- 제68조제5항제2호. 과태료의 부과ㆍ징수 등 중 ‘20일 이내’. -/
abbrev bound68p5i2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제70조. 위탁선거범죄로 인한 당선무효 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조제1호. 위탁선거범죄로 인한 당선무효 중 ‘100만원 이상’(원 단위). -/
abbrev amount70i1 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제70조제2호. 위탁선거범죄로 인한 당선무효 중 ‘300만원 이상’(원 단위). -/
abbrev amount70i2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제71조의2. 재판기간 중 ‘6개월 이내’. -/
abbrev bound71s2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제71조의2. 재판기간 중 ‘3개월 이내’. -/
abbrev bound71s2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제73조제1항. 위반행위에 대한 조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제2항. 위탁선거 위반행위 신고자에 대한 포상금 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제3항. 위탁선거 위반행위 신고자에 대한 포상금 지급 중 ‘30일 이내’. -/
abbrev bound76p3 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.EntrustedElections
