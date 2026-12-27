import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 교통약자의 이동편의 증진법 -/

namespace KoreanLaw.AccessibleTransport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«교통약자» : LegalTerm .accessibleTransport :=
  ⟨"교통약자", "제2조제1호", "\"교통약자\"란 장애인, 고령자, 임산부, 영유아를 동반한 사람, 어린이 등 일상생활에서 이동에 불편을 느끼는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교통수단» : LegalTerm .accessibleTransport :=
  ⟨"교통수단", "제2조제2호", "\"교통수단\"이란 사람을 운송하는 데 이용되는 것으로서 다음 각 목의 어느 하나에 해당하는 운송수단을 말한다.\n가. 「여객자동차 운수사업법」 제3조제1항제1호에 따른 노선 여객자동차운송사업에 사용되는 승합자동차(이하 \"버스\"라 한다)\n나. 「도시철도법」 제2조제2호에 따른 도시철도의 운행에 사용되는 차량\n다. 「철도산업발전기본법」 제3조제4호에 따른 철도차량 중 여객을 운송하기 위한 철도차량\n라. 「궤도운송법」 제2조제3호나목의 궤도차량 중 사람을 운송하는 궤도차량\n마. 「항공안전법」 제2조제1호에 따른 항공기 중 민간항공에 사용되는 비행기\n바. 「해운법」 제2조제2호에 따른 해상여객운송사업에 사용되는 선박\n사. 그 밖에 대통령령으로 정하는 운송수단"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«여객시설» : LegalTerm .accessibleTransport :=
  ⟨"여객시설", "제2조제3호", "\"여객시설\"이란 다음 각 목의 어느 하나에 해당하는 시설로서 여객의 교통수단 이용을 위하여 제공되는 시설 또는 인공구조물을 말한다.\n가. 「여객자동차 운수사업법」 제2조제5호에 따른 여객자동차터미널 및 같은 법 제3조제1항제1호에 따른 노선 여객자동차운송사업에 사용되는 정류장\n나. 「도시철도법」 제2조제2호에 따른 도시철도 중 차량을 제외한 도시철도시설\n다. 「철도산업발전기본법」 제3조제2호에 따른 철도시설\n라. 「궤도운송법」 제2조제3호에 따른 궤도시설 중 궤도차량을 제외한 시설\n마. 「도시교통정비 촉진법」 제2조제3호에 따른 환승시설\n바. 「공항시설법」 제2조제3호 및 제7호에 따른 공항 및 공항시설\n사. 「항만법」 제2조제2호에 따른 무역항 및 같은 조 제3호에 따른 연안항에 설치되어 있는 항만시설\n아. 그 밖에 대통령령으로 정하는 시설 또는 인공구조물"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«도로» : LegalTerm .accessibleTransport :=
  ⟨"도로", "제2조제4호", "\"도로\"란 「도로법」 제2조제1호에 따른 도로(「도로법」 제2조제2호에 따른 도로의 부속물을 포함한다) 및 같은 법 제108조에 따라 같은 법이 준용되는 도로를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«교통사업자» : LegalTerm .accessibleTransport :=
  ⟨"교통사업자", "제2조제5호", "\"교통사업자\"란 「여객자동차 운수사업법」, 「도시철도법」, 「철도사업법」, 「궤도운송법」, 「항공사업법」, 「공항시설법」, 「항만법」, 「해운법」 등의 관계 법령에 따라 교통행정기관으로부터 면허ㆍ허가ㆍ인가ㆍ위탁 등을 받거나 교통행정기관에 등록ㆍ신고 등을 하고 교통수단을 운행ㆍ운항하거나 여객시설을 설치ㆍ운영하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«교통행정기관» : LegalTerm .accessibleTransport :=
  ⟨"교통행정기관", "제2조제6호", "\"교통행정기관\"이란 교통수단의 운행ㆍ운항 또는 여객시설의 설치ㆍ운영에 관하여 교통사업자를 지도ㆍ감독하는 중앙행정기관의 장, 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다) 또는 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«이동편의시설» : LegalTerm .accessibleTransport :=
  ⟨"이동편의시설", "제2조제7호", "\"이동편의시설\"이란 휠체어 탑승설비, 장애인용 승강기, 점자블록 등 장애인을 위한 보도(步道), 임산부가 모유수유를 할 수 있는 휴게시설 등 교통약자가 교통수단, 여객시설 또는 도로를 이용할 때 편리하게 이동할 수 있도록 하기 위한 시설과 설비를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«특별교통수단» : LegalTerm .accessibleTransport :=
  ⟨"특별교통수단", "제2조제8호", "\"특별교통수단\"이란 이동에 심한 불편을 느끼는 교통약자의 이동을 지원하기 위하여 휠체어 탑승설비 등을 장착한 차량을 말한다."⟩

/-- 제16조제2항. 설치 선언. -/
def «설치».«이동지원센터» : Institution .accessibleTransport :=
  ⟨"이동지원센터", "제16조제2항", .qualified, "시장이나 군수는 특별교통수단을 이용하려는 교통약자와 특별교통수단을 운행하는 자를 통신수단 등을 통하여 연결하여 주는 이동지원센터를 설치하여야 한다. 다만, 도지사가 특별교통수단의 효과적 운영을 위하여 관할 행정구역 내의 시장ㆍ군수와 협의하여 이동지원센터를 제3항에 따른 광역이동지원센터와 통합하여 운영하는 경우에는 그러하지 아니하다."⟩

/-- 제16조제3항. 설치 선언. -/
def «설치».«광역이동지원센터» : Institution .accessibleTransport :=
  ⟨"광역이동지원센터", "제16조제3항", .required, "도지사는 특별교통수단의 효과적 운영 및 관할 행정구역 내 시ㆍ군 간 특별교통수단의 원활한 환승ㆍ연계를 지원하기 위하여 광역이동지원센터를 설치하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 교통약자 이동편의 증진계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item7s2 ∧ item8 ∧ item9

/-- 제7조의2제2항. 교통약자 이동편의 증진 지원계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제9조. 이동편의시설의 설치 대상 중 각 호의 결합(어느 하나). -/
abbrev anyItem9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의2제1항. 승무원 등에 대한 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의2제5항. 승무원 등에 대한 교육 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 도시철도의 이용 보장 중 ‘10분의 1 이상’. -/
abbrev ratio15p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제16조의3제2항. 장애인전용주차구역의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의4제2항. 특별교통수단 운전업무 종사요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의4제5항. 특별교통수단 운전업무 종사요건 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s4p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의2제4항. 교통수단 등 인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의6. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조. 시정명령 중 ‘1년 이내’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조의2제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount29s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제29조의2제5항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual29s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제31조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제32조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare32 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제33조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제33조제3항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount33p3 (won : Nat) : Prop :=
  won ≤ 200000

end KoreanLaw.AccessibleTransport
