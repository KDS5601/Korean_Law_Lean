import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 치료감호 등에 관한 법률 -/

namespace KoreanLaw.MedicalTreatmentCustody

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«치료감호대상자» : LegalTerm .medicalTreatmentCustody :=
  ⟨"치료감호대상자", "제2조제1항", "이 법에서 “치료감호대상자”란 다음 각 호의 어느 하나에 해당하는 자로서 치료감호시설에서 치료를 받을 필요가 있고 재범의 위험성이 있는 자를 말한다.\n1. 「형법」 제10조제1항에 따라 벌하지 아니하거나 같은 조 제2항에 따라 형을 감경할 수 있는 심신장애인으로서 금고 이상의 형에 해당하는 죄를 지은 자\n2. 마약ㆍ향정신성의약품ㆍ대마, 그 밖에 남용되거나 해독(害毒)을 끼칠 우려가 있는 물질이나 알코올을 식음(食飮)ㆍ섭취ㆍ흡입ㆍ흡연 또는 주입받는 습벽이 있거나 그에 중독된 자로서 금고 이상의 형에 해당하는 죄를 지은 자\n3. 소아성기호증(小兒性嗜好症), 성적가학증(性的加虐症) 등 성적 성벽(性癖)이 있는 정신성적 장애인으로서 금고 이상의 형에 해당하는 성폭력범죄를 지은 자"⟩

/-- 제2조의3. 정의 선언. -/
def «정의».«치료명령대상자» : LegalTerm .medicalTreatmentCustody :=
  ⟨"치료명령대상자", "제2조의3", "이 법에서 “치료명령대상자”란 다음 각 호의 어느 하나에 해당하는 자로서 통원치료를 받을 필요가 있고 재범의 위험성이 있는 자를 말한다.\n1. 「형법」 제10조제2항에 따라 형을 감경할 수 있는 심신장애인으로서 금고 이상의 형에 해당하는 죄를 지은 자\n2. 알코올을 식음하는 습벽이 있거나 그에 중독된 자로서 금고 이상의 형에 해당하는 죄를 지은 자\n3. 마약ㆍ향정신성의약품ㆍ대마, 그 밖에 대통령령으로 정하는 남용되거나 해독을 끼칠 우려가 있는 물질을 식음ㆍ섭취ㆍ흡입ㆍ흡연 또는 주입받는 습벽이 있거나 그에 중독된 자로서 금고 이상의 형에 해당하는 죄를 지은 자"⟩

/-- 제16조의2제1항. 정의 선언. -/
def «정의».«치료감호시설» : LegalTerm .medicalTreatmentCustody :=
  ⟨"치료감호시설", "제16조의2제1항", "제16조제1항에서 “치료감호시설”이란 다음 각 호의 시설을 말한다.\n1. 국립법무병원\n2. 국가가 설립ㆍ운영하는 국립정신의료기관 중 법무부장관이 지정하는 기관(이하 “지정법무병원”이라 한다)"⟩

/-- 제37조제1항. 설치 선언. -/
def «설치».«치료감호심의위원회» : Institution .medicalTreatmentCustody :=
  ⟨"치료감호심의위원회", "제37조제1항", .required, "치료감호 및 보호관찰의 관리와 집행에 관한 사항을 심사ㆍ결정하기 위하여 법무부에 치료감호심의위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제50조제2항. 설치 선언. -/
def «설치».«군치료감호심의위원회» : Institution .medicalTreatmentCustody :=
  ⟨"군치료감호심의위원회", "제50조제2항", .required, "「군사법원법」 제2조제1항 각 호의 어느 하나에 해당하는 자에 대한 치료감호의 관리와 그 집행사항을 심사ㆍ결정하기 위하여 국방부에 군치료감호심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제44조의2제3항. 선고유예와 집행유예의 보호관찰기간. 집행유예 시 법원이 단축한 경우를 구분한다. -/
