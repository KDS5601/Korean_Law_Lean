import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 양식산업발전법 -/

namespace KoreanLaw.Aquaculture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«양식» : LegalTerm .aquaculture :=
  ⟨"양식", "제2조제1호", "“양식”이란 수산동식물을 인공적인 방법으로 길러서 거두어들이는 행위(수산종자를 생산하는 행위를 포함한다)와 이를 목적으로 어선ㆍ어구를 사용하거나 양식시설물을 설치ㆍ운영하는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«양식업» : LegalTerm .aquaculture :=
  ⟨"양식업", "제2조제2호", "“양식업”이란 수산동식물을 양식하는 사업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«양식관련사업» : LegalTerm .aquaculture :=
  ⟨"양식관련사업", "제2조제3호", "“양식관련사업”이란 양식용 종자ㆍ사료ㆍ약품ㆍ기자재의 제조ㆍ생산업과 양식수산물의 운반ㆍ가공ㆍ유통ㆍ판매 등 그 밖에 대통령령으로 정하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«양식산업» : LegalTerm .aquaculture :=
  ⟨"양식산업", "제2조제4호", "“양식산업”이란 양식업과 양식관련사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해수면» : LegalTerm .aquaculture :=
  ⟨"해수면", "제2조제5호", "“해수면”이란 바다, 바닷가[만조수위선(滿潮水位線)과 지적공부(地籍公簿)에 등록된 토지의 바다 쪽 경계선 사이를 말한다] 및 인공적으로 해수로 조성한 육상의 수면을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«외해» : LegalTerm .aquaculture :=
  ⟨"외해", "제2조제6호", "“외해(外海)”란 육지에 둘러싸이지 아니한 개방된 해수면으로서 대통령령으로 정하는 수면을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«내수면» : LegalTerm .aquaculture :=
  ⟨"내수면", "제2조제7호", "“내수면”이란 하천ㆍ댐ㆍ호수ㆍ늪ㆍ저수지와 그 밖에 인공적으로 조성된 담수(淡水)나 기수(汽水, 바닷물과 민물이 섞인 물)의 물흐름 또는 수면을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«양식업권» : LegalTerm .aquaculture :=
  ⟨"양식업권", "제2조제8호", "“양식업권”이란 제10조에 따라 면허를 받아 양식업을 경영할 수 있는 권리를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«양식장» : LegalTerm .aquaculture :=
  ⟨"양식장", "제2조제9호", "“양식장”이란 제10조에 따라 면허를 받거나 제43조제1항에 따라 허가를 받아 양식하는 일정한 수면을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«양식시설» : LegalTerm .aquaculture :=
  ⟨"양식시설", "제2조제10호", "“양식시설”이란 양식업을 하기 위하여 필요한 건축물, 시설물, 장비 등을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«양식수산물» : LegalTerm .aquaculture :=
  ⟨"양식수산물", "제2조제11호", "“양식수산물”이란 양식을 통해 생산 중이거나 생산된 수산동식물을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«양식업자» : LegalTerm .aquaculture :=
  ⟨"양식업자", "제2조제12호", "“양식업자”란 양식업을 경영하는 자를 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«양식업종사자» : LegalTerm .aquaculture :=
  ⟨"양식업종사자", "제2조제13호", "“양식업종사자”란 양식업자를 위하여 수산동식물을 양식하는 일에 종사하는 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 양식산업발전기본계획. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

/-- 제77조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제76조제3항에 따라 위탁받은 업무에 종사하는 사람. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 양식산업발전기본계획 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 양식산업발전기본계획 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제1항. 양식산업발전시행계획 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제4항. 면허양식장이용개발계획 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 양식업의 면허 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조제1항. 어촌계 등에 대한 면허의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 어촌계 등에 대한 면허의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조. 면허의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 면허의 금지 등 중 ‘2년 이내’. -/
abbrev bound13p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제14조. 면허의 조건 중 각 호의 결합(어느 하나). -/
abbrev anyItem14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 면허의 유효기간 중 ‘10년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제2항. 외국인에 대한 면허 중 ‘100분의 50 이상’. -/
abbrev ratio19p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제21조제1항. 양식업의 개시 등 중 ‘1년 이내’. -/
abbrev bound21p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제1항. 휴업 및 양식업권 포기 신고 중 ‘1년 이상’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제22조제1항제2호. 휴업 및 양식업권 포기 신고 중 ‘2년 이상’. -/
abbrev bound22p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제22조제2항. 휴업 및 양식업권 포기 신고 중 ‘1년 이내’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제5항. 면허의 심사ㆍ평가 중 ‘30일 이내’. -/
abbrev bound25p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제26조제1항. 면허의 제한 또는 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제27조제1항. 면허의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제30조제3항. 양식업권의 이전ㆍ분할 또는 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제3항. 공유자의 동의 중 ‘30일 이내’. -/
abbrev bound33p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제1항. 양식업권의 경매 중 ‘30일 이내’. -/
abbrev bound36p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제43조제1항. 양식업의 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제2항. 허가의 유효기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제3항. 허가양식업자의 지위 승계 중 ‘30일 이내’. -/
abbrev bound50p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제50조제3항. 허가양식업자의 지위 승계 중 ‘90일 이내’. -/
abbrev bound50p3n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제51조. 허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제4항. 유어장의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제5항. 양식시설물의 철거 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조제2항. 양식산업전문인력의 육성 중 각 호의 결합(모두). -/
abbrev allItems62p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제67조제1항. 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제68조제1항. 보상금의 공탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조제1항. 수질오염에 따른 손해배상 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조. 자료 제출 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation72 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제75조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제78조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제78조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound78p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount78p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제79조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제79조. 벌칙 중 ‘2년 이하’. -/
abbrev bound79 (years : Nat) : Prop :=
  years ≤ 2

/-- 제79조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제80조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제80조. 벌칙 중 ‘1년 이하’. -/
abbrev bound80 (years : Nat) : Prop :=
  years ≤ 1

/-- 제80조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount80 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제81조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem81p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제81조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount81p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제81조제1항제1호. 과태료 중 ‘1년 이내’. -/
abbrev bound81p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제81조제1항제10호. 과태료 중 ‘30일 이내’. -/
abbrev bound81p1i10 (days : Nat) : Prop :=
  days ≤ 30

/-- 제81조제1항제10호. 과태료 중 ‘90일 이내’. -/
abbrev bound81p1i10n2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제82조제1항. 몰수 중 ‘5년 이내’. -/
abbrev bound82p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제82조제1항. 몰수 중 ‘2회 이상’. -/
abbrev bound82p1n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제83조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare83 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Aquaculture
