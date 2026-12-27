import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 먹는물관리법 -/

namespace KoreanLaw.DrinkingWater

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«먹는물» : LegalTerm .drinkingWater :=
  ⟨"먹는물", "제3조제1호", "\"먹는물\"이란 먹는 데에 일반적으로 사용하는 자연 상태의 물, 자연 상태의 물을 먹기에 적합하도록 처리한 수돗물, 먹는샘물, 먹는염지하수(鹽地下水), 먹는해양심층수(海洋深層水)등을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«샘물» : LegalTerm .drinkingWater :=
  ⟨"샘물", "제3조제2호", "\"샘물\"이란 암반대수층(岩盤帶水層) 안의 지하수 또는 용천수 등 수질의 안전성을 계속 유지할 수 있는 자연 상태의 깨끗한 물을 먹는 용도로 사용할 원수(原水)를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«먹는샘물» : LegalTerm .drinkingWater :=
  ⟨"먹는샘물", "제3조제3호", "\"먹는샘물\"이란 샘물을 먹기에 적합하도록 물리적으로 처리하는 등의 방법으로 제조한 물을 말한다."⟩

/-- 제3조제3호의2. 정의 선언. -/
def «정의».«염지하수» : LegalTerm .drinkingWater :=
  ⟨"염지하수", "제3조제3호의2", "\"염지하수\"란 물속에 녹아있는 염분(鹽分) 등의 함량(含量)이 기후에너지환경부령으로 정하는 기준 이상인 암반대수층 안의 지하수로서 수질의 안전성을 계속 유지할 수 있는 자연 상태의 물을 먹는 용도로 사용할 원수를 말한다."⟩

/-- 제3조제3호의3. 정의 선언. -/
def «정의».«먹는염지하수» : LegalTerm .drinkingWater :=
  ⟨"먹는염지하수", "제3조제3호의3", "\"먹는염지하수\"란 염지하수를 먹기에 적합하도록 물리적으로 처리하는 등의 방법으로 제조한 물을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«먹는해양심층수» : LegalTerm .drinkingWater :=
  ⟨"먹는해양심층수", "제3조제4호", "\"먹는해양심층수\"란 「해양심층수의 개발 및 관리에 관한 법률」제2조제1호에 따른 해양심층수를 먹는 데 적합하도록 물리적으로 처리하는 등의 방법으로 제조한 물을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«수처리제» : LegalTerm .drinkingWater :=
  ⟨"수처리제", "제3조제5호", "\"수처리제(水處理劑)\"란 자연 상태의 물을 정수(淨水) 또는 소독하거나 먹는물 공급시설의 산화방지 등을 위하여 첨가하는 제제를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«먹는물공동시설» : LegalTerm .drinkingWater :=
  ⟨"먹는물공동시설", "제3조제6호", "\"먹는물공동시설\"이란 여러 사람에게 먹는물을 공급할 목적으로 개발했거나 저절로 형성된 약수터, 샘터, 우물 등을 말한다."⟩

/-- 제3조제6호의2. 정의 선언. -/
def «정의».«냉ㆍ온수기» : LegalTerm .drinkingWater :=
  ⟨"냉ㆍ온수기", "제3조제6호의2", "\"냉ㆍ온수기\"란 용기(容器)에 담긴 먹는샘물 또는 먹는염지하수를 냉수ㆍ온수로 변환시켜 취수(取水)꼭지를 통하여 공급하는 기능을 가진 것을 말한다."⟩

/-- 제3조제6호의3. 정의 선언. -/
def «정의».«냉ㆍ온수기 설치ㆍ관리자» : LegalTerm .drinkingWater :=
  ⟨"냉ㆍ온수기 설치ㆍ관리자", "제3조제6호의3", "\"냉ㆍ온수기 설치ㆍ관리자\"란 「실내공기질 관리법」 제3조제1항에 따른 다중이용시설에서 다수인에게 먹는샘물 또는 먹는염지하수를 공급하기 위하여 냉ㆍ온수기를 설치ㆍ관리하는 자를 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«정수기» : LegalTerm .drinkingWater :=
  ⟨"정수기", "제3조제7호", "\"정수기\"란 물리적ㆍ화학적 또는 생물학적 과정을 거치거나 이들을 결합한 과정을 거쳐 먹는물을 제5조제3항에 따른 먹는물의 수질기준에 맞게 취수 꼭지를 통하여 공급하도록 제조된 기구[해당 기구에 냉수ㆍ온수 장치, 제빙(製氷) 장치 등 기후에너지환경부장관이 정하여 고시하는 장치가 결합되어 냉수ㆍ온수, 얼음 등을 함께 공급할 수 있도록 제조된 기구를 포함한다]로서, 유입수(流入水) 중에 들어있는 오염물질을 감소시키는 기능을 가진 것을 말한다."⟩

/-- 제3조제7호의2. 정의 선언. -/
def «정의».«정수기 설치ㆍ관리자» : LegalTerm .drinkingWater :=
  ⟨"정수기 설치ㆍ관리자", "제3조제7호의2", "\"정수기 설치ㆍ관리자\"란 「실내공기질 관리법」 제3조제1항에 따른 다중이용시설에서 다수인에게 먹는물을 공급하기 위하여 정수기를 설치 및 관리하는 자를 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«정수기품질검사» : LegalTerm .drinkingWater :=
  ⟨"정수기품질검사", "제3조제8호", "\"정수기품질검사\"란 정수기에 대한 구조, 재질, 정수 성능 등을 종합적으로 검사하는 것을 말한다."⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«먹는물관련영업» : LegalTerm .drinkingWater :=
  ⟨"먹는물관련영업", "제3조제9호", "\"먹는물관련영업\"이란 먹는샘물ㆍ먹는염지하수의 제조업ㆍ수입판매업ㆍ유통전문판매업, 수처리제 제조업 및 정수기의 제조업ㆍ수입판매업을 말한다."⟩

