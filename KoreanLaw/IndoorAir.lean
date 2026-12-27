import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 실내공기질 관리법 -/

namespace KoreanLaw.IndoorAir

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«다중이용시설» : LegalTerm .indoorAir :=
  ⟨"다중이용시설", "제2조제1호", "“다중이용시설”이라 함은 불특정다수인이 이용하는 시설을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공동주택» : LegalTerm .indoorAir :=
  ⟨"공동주택", "제2조제2호", "“공동주택”이라 함은 「건축법」 제2조제2항제2호에 따른 공동주택을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«대중교통차량» : LegalTerm .indoorAir :=
  ⟨"대중교통차량", "제2조제2호의2", "“대중교통차량”이란 불특정인을 운송하는 데 이용되는 차량을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«오염물질» : LegalTerm .indoorAir :=
  ⟨"오염물질", "제2조제3호", "“오염물질”이라 함은 실내공간의 공기오염의 원인이 되는 가스와 떠다니는 입자상물질 등으로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«환기설비» : LegalTerm .indoorAir :=
  ⟨"환기설비", "제2조제4호", "“환기설비”라 함은 오염된 실내공기를 밖으로 내보내고 신선한 바깥공기를 실내로 끌어들여 실내공간의 공기를 쾌적한 상태로 유지시키는 설비를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공기정화설비» : LegalTerm .indoorAir :=
  ⟨"공기정화설비", "제2조제5호", "“공기정화설비”라 함은 실내공간의 오염물질을 없애거나 줄이는 설비로서 환기설비의 안에 설치되거나, 환기설비와는 따로 설치된 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조의3제5항. 기본계획 수립ㆍ변경 시 관계 중앙행정기관의 장과 시ㆍ도지사 모두에게 통지. -/
abbrev notice (adopted changed agenciesNotified governorsNotified : Prop) : Prop :=
  adopted ∨ changed → agenciesNotified ∧ governorsNotified

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의3제1항. 실내공기질 관리 기본계획 중 ‘5년마다’. -/
abbrev cycle4s3p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의3제3항. 실내공기질 관리 기본계획 중 각 호의 결합(모두). -/
abbrev allItems4s3p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조의5제3항. 실내공기질 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조의5제1항. 지하역사의 실내공기질 관리 중 ‘5년마다’. -/
abbrev cycle9s5p1 (years : Nat) : Prop :=
  years = 5

/-- 제11조제1항. 오염물질 방출 건축자재의 사용제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조의3. 시험기관 지정의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조의4제1항. 시험기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제11조의4제1항. 시험기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound11s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조의4제1항제3호. 시험기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound11s4p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조의4제1항제6호. 시험기관의 지정 취소 등 중 ‘1년 이내’. -/
abbrev bound11s4p1i6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제11조의4제1항제6호. 시험기관의 지정 취소 등 중 ‘1년 이상’. -/
abbrev bound11s4p1i6n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제11조의9제1항. 라돈관리계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle11s9p1 (years : Nat) : Prop :=
  years = 5

/-- 제11조의9제2항. 라돈관리계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems11s9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조의3제1항. 실내공기질 관리 우수시설의 지정 등 중 ‘4년 이상’. -/
abbrev bound12s3p1 (years : Nat) : Prop :=
  years ≥ 4

/-- 제12조의3제4항. 실내공기질 관리 우수시설의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의4제2항. 실내공기질 관리 우수시설의 재지정 등 중 ‘4년 이내’. -/
abbrev bound12s4p2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제12조의5제1항. 실내환경관리센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의5제3항. 실내환경관리센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s5p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의6제2항. 실내공기질 관리 종합정보망의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의5. 규제의 재검토 중 ‘5년마다’. -/
abbrev cycle13s5 (years : Nat) : Prop :=
  years = 5

/-- 제14조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound14p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount14p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제15조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare15 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제16조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제16조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제16조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount16p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제16조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 item5 item6 item7s2 item7s3 item8 item8s2 item8s3 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10

/-- 제16조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount16p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.IndoorAir
