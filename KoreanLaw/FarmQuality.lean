import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농수산물 품질관리법 -/

namespace KoreanLaw.FarmQuality

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«농수산물» : LegalTerm .farmQuality :=
  ⟨"농수산물", "제2조제1항제1호", "“농수산물”이란 다음 각 목의 농산물과 수산물을 말한다.\n가. 농산물: 「농업ㆍ농촌 및 식품산업 기본법」 제3조제6호가목의 농산물\n나. 수산물: 「수산업ㆍ어촌 발전 기본법」 제3조제1호가목에 따른 어업활동 및 같은 호 마목에 따른 양식업활동으로부터 생산되는 산물(「소금산업 진흥법」 제2조제1호에 따른 소금은 제외한다)"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«생산자단체» : LegalTerm .farmQuality :=
  ⟨"생산자단체", "제2조제1항제2호", "“생산자단체”란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제4호, 「수산업ㆍ어촌 발전 기본법」 제3조제5호의 생산자단체와 그 밖에 농림축산식품부령 또는 해양수산부령으로 정하는 단체를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«물류표준화» : LegalTerm .farmQuality :=
  ⟨"물류표준화", "제2조제1항제3호", "“물류표준화”란 농수산물의 운송ㆍ보관ㆍ하역ㆍ포장 등 물류의 각 단계에서 사용되는 기기ㆍ용기ㆍ설비ㆍ정보 등을 규격화하여 호환성과 연계성을 원활히 하는 것을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«농산물우수관리» : LegalTerm .farmQuality :=
  ⟨"농산물우수관리", "제2조제1항제4호", "“농산물우수관리”란 농산물(축산물은 제외한다. 이하 이 호에서 같다)의 안전성을 확보하고 농업환경을 보전하기 위하여 농산물의 생산, 수확 후 관리(농산물의 저장ㆍ세척ㆍ건조ㆍ선별ㆍ박피ㆍ절단ㆍ조제ㆍ포장 등을 포함한다) 및 유통의 각 단계에서 작물이 재배되는 농경지 및 농업용수 등의 농업환경과 농산물에 잔류할 수 있는 농약, 중금속, 잔류성 유기오염물질 또는 유해생물 등의 위해요소를 적절하게 관리하는 것을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«이력추적관리» : LegalTerm .farmQuality :=
  ⟨"이력추적관리", "제2조제1항제7호", "“이력추적관리”란 농수산물(축산물은 제외한다. 이하 이 호에서 같다)의 안전성 등에 문제가 발생할 경우 해당 농수산물을 추적하여 원인을 규명하고 필요한 조치를 할 수 있도록 농수산물의 생산단계부터 판매단계까지 각 단계별로 정보를 기록ㆍ관리하는 것을 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«지리적표시» : LegalTerm .farmQuality :=
  ⟨"지리적표시", "제2조제1항제8호", "“지리적표시”란 농수산물 또는 제13호에 따른 농수산가공품의 명성ㆍ품질, 그 밖의 특징이 본질적으로 특정 지역의 지리적 특성에 기인하는 경우 해당 농수산물 또는 농수산가공품에 표시하는 다음 각 목의 것을 말한다.\n가. 농수산물의 경우 해당 농수산물이 그 특정 지역에서 생산되었음을 나타내는 표시\n나. 농수산가공품의 경우 다음의 구분에 따른 사실을 나타내는 표시\n1) 「수산업법」 제40조에 따라 어업허가를 받은 자가 어획한 어류를 원료로 하는 수산가공품: 그 특정 지역에서 제조 및 가공된 사실\n2) 그 외의 농수산가공품: 그 특정 지역에서 생산된 농수산물로 제조 및 가공된 사실"⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«동음이의어 지리적표시» : LegalTerm .farmQuality :=
  ⟨"동음이의어 지리적표시", "제2조제1항제9호", "“동음이의어 지리적표시”란 동일한 품목에 대하여 지리적표시를 할 때 타인의 지리적표시와 발음은 같지만 해당 지역이 다른 지리적표시를 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«지리적표시권» : LegalTerm .farmQuality :=
  ⟨"지리적표시권", "제2조제1항제10호", "“지리적표시권”이란 이 법에 따라 등록된 지리적표시(동음이의어 지리적표시를 포함한다. 이하 같다)를 배타적으로 사용할 수 있는 지식재산권을 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«유전자변형농수산물» : LegalTerm .farmQuality :=
  ⟨"유전자변형농수산물", "제2조제1항제11호", "“유전자변형농수산물”이란 인공적으로 유전자를 분리하거나 재조합하여 의도한 특성을 갖도록 한 농수산물을 말한다."⟩

