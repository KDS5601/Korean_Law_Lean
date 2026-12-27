import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정보통신공사업법 -/

namespace KoreanLaw.CommunicationsWorks

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«정보통신설비» : LegalTerm .communicationsWorks :=
  ⟨"정보통신설비", "제2조제1호", "\"정보통신설비\"란 유선, 무선, 광선, 그 밖의 전자적 방식으로 부호ㆍ문자ㆍ음향 또는 영상 등의 정보를 저장ㆍ제어ㆍ처리하거나 송수신하기 위한 기계ㆍ기구(器具)ㆍ선로(線路) 및 그 밖에 필요한 설비를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정보통신공사» : LegalTerm .communicationsWorks :=
  ⟨"정보통신공사", "제2조제2호", "\"정보통신공사\"란 정보통신설비의 설치 및 유지ㆍ보수에 관한 공사와 이에 따르는 부대공사(附帶工事)로서 대통령령으로 정하는 공사를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«정보통신공사업» : LegalTerm .communicationsWorks :=
  ⟨"정보통신공사업", "제2조제3호", "\"정보통신공사업\"이란 도급이나 그 밖에 명칭이 무엇이든 이 법을 적용받는 정보통신공사(이하 \"공사\"라 한다)를 업(業)으로 하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«정보통신공사업자» : LegalTerm .communicationsWorks :=
  ⟨"정보통신공사업자", "제2조제4호", "\"정보통신공사업자\"란 이 법에 따른 정보통신공사업(이하 \"공사업\"이라 한다)의 등록을 하고 공사업을 경영하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«용역» : LegalTerm .communicationsWorks :=
  ⟨"용역", "제2조제5호", "\"용역\"이란 다른 사람의 위탁을 받아 공사에 관한 조사, 설계, 감리, 사업관리 및 유지관리 등의 역무를 하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«용역업» : LegalTerm .communicationsWorks :=
  ⟨"용역업", "제2조제6호", "\"용역업\"이란 용역을 영업으로 하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«용역업자» : LegalTerm .communicationsWorks :=
  ⟨"용역업자", "제2조제7호", "\"용역업자\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「엔지니어링산업 진흥법」 제21조제1항에 따라 엔지니어링사업자로 신고하거나 「기술사법」 제6조에 따라 기술사사무소의 개설자로 등록한 자로서 통신ㆍ전자ㆍ정보처리 등 대통령령으로 정하는 정보통신 관련 분야의 자격을 보유하고 용역업을 경영하는 자\n나. 「건축사법」 제23조제1항에 따라 건축사사무소의 개설신고를 한 건축사. 다만, 「건축법」 제2조제1항제4호에 따른 전화 설비, 초고속 정보통신 설비, 지능형 홈네트워크 설비, 공동시청 안테나, 유선방송 수신시설에 관한 공사의 설계ㆍ감리 업무를 하는 경우로 한정한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«설계» : LegalTerm .communicationsWorks :=
  ⟨"설계", "제2조제8호", "\"설계\"란 공사에 관한 계획서, 설계도면, 설계설명서, 공사비명세서, 기술계산서 및 이와 관련된 서류(이하 \"설계도서\"라 한다)를 작성하는 행위를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«감리» : LegalTerm .communicationsWorks :=
  ⟨"감리", "제2조제9호", "\"감리\"란 공사에 대하여 발주자의 위탁을 받은 용역업자가 설계도서 및 관련 규정의 내용대로 시공되는지를 감독하고, 품질관리ㆍ시공관리 및 안전관리에 대한 지도 등에 관한 발주자의 권한을 대행하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«감리원» : LegalTerm .communicationsWorks :=
  ⟨"감리원", "제2조제10호", "\"감리원(監理員)\"이란 공사의 감리에 관한 기술 또는 기능을 가진 사람으로서 제8조에 따라 과학기술정보통신부장관의 인정을 받은 사람을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«발주자» : LegalTerm .communicationsWorks :=
  ⟨"발주자", "제2조제11호", "\"발주자\"란 공사(용역을 포함한다. 이하 이 조에서 같다)를 공사업자(용역업자를 포함한다. 이하 이 조에서 같다)에게 도급하는 자를 말한다. 다만, 수급인(受給人)으로서 도급받은 공사를 하도급(下都給)하는 자는 제외한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«도급» : LegalTerm .communicationsWorks :=
  ⟨"도급", "제2조제12호", "\"도급\"이란 원도급(原都給), 하도급, 위탁, 그 밖에 명칭이 무엇이든 공사를 완공할 것을 약정하고, 발주자가 그 일의 결과에 대하여 대가를 지급할 것을 약정하는 계약을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«하도급» : LegalTerm .communicationsWorks :=
  ⟨"하도급", "제2조제13호", "\"하도급\"이란 도급받은 공사의 일부에 대하여 수급인이 제3자와 체결하는 계약을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«수급인» : LegalTerm .communicationsWorks :=
  ⟨"수급인", "제2조제14호", "\"수급인\"이란 발주자로부터 공사를 도급받은 공사업자를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«하수급인» : LegalTerm .communicationsWorks :=
  ⟨"하수급인", "제2조제15호", "\"하수급인\"이란 수급인으로부터 공사를 하도급받은 공사업자를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«정보통신기술자» : LegalTerm .communicationsWorks :=
  ⟨"정보통신기술자", "제2조제16호", "\"정보통신기술자\"란 「국가기술자격법」에 따라 정보통신 관련 분야의 기술자격을 취득한 사람과 정보통신설비에 관한 기술 또는 기능을 가진 사람으로서 제39조에 따라 과학기술정보통신부장관의 인정을 받은 사람을 말한다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«정보통신공사협회» : Institution .communicationsWorks :=
  ⟨"정보통신공사협회", "제41조제1항", .optional, "공사업자는 품위 유지, 기술 향상, 공사시공방법 개량, 그 밖에 공사업의 건전한 발전을 위하여 과학기술정보통신부장관의 인가를 받아 정보통신공사협회(이하 \"협회\"라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조제2항. 재하도급 금지의 예외. 하도급금액의 절반 미만이고 대통령령 범위에 해당. -/
