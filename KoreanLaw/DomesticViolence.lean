import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가정폭력범죄의 처벌 등에 관한 특례법 -/

namespace KoreanLaw.DomesticViolence

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가정폭력» : LegalTerm .domesticViolence :=
  ⟨"가정폭력", "제2조제1호", "\"가정폭력\"이란 가정구성원 사이의 신체적, 정신적 또는 재산상 피해를 수반하는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가정구성원» : LegalTerm .domesticViolence :=
  ⟨"가정구성원", "제2조제2호", "\"가정구성원\"이란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 배우자(사실상 혼인관계에 있는 사람을 포함한다. 이하 같다) 또는 배우자였던 사람\n나. 자기 또는 배우자와 직계존비속관계(사실상의 양친자관계를 포함한다. 이하 같다)에 있거나 있었던 사람\n다. 계부모와 자녀의 관계 또는 적모(嫡母)와 서자(庶子)의 관계에 있거나 있었던 사람\n라. 동거하는 친족"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«가정폭력범죄» : LegalTerm .domesticViolence :=
  ⟨"가정폭력범죄", "제2조제3호", "\"가정폭력범죄\"란 가정폭력으로서 다음 각 목의 어느 하나에 해당하는 죄를 말한다.\n가. 「형법」 제2편제25장 상해와 폭행의 죄 중 제257조(상해, 존속상해), 제258조(중상해, 존속중상해), 제258조의2(특수상해), 제260조(폭행, 존속폭행)제1항ㆍ제2항, 제261조(특수폭행) 및 제264조(상습범)의 죄\n나. 「형법」 제2편제28장 유기와 학대의 죄 중 제271조(유기, 존속유기)제1항ㆍ제2항, 제272조(영아유기), 제273조(학대, 존속학대) 및 제274조(아동혹사)의 죄\n다. 「형법」 제2편제29장 체포와 감금의 죄 중 제276조(체포, 감금, 존속체포, 존속감금), 제277조(중체포, 중감금, 존속중체포, 존속중감금), 제278조(특수체포, 특수감금), 제279조(상습범) 및 제280조(미수범)의 죄\n라. 「형법」 제2편제30장 협박의 죄 중 제283조(협박, 존속협박)제1항ㆍ제2항, 제284조(특수협박), 제285조(상습범)(제283조의 죄에만 해당한다) 및 제286조(미수범)의 죄\n마. 「형법」 제2편제32장 강간과 추행의 죄 중 제297조(강간), 제297조의2(유사강간), 제298조(강제추행), 제299조(준강간, 준강제추행), 제300조(미수범), 제301조(강간등 상해ㆍ치상), 제301조의2(강간등 살인ㆍ치사), 제302조(미성년자등에 대한 간음), 제305조(미성년자에 대한 간음, 추행), 제305조의2(상습범)(제297조, 제297조의2, 제298조부터 제300조까지의 죄에 한한다)의 죄\n바. 「형법」 제2편제33장 명예에 관한 죄 중 제307조(명예훼손), 제308조(사자의 명예훼손), 제309조(출판물등에 의한 명예훼손) 및 제311조(모욕)의 죄\n사. 「형법」 제2편제36장 주거침입의 죄\n아. 「형법」 제2편제37장 권리행사를 방해하는 죄 중 제324조(강요) 및 제324조의5(미수범)(제324조의 죄에만 해당한다)의 죄\n자. 「형법」 제2편제39장 사기와 공갈의 죄 중 제350조(공갈), 제350조의2(특수공갈) 및 제352조(미수범)(제350조, 제350조의2의 죄에만 해당한다)의 죄\n차. 「형법」 제2편제42장 손괴의 죄 중 제366조(재물손괴등) 및 제369조(특수손괴)제1항의 죄\n카. 「성폭력범죄의 처벌 등에 관한 특례법」 제14조(카메라 등을 이용한 촬영) 및 제15조(미수범)(제14조의 죄에만 해당한다)의 죄\n타. 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제74조제1항제3호의 죄\n파. 가목부터 타목까지의 죄로서 다른 법률에 따라 가중처벌되는 죄"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가정폭력행위자» : LegalTerm .domesticViolence :=
  ⟨"가정폭력행위자", "제2조제4호", "\"가정폭력행위자\"란 가정폭력범죄를 범한 사람 및 가정구성원인 공범을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«피해자» : LegalTerm .domesticViolence :=
  ⟨"피해자", "제2조제5호", "\"피해자\"란 가정폭력범죄로 인하여 직접적으로 피해를 입은 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«가정보호사건» : LegalTerm .domesticViolence :=
  ⟨"가정보호사건", "제2조제6호", "\"가정보호사건\"이란 가정폭력범죄로 인하여 이 법에 따른 보호처분의 대상이 되는 사건을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«보호처분» : LegalTerm .domesticViolence :=
  ⟨"보호처분", "제2조제7호", "\"보호처분\"이란 법원이 가정보호사건에 대하여 심리를 거쳐 가정폭력행위자에게 하는 제40조에 따른 처분을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«피해자보호명령사건» : LegalTerm .domesticViolence :=
  ⟨"피해자보호명령사건", "제2조제7호의2", "\"피해자보호명령사건\"이란 가정폭력범죄로 인하여 제55조의2에 따른 피해자보호명령의 대상이 되는 사건을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«아동» : LegalTerm .domesticViolence :=
  ⟨"아동", "제2조제8호", "\"아동\"이란 「아동복지법」 제3조제1호에 따른 아동을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제4항. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound3s2p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조제2항. 신고의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제4조제2항제2호. 신고의무 등 중 ‘60세 이상’. -/
