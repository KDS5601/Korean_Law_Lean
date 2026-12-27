import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 철도안전법 -/

namespace KoreanLaw.RailwaySafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«철도» : LegalTerm .railwaySafety :=
  ⟨"철도", "제2조제1호", "“철도”란 「철도산업발전기본법」(이하 “기본법”이라 한다) 제3조제1호에 따른 철도를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«전용철도» : LegalTerm .railwaySafety :=
  ⟨"전용철도", "제2조제2호", "“전용철도”란 「철도사업법」 제2조제5호에 따른 전용철도를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«철도시설» : LegalTerm .railwaySafety :=
  ⟨"철도시설", "제2조제3호", "“철도시설”이란 기본법 제3조제2호에 따른 철도시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«철도운영» : LegalTerm .railwaySafety :=
  ⟨"철도운영", "제2조제4호", "“철도운영”이란 기본법 제3조제3호에 따른 철도운영을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«철도차량» : LegalTerm .railwaySafety :=
  ⟨"철도차량", "제2조제5호", "“철도차량”이란 기본법 제3조제4호에 따른 철도차량을 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«철도용품» : LegalTerm .railwaySafety :=
  ⟨"철도용품", "제2조제5호의2", "“철도용품”이란 철도시설 및 철도차량 등에 사용되는 부품ㆍ기기ㆍ장치 등을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«열차» : LegalTerm .railwaySafety :=
  ⟨"열차", "제2조제6호", "“열차”란 선로를 운행할 목적으로 철도운영자가 편성하여 열차번호를 부여한 철도차량을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«선로» : LegalTerm .railwaySafety :=
  ⟨"선로", "제2조제7호", "“선로”란 철도차량을 운행하기 위한 궤도와 이를 받치는 노반(路盤) 또는 인공구조물로 구성된 시설을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«철도운영자» : LegalTerm .railwaySafety :=
  ⟨"철도운영자", "제2조제8호", "“철도운영자”란 철도운영에 관한 업무를 수행하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«철도시설관리자» : LegalTerm .railwaySafety :=
  ⟨"철도시설관리자", "제2조제9호", "“철도시설관리자”란 철도시설의 건설 또는 관리에 관한 업무를 수행하는 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«철도종사자» : LegalTerm .railwaySafety :=
  ⟨"철도종사자", "제2조제10호", "“철도종사자”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 철도차량의 운전업무에 종사하는 사람(이하 “운전업무종사자”라 한다)\n나. 철도차량의 운행을 집중 제어ㆍ통제ㆍ감시하는 업무(이하 “관제업무”라 한다)에 종사하는 사람\n다. 여객에게 승무(乘務) 서비스를 제공하는 사람(이하 “여객승무원”이라 한다)\n라. 여객에게 역무(驛務) 서비스를 제공하는 사람(이하 “여객역무원”이라 한다)\n마. 철도차량의 운행선로 또는 그 인근에서 철도시설의 건설 또는 관리와 관련한 작업의 협의ㆍ지휘ㆍ감독ㆍ안전관리 등의 업무에 종사하도록 철도운영자 또는 철도시설관리자가 지정한 사람(이하 “작업책임자”라 한다)\n바. 철도차량의 운행선로 또는 그 인근에서 철도시설의 건설 또는 관리와 관련한 작업의 일정을 조정하고 해당 선로를 운행하는 열차의 운행일정을 조정하는 사람(이하 “철도운행안전관리자”라 한다)\n사. 그 밖에 철도운영 및 철도시설관리와 관련하여 철도차량의 안전운행 및 질서유지와 철도차량 및 철도시설의 점검ㆍ정비 등에 관한 업무에 종사하는 사람으로서 대통령령으로 정하는 사람"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«철도사고» : LegalTerm .railwaySafety :=
  ⟨"철도사고", "제2조제11호", "“철도사고”란 철도운영 또는 철도시설관리와 관련하여 사람이 죽거나 다치거나 물건이 파손되는 사고로 국토교통부령으로 정하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«철도준사고» : LegalTerm .railwaySafety :=
  ⟨"철도준사고", "제2조제12호", "“철도준사고”란 철도안전에 중대한 위해를 끼쳐 철도사고로 이어질 수 있었던 것으로 국토교통부령으로 정하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«운행장애» : LegalTerm .railwaySafety :=
  ⟨"운행장애", "제2조제13호", "“운행장애”란 철도사고 및 철도준사고 외에 철도차량의 운행에 지장을 주는 것으로서 국토교통부령으로 정하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«철도차량정비» : LegalTerm .railwaySafety :=
  ⟨"철도차량정비", "제2조제14호", "“철도차량정비”란 철도차량(철도차량을 구성하는 부품ㆍ기기ㆍ장치를 포함한다)을 점검ㆍ검사, 교환 및 수리하는 행위를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«철도차량정비기술자» : LegalTerm .railwaySafety :=
  ⟨"철도차량정비기술자", "제2조제15호", "“철도차량정비기술자”란 철도차량정비에 관한 자격, 경력 및 학력 등을 갖추어 제24조의2에 따라 국토교통부장관의 인정을 받은 사람을 말한다."⟩

