import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 노인복지법 -/

namespace KoreanLaw.OlderPersons

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제1조의2제1호. 정의 선언. -/
def «정의».«부양의무자» : LegalTerm .olderPersons :=
  ⟨"부양의무자", "제1조의2제1호", "\"부양의무자\"라 함은 배우자(사실상의 혼인관계에 있는 자를 포함한다)와 직계비속 및 그 배우자(사실상의 혼인관계에 있는 자를 포함한다)를 말한다."⟩

/-- 제1조의2제2호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .olderPersons :=
  ⟨"보호자", "제1조의2제2호", "\"보호자\"라 함은 부양의무자 또는 업무ㆍ고용 등의 관계로 사실상 노인을 보호하는 자를 말한다."⟩

/-- 제1조의2제3호. 정의 선언. -/
def «정의».«치매» : LegalTerm .olderPersons :=
  ⟨"치매", "제1조의2제3호", "\"치매\"란 「치매관리법」 제2조제1호에 따른 치매를 말한다."⟩

/-- 제1조의2제4호. 정의 선언. -/
def «정의».«노인학대» : LegalTerm .olderPersons :=
  ⟨"노인학대", "제1조의2제4호", "\"노인학대\"라 함은 노인에 대하여 신체적ㆍ정신적ㆍ정서적ㆍ성적 폭력 및 경제적 착취 또는 가혹행위를 하거나 유기 또는 방임을 하는 것을 말한다."⟩

/-- 제1조의2제5호. 정의 선언. -/
def «정의».«노인학대관련범죄» : LegalTerm .olderPersons :=
  ⟨"노인학대관련범죄", "제1조의2제5호", "\"노인학대관련범죄\"란 보호자에 의한 65세 이상 노인에 대한 노인학대로서 다음 각 목의 어느 하나에 해당되는 죄를 말한다.\n가. 「형법」 제2편제25장 상해와 폭행의 죄 중 제257조(상해, 존속상해), 제258조(중상해, 존속중상해), 제260조(폭행, 존속폭행)제1항ㆍ제2항, 제261조(특수폭행) 및 제264조(상습범)의 죄\n나. 「형법」 제2편제28장 유기와 학대의 죄 중 제271조(유기, 존속유기)제1항ㆍ제2항, 제273조(학대, 존속학대)의 죄\n다. 「형법」 제2편제29장 체포와 감금의 죄 중 제276조(체포, 감금, 존속체포, 존속감금), 제277조(중체포, 중감금, 존속중체포, 존속중감금), 제278조(특수체포, 특수감금), 제279조(상습범), 제280조(미수범) 및 제281조(체포ㆍ감금등의 치사상)(상해에 이르게 한 때에만 해당한다)의 죄\n라. 「형법」 제2편제30장 협박의 죄 중 제283조(협박, 존속협박)제1항ㆍ제2항, 제284조(특수협박), 제285조(상습범)(제283조의 죄에만 해당한다) 및 제286조(미수범)의 죄\n마. 「형법」 제2편제32장 강간과 추행의 죄 중 제297조(강간), 제297조의2(유사강간), 제298조(강제추행), 제299조(준강간, 준강제추행), 제300조(미수범), 제301조(강간등 상해ㆍ치상), 제301조의2(강간등 살인ㆍ치사), 제305조의2(상습범)(제297조, 제297조의2, 제298조부터 제300조까지의 죄에 한정한다)의 죄\n바. 「형법」 제2편제33장 명예에 관한 죄 중 제307조(명예훼손), 제309조(출판물등에 의한 명예훼손) 및 제311조(모욕)의 죄\n사. 「형법」 제2편제36장 주거침입의 죄 중 제321조(주거ㆍ신체 수색)의 죄\n아. 「형법」 제2편제37장 권리행사를 방해하는 죄 중 제324조(강요) 및 제324조의5(미수범)(제324조의 죄에만 해당한다)의 죄\n자. 「형법」 제2편제39장 사기와 공갈의 죄 중 제350조(공갈) 및 제352조(미수범)(제350조의 죄에만 해당한다)의 죄\n차. 「형법」 제2편제42장 손괴의 죄 중 제366조(재물손괴등)의 죄\n카. 제55조의2, 제55조의3제1항제2호, 제55조의4제1호, 제59조의2의 죄\n타. 가목부터 차목까지의 죄로서 다른 법률에 따라 가중처벌되는 죄"⟩

