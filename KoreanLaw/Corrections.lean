import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 형의 집행 및 수용자의 처우에 관한 법률 -/

namespace KoreanLaw.Corrections

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수용자» : LegalTerm .corrections :=
  ⟨"수용자", "제2조제1호", "“수용자”란 수형자ㆍ미결수용자ㆍ사형확정자 등 법률과 적법한 절차에 따라 교도소ㆍ구치소 및 그 지소(이하 “교정시설”이라 한다)에 수용된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수형자» : LegalTerm .corrections :=
  ⟨"수형자", "제2조제2호", "“수형자”란 징역형ㆍ금고형 또는 구류형의 선고를 받아 그 형이 확정되어 교정시설에 수용된 사람과 벌금 또는 과료를 완납하지 아니하여 노역장 유치명령을 받아 교정시설에 수용된 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«미결수용자» : LegalTerm .corrections :=
  ⟨"미결수용자", "제2조제3호", "“미결수용자”란 형사피의자 또는 형사피고인으로서 체포되거나 구속영장의 집행을 받아 교정시설에 수용된 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사형확정자» : LegalTerm .corrections :=
  ⟨"사형확정자", "제2조제4호", "“사형확정자”란 사형의 선고를 받아 그 형이 확정되어 교정시설에 수용된 사람을 말한다."⟩

/-- 제62조제1항. 설치 선언. -/
def «설치».«분류처우위원회» : Institution .corrections :=
  ⟨"분류처우위원회", "제62조제1항", .required, "수형자의 개별처우계획, 가석방심사신청 대상자 선정, 그 밖에 수형자의 분류처우에 관한 중요 사항을 심의ㆍ의결하기 위하여 교정시설에 분류처우위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제100조제4항. 정의 선언. -/
def «정의».«보안장비» : LegalTerm .corrections :=
  ⟨"보안장비", "제100조제4항", "제3항에서 “보안장비”란 교도봉ㆍ가스분사기ㆍ가스총ㆍ최루탄 등 사람의 생명과 신체의 보호, 도주의 방지 및 시설의 안전과 질서유지를 위하여 교도관이 사용하는 장비와 기구를 말한다."⟩

/-- 제111조제1항. 설치 선언. -/
def «설치».«징벌위원회» : Institution .corrections :=
  ⟨"징벌위원회", "제111조제1항", .required, "징벌대상자의 징벌을 결정하기 위하여 교정시설에 징벌위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제119조. 설치 선언. -/
def «설치».«가석방심사위원회» : Institution .corrections :=
  ⟨"가석방심사위원회", "제119조", .required, "「형법」 제72조에 따른 가석방의 적격 여부를 심사하기 위하여 법무부장관 소속으로 가석방심사위원회(이하 이 장에서 “위원회”라 한다)를 둔다."⟩

/-- 제129조제1항. 설치 선언. -/
def «설치».«교정자문위원회» : Institution .corrections :=
  ⟨"교정자문위원회", "제129조제1항", .required, "수용자의 관리ㆍ교정교화 등 사무에 관한 지방교정청장의 자문에 응하기 위하여 지방교정청에 교정자문위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제120조제1항. 위원회의 구성. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ 5 ≤ members ∧ members ≤ 9

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle5s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조의2제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems5s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제6조제1항. 교정시설의 규모 및 설비 중 ‘500명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 500

/-- 제8조. 교정시설의 순회점검 중 ‘1회 이상’. -/
abbrev bound8 (times : Nat) : Prop :=
  times ≥ 1

/-- 제8조. 교정시설의 순회점검 중 ‘매년’의 주기. -/
abbrev annual8 (years : Nat) : Prop :=
  years = 1

/-- 제12조제1항. 구분수용의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제2항. 분리수용 중 ‘19세 이상’. -/
abbrev bound13p2 (age : Nat) : Prop :=
  age ≥ 19

/-- 제13조제2항. 분리수용 중 ‘19세 미만’. -/
abbrev bound13p2n2 (age : Nat) : Prop :=
  age < 19

/-- 제16조의2. 간이입소절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 수용자에 대한 금품 전달 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제1항. 보관금품의 반환 등 중 ‘1개월 이내’. -/
abbrev bound29p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제41조제3항. 접견 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제4항. 접견 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조. 접견의 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제5항. 편지수수 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제45조제3항. 종교행사의 참석 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제2항. 라디오 청취와 텔레비전 시청 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항. 유아의 양육 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제6항. 처우 중 ‘19세 미만’. -/
abbrev bound57p6 (age : Nat) : Prop :=
  age < 19

/-- 제62조제2항. 분류처우위원회 중 ‘5명 이상 7명 이하’. -/
abbrev bound62p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제71조제2항. 작업시간 등 중 ‘12시간 이내’. -/
abbrev bound71p2 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제71조제3항. 작업시간 등 중 ‘8시간 이내’. -/
abbrev bound71p3 (hours : Nat) : Prop :=
  hours ≤ 8

