import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군에서의 형의 집행 및 군수용자의 처우에 관한 법률 -/

namespace KoreanLaw.MilitaryCorrections

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군수형자» : LegalTerm .militaryCorrections :=
  ⟨"군수형자", "제2조제1호", "“군수형자”란 「군사법원법」에 따라 징역형, 금고형 또는 구류형을 선고받아 그 형이 확정된 사람과 벌금이나 과료를 완납하지 아니하여 같은 법 제533조에 따라 노역장유치 명령을 받은 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군미결수용자» : LegalTerm .militaryCorrections :=
  ⟨"군미결수용자", "제2조제2호", "“군미결수용자”란 「군사법원법」에 따라 형사피의자 또는 형사피고인으로서 체포되거나 구속영장의 집행을 받은 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사형확정자» : LegalTerm .militaryCorrections :=
  ⟨"사형확정자", "제2조제3호", "“사형확정자”란 「군사법원법」에 따라 사형을 선고받아 그 형이 확정되었으나 형이 집행되지 아니한 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«군수용자» : LegalTerm .militaryCorrections :=
  ⟨"군수용자", "제2조제4호", "“군수용자”란 군수형자, 군미결수용자, 사형확정자, 그 밖에 법률과 적법한 절차에 따라 군교도소, 군교도소 지소(支所) 및 군미결수용실(이하 “군교정시설”이라 한다)에 수용된 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«소장» : LegalTerm .militaryCorrections :=
  ⟨"소장", "제2조제5호", "“소장”이란 군교도소장, 군교도소 지소의 장 및 군미결수용실이 설치된 부대의 장을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«군교도관» : LegalTerm .militaryCorrections :=
  ⟨"군교도관", "제2조제6호", "“군교도관”이란 군교정시설에서 군수용자의 계호(戒護), 군교정시설의 운영 및 경비 등의 업무를 담당하는 장교, 준사관, 부사관 및 군무원을 말한다."⟩

/-- 제87조제4항. 정의 선언. -/
def «정의».«보안장비» : LegalTerm .militaryCorrections :=
  ⟨"보안장비", "제87조제4항", "제3항에서 “보안장비”란 교도봉, 가스분사기, 가스총, 최루탄 등 사람의 생명과 신체 보호, 군수용자의 도주 방지 및 시설의 안전과 질서유지를 위하여 교도관등이 사용하는 장비와 기구를 말한다."⟩

/-- 제97조제1항. 설치 선언. -/
def «설치».«징벌위원회» : Institution .militaryCorrections :=
  ⟨"징벌위원회", "제97조제1항", .required, "징벌대상자의 징벌을 결정하기 위하여 군교정시설에 징벌위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제104조. 설치 선언. -/
def «설치».«가석방심사위원회» : Institution .militaryCorrections :=
  ⟨"가석방심사위원회", "제104조", .required, "「형법」 제72조에 따른 가석방의 적격 여부를 심사하기 위하여 교도소에 가석방심사위원회(이하 이 장에서 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제97조제4항. 징벌위원회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 군교정시설의 순회점검 중 ‘매년’의 주기. -/
abbrev annual7 (years : Nat) : Prop :=
  years = 1

/-- 제11조제1항. 구분수용의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 군수용자에 대한 금품 교부 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제2항. 접견 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조. 접견의 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제44조제5항. 서신수수 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조제3항. 종교행사의 참석 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제2항. 라디오 청취와 텔레비전 시청 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제1항. 위로금ㆍ조위금 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제1항. 귀휴 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조제1항. 귀휴 중 ‘6개월 이상’. -/
abbrev bound66p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제66조제1항. 귀휴 중 ‘21년 이상’. -/
abbrev bound66p1n2 (years : Nat) : Prop :=
  years ≥ 21

/-- 제66조제1항. 귀휴 중 ‘20일 이내’. -/
abbrev bound66p1n3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제66조제2항. 귀휴 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제2항. 귀휴 중 ‘5일 이내’. -/
abbrev bound66p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제67조. 귀휴의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제1항. 보호실 수용 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제2항. 보호실 수용 중 ‘15일 이내’. -/
abbrev bound82p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제82조제3항. 보호실 수용 중 ‘7일 이내’. -/
abbrev bound82p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제83조제1항. 진정실 수용 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제2항. 진정실 수용 중 ‘24시간 이내’. -/
abbrev bound83p2 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제83조제3항. 진정실 수용 중 ‘12시간 이내’. -/
abbrev bound83p3 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제84조제1항. 보호장비의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제87조제1항. 강제력의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제87조제2항. 강제력의 행사 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제88조제1항. 무기의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제89조제4항. 재난 시의 조치 중 ‘24시간 이내’. -/
abbrev bound89p4 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제90조제1항. 수용을 위한 체포 중 ‘72시간 이내’. -/
abbrev bound90p1 (hours : Nat) : Prop :=
  hours ≤ 72

/-- 제92조. 포상 중 각 호의 결합(어느 하나). -/
abbrev anyItem92 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제93조. 징벌 중 각 호의 결합(어느 하나). -/
abbrev anyItem93 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제96조제2항. 징벌대상자의 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조제2항. 징벌위원회 중 ‘5명 이상 7명 이하’. -/
abbrev bound97p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제97조제2항. 징벌위원회 중 ‘1명 이상’. -/
abbrev bound97p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제97조제4항. 징벌위원회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes97p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제100조제1항. 징벌 집행의 유예 등 중 ‘2개월 이상 6개월 이하’. -/
abbrev bound100p1 (months : Nat) : Prop :=
  months ≥ 2 ∧ months ≤ 6

/-- 제101조제2항. 소장 면담 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제105조제1항. 위원회의 구성 중 ‘5명 이상 9명 이하’. -/
abbrev bound105p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제106조제2항. 가석방 적격심사 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes106p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제107조제1항. 가석방 허가 중 ‘5일 이내’. -/
abbrev bound107p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제109조제1항. 석방시기 중 ‘12시간 이내’. -/
abbrev bound109p1 (hours : Nat) : Prop :=
  hours ≤ 12

/-- 제109조제3항. 석방시기 중 ‘5시간 이내’. -/
abbrev bound109p3 (hours : Nat) : Prop :=
  hours ≤ 5

/-- 제113조제2항. 시신의 인도 등 중 ‘3일 이내’. -/
abbrev bound113p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제116조제1항. 주류의 반입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제116조제1항. 주류의 반입 등 중 ‘6개월 이하’. -/
abbrev bound116p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제116조제1항. 주류의 반입 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount116p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제117조. 출석의무의 위반 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem117 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제117조. 출석의무의 위반 등 중 ‘1년 이하’. -/
abbrev bound117 (years : Nat) : Prop :=
  years ≤ 1

/-- 제117조제1호. 출석의무의 위반 등 중 ‘24시간 이내’. -/
abbrev bound117i1 (hours : Nat) : Prop :=
  hours ≤ 24

end KoreanLaw.MilitaryCorrections
