import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 전세사기피해자 지원 및 주거안정에 관한 특별법 -/

namespace KoreanLaw.RentalFraud

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«주택» : LegalTerm .rentalFraud :=
  ⟨"주택", "제2조제1호", "“주택”이란 「주택임대차보호법」 제2조에 따른 주거용 건물(공부상 주거용 건물이 아니라도 임대차계약 체결 당시 임대차목적물의 구조와 실질이 주거용 건물이고 임차인의 실제 용도가 주거용인 경우를 포함한다)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«임대인등» : LegalTerm .rentalFraud :=
  ⟨"임대인등", "제2조제2호", "“임대인등”이란 임대인 또는 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 임대인의 대리인, 그 밖에 임대인을 위하여 주택의 임대에 관하여 업무를 처리하는 자\n나. 임대인의 의뢰를 받은 공인중개사(중개보조인을 포함한다)\n다. 임대인을 위하여 임차인을 모집하는 자(그 피고용인을 포함한다)\n라. 다수 임대인의 배후에 있는 동일인\n마. 라목의 동일인이 지배하거나 경제적 이익을 공유하는 조직\n바. 라목의 동일인이나 마목의 조직을 배후에 둔 다수의 임대인"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«전세사기피해자» : LegalTerm .rentalFraud :=
  ⟨"전세사기피해자", "제2조제3호", "“전세사기피해자”란 제3조의 요건을 모두 갖춘 자로서 제6조에 따른 전세사기피해지원위원회의 심의ㆍ의결을 거쳐 국토교통부장관이 결정한 임차인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전세사기피해자등» : LegalTerm .rentalFraud :=
  ⟨"전세사기피해자등", "제2조제4호", "“전세사기피해자등”이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 전세사기피해자\n나. 제3조제1항제1호ㆍ제3호 및 제4호의 요건을 모두 충족하는 자(같은 조 제2항 각 호의 어느 하나에 해당하는 경우는 제외한다)로서 제6조에 따른 전세사기피해지원위원회의 심의ㆍ의결을 거쳐 국토교통부장관이 결정한 임차인\n다. 제3조제1항제2호 및 제4호의 요건을 모두 충족하고 임차인으로서 임차주택(적법한 임대권한을 가지지 아니한 자와 임대차계약이 체결된 주택을 포함한다)을 인도(과거에 인도받았거나 인도가 불가능하였던 경우를 포함한다)받았으며, 「주민등록법」 제16조에 따라 전입신고를 하고 그 임대차계약증서상의 확정일자를 받은 자(제3조제2항 각 호의 어느 하나에 해당하는 경우는 제외한다)로서 제6조에 따른 전세사기피해지원위원회의 심의ㆍ의결을 거쳐 국토교통부장관이 결정한 임차인"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전세사기피해주택» : LegalTerm .rentalFraud :=
  ⟨"전세사기피해주택", "제2조제5호", "“전세사기피해주택”이란 전세사기피해자가 임차인인 임대차계약의 목적물인 주택(「주택임대차보호법」 제3조의3에 따라 임대차가 끝난 후 임차권등기를 마친 주택도 포함한다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«특정건축물» : LegalTerm .rentalFraud :=
  ⟨"특정건축물", "제2조제6호", "“특정건축물”이란 다음 각 목의 어느 하나에 해당하는 건축물을 말한다.\n가. 「건축법」 제11조 또는 제14조에 따라 건축허가를 받거나 건축신고를 하여야 하는 건축물을 건축허가를 받지 아니하거나 건축신고를 하지 아니하고 건축하거나 대수선한 건축물\n나. 「건축법」 제11조 또는 제14조에 따라 건축허가를 받거나 건축신고를 하고 건축하거나 대수선한 건축물로서 같은 법 제22조에 따른 사용승인을 받지 못한 건축물\n다. 「건축법」 제19조에 따른 용도변경 허가를 받지 아니하거나 신고를 하지 아니한 건축물"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«전세사기피해지원위원회» : Institution .rentalFraud :=
  ⟨"전세사기피해지원위원회", "제6조제1항", .required, "제14조에 따른 전세사기피해자등 결정에 관한 심의와 그 밖에 전세사기피해지원에 관한 중요 사항을 심의하기 위하여 국토교통부에 전세사기피해지원위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .rentalFraud :=
  ⟨"분과위원회", "제9조제1항", .optional, "다음 각 호의 사항을 효율적으로 심의ㆍ의결하기 위하여 위원회에 분과위원회를 둘 수 있다.\n1. 제14조 및 제15조에 따른 전세사기피해자등 결정\n2. 제17조에 따른 경매의 유예ㆍ정지, 제18조 및 제19조에 따른 압류주택의 매각 유예ㆍ정지 등에 관한 협조 요청\n3. 위원회에서 위임한 사항"⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«전세피해 및 예방지원센터» : Institution .rentalFraud :=
  ⟨"전세피해 및 예방지원센터", "제11조제1항", .optional, "다음 각 호의 자는 전세사기피해자등(제12조에 따라 전세사기피해자등 결정을 신청하려는 자를 포함한다)에 대하여 법률상담 및 금융ㆍ주거지원의 연계 등을 수행하기 위하여 전세피해 및 예방지원센터(이하 “전세피해지원센터”라 한다)를 설치ㆍ운영할 수 있다.\n1. 국가 또는 지방자치단체\n2.「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관\n3.「지방공기업법」에 따른 지방공사\n4. 그 밖에 제1호부터 제3호까지에 준하는 자로서 대통령령으로 정하는 자"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 전세사기피해자의 요건 중 각 호의 결합(모두). -/