/-- 제48조의5제2항. 정의 선언. -/
def «정의».«직무장비» : LegalTerm .railwaySafety :=
  ⟨"직무장비", "제48조의5제2항", "제1항에서의 “직무장비”란 철도특별사법경찰관리가 휴대하여 범인검거와 피의자 호송 등의 직무수행에 사용하는 수갑, 포승, 가스분사기, 가스발사총(고무탄 발사겸용인 것을 포함한다. 이하 같다), 전자충격기, 경비봉을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제26조의2제3항. 제1항제1호 형식승인 취소 후 같은 형식 철도차량의 재승인 제한. -/
abbrev newApproval (revokedUnderItemOne sameType approved : Prop) (monthsFromRevocation : Nat) :
    Prop :=
  revokedUnderItemOne ∧ sameType ∧ monthsFromRevocation < 24 → ¬approved

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 철도안전 종합계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 철도안전 종합계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제6조의2제1항. 철도안전투자의 공시 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제1항. 승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의2제1항. 과징금 중 ‘30억원 이하’(원 단위). -/
abbrev amount9s2p1 (won : Nat) : Prop :=
  won ≤ 3000000000

/-- 제9조의5. 우수운영자 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제1항. 운전면허의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제2항. 운전면허의 결격사유 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조의2제1항. 운전적성검사기관의 지정취소 및 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조의2제1항. 운전적성검사기관의 지정취소 및 업무정지 중 ‘6개월 이내’. -/
abbrev bound15s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제3항. 운전면허의 갱신 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항제1호. 운전면허의 갱신 중 ‘10년 이내’. -/
abbrev bound19p3i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제20조제1항. 운전면허의 취소ㆍ정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8

/-- 제20조제1항. 운전면허의 취소ㆍ정지 등 중 ‘1년 이내’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3항. 운전면허의 취소ㆍ정지 등 중 ‘15일 이내’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제21조의7제1항제2호. 관제교육훈련 중 ‘5년 이상’. -/
abbrev bound21s7p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제21조의8제3항. 관제자격증명시험 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s8p3 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제21조의11제1항. 관제자격증명의 취소ㆍ정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s11p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제21조의11제1항. 관제자격증명의 취소ㆍ정지 등 중 ‘1년 이내’. -/
abbrev bound21s11p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의5제1항. 철도차량정비기술자의 인정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의5제2항. 철도차량정비기술자의 인정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제4항. 철도차량 형식승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의2제1항. 형식승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의4. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조의5제2항. 승계 중 ‘1개월 이내’. -/
abbrev bound26s5p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제26조의5제3항. 승계 중 ‘3개월 이내’. -/
abbrev bound26s5p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제26조의7제1항. 철도차량 제작자승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조의7제1항. 철도차량 제작자승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound26s7p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항. 제작 또는 판매 중지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의3제1항. 철도차량의 운행제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의6제3항. 철도차량정비 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s6p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의8. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s8 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조의10제1항. 인증정비조직의 인증 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조의10제1항. 인증정비조직의 인증 취소 등 중 ‘6개월 이내’. -/
abbrev bound38s10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조의13제3항. 정밀안전진단기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s13p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제38조의13제3항. 정밀안전진단기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound38s13p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조의14제2항. 정밀안전진단 결과의 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation38s14p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조의3제4항. 영상기록장치의 설치ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제1항. 열차운행의 일시 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 철도종사자의 음주 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제44조의2제3항. 위험물 포장 및 용기의 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조의2제6항. 위험물 포장 및 용기의 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조의2제6항. 위험물 포장 및 용기의 검사 등 중 ‘6개월 이내’. -/
abbrev bound44s2p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조의3제5항. 위험물취급에 관한 교육 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s3p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의3제5항. 위험물취급에 관한 교육 등 중 ‘6개월 이내’. -/
abbrev bound44s3p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조제1항. 철도보호지구에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조제1항. 여객열차에서의 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제48조제1항. 철도 보호 및 질서유지를 위한 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제48조의3제5항. 보안검색장비의 성능인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s3p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의4제3항. 시험기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s4p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조의4제3항. 시험기관의 지정 등 중 ‘1년 이내’. -/
abbrev bound48s4p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조. 사람 또는 물건에 대한 퇴거 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제69조의5제1항. 철도안전 전문인력 분야별 자격의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem69s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제69조의5제1항. 철도안전 전문인력 분야별 자격의 취소ㆍ정지 중 ‘1년 이내’. -/
abbrev bound69s5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제73조제1항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item1s2 item2 item2s2 item3 item4 item4s2 item5 item5s2 item6 item7 item7s2 item7s3 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item10