abbrev probation (sentenceDeferred shortened : Bool) (months suspension : Nat) : Prop :=
  0 < months ∧ (if sentenceDeferred then months = 12 else
    if shortened then months ≤ suspension else months = suspension)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1항. 치료감호대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제2조의3. 치료명령대상자 중 각 호의 결합(어느 하나). -/
abbrev anyItem2s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조제1항. 치료감호영장 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조. 치료감호의 독립 청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제1항. 치료감호시설 간 이송 중 ‘6개월마다’. -/
abbrev cycle21s2p1 (months : Nat) : Prop :=
  months = 6

/-- 제22조. 가종료 등의 심사ㆍ결정 중 ‘6개월마다’. -/
abbrev cycle22 (months : Nat) : Prop :=
  months = 6

/-- 제22조. 가종료 등의 심사ㆍ결정 중 ‘6개월마다’. -/
abbrev cycle22n2 (months : Nat) : Prop :=
  months = 6

/-- 제25조의3제1항. 격리 등 제한의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조. 운영실태 등 점검 중 ‘2회 이상’. -/
abbrev bound31 (times : Nat) : Prop :=
  times ≥ 2

/-- 제32조제1항. 보호관찰 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제3항. 보호관찰 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조의2제2항. 유치 및 유치기간 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의2제3항. 유치 및 유치기간 등 중 ‘48시간 이내’. -/
abbrev bound33s2p3 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제33조의2제4항. 유치 및 유치기간 등 중 ‘24시간 이내’. -/
abbrev bound33s2p4 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제33조의2제5항. 유치 및 유치기간 등 중 ‘48시간 이내’. -/
abbrev bound33s2p5 (hours : Nat) : Prop :=
  hours ≤ 48

/-- 제33조의2제7항. 유치 및 유치기간 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2항. 피보호관찰자 등의 신고 의무 중 ‘10일 이내’. -/
abbrev bound34p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제36조. 가종료 취소와 치료감호의 재집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제2항. 치료감호심의위원회 중 ‘6명 이내’. -/
abbrev bound37p2 (people : Nat) : Prop :=
  people ≤ 6

/-- 제37조제2항. 치료감호심의위원회 중 ‘3명 이내’. -/
abbrev bound37p2n2 (people : Nat) : Prop :=
  people ≤ 3

/-- 제38조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 의결 및 결정 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes41p1 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제52조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound52p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제2항. 벌칙 중 ‘2명 이상’. -/
abbrev bound52p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제52조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound52p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제52조제3항. 벌칙 중 ‘1년 이상’. -/
abbrev bound52p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제52조제4항. 벌칙 중 ‘2년 이상’. -/
abbrev bound52p4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제52조제5항. 벌칙 중 ‘10년 이하’. -/
abbrev bound52p5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제52조제6항. 벌칙 중 ‘10년 이하’. -/
abbrev bound52p6 (years : Nat) : Prop :=
  years ≤ 10

/-- 제52조제7항. 벌칙 중 ‘10년 이하’. -/
abbrev bound52p7 (years : Nat) : Prop :=
  years ≤ 10

/-- 제52조제8항. 벌칙 중 ‘5년 이하’. -/
abbrev bound52p8 (years : Nat) : Prop :=
  years ≤ 5

/-- 제52조제8항. 벌칙 중 ‘10년 이하’. -/
abbrev bound52p8n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제52조제8항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount52p8 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제52조제9항. 벌칙 중 ‘3년 이하’. -/
abbrev bound52p9 (years : Nat) : Prop :=
  years ≤ 3

/-- 제52조제9항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount52p9 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제52조제10항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제10항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound52p10 (months : Nat) : Prop :=
  months ≤ 6

/-- 제52조제10항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount52p10 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제52조제13항. 벌칙 중 ‘1년 이하’. -/
abbrev bound52p13 (years : Nat) : Prop :=
  years ≤ 1

/-- 제52조제13항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount52p13 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MedicalTreatmentCustody