abbrev allItems3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제3조제1항제2호. 전세사기피해자의 요건 중 ‘5억원 이하’(원 단위). -/
abbrev amount3p1i2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제3조제1항제3호. 전세사기피해자의 요건 중 ‘2인 이상’. -/
abbrev bound3p1i3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제3조제2항. 전세사기피해자의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조의2제1항. 실태조사 중 ‘6개월마다’. -/
abbrev cycle4s2p1 (months : Nat) : Prop :=
  months = 6

/-- 제6조제3항. 전세사기피해지원위원회 중 ‘30명 이내’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≤ 30

/-- 제6조제4항. 전세사기피해지원위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제6조제4항. 전세사기피해지원위원회 중 ‘1명 이상’. -/
abbrev bound6p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제6조제4항제1호. 전세사기피해지원위원회 중 ‘5년 이상’. -/
abbrev bound6p4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제4항제2호. 전세사기피해지원위원회 중 ‘5년 이상’. -/
abbrev bound6p4i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제4항제3호. 전세사기피해지원위원회 중 ‘5년 이상’. -/
abbrev bound6p4i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제4항제4호. 전세사기피해지원위원회 중 ‘5년 이상’. -/
abbrev bound6p4i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제6조제5항. 전세사기피해지원위원회 중 ‘10년 이상’. -/
abbrev bound6p5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제9조제2항. 분과위원회 중 ‘4명 이상 10명 이하’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≥ 4 ∧ people ≤ 10

/-- 제13조제2항. 피해사실의 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제3항. 피해사실의 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제5항. 피해사실의 조사 중 ‘30일 이내’. -/
abbrev bound13p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제3항. 전세사기피해자등 결정 중 ‘30일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제3항. 전세사기피해자등 결정 중 ‘15일 이내’. -/
abbrev bound14p3n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제14조의2. 전세사기피해자등 지원의 신청기간 중 ‘3년 이내’. -/
abbrev bound14s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조의2. 전세사기피해자등 지원의 신청기간 중 ‘1년 이내’. -/
abbrev bound14s2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제15조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제2항. 이의신청 중 ‘20일 이내’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제15조의2제1항. 전세사기피해자등 결정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조제2항. 정보체계의 구축ㆍ운용 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 경매의 유예ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제4항. 경매의 유예ㆍ정지 중 ‘1년 이내’. -/
abbrev bound17p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제2항. 국세의 체납으로 인하여 압류된 주택의 매각 유예ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제4항. 국세의 체납으로 인하여 압류된 주택의 매각 유예ㆍ정지 중 ‘1년 이내’. -/
abbrev bound18p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제2항. 지방세의 체납으로 인하여 압류된 주택의 매각 유예ㆍ중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제4항. 지방세의 체납으로 인하여 압류된 주택의 매각 유예ㆍ중지 중 ‘1년 이내’. -/
abbrev bound19p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제1항. 국세의 우선 징수에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제24조제1항. 지방세의 우선 징수에 대한 특례 중 각 호의 결합(모두). -/
abbrev allItems24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제25조제9항. 공공주택사업자 등의 전세사기피해주택 매입 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제10항. 공공주택사업자 등의 전세사기피해주택 매입 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의2제1항. 공공임대주택 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의3제5항. 공공주택사업자의 신탁사기피해주택 매입 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25s3p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조의6제3항. 「건축법」에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems25s6p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제25조의6제3항. 「건축법」에 관한 특례 중 ‘30일 이내’. -/
abbrev bound25s6p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의6제4항. 「건축법」에 관한 특례 중 ‘30일 이내’. -/
abbrev bound25s6p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의9제1항. 임차보증금의 최소보장 중 ‘90일 이내’. -/
abbrev bound25s9p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제25조의9제1항. 임차보증금의 최소보장 중 ‘30일 이내’. -/
abbrev bound25s9p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의9제2항. 임차보증금의 최소보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의10제1항. 최소보장금의 선지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의10제2항. 최소보장금의 선지급 중 ‘90일 이내’. -/
abbrev bound25s10p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제25조의10제2항. 최소보장금의 선지급 중 ‘30일 이내’. -/
abbrev bound25s10p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의11제1항. 최소지원금 및 선지급금의 반납 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의11제2항. 최소지원금 및 선지급금의 반납 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의12제1항. 최소지원금 및 선지급금 지급 등을 위한 조사 및 정보의 수집ㆍ활용 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25s12p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조의2제2항. 전세사기피해주택의 안전관리 및 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조의2제2항. 자료의 협조요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조. 벌칙 적용 시 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제33조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound33p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 30000000

end KoreanLaw.RentalFraud