/-- 제27조의3제1항. 설치 선언. -/
def «설치».«독거노인종합지원센터» : Institution .olderPersons :=
  ⟨"독거노인종합지원센터", "제27조의3제1항", .optional, "보건복지부장관은 홀로 사는 노인에 대한 돌봄과 관련된 다음 각 호의 사업을 수행하기 위하여 독거노인종합지원센터를 설치ㆍ운영할 수 있다.\n1. 홀로 사는 노인에 대한 정책 연구 및 프로그램의 개발\n2. 홀로 사는 노인에 대한 현황조사 및 관리\n3. 홀로 사는 노인 돌봄사업 종사자에 대한 교육\n4. 홀로 사는 노인에 대한 돌봄사업의 홍보, 교육교재 개발 및 보급\n5. 홀로 사는 노인에 대한 돌봄사업의 수행기관 지원 및 평가\n6. 관련 기관 협력체계의 구축 및 교류\n7. 홀로 사는 노인에 대한 기부문화 조성을 위한 기부금품의 모집, 접수 및 배부\n8. 그 밖에 홀로 사는 노인의 돌봄을 위하여 보건복지부장관이 위탁하는 업무"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조제1항. 기본이념. -/
abbrev dignity (olderPerson respected healthyLifeGuaranteed stableLifeGuaranteed : Prop) : Prop :=
  olderPerson → respected ∧ healthyLifeGuaranteed ∧ stableLifeGuaranteed

/-- 제3조. 가족제도의 유지ㆍ발전. -/
abbrev family (state citizen preservationEffort developmentEffort : Prop) : Prop :=
  (state ∨ citizen) → preservationEffort ∧ developmentEffort

/-- 제5조제1항. 노인실태조사 중 수치 기준 ‘3년마다’. -/
abbrev bound5p1 (years : Nat) : Prop := years = 3

/-- 제6조의3제4항. 인권교육 중 각 호의 결합(어느 하나). -/
abbrev items6s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의3제4항. 인권교육 중 수치 기준 ‘6개월 이내’. -/
abbrev bound6s3p4 (months : Nat) : Prop := months ≤ 6

/-- 제25조제1항. 생업지원 중 수치 기준 ‘65세 이상’. -/
abbrev bound25p1 (age : Nat) : Prop := 65 ≤ age

/-- 제25조제2항. 생업지원 중 수치 기준 ‘65세 이상’. -/
abbrev bound25p2 (age : Nat) : Prop := 65 ≤ age

/-- 제26조제1항. 경로우대 중 수치 기준 ‘65세 이상’. -/
abbrev bound26p1 (age : Nat) : Prop := 65 ≤ age

/-- 제26조제2항. 경로우대 중 수치 기준 ‘65세 이상’. -/
abbrev bound26p2 (age : Nat) : Prop := 65 ≤ age

/-- 제27조제1항. 건강진단 등 중 수치 기준 ‘65세 이상’. -/
abbrev bound27p1 (age : Nat) : Prop := 65 ≤ age

/-- 제28조제2항. 상담ㆍ입소 등의 조치 중 수치 기준 ‘65세 미만’. -/
abbrev bound28p2 (age : Nat) : Prop := age < 65

/-- 제33조의2제1항. 노인복지주택의 입소자격 등 중 각 호의 결합(어느 하나). -/
abbrev items33s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의2제1항. 노인복지주택의 입소자격 등 중 수치 기준 ‘60세 이상’. -/
abbrev bound33s2p1 (age : Nat) : Prop := 60 ≤ age

/-- 제38조제1항. 재가노인복지시설 중 각 호의 결합(어느 하나). -/
abbrev items38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의3제2항. 요양보호사교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev items39s3p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의6제2항. 노인학대 신고의무와 절차 등 중 각 호의 결합(어느 하나). -/
abbrev items39s6p2 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제39조의6제2항. 노인학대 신고의무와 절차 등 중 수치 기준 ‘65세 이상’. -/
abbrev bound39s6p2 (age : Nat) : Prop := 65 ≤ age