abbrev bound4p2i2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제6조제3항. 고소에 관한 특례 중 ‘10일 이내’. -/
abbrev bound6p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제8조의3제1항. 긴급임시조치와 임시조치의 청구 중 ‘48시간 이내’. -/
abbrev bound8s3p1 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제13조제1항. 송치 시의 가정폭력행위자 처리 중 ‘24시간 이내’. -/
abbrev bound13p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제13조제1항. 송치 시의 가정폭력행위자 처리 중 ‘48시간 이내’. -/
abbrev bound13p1n2 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제27조제2항. 동행영장의 집행 등 중 ‘1년 이상’. -/
abbrev bound27p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조제1항. 임시조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제2항. 임시조치 중 ‘24시간 이내’. -/
abbrev bound29p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제37조제1항. 처분을 하지 아니한다는 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조. 처분의 기간 등 중 ‘3개월 이내’. -/
abbrev bound38 (months : Nat) : Prop :=
  months ≤ 3

/-- 제38조. 처분의 기간 등 중 ‘3개월 이내’. -/
abbrev bound38n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제40조제1항. 보호처분의 결정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제49조제3항. 항고 중 ‘7일 이내’. -/
abbrev bound49p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제50조제2항. 항고장의 제출 중 ‘3일 이내’. -/
abbrev bound50p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제55조의2제1항. 피해자보호명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제55조의2제5항. 피해자보호명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조의6. 병합심리 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제60조제3항. 불복 중 ‘7일 이내’. -/
abbrev bound60p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제60조제4항. 불복 중 ‘7일 이내’. -/
abbrev bound60p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제63조제1항. 보호처분 등의 불이행죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 보호처분 등의 불이행죄 중 ‘2년 이하’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제63조제1항. 보호처분 등의 불이행죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount63p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제63조제2항. 보호처분 등의 불이행죄 중 ‘1년 이하’. -/
abbrev bound63p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조제2항. 보호처분 등의 불이행죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제63조제3항. 보호처분 등의 불이행죄 중 ‘3년 이하’. -/
abbrev bound63p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조제3항. 보호처분 등의 불이행죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount63p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제63조제4항제1호. 보호처분 등의 불이행죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount63p4i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제63조제4항제2호. 보호처분 등의 불이행죄 중 ‘1년 이하’. -/
abbrev bound63p4i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제63조제4항제2호. 보호처분 등의 불이행죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount63p4i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조제1항. 비밀엄수 등 의무의 위반죄 중 ‘1년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조제1항. 비밀엄수 등 의무의 위반죄 중 ‘2년 이하’. -/
abbrev bound64p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조제1항. 비밀엄수 등 의무의 위반죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제64조제2항. 비밀엄수 등 의무의 위반죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제65조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount65 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount66 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DomesticViolence