/-- 제2조제1항제12호. 정의 선언. -/
def «정의».«유해물질» : LegalTerm .farmQuality :=
  ⟨"유해물질", "제2조제1항제12호", "“유해물질”이란 농약, 중금속, 항생물질, 잔류성 유기오염물질, 병원성 미생물, 곰팡이 독소, 방사성물질, 유독성 물질 등 식품에 잔류하거나 오염되어 사람의 건강에 해를 끼칠 수 있는 물질로서 총리령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«농수산가공품» : LegalTerm .farmQuality :=
  ⟨"농수산가공품", "제2조제1항제13호", "“농수산가공품”이란 다음 각 목의 것을 말한다.\n가. 농산가공품: 농산물을 원료 또는 재료로 하여 가공한 제품\n나. 수산가공품: 수산물을 대통령령으로 정하는 원료 또는 재료의 사용비율 또는 성분함량 등의 기준에 따라 가공한 제품"⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«농수산물품질관리심의회» : Institution .farmQuality :=
  ⟨"농수산물품질관리심의회", "제3조제1항", .required, "이 법에 따른 농수산물 및 수산가공품의 품질관리 등에 관한 사항을 심의하기 위하여 농림축산식품부장관 또는 해양수산부장관 소속으로 농수산물품질관리심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제3조제6항. 설치 선언. -/
def «설치».«분과위원회_제3조제6항» : Institution .farmQuality :=
  ⟨"분과위원회", "제3조제6항", .required, "심의회에 농수산물 및 농수산가공품의 지리적표시 등록심의를 위한 지리적표시 등록심의 분과위원회를 둔다."⟩

/-- 제3조제7항. 설치 선언. -/
def «설치».«분과위원회_제3조제7항» : Institution .farmQuality :=
  ⟨"분과위원회", "제3조제7항", .optional, "심의회의 업무 중 특정한 분야의 사항을 효율적으로 심의하기 위하여 대통령령으로 정하는 분야별 분과위원회를 둘 수 있다."⟩

/-- 제42조제1항. 설치 선언. -/
def «설치».«지리적표시심판위원회» : Institution .farmQuality :=
  ⟨"지리적표시심판위원회", "제42조제1항", .required, "농림축산식품부장관 또는 해양수산부장관은 다음 각 호의 사항을 심판하기 위하여 농림축산식품부장관 또는 해양수산부장관 소속으로 지리적표시심판위원회(이하 “심판위원회”라 한다)를 둔다.\n1. 지리적표시에 관한 심판 및 재심\n2. 제32조제9항에 따른 지리적표시 등록거절 또는 제40조에 따른 등록 취소에 대한 심판 및 재심\n3. 그 밖에 지리적표시에 관한 사항 중 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제48조제3항. 지정 심판위원 중 심판장 지정. -/
abbrev presiding (chosenByChair amongDesignated : Prop) (count : Nat) : Prop :=
  chosenByChair ∧ amongDesignated ∧ count = 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 농수산물품질관리심의회의 설치 중 ‘60명 이내’. -/
abbrev bound3p2 (people : Nat) : Prop :=
  people ≤ 60

/-- 제8조제1항. 우수관리인증의 취소 등 중 ‘3개월 이내’. -/
abbrev bound8p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제3항. 우수관리인증기관의 지정 등 중 ‘10일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제1항. 우수관리인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9

/-- 제10조제1항. 우수관리인증기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제1항제8호. 우수관리인증기관의 지정 취소 등 중 ‘1년 이상’. -/
abbrev bound10p1i8 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조제3항. 농산물우수관리시설의 지정 등 중 ‘10일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제1항. 우수관리시설의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제12조제1항. 우수관리시설의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound12p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조의2제3항. 우수관리시설 점검ㆍ조사 등의 결과에 따른 조치 등 중 ‘6개월 이내’. -/
abbrev bound13s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조. 품질인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제4항. 품질인증기관의 지정 등 중 ‘10일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조제1항. 품질인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제18조제1항. 품질인증기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound18p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조제1항제3호. 품질인증기관의 지정 취소 등 중 ‘2회 이상’. -/
abbrev bound18p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제18조제1항제6호. 품질인증기관의 지정 취소 등 중 ‘1개월 이내’. -/
abbrev bound18p1i6 (months : Nat) : Prop :=
  months ≤ 1

/-- 제18조제1항제10호. 품질인증기관의 지정 취소 등 중 ‘1년 이상’. -/
abbrev bound18p1i10 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조제1항. 이력추적관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제3항. 이력추적관리 중 ‘1개월 이내’. -/
abbrev bound24p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제24조제4항. 이력추적관리 중 ‘10일 이내’. -/
abbrev bound24p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제25조제2항. 이력추적관리 등록의 유효기간 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 이력추적관리 자료의 제출 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조제1항. 이력추적관리 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제27조제1항. 이력추적관리 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제1항. 지위의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 지위의 승계 등 중 ‘1개월 이내’. -/
abbrev bound28p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제31조제1항. 우수표시품에 대한 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 우수표시품에 대한 시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제6항. 지리적표시의 등록 중 ‘2개월 이내’. -/
abbrev bound32p6 (months : Nat) : Prop :=
  months ≤ 2

