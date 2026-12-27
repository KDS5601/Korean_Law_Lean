import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 낚시 관리 및 육성법 -/

namespace KoreanLaw.Angling

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«낚시» : LegalTerm .angling :=
  ⟨"낚시", "제2조제1호", "“낚시”란 낚싯대와 낚싯줄ㆍ낚싯바늘 등 도구(이하 “낚시도구”라 한다)를 이용하여 어류ㆍ패류ㆍ갑각류, 그 밖에 대통령령으로 정하는 수산동물을 낚는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«낚시인» : LegalTerm .angling :=
  ⟨"낚시인", "제2조제2호", "“낚시인”이란 낚시터에서 낚시를 하거나 낚시를 하려는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«낚시터» : LegalTerm .angling :=
  ⟨"낚시터", "제2조제3호", "“낚시터”란 낚시가 이루어지는 바다ㆍ바닷가ㆍ내수면 등의 장소를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«낚시터업» : LegalTerm .angling :=
  ⟨"낚시터업", "제2조제4호", "“낚시터업”이란 영리를 목적으로 낚시터에 일정한 수면을 구획하거나 시설을 설치하여 낚시인이 낚시를 할 수 있도록 장소와 편의를 제공하는 영업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«낚시터업자» : LegalTerm .angling :=
  ⟨"낚시터업자", "제2조제5호", "“낚시터업자”란 낚시터업을 경영하는 자로서 제10조에 따라 허가를 받거나 제16조에 따라 등록한 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«낚시어선업» : LegalTerm .angling :=
  ⟨"낚시어선업", "제2조제6호", "“낚시어선업”이란 낚시인을 낚시어선에 승선시켜 낚시터로 안내하거나 그 어선에서 낚시를 할 수 있도록 하는 영업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«낚시어선» : LegalTerm .angling :=
  ⟨"낚시어선", "제2조제7호", "“낚시어선”이란 「어선법」에 따라 등록된 어선으로서 낚시어선업에 쓰이는 어선을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«낚시어선업자» : LegalTerm .angling :=
  ⟨"낚시어선업자", "제2조제8호", "“낚시어선업자”란 낚시어선업을 경영하는 자로서 제25조에 따라 신고한 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«미끼» : LegalTerm .angling :=
  ⟨"미끼", "제2조제9호", "“미끼”란 수산동물을 낚기 위하여 사용하는 떡밥 등을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«수면관리자» : LegalTerm .angling :=
  ⟨"수면관리자", "제2조제10호", "“수면관리자”란 제3조 각 호의 어느 하나에 해당하는 수면 등을 소유 또는 점용하거나 그 밖의 방법으로 실질적으로 지배하는 자를 말한다."⟩

/-- 제30조제1항. 정의 선언. -/
def «정의».«술에 취한 상태» : LegalTerm .angling :=
  ⟨"술에 취한 상태", "제30조제1항", "낚시어선업자 및 선원은 술에 취한 상태에서 낚시어선을 조종하거나 술에 취한 상태에 있는 낚시어선업자 또는 선원에게 낚시어선을 조종하게 하여서는 아니 된다. 이 경우 “술에 취한 상태”란 「해상교통안전법」 제39조제4항에 따른 술에 취한 상태를 말한다."⟩

/-- 제31조. 정의 선언. -/
def «정의».«약물복용의 상태» : LegalTerm .angling :=
  ⟨"약물복용의 상태", "제31조", "낚시어선업자 및 선원은 약물복용의 상태에서 낚시어선을 조종하거나 약물복용의 상태에 있는 낚시어선업자 또는 선원에게 낚시어선을 조종하게 하여서는 아니 된다. 이 경우 “약물복용의 상태”란 「마약류관리에 관한 법률」 제2조에 따른 마약ㆍ향정신성의약품ㆍ대마 또는 「화학물질관리법」 제22조에 따른 환각물질의 영향으로 정상적인 조종을 할 수 없는 우려가 있는 경우를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제43조제1항. 낚시진흥기본계획 등. 5년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp ∧ implemented

/-- 제52조의2. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제52조제2항에 따라 위탁받은 업무에 종사하는 단체 및 비영리법인의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제54조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제53조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조제1항. 허가의 유효기간 중 ‘10년 이내’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제12조제2항. 허가의 유효기간 중 ‘10년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제14조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound14p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제1항제3호. 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound14p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제1항제3호. 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound14p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제15조제1항. 원상회복 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제1항. 등록의 유효기간 중 ‘10년 이내’. -/
abbrev bound18p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제19조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제1항. 낚시터업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제2항. 낚시터업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 낚시터업의 승계 중 ‘1개월 이내’. -/
abbrev bound21p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제23조제1항. 폐쇄조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 휴업ㆍ폐업 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조의2제1항. 낚시어선의 안전성 검사 중 ‘매년’의 주기. -/
abbrev annual25s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제2항제2호. 낚시어선업자 등의 안전운항 의무 등 중 ‘14세 미만’. -/
abbrev bound29p2i2 (age : Nat) : Prop :=
  age < 14

/-- 제35조제3항. 안전운항 등을 위한 조치 중 각 호의 결합(모두). -/
abbrev allItems35p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제37조제1항. 사고발생의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 영업의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제38조제1항. 영업의 폐쇄 등 중 ‘3개월 이내’. -/
abbrev bound38p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제1항. 낚시진흥기본계획 등 중 ‘5년마다’. -/
abbrev cycle43p1 (years : Nat) : Prop :=
  years = 5

/-- 제43조제3항. 낚시진흥기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems43p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제44조제3항. 우수낚시터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조의3제1항. 검정기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조의3제1항. 검정기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound45s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제47조제1항. 교육ㆍ홍보 중 ‘매년’의 주기. -/
abbrev annual47p1 (years : Nat) : Prop :=
  years = 1

/-- 제47조제3항. 교육ㆍ홍보 중 ‘6개월 이내’. -/
abbrev bound47p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제49조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제51조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem51 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound53p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제53조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount53p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제53조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 item3s2 item4 item5 item6 item6s2 item6s3 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8 ∨ item9

/-- 제53조제2항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound53p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제53조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount53p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제54조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare54 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제55조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount55p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제55조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p2 (item1 item2 item3 item3s2 item3s3 item4 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item6 ∨ item7 ∨ item8

/-- 제55조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount55p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Angling