/-- 제71조제4항. 작업시간 등 중 ‘19세 미만’. -/
abbrev bound71p4 (age : Nat) : Prop :=
  age < 19

/-- 제74조제1항. 위로금ㆍ조위금 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제1항. 귀휴 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제77조제1항. 귀휴 중 ‘6개월 이상’. -/
abbrev bound77p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제77조제1항. 귀휴 중 ‘21년 이상’. -/
abbrev bound77p1n2 (years : Nat) : Prop :=
  years ≥ 21

/-- 제77조제1항. 귀휴 중 ‘20일 이내’. -/
abbrev bound77p1n3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제77조제2항. 귀휴 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제2항. 귀휴 중 ‘5일 이내’. -/
abbrev bound77p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제78조. 귀휴의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조제1항. 보호실 수용 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제95조제2항. 보호실 수용 중 ‘15일 이내’. -/
abbrev bound95p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제96조제1항. 진정실 수용 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제96조제2항. 진정실 수용 중 ‘24시간 이내’. -/
abbrev bound96p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제97조제1항. 보호장비의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제100조제1항. 강제력의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제100조제2항. 강제력의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제101조제1항. 무기의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제102조제4항. 재난 시의 조치 중 ‘24시간 이내’. -/
abbrev bound102p4 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제103조제1항. 수용을 위한 체포 중 ‘72시간 이내’. -/
abbrev bound103p1 (hours : Nat) : Prop :=
  hours ≤ 72

/-- 제106조. 포상 중 각 호의 결합(어느 하나). -/
abbrev anyItem106 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제107조. 징벌 중 각 호의 결합(어느 하나). -/
abbrev anyItem107 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제109조제2항. 징벌의 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem109p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제110조제1항. 징벌대상자의 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem110p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제111조제2항. 징벌위원회 중 ‘5명 이상 7명 이하’. -/
abbrev bound111p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제111조제2항. 징벌위원회 중 ‘3명 이상’. -/
abbrev bound111p2n2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제112조제4항. 징벌의 집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제112조제5항. 징벌의 집행 중 ‘1회 이상’. -/
abbrev bound112p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제114조제1항. 징벌집행의 유예 중 ‘2개월 이상 6개월 이하’. -/
abbrev bound114p1 (months : Nat) : Prop :=
  months ≥ 2 ∧ months ≤ 6

/-- 제116조제2항. 소장 면담 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제117조의2제2항. 정보공개청구 중 ‘2회 이상’. -/
abbrev bound117s2p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제120조제1항. 위원회의 구성 중 ‘5명 이상 9명 이하’. -/
abbrev bound120p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제122조제1항. 가석방 허가 중 ‘5일 이내’. -/
abbrev bound122p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제124조제1항. 석방시기 중 ‘12시간 이내’. -/
abbrev bound124p1 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제124조제3항. 석방시기 중 ‘5시간 이내’. -/
abbrev bound124p3 (hours : Nat) : Prop :=
  hours ≤ 5

/-- 제128조제2항. 시신의 인도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem128p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제129조제2항. 교정자문위원회 중 ‘10명 이상 15명 이하’. -/
abbrev bound129p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제132조제1항. 금지물품을 지닌 경우 중 ‘2년 이하’. -/
abbrev bound132p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제132조제1항. 금지물품을 지닌 경우 중 ‘2천만원 이하’(원 단위). -/
abbrev amount132p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제132조제2항. 금지물품을 지닌 경우 중 ‘1년 이하’. -/
abbrev bound132p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제132조제2항. 금지물품을 지닌 경우 중 ‘1천만원 이하’(원 단위). -/
abbrev amount132p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제133조제1항. 금지물품의 반입 중 ‘3년 이하’. -/
abbrev bound133p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제133조제1항. 금지물품의 반입 중 ‘3천만원 이하’(원 단위). -/
abbrev amount133p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제133조제2항. 금지물품의 반입 중 ‘1년 이하’. -/
abbrev bound133p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제133조제2항. 금지물품의 반입 중 ‘1천만원 이하’(원 단위). -/
abbrev amount133p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제133조제3항. 금지물품의 반입 중 ‘2년 이하’. -/
abbrev bound133p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제133조제3항. 금지물품의 반입 중 ‘2천만원 이하’(원 단위). -/
abbrev amount133p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제134조. 출석의무 위반 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem134 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제134조. 출석의무 위반 등 중 ‘1년 이하’. -/
abbrev bound134 (years : Nat) : Prop :=
  years ≤ 1

/-- 제134조제1호. 출석의무 위반 등 중 ‘24시간 이내’. -/
abbrev bound134i1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제135조. 녹화 등의 금지 중 ‘1년 이하’. -/
abbrev bound135 (years : Nat) : Prop :=
  years ≤ 1

/-- 제135조. 녹화 등의 금지 중 ‘1천만원 이하’(원 단위). -/
abbrev amount135 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Corrections