/-- 제32조제9항. 지리적표시의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p9 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제2항. 지리적표시권 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 권리침해의 금지 청구권 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제40조. 지리적표시품의 표시 시정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 지리적표시심판위원회 중 ‘10명 이내’. -/
abbrev bound42p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제43조제1항. 지리적표시의 무효심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조제1항. 지리적표시의 취소심판 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조. 등록거절 등에 대한 심판 중 ‘30일 이내’. -/
abbrev bound45 (days : Nat) : Prop :=
  days ≤ 30

/-- 제53조. 재심에 의하여 회복된 지리적표시권의 효력제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem53 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제3항. 심결 등에 대한 소송 중 ‘60일 이내’. -/
abbrev bound54p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제59조제1항. 유전자변형농수산물의 표시 위반에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제1항. 안전관리계획 중 ‘매년’의 주기. -/
abbrev annual60p1 (years : Nat) : Prop :=
  years = 1

/-- 제64조제3항. 안전성검사기관의 지정 등 중 ‘1개월 이내’. -/
abbrev bound64p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제65조제1항. 안전성검사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제1항. 안전성검사기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound65p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제72조제2항. 지정해역 위생관리종합대책 중 각 호의 결합(모두). -/
abbrev allItems72p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제73조제1항. 지정해역 및 주변해역에서의 제한 또는 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조제4항. 조사ㆍ점검 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제7항. 조사ㆍ점검 중 각 호의 결합(모두). -/
abbrev allItems76p7 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제76조제7항제2호. 조사ㆍ점검 중 ‘6개월 이내’. -/
abbrev bound76p7i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제76조제7항제2호. 조사ㆍ점검 중 ‘2회 이상’. -/
abbrev bound76p7i2n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제78조제1항. 생산ㆍ가공의 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제81조제1항. 농산물검사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제81조제1항. 농산물검사기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound81p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제82조제1항. 농산물검사관의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조제1항제1호. 농산물검사관의 자격 등 중 ‘6개월 이상’. -/
abbrev bound82p1i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제82조제1항제2호. 농산물검사관의 자격 등 중 ‘1년 이상’. -/
abbrev bound82p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제82조제1항제3호. 농산물검사관의 자격 등 중 ‘1년 이상’. -/
abbrev bound82p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제83조제1항. 농산물검사관의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제83조제1항. 농산물검사관의 자격취소 등 중 ‘6개월 이내’. -/
abbrev bound83p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제85조제2항. 재검사 등 중 ‘7일 이내’. -/
abbrev bound85p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제85조제2항. 재검사 등 중 ‘5일 이내’. -/
abbrev bound85p2n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제86조. 검사판정의 실효 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조. 검사판정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem87 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제88조제1항. 수산물 등에 대한 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조제4항. 수산물 등에 대한 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제90조제1항. 수산물검사기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제90조제1항. 수산물검사기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound90p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제91조제1항. 수산물검사관의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조제1항제1호. 수산물검사관의 자격 등 중 ‘6개월 이상’. -/
abbrev bound91p1i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제91조제1항제2호. 수산물검사관의 자격 등 중 ‘1년 이상’. -/
abbrev bound91p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제92조제1항. 수산물검사관의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제92조제1항. 수산물검사관의 자격취소 등 중 ‘6개월 이내’. -/
abbrev bound92p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제93조. 검사 결과의 표시 중 각 호의 결합(어느 하나). -/
abbrev anyItem93 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제96조제1항. 재검사 중 ‘14일 이내’. -/
abbrev bound96p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제96조제2항. 재검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조. 검사판정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem97 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조제3항. 검정기관의 지정 등 중 ‘20일 이내’. -/
abbrev bound99p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제100조제1항. 검정기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제100조제1항. 검정기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound100p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제107조제2항. 농산물품질관리사 또는 수산물품질관리사의 시험ㆍ자격부여 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제107조제3항. 농산물품질관리사 또는 수산물품질관리사의 시험ㆍ자격부여 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제109조. 농산물품질관리사 또는 수산물품질관리사의 자격 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem109 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제110조. 자금 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem110 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제113조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem113 (item1 item2 item3 item4 item5 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제114조제1항. 청문 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p1 (item1 item2 item3 item4 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제116조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem116 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제117조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem117 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제117조. 벌칙 중 ‘7년 이하’. -/
abbrev bound117 (years : Nat) : Prop :=
  years ≤ 7

/-- 제117조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount117 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제118조. 벌칙 중 ‘5년 이하’. -/
abbrev bound118 (years : Nat) : Prop :=
  years ≤ 5

/-- 제118조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount118 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제119조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem119 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제119조. 벌칙 중 ‘3년 이하’. -/
abbrev bound119 (years : Nat) : Prop :=
  years ≤ 3

/-- 제119조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount119 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제120조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem120 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제120조. 벌칙 중 ‘1년 이하’. -/
abbrev bound120 (years : Nat) : Prop :=
  years ≤ 1

/-- 제120조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount120 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제121조. 과실범 중 ‘3년 이하’. -/
abbrev bound121 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조. 과실범 중 ‘3천만원 이하’(원 단위). -/
abbrev amount121 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제122조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare122 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제123조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem123p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제123조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount123p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제123조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem123p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제123조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount123p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FarmQuality
