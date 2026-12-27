import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 다중이용업소의 안전관리에 관한 특별법 -/

namespace KoreanLaw.PublicVenues

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«다중이용업» : LegalTerm .publicVenues :=
  ⟨"다중이용업", "제2조제1항제1호", "\"다중이용업\"이란 불특정 다수인이 이용하는 영업 중 화재 등 재난 발생 시 생명ㆍ신체ㆍ재산상의 피해가 발생할 우려가 높은 것으로서 대통령령으로 정하는 영업을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«안전시설등» : LegalTerm .publicVenues :=
  ⟨"안전시설등", "제2조제1항제2호", "\"안전시설등\"이란 소방시설, 비상구, 영업장 내부 피난통로, 그 밖의 안전시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«실내장식물» : LegalTerm .publicVenues :=
  ⟨"실내장식물", "제2조제1항제3호", "\"실내장식물\"이란 건축물 내부의 천장 또는 벽에 설치하는 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«화재위험평가» : LegalTerm .publicVenues :=
  ⟨"화재위험평가", "제2조제1항제4호", "\"화재위험평가\"란 다중이용업의 영업소(이하 \"다중이용업소\"라 한다)가 밀집한 지역 또는 건축물에 대하여 화재 발생 가능성과 화재로 인한 불특정 다수인의 생명ㆍ신체ㆍ재산상의 피해 및 주변에 미치는 영향을 예측ㆍ분석하고 이에 대한 대책을 마련하는 것을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«밀폐구조의 영업장» : LegalTerm .publicVenues :=
  ⟨"밀폐구조의 영업장", "제2조제1항제5호", "\"밀폐구조의 영업장\"이란 지상층에 있는 다중이용업소의 영업장 중 채광ㆍ환기ㆍ통풍 및 피난 등이 용이하지 못한 구조로 되어 있으면서 대통령령으로 정하는 기준에 해당하는 영업장을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«영업장의 내부구획» : LegalTerm .publicVenues :=
  ⟨"영업장의 내부구획", "제2조제1항제6호", "\"영업장의 내부구획\"이란 다중이용업소의 영업장 내부를 이용객들이 사용할 수 있도록 벽 또는 칸막이 등을 사용하여 구획된 실(室)을 만드는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조의4. 화재배상책임보험의 청구 후 지체 없는 결정과 결정일부터 14일 이내 지급. -/
abbrev payment (promptDecision paidToVictim : Prop) (daysFromDecision : Nat) : Prop :=
  promptDecision ∧ paidToVictim ∧ daysFromDecision ≤ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 안전관리기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 안전관리기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item5s2 item5s3 item5s4 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item5s2 ∧ item5s3 ∧ item5s4 ∧ item6 ∧ item7

/-- 제5조제3항. 안전관리기본계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제1항. 집행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 관련 행정기관의 통보사항 중 ‘14일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제7조제2항. 관련 행정기관의 통보사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 관련 행정기관의 통보사항 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제3항. 관련 행정기관의 통보사항 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제1항. 다중이용업소의 안전관리기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제3항. 다중이용업소의 안전관리기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조의2제1항. 영업장의 내부구획 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의3제1항. 화재배상책임보험 가입 촉진 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의3제3항제1호. 화재배상책임보험 가입 촉진 및 관리 중 ‘1개월 이내’. -/
abbrev bound13s3p3i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제13조의3제4항. 화재배상책임보험 가입 촉진 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의4. 보험금의 지급 중 ‘14일 이내’. -/
abbrev bound13s4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제13조의6. 화재배상책임보험 계약의 해제ㆍ해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 다중이용업주의 안전사고 보고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 다중이용업소에 대한 화재위험평가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 화재위험평가 대행자의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제1항. 평가대행자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제17조제1항. 평가대행자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound17p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제1호. 평가대행자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound17p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항제3호. 평가대행자의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound17p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항제10호. 평가대행자의 등록취소 등 중 ‘2년 이내’. -/
abbrev bound17p1i10 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조제1항제10호. 평가대행자의 등록취소 등 중 ‘2년 이상’. -/
abbrev bound17p1i10n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제20조제1항. 법령위반업소의 공개 중 ‘2회 이상’. -/
abbrev bound20p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제23조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 벌칙 중 ‘1년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare24 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제25조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item2s2 item2s3 item3 item3s2 item4 item5 item6 item6s2 item6s3 item6s4 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item7 ∨ item8

/-- 제25조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제26조제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조제4항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual26p4 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.PublicVenues