/-- 제3조제9호의2. 정의 선언. -/
def «정의».«유통전문판매업» : LegalTerm .drinkingWater :=
  ⟨"유통전문판매업", "제3조제9호의2", "\"유통전문판매업\"이란 제품을 스스로 제조하지 아니하고 타인에게 제조를 의뢰하여 자신의 상표로 유통ㆍ판매하는 영업을 말한다."⟩

/-- 제43조제7항. 설치 선언. -/
def «설치».«정수기품질심의위원회» : Institution .drinkingWater :=
  ⟨"정수기품질심의위원회", "제43조제7항", .optional, "제1항에 따라 지정받은 정수기품질검사기관은 정수기품질검사를 공정하게 처리하기 위하여 정수기품질심의위원회를 둘 수 있다."⟩

/-- 제44조. 설치 선언. -/
def «설치».«소비자보호센터» : Institution .drinkingWater :=
  ⟨"소비자보호센터", "제44조", .qualified, "정수기 제조업자와 정수기 수입판매업자(이하 이 조에서 \"제조업자등\"이라 한다)는 소비자보호를 위하여 기후에너지환경부령으로 정하는 소비자보호센터를 설치ㆍ운영하여야 한다. 다만, 제조업자등을 조합원으로 하여 「중소기업협동조합법」 제32조에 따라 설립인가를 받은 협동조합(이하 이 조에서 \"협동조합\"이라 한다)이 소비자보호센터를 설치ㆍ운영하는 경우에는 그 협동조합에 가입한 제조업자등이 각각 소비자보호센터를 설치ㆍ운영하는 것으로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조의2제2항. 냉ㆍ온수기 또는 정수기의 설치ㆍ관리 중 ‘7일 이내’. -/
abbrev bound8s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제8조의3제1항. 샘물보전구역의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의5. 샘물보전구역에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제3항. 샘물 또는 염지하수의 개발허가 등 중 ‘7일 이내’. -/
abbrev bound9p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제10조제3항. 샘물등의 개발의 임시 허가 중 ‘1개월 이내’. -/
abbrev bound10p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제4항. 샘물등의 개발의 임시 허가 중 ‘7일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제12조의2제2항. 샘물등의 개발허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제2항제1호. 샘물등의 개발허가의 취소 중 ‘2년 이내’. -/
abbrev bound12s2p2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조의2제2항제2호. 샘물등의 개발허가의 취소 중 ‘2년 이내’. -/
abbrev bound12s2p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조. 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제1항. 조사대행자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제17조제1항. 조사대행자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제1호. 조사대행자의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound17p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제17조제1항제5호. 조사대행자의 등록취소 등 중 ‘2회 이상’. -/
abbrev bound17p1i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제17조제1항제7호. 조사대행자의 등록취소 등 중 ‘5년 이내’. -/
abbrev bound17p1i7 (years : Nat) : Prop :=
  years ≤ 5

/-- 제17조제1항제7호. 조사대행자의 등록취소 등 중 ‘5년 이상’. -/
abbrev bound17p1i7n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제19조. 판매 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제4항. 영업의 허가 등 중 ‘7일 이내’. -/
abbrev bound21p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조제8항. 영업의 허가 등 중 ‘7일 이내’. -/
abbrev bound21p8 (days : Nat) : Prop :=
  days ≤ 7

/-- 제24조. 영업허가 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제2항. 영업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항. 영업의 승계 중 ‘1개월 이내’. -/
abbrev bound25p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제26조제2항. 수입신고 등 중 ‘25일 이내’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≤ 25

/-- 제26조제5항. 수입신고 등 중 ‘2회 이상’. -/
abbrev bound26p5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제43조제2항. 검사기관의 지정 중 ‘20일 이내’. -/
abbrev bound43p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제43조제5항. 검사기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제8항. 검사기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p8 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제43조제8항. 검사기관의 지정 중 ‘6개월 이내’. -/
abbrev bound43p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제8항제1호의2. 검사기관의 지정 중 ‘3개월 이내’. -/
abbrev bound43p8i1s2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제8항제4호. 검사기관의 지정 중 ‘1년 이내’. -/
abbrev bound43p8i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제8항제4호. 검사기관의 지정 중 ‘1년 이상’. -/
abbrev bound43p8i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제43조의2제1항. 검사기관 기술인력의 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem43s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제2항. 폐쇄조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제48조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound48p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제48조제3항. 허가의 취소 등 중 ‘6개월 이상’. -/
abbrev bound48p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제48조의2제2항. 영업정지처분 등 조치 명령 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제50조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3s2 ∨ item4

/-- 제51조제1항. 과징금 처분 중 ‘2억원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제52조. 국고보조 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조. 벌칙 중 ‘5년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item1s2 item2 item3 item4 item4s2 item5 item6 item7 item7s2 item7s3 item7s4 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9

/-- 제58조. 벌칙 중 ‘3년 이하’. -/
abbrev bound58 (years : Nat) : Prop :=
  years ≤ 3

/-- 제58조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제59조. 벌칙 중 ‘1년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 1

/-- 제59조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount59 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare60 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제61조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount61p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제61조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제61조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount61p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.DrinkingWater
