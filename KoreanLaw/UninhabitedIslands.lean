import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 무인도서의 보전 및 관리에 관한 법률 -/

namespace KoreanLaw.UninhabitedIslands

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«무인도서» : LegalTerm .uninhabitedIslands :=
  ⟨"무인도서", "제2조제1호", "“무인도서”란 바다로 둘러싸여 있고 만조 시에 해수면 위로 드러나는 자연적으로 형성된 땅으로서 사람이 거주(정착하여 지속적으로 경제활동을 하는 것을 말한다. 이하 같다)하지 아니하는 곳을 말한다. 다만, 다음 각 목에 해당하는 사유로 인하여 제한적 지역에만 사람이 거주하는 도서는 무인도서로 본다.\n가. 「항로표지법」 제2조제1호에 따른 항로표지의 운영\n나. 「항만법」 제2조제5호나목1)에 따른 항행 보조시설의 운영\n다. 「수산업법」에 따른 적법한 어로행위를 위한 일시 거주\n라. 군사상 목적 또는 치안을 위한 주둔\n마. 제16조에 따라 개발사업계획의 승인을 받은 무인도서의 개발(거주시설을 포함하여 개발하는 경우에는 개발공사의 준공 전까지만 해당한다)\n바. 그 밖에 관계 행정기관의 허가ㆍ승인 등을 받은 목적의 수행"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«주변해역» : LegalTerm .uninhabitedIslands :=
  ⟨"주변해역", "제2조제2호", "“주변해역”이란 무인도서의 만조수위선(滿潮水位線)으로부터 거리가 1킬로미터 이내의 바다 중 「항만법」 제2조제4호에 따른 항만구역 등 대통령령으로 정하는 바다를 제외한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«간조노출지» : LegalTerm .uninhabitedIslands :=
  ⟨"간조노출지", "제2조제3호", "“간조노출지(干潮露出地)”란 간조 시에는 해수면 위로 드러나고 만조 시에는 해수면 아래로 잠기는 자연적으로 형성된 땅을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«영해기점무인도서» : LegalTerm .uninhabitedIslands :=
  ⟨"영해기점무인도서", "제2조제4호", "“영해기점무인도서”란 「영해 및 접속수역법」 제2조제1항 및 제2항에 따라 통상의 기선(基線) 또는 직선의 기선으로 인정되는 무인도서와 국제법에 따라 영해의 폭을 측정하는 기선으로 인정되는 간조노출지를 말한다."⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«한국무인도서보전협회» : Institution .uninhabitedIslands :=
  ⟨"한국무인도서보전협회", "제30조제1항", .optional, "무인도서의 보전과 관리에 관한 정책ㆍ제도의 조사ㆍ연구 및 교육ㆍ홍보 등의 사업을 하기 위하여 한국무인도서보전협회(이하 “협회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제1항. 해양수산부장관의 무인도서 종합 실태조사 주기와 부령상 사유에 의한 수시 조사. -/
abbrev survey (conducted prescribedReason maySurveyAsNeeded : Prop) (years : Nat) : Prop :=
  (conducted ∧ years = 10) ∧ (prescribedReason → maySurveyAsNeeded)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application5p2 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제6조제1항. 종합관리계획 중 ‘10년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조제3항. 종합관리계획 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제9조제1항. 실태조사 중 ‘10년마다’. -/
abbrev cycle9p1 (years : Nat) : Prop :=
  years = 10

/-- 제9조제4항. 실태조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조제2항. 절대보전무인도서에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의3제2항. 이용가능무인도서에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의4. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 개발사업계획의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항제3호. 개발사업계획의 취소 등 중 ‘2년 이상’. -/
abbrev bound17p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제17조제1항제3호. 개발사업계획의 취소 등 중 ‘1년 이상’. -/
abbrev bound17p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제18조제3항. 인ㆍ허가등의 의제 중 ‘20일 이내’. -/
abbrev bound18p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제20조제2항. 중지명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 토지매수의 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 권리ㆍ의무의 승계 중 ‘1개월 이내’. -/
abbrev bound28p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제29조제1항. 무인도서 현황 등의 보고 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제2항. 무인도서 현황 등의 보고 중 ‘매년’의 주기. -/
abbrev annual29p2 (years : Nat) : Prop :=
  years = 1

/-- 제34조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound34p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제35조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount35p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제35조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount35p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item5

/-- 제37조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제37조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제37조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.UninhabitedIslands