/-- 제75조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item4 item4s2 item4s3 item5 item6 item7 item8 item8s2 item8s3 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item11

/-- 제76조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem76 (item1 item2 item2s2 item2s3 item2s4 item2s5 item2s6 item2s7 item2s8 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item2s5 ∨ item2s6 ∨ item2s7 ∨ item2s8 ∨ item3

/-- 제78조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound78p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제78조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound78p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제78조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount78p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제78조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound78p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제78조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount78p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제78조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount78p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제78조제5항. 벌칙 중 ‘3년 이하’. -/
abbrev bound78p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조제5항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount78p5 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제78조제6항. 벌칙 중 ‘2년 이하’. -/
abbrev bound78p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제78조제6항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount78p6 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound79p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제79조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount79p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제79조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item2 item3 item3s2 item3s3 item3s4 item4 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제79조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound79p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제79조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount79p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제79조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound79p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제79조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound79p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount79p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제79조제5항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount79p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제79조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조의2제1항. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound79s2p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제79조의2제1항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount79s2p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제79조의2제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79s2p1n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조의2제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조의2제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound79s2p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제79조의2제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount79s2p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제80조제2항제1호. 형의 가중 중 ‘2년 이상 6년 이하’. -/
abbrev bound80p2i1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 6

/-- 제80조제2항제1호. 형의 가중 중 ‘1천만원 이상’(원 단위). -/
abbrev amount80p2i1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제80조제2항제1호. 형의 가중 중 ‘3천만원 이하’(원 단위). -/
abbrev amount80p2i1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제80조제2항제2호. 형의 가중 중 ‘1년 이상 6년 이하’. -/
abbrev bound80p2i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 6

/-- 제80조제2항제2호. 형의 가중 중 ‘500만원 이상’(원 단위). -/
abbrev amount80p2i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제80조제2항제2호. 형의 가중 중 ‘3천만원 이하’(원 단위). -/
abbrev amount80p2i2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제80조제3항. 형의 가중 중 ‘7년 이상’. -/
abbrev bound80p3 (years : Nat) : Prop :=
  years ≥ 7

/-- 제80조제5항. 형의 가중 중 ‘5년 이하’. -/
abbrev bound80p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제80조제5항. 형의 가중 중 ‘5천만원 이하’(원 단위). -/
abbrev amount80p5 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제81조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare81 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제82조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item2s2 item4 item5 item6 item7 item8 item9 item9s2 item9s3 item9s4 item9s5 item9s6 item10 item10s2 item13s2 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item9s4 ∨ item9s5 ∨ item9s6 ∨ item10 ∨ item10s2 ∨ item13s2 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제82조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제82조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 item2s2 item3 item4 item5 item6 item7 item7s2 item7s3 item7s4 item7s5 item8 item8s2 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item7s5 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제82조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount82p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제82조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p3 (item1 item4 : Prop) : Prop :=
  item1 ∨ item4

/-- 제82조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount82p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제82조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p4 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제82조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount82p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제82조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제5항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount82p5 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.RailwaySafety
