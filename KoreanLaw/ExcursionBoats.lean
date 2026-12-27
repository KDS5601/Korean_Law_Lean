import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유선 및 도선 사업법 -/

namespace KoreanLaw.ExcursionBoats

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«유선사업» : LegalTerm .excursionBoats :=
  ⟨"유선사업", "제2조제1호", "“유선사업”이란 유선 및 유선장(遊船場)을 갖추고 수상에서 고기잡이, 관광, 그 밖의 유락(遊樂)을 위하여 선박을 대여하거나 유락하는 사람을 승선시키는 것을 영업으로 하는 것으로서 「해운법」을 적용받지 아니하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도선사업» : LegalTerm .excursionBoats :=
  ⟨"도선사업", "제2조제2호", "“도선사업”이란 도선 및 도선장을 갖추고 내수면 또는 대통령령으로 정하는 바다목에서 사람을 운송하거나 사람과 물건을 운송하는 것을 영업으로 하는 것으로서 「해운법」을 적용받지 아니하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«유선장» : LegalTerm .excursionBoats :=
  ⟨"유선장", "제2조제3호", "“유선장” 및 “도선장”이란 유선 및 도선(이하 “유ㆍ도선”이라 한다)을 안전하게 매어두고 승객이 승선ㆍ하선을 할 수 있게 한 시설과 승객 편의시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«도선장» : LegalTerm .excursionBoats :=
  ⟨"도선장", "제2조제3호", "“유선장” 및 “도선장”이란 유선 및 도선(이하 “유ㆍ도선”이라 한다)을 안전하게 매어두고 승객이 승선ㆍ하선을 할 수 있게 한 시설과 승객 편의시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수상» : LegalTerm .excursionBoats :=
  ⟨"수상", "제2조제4호", "“수상”이란 내수면과 해수면을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«내수면» : LegalTerm .excursionBoats :=
  ⟨"내수면", "제2조제5호", "“내수면”이란 하천, 댐, 호수, 늪, 그 밖에 인공으로 조성된 담수(淡水)와 기수(汽水)의 수류(水流) 또는 수면을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해수면» : LegalTerm .excursionBoats :=
  ⟨"해수면", "제2조제6호", "“해수면”이란 바다의 수류나 수면을 말한다."⟩

/-- 제30조의2제1항. 설치 선언. -/
def «설치».«유ㆍ도선안전협회» : Institution .excursionBoats :=
  ⟨"유ㆍ도선안전협회", "제30조의2제1항", .optional, "유ㆍ도선사업자는 유ㆍ도선사업의 건전한 발전 및 유ㆍ도선의 안전 등을 도모하기 위하여 유ㆍ도선안전협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제42조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제40조 또는 제41조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제3항. 사업의 면허 또는 신고 중 ‘7일 이내’. -/
abbrev bound3p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제3조제3항. 사업의 면허 또는 신고 중 ‘5일 이내’. -/
abbrev bound3p3n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제3조의3제1항. 사업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조의3제1항제1호. 사업의 승계 중 ‘6개월 이내’. -/
abbrev bound3s3p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제3조의3제2항. 사업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제3조의3제4항. 사업의 승계 중 ‘7일 이내’. -/
abbrev bound3s3p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제3조의3제6항. 사업의 승계 중 ‘6개월 이내’. -/
abbrev bound3s3p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제3조의3제6항. 사업의 승계 중 ‘6개월 이내’. -/
abbrev bound3s3p6n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조제3항. 면허 또는 신고의 유효기간 중 ‘5일 이내’. -/
abbrev bound5p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제6조제1항. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조제1항. 유ㆍ도선사업의 휴업ㆍ폐업 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조제2항. 유ㆍ도선사업의 휴업ㆍ폐업 등 중 ‘3일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제8조제3항. 영업구역 및 영업시간 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제9조제1항. 행정처분 중 ‘3개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조의2제1항. 과징금 처분 중 ‘1천만원 이하’(원 단위). -/
abbrev amount9s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제12조제5항제1호. 유선사업자 등의 안전운항 의무 중 ‘14세 미만’. -/
abbrev bound12p5i1 (age : Nat) : Prop :=
  age < 14

/-- 제15조제2항. 운항 준비 및 운항 거부의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 승선 또는 선적의 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제1항. 안전관리계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual21p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제1항. 사고발생의 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제3항. 운항약관 중 ‘5일 이내’. -/
abbrev bound32p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제39조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제2항. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제39조제3항. 벌칙 중 ‘3년 이상’. -/
abbrev bound39p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제40조. 벌칙 중 ‘1년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조. 벌칙 중 ‘6개월 이하’. -/
abbrev bound41 (months : Nat) : Prop :=
  months ≤ 6

/-- 제41조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ExcursionBoats
