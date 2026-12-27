import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전공의의 수련환경 개선 및 지위 향상을 위한 법률 -/

namespace KoreanLaw.MedicalResidents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«전공의» : LegalTerm .medicalResidents :=
  ⟨"전공의", "제2조제1호", "“전공의(專攻醫)”란 「의료법」 제5조에 따른 의사면허를 받은 사람으로서 같은 법 제77조에 따라 전문의(專門醫) 자격을 취득하기 위하여 수련을 받는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수련병원등» : LegalTerm .medicalResidents :=
  ⟨"수련병원등", "제2조제2호", "“수련병원등”이란 전공의를 수련시키기 위하여 제13조에 따라 지정된 의료기관, 의과대학, 의학전문대학원 및 그 밖의 보건관계기관을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«지도전문의» : LegalTerm .medicalResidents :=
  ⟨"지도전문의", "제2조제3호", "“지도전문의”란 수련병원등의 장으로부터 제12조제1항에 따른 지정을 받은 사람으로서 수련병원등의 장의 지정에 따라 전공의 수련을 지도하는 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수련환경» : LegalTerm .medicalResidents :=
  ⟨"수련환경", "제2조제4호", "“수련환경”이란 전공의 수련을 위한 시설ㆍ인력ㆍ장비ㆍ진료실적 등 수련병원등 및 수련전문과목의 지정기준에 해당하는 사항, 수련시간ㆍ휴식시간 등 수련규칙 사항, 전공의 수련 교과 과정 및 보수 등 전공의 처우에 관한 사항 등을 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«수련환경평가위원회» : Institution .medicalResidents :=
  ⟨"수련환경평가위원회", "제15조제1항", .required, "보건복지부장관은 수련환경에 관한 다음 각 호의 사항을 심의하게 하기 위하여 보건복지부에 수련환경평가위원회(이하 “위원회”라 한다)를 둔다.\n1. 수련환경 개선 및 전공의의 지위 향상을 위한 정책 및 제도에 관한 사항\n2. 전공의종합계획에 관한 사항\n3. 전문의 자격 인정 및 수련 교과 과목에 관한 사항\n3의2. 연차별ㆍ전문과목별 전공의 수련과정에 관한 사항\n3의3. 제4조제3항 및 제4항의 의료사고ㆍ의료분쟁 예방조치 및 대응 등에 관한 사항\n3의4. 수련병원등의 제7조 및 제8조 준수 여부에 대한 평가 등에 관한 사항\n4. 제9조에 따른 수련규칙 항목 및 표준안에 관한 사항\n4의2. 제11조의2에 따른 폭행등 예방 및 대응지침에 관한 사항\n5. 제8조제4항 및 제8조의2제3항에 관한 사항\n5의2. 제12조의2제1항에 따른 지도전문의의 지정취소 및 업무정지에 관한 사항\n6. 제13조에 따른 수련병원등 및 수련전문과목의 지정 및 제14조에 따른 수련환경평가에 관한 사항\n6의2. 전공의 수련 실태파악 등에 관한 사항\n7. 전공의의 파견 수련 및 이동수련 등에 관한 사항\n8. 그 밖에 전공의 수련과 관련하여 위원회에서 심의가 필요하다고 보건복지부장관이 인정하는 사항"⟩

/-- 제15조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .medicalResidents :=
  ⟨"분과위원회", "제15조제5항", .optional, "위원회의 효율적인 운영을 위하여 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제2항. 수련환경평가위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 전공의종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제1항. 수련시간 등 중 ‘80시간 이내’. -/
abbrev bound7p1 (hours : Nat) : Prop :=
  hours ≤ 80

/-- 제7조제2항. 수련시간 등 중 ‘24시간 이내’. -/
abbrev bound7p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제7조제2항. 수련시간 등 중 ‘28시간 이내’. -/
abbrev bound7p2n2 (hours : Nat) : Prop :=
  hours ≤ 28

/-- 제11조의2제2항. 폭행등 예방 및 대응지침 중 각 호의 결합(모두). -/
abbrev allItems11s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제12조제1항. 지도전문의의 지정 중 각 호의 결합(모두). -/
abbrev allItems12p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제12조의2제1항. 지도전문의의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의2제1항제2호. 지도전문의의 지정취소 등 중 ‘8시간 이상’. -/
abbrev bound12s2p1i2 (hours : Nat) : Prop :=
  hours ≥ 8

/-- 제12조의2제1항제2호. 지도전문의의 지정취소 등 중 ‘3년마다’. -/
abbrev cycle12s2p1i2 (years : Nat) : Prop :=
  years = 3

/-- 제13조제2항. 수련병원등 및 수련전문과목의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제13조의2제1항. 이동수련 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 수련환경평가 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 수련환경평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제2항. 수련환경평가위원회 중 ‘15명 이내’. -/
abbrev bound15p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제19조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제19조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount19p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제19조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount19p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제19조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount19p4 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MedicalResidents