/-- 제39조의9. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev items39s9 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제39조의9. 금지행위 중 수치 기준 ‘65세 이상’. -/
abbrev bound39s9 (age : Nat) : Prop := 65 ≤ age

/-- 제39조의13. 요양보호사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev items39s13 (item1 item2 item3 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제39조의14제1항. 요양보호사 자격의 취소 중 각 호의 결합(어느 하나). -/
abbrev items39s14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의17제6항. 노인관련기관의 취업제한 등 중 수치 기준 ‘1회 이상’. -/
abbrev bound39s17p6 (times : Nat) : Prop := 1 ≤ times

/-- 제39조의17제10항. 노인관련기관의 취업제한 등 중 수치 기준 ‘3개월 이내’. -/
abbrev bound39s17p10 (months : Nat) : Prop := months ≤ 3

/-- 제43조제1항. 사업의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev items43p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제2항. 사업의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev items43p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조제2항. 상속인 없는 재산의 처리 중 수치 기준 ‘3개월 이상’. -/
abbrev bound48p2 (months : Nat) : Prop := 3 ≤ months

/-- 제50조제2항. 이의신청 등 중 수치 기준 ‘90일 이내’. -/
abbrev bound50p2_1 (days : Nat) : Prop := days ≤ 90

/-- 제50조제2항. 이의신청 등 중 수치 기준 ‘60일 이내’. -/
abbrev bound50p2_2 (days : Nat) : Prop := days ≤ 60

/-- 제50조제3항. 이의신청 등 중 수치 기준 ‘30일 이내’. -/
abbrev bound50p3 (days : Nat) : Prop := days ≤ 30

/-- 제50조제4항. 이의신청 등 중 수치 기준 ‘90일 이내’. -/
abbrev bound50p4 (days : Nat) : Prop := days ≤ 90

/-- 제55조의2. 벌칙 중 수치 기준 ‘7년 이하’. -/
abbrev bound55s2_1 (years : Nat) : Prop := years ≤ 7

/-- 제55조의2. 벌칙 중 수치 기준 ‘7천만원 이하’. -/
abbrev bound55s2_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 7

/-- 제55조의3제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items55s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조의3제1항. 벌칙 중 수치 기준 ‘5년 이하’. -/
abbrev bound55s3p1_1 (years : Nat) : Prop := years ≤ 5

/-- 제55조의3제1항. 벌칙 중 수치 기준 ‘5천만원 이하’. -/
abbrev bound55s3p1_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 5

/-- 제55조의3제3항. 벌칙 중 수치 기준 ‘3년 이상’. -/
abbrev bound55s3p3_1 (years : Nat) : Prop := 3 ≤ years

/-- 제55조의3제3항. 벌칙 중 수치 기준 ‘5년 이상’. -/
abbrev bound55s3p3_2 (years : Nat) : Prop := 5 ≤ years

/-- 제55조의4. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items55s4 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제55조의4. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound55s4_1 (years : Nat) : Prop := years ≤ 3

/-- 제55조의4. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound55s4_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제56조제1항. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound56p1 (years : Nat) : Prop := years ≤ 2

/-- 제57조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound57_1 (years : Nat) : Prop := years ≤ 1

/-- 제57조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound57_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제59조. 벌칙 중 수치 기준 ‘50만원 이하’. -/
abbrev bound59 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 50

/-- 제61조의2제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items61s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조의2제1항. 과태료 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound61s2p1 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제61조의2제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items61s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조의2제2항. 과태료 중 수치 기준 ‘500만원 이하’. -/
abbrev bound61s2p2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제61조의2제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items61s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조의2제3항. 과태료 중 수치 기준 ‘300만원 이하’. -/
abbrev bound61s2p3 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 300

/-- 제61조의2제4항. 과태료 중 수치 기준 ‘200만원 이하’. -/
abbrev bound61s2p4 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 200

end KoreanLaw.OlderPersons
