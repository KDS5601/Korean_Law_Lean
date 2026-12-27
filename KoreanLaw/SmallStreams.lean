import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소하천정비법 -/

namespace KoreanLaw.SmallStreams

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소하천» : LegalTerm .smallStreams :=
  ⟨"소하천", "제2조제1호", "“소하천”이란 「하천법」의 적용 또는 준용을 받지 아니하는 하천으로서 제3조에 따라 그 명칭과 구간이 지정ㆍ고시된 하천을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소하천구역» : LegalTerm .smallStreams :=
  ⟨"소하천구역", "제2조제2호", "“소하천구역”이란 제3조의3에 따라 결정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소하천시설» : LegalTerm .smallStreams :=
  ⟨"소하천시설", "제2조제3호", "“소하천시설”이란 소하천의 이용ㆍ관리를 위하여 설치하는 다음 각 목의 시설을 말한다.\n가. 제방(堤防), 호안(護岸) 등 물길의 안정을 위한 시설\n나. 보(洑), 수문(水門), 배수펌프장[제방에 수문 등이 설치되어 소하천과 일체(一體)로 관리할 필요가 있는 시설만을 말한다], 저수지, 저류지 등 소하천 수위의 조절을 위한 시설\n다. 그 밖에 대통령령으로 정하는 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«소하천등 정비» : LegalTerm .smallStreams :=
  ⟨"소하천등 정비", "제2조제4호", "“소하천등 정비”란 다음 각 목의 어느 하나에 해당하는 것의 신설ㆍ개축 또는 준설(浚渫)ㆍ보수 등에 관한 공사를 말한다.\n가. 소하천\n나. 소하천구역\n다. 소하천시설\n라. 제4조에 따라 지정ㆍ고시된 소하천 예정지(이하 “소하천 예정지”라 한다)"⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«기초소하천관리위원회» : Institution .smallStreams :=
  ⟨"기초소하천관리위원회", "제26조제1항", .qualified, "소하천등 정비사업 및 유지ㆍ관리 등에 관한 사항을 심의하기 위하여 시ㆍ도지사 소속으로 광역소하천관리위원회를, 관리청 소속으로 기초소하천관리위원회를 둔다. 다만, 특별자치시장의 경우에는 광역소하천관리위원회를 두되, 광역소하천관리위원회에서 기초소하천관리위원회의 심의사항도 함께 심의한다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«광역소하천관리위원회» : Institution .smallStreams :=
  ⟨"광역소하천관리위원회", "제26조제1항", .qualified, "소하천등 정비사업 및 유지ㆍ관리 등에 관한 사항을 심의하기 위하여 시ㆍ도지사 소속으로 광역소하천관리위원회를, 관리청 소속으로 기초소하천관리위원회를 둔다. 다만, 특별자치시장의 경우에는 광역소하천관리위원회를 두되, 광역소하천관리위원회에서 기초소하천관리위원회의 심의사항도 함께 심의한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조의2제2항. 타인 토지 출입 전 일시·장소 통지 상대방과 사전 통지가 곤란한 경우 대통령령상 방법. -/
abbrev entryNotice (impracticable owner possessor manager timeAndPlace prescribedMethod : Prop)
    (daysBefore : Nat) : Prop :=
  ((¬impracticable → (owner ∨ possessor ∨ manager) ∧ timeAndPlace ∧ daysBefore ≥ 3) ∧
    (impracticable → prescribedMethod))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의3제1항. 소하천구역의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem3s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제4항. 소하천 예정지의 고시 중 ‘2년 이내’. -/
abbrev bound4p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제4조의2제1항. 권리ㆍ의무의 승계 등 중 ‘30일 이내’. -/
abbrev bound4s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제4조의2제2항. 권리ㆍ의무의 승계 등 중 ‘20일 이내’. -/
abbrev bound4s2p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제6조제1항. 소하천정비종합계획의 수립 중 ‘10년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조제2항. 소하천정비종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제3항. 소하천정비종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p3 (years : Nat) : Prop :=
  years = 5

/-- 제7조제1항. 소하천정비중기계획의 수립 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제3항. 관리청이 아닌 자의 소하천등 정비 중 ‘20일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제10조제4항. 관리청이 아닌 자의 소하천등 정비 중 ‘10일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조의2제4항. 다른 법률에 따른 인가ㆍ허가 등의 의제 중 ‘30일 이내’. -/
abbrev bound10s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조의3제1항. 소하천등 정비 준공검사ㆍ준공인가 등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 소하천등의 점용 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제14조제5항. 소하천등의 점용 등 중 ‘1년 이내’. -/
abbrev bound14p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조제6항. 소하천등의 점용 등 중 ‘20일 이내’. -/
abbrev bound14p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제14조제7항. 소하천등의 점용 등 중 ‘10일 이내’. -/
abbrev bound14p7 (days : Nat) : Prop :=
  days ≤ 10

/-- 제17조. 법령 위반자 등에 대한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem17 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제18조. 공익을 위한 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의3제1항. 행정대집행의 적용 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의4제1항. 이행강제금 중 ‘1천만원 이하’(원 단위). -/
abbrev amount18s4p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제20조. 허가의 실효 중 ‘3개월 이내’. -/
abbrev bound20 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제4항. 점용료 등의 징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의2제1항. 폐천부지등의 관리 중 ‘3년 이내’. -/
abbrev bound24s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제25조. 폐천부지등의 교환ㆍ유상양여 중 각 호의 결합(모두). -/
abbrev allItems25 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제26조의4제2항. 소하천 정보체계의 구축 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조. 벌칙 중 ‘1년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare28 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제29조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제29조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount29p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SmallStreams