abbrev mayResubcontract (contract part : Nat) (withinDecree : Prop) : Prop :=
  2 * part < contract ∧ withinDecree

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조. 공사업자의 감리 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의3제1항. 공사업의 교육 중 ‘6개월 이내’. -/
abbrev bound14s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조의3제1항. 공사업의 교육 중 ‘1명 이상’. -/
abbrev bound14s3p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제15조. 등록기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제1항. 공사업의 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제4항. 등록이 취소된 공사업자 등의 계속공사 중 ‘30일 이내’. -/
abbrev bound22p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제2항. 공사업자의 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의2제1항. 공사대금지급의 보증 등 중 ‘30일 이내’. -/
abbrev bound26s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조의2제3항. 공사대금지급의 보증 등 중 ‘10일 이내’. -/
abbrev bound26s2p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제31조제2항. 하도급의 제한 등 중 ‘100분의 50 미만’. -/
abbrev ratio31p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제31조의4제1항. 하도급대금의 지급 등 중 ‘15일 이내’. -/
abbrev bound31s4p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제31조의5제1항. 하도급대금의 직접 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의6제1항. 하도급계약의 적정성 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 정보통신기술자의 배치 중 ‘1명 이상’. -/
abbrev bound33p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제35조의2제2항. 공사업자의 손해배상 보험 가입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제1항. 공사의 하자담보책임 중 ‘5년 이내’. -/
abbrev bound37p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제2항. 공사의 하자담보책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조의4제5항. 유지보수등의 위탁 및 유지보수ㆍ관리자 선임 등 중 ‘30일 이내’. -/
abbrev bound37s4p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제49조제1항. 조합의 지분 취득 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제64조. 감리원의 업무정지 중 ‘1년 이내’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조의2. 감리원의 인정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem64s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조. 시정명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조제1항. 영업정지와 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item4 item5 item6 item7 item7s2 item8 item11 item11s2 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item11 ∨ item11s2 ∨ item13 ∨ item14 ∨ item15

/-- 제66조제1항. 영업정지와 등록취소 등 중 ‘1년 이내’. -/
abbrev bound66p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제66조제1항제5호. 영업정지와 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound66p1i5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제66조제1항제5호. 영업정지와 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound66p1i5n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제66조제1항제13호. 영업정지와 등록취소 등 중 ‘3회 이상’. -/
abbrev bound66p1i13 (times : Nat) : Prop :=
  times ≥ 3

/-- 제66조의2제1항. 과징금 부과 중 ‘3천만원 이하’(원 단위). -/
abbrev amount66s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제68조. 정보통신기술자의 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조. 정보통신기술자의 업무정지 중 ‘1년 이내’. -/
abbrev bound68 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조의2. 정보통신기술자의 인정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem68s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조. 비밀준수의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조. 등록 등의 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제73조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제74조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem74 (item1 item2 item3 item4 item4s2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5

/-- 제74조. 벌칙 중 ‘3년 이하’. -/
abbrev bound74 (years : Nat) : Prop :=
  years ≤ 3

/-- 제74조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount74 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제75조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제75조. 벌칙 중 ‘1년 이하’. -/
abbrev bound75 (years : Nat) : Prop :=
  years ≤ 1

/-- 제75조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount75 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제76조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem76 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제76조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount76 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제77조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare77 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제78조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item1s2 item2 item3 item3s2 item3s3 item4 item4s2 item5 item6 item6s2 item6s3 item6s4 item6s5 item6s6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item6s5 ∨ item6s6 ∨ item7 ∨ item8 ∨ item9

/-- 제78조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount78p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제78조제1항제6호의6. 과태료 중 ‘30일 이내’. -/
abbrev bound78p1i6s6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제78조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p2 (item1 item1s2 item1s3 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2

/-- 제78조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount78p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.CommunicationsWorks
