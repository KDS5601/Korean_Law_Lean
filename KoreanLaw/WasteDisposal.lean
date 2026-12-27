import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 폐기물관리법 -/

namespace KoreanLaw.WasteDisposal

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«폐기물» : LegalTerm .wasteDisposal :=
  ⟨"폐기물", "제2조제1호", "“폐기물”이란 쓰레기, 연소재(燃燒滓), 오니(汚泥), 폐유(廢油), 폐산(廢酸), 폐알칼리 및 동물의 사체(死體) 등으로서 사람의 생활이나 사업활동에 필요하지 아니하게 된 물질을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«생활폐기물» : LegalTerm .wasteDisposal :=
  ⟨"생활폐기물", "제2조제2호", "“생활폐기물”이란 사업장폐기물 외의 폐기물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사업장폐기물» : LegalTerm .wasteDisposal :=
  ⟨"사업장폐기물", "제2조제3호", "“사업장폐기물”이란 「대기환경보전법」, 「물환경보전법」 또는 「소음ㆍ진동관리법」에 따라 배출시설을 설치ㆍ운영하는 사업장이나 그 밖에 대통령령으로 정하는 사업장에서 발생하는 폐기물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지정폐기물» : LegalTerm .wasteDisposal :=
  ⟨"지정폐기물", "제2조제4호", "“지정폐기물”이란 사업장폐기물 중 폐유ㆍ폐산 등 주변 환경을 오염시킬 수 있거나 의료폐기물(醫療廢棄物) 등 인체에 위해(危害)를 줄 수 있는 해로운 물질로서 대통령령으로 정하는 폐기물을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«의료폐기물» : LegalTerm .wasteDisposal :=
  ⟨"의료폐기물", "제2조제5호", "“의료폐기물”이란 보건ㆍ의료기관, 동물병원, 시험ㆍ검사기관 등에서 배출되는 폐기물 중 인체에 감염 등 위해를 줄 우려가 있는 폐기물과 인체 조직 등 적출물(摘出物), 실험 동물의 사체 등 보건ㆍ환경보호상 특별한 관리가 필요하다고 인정되는 폐기물로서 대통령령으로 정하는 폐기물을 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«의료폐기물 전용용기» : LegalTerm .wasteDisposal :=
  ⟨"의료폐기물 전용용기", "제2조제5호의2", "“의료폐기물 전용용기”란 의료폐기물로 인한 감염 등의 위해 방지를 위하여 의료폐기물을 넣어 수집ㆍ운반 또는 보관에 사용하는 용기를 말한다."⟩

/-- 제2조제5호의3. 정의 선언. -/
def «정의».«처리» : LegalTerm .wasteDisposal :=
  ⟨"처리", "제2조제5호의3", "“처리”란 폐기물의 수집, 운반, 보관, 재활용, 처분을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«처분» : LegalTerm .wasteDisposal :=
  ⟨"처분", "제2조제6호", "“처분”이란 폐기물의 소각(燒却)ㆍ중화(中和)ㆍ파쇄(破碎)ㆍ고형화(固形化) 등의 중간처분과 매립하거나 해역(海域)으로 배출하는 등의 최종처분을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«재활용» : LegalTerm .wasteDisposal :=
  ⟨"재활용", "제2조제7호", "“재활용”이란 다음 각 목의 어느 하나에 해당하는 활동을 말한다.\n가. 폐기물을 재사용ㆍ재생이용하거나 재사용ㆍ재생이용할 수 있는 상태로 만드는 활동\n나. 폐기물로부터 「에너지법」 제2조제1호에 따른 에너지를 회수하거나 회수할 수 있는 상태로 만들거나 폐기물을 연료로 사용하는 활동으로서 기후에너지환경부령으로 정하는 활동"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«폐기물처리시설» : LegalTerm .wasteDisposal :=
  ⟨"폐기물처리시설", "제2조제8호", "“폐기물처리시설”이란 폐기물의 중간처분시설, 최종처분시설 및 재활용시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«폐기물감량화시설» : LegalTerm .wasteDisposal :=
  ⟨"폐기물감량화시설", "제2조제9호", "“폐기물감량화시설”이란 생산 공정에서 발생하는 폐기물의 양을 줄이고, 사업장 내 재활용을 통하여 폐기물 배출을 최소화하는 시설로서 대통령령으로 정하는 시설을 말한다."⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«폐기물 처리 공제조합» : Institution .wasteDisposal :=
  ⟨"폐기물 처리 공제조합", "제41조제1항", .optional, "폐기물 처리사업에 필요한 각종 보증과 방치폐기물의 처리이행을 보증하기 위하여 폐기물처리업자와 폐기물처리 신고자는 폐기물 처리 공제조합(이하 “조합”이라 한다)을 설립할 수 있다."⟩

/-- 제48조의3제1항. 설치 선언. -/
def «설치».«폐기물처리자문위원회» : Institution .wasteDisposal :=
  ⟨"폐기물처리자문위원회", "제48조의3제1항", .required, "제48조제4항에 따라 기후에너지환경부장관, 시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장의 자문에 응하기 위하여 기후에너지환경부에 폐기물처리자문위원회(이하 이 조에서 “위원회”라 한다)를 둔다."⟩

/-- 제58조의2제1항. 설치 선언. -/
def «설치».«한국폐기물협회» : Institution .wasteDisposal :=
  ⟨"한국폐기물협회", "제58조의2제1항", .optional, "폐기물처리시설 설치ㆍ운영자, 폐기물처리업자, 폐기물과 관련된 단체 등 대통령령으로 정하는 자는 폐기물에 관한 조사ㆍ연구ㆍ기술개발ㆍ정보보급 등 폐기물분야의 발전을 도모하기 위하여 기후에너지환경부장관의 허가를 받아 한국폐기물협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제39조제3항. 검사대상 사업자에 대한 검사계획 사전 통지와 예외. -/
abbrev inspection (urgent frustrated notified : Prop) (leadDays : Nat) : Prop :=
  ¬urgent ∧ ¬frustrated → notified ∧ leadDays ≥ 7

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제13조의2제2항. 폐기물의 재활용 원칙 및 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조의3제6항. 폐기물의 재활용 시 환경성평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의4제1항. 재활용환경성평가기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의4제6항. 재활용환경성평가기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s4p6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조의4제6항. 재활용환경성평가기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound13s4p6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제8항제2호. 생활폐기물의 처리 등 중 ‘1회 이상’. -/
abbrev bound14p8i2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조제8항제2호. 생활폐기물의 처리 등 중 ‘매년’의 주기. -/
abbrev annual14p8i2 (years : Nat) : Prop :=
  years = 1

/-- 제14조제8항제3호. 생활폐기물의 처리 등 중 ‘6개월 이상’. -/
abbrev bound14p8i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조제8항제3호. 생활폐기물의 처리 등 중 ‘3개월 이내’. -/
abbrev bound14p8i3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제8항제4호. 생활폐기물의 처리 등 중 ‘6개월 이상’. -/
abbrev bound14p8i4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조제8항제5호. 생활폐기물의 처리 등 중 ‘6개월 이내’. -/
abbrev bound14p8i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조제8항제5호. 생활폐기물의 처리 등 중 ‘6개월 이상’. -/
abbrev bound14p8i5n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제14조의2제1항. 생활폐기물 수집ㆍ운반 대행자에 대한 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount14s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제14조의3제1항. 음식물류 폐기물 발생 억제 계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual14s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조의4제1항. 생활계 유해폐기물 처리계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual14s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조의5제1항. 생활폐기물 수집ㆍ운반 관련 안전기준 등 중 ‘매년’의 주기. -/
abbrev annual14s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조의6제2항. 생활폐기물 중 특정 품목의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제3항. 생활폐기물배출자의 처리 협조 등 중 ‘매년’의 주기. -/
abbrev annual15p3 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제3항. 음식물류 폐기물 배출자의 의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 사업장폐기물배출자의 의무 등 중 ‘20일 이내’. -/
abbrev bound17p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제17조제6항. 사업장폐기물배출자의 의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제6항제3호. 사업장폐기물배출자의 의무 등 중 ‘100분의 10 이상’. -/
abbrev ratio17p6i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제17조의5제1항. 폐기물분석전문기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의5제1항제2호. 폐기물분석전문기관 지정의 취소 등 중 ‘2개월 이내’. -/
abbrev bound17s5p1i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제17조의5제2항. 폐기물분석전문기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조의5제2항. 폐기물분석전문기관 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound17s5p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조의5제2항제6호. 폐기물분석전문기관 지정의 취소 등 중 ‘1년 이내’. -/
abbrev bound17s5p2i6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조의5제2항제6호. 폐기물분석전문기관 지정의 취소 등 중 ‘1년 이상’. -/
abbrev bound17s5p2i6n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제25조제12항. 폐기물처리업 중 ‘20일 이내’. -/
abbrev bound25p12 (days : Nat) : Prop :=
  days ≤ 20

/-- 제25조제14항. 폐기물처리업 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p14 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제17항. 폐기물처리업 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p17 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제2항. 전용용기 제조업 중 ‘20일 이내’. -/
abbrev bound25s2p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제25조의3제6항. 폐기물처리업의 적합성확인 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조. 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 item3 item3s2 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제27조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item1s2 item1s3 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제2항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound27p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제2항제20호. 허가의 취소 등 중 ‘1년 이내’. -/
abbrev bound27p2i20 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조제2항제20호. 허가의 취소 등 중 ‘1년 이상’. -/
abbrev bound27p2i20n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조의2제1항. 전용용기 제조업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조의2제1항제2호. 전용용기 제조업 등록의 취소 등 중 ‘2개월 이내’. -/
abbrev bound27s2p1i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제27조의2제2항. 전용용기 제조업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제27조의2제2항. 전용용기 제조업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound27s2p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조의2제2항제2호. 전용용기 제조업 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound27s2p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 폐기물처리업자에 대한 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제5항. 폐기물처리시설의 설치 중 ‘20일 이내’. -/
abbrev bound29p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제30조의2제1항. 폐기물처리시설 검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의2제7항. 폐기물처리시설 검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2p7 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제30조의2제7항. 폐기물처리시설 검사기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound30s2p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제30조의2제7항제2호. 폐기물처리시설 검사기관의 지정 등 중 ‘2개월 이내’. -/
abbrev bound30s2p7i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제31조제3항. 폐기물처리시설의 관리 중 ‘3년마다’. -/
abbrev cycle31p3 (years : Nat) : Prop :=
  years = 3

/-- 제33조제5항. 권리ㆍ의무의 승계 등 중 ‘30일 이내’. -/
abbrev bound33p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제35조제1항. 폐기물 처리 담당자 등에 대한 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 장부 등의 기록과 보존 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item1s2 item1s3 item2 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제37조제2항. 휴업과 폐업 등의 신고 중 ‘20일 이내’. -/
abbrev bound37p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제38조제1항. 보고서 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제1항. 보고서 제출 중 ‘매년’의 주기. -/
abbrev annual38p1 (years : Nat) : Prop :=
  years = 1

/-- 제38조제4항. 보고서 제출 중 ‘매년’의 주기. -/
abbrev annual38p4 (years : Nat) : Prop :=
  years = 1

/-- 제38조제5항. 보고서 제출 중 ‘매년’의 주기. -/
abbrev annual38p5 (years : Nat) : Prop :=
  years = 1

/-- 제40조제1항. 폐기물처리업자 등의 방치폐기물 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제7항. 폐기물처리업자 등의 방치폐기물 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 폐기물처리 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제3항. 폐기물처리 신고 중 ‘20일 이내’. -/
abbrev bound46p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제46조제7항. 폐기물처리 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제7항. 폐기물처리 신고 중 ‘6개월 이내’. -/
abbrev bound46p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조의2제1항. 폐기물처리 신고자에 대한 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조의2제1항. 폐기물처리 신고자에 대한 과징금 처분 중 ‘2천만원 이하’(원 단위). -/
abbrev amount46s2p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제47조의2제3항. 폐기물의 반입정지명령 중 ‘10일 이내’. -/
abbrev bound47s2p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제48조제1항. 폐기물 처리에 대한 조치명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제48조의3제2항. 폐기물처리자문위원회 중 ‘5명 이상 9명 이하’. -/
abbrev bound48s3p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제48조의4제2항. 폐기물적정처리추진센터 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조의5제1항. 과징금 중 ‘3배 이하’. -/
abbrev bound48s5p1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제49조제2항. 대집행 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제5항. 폐기물처리시설의 사후관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조의2제1항. 폐기물처리시설의 사후관리 의무 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의2제2항. 폐기물처리시설의 사후관리 의무 승계 중 ‘1개월 이내’. -/
abbrev bound50s2p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제51조제4항. 폐기물처리시설의 사후관리이행보증금 중 ‘매년’의 주기. -/
abbrev annual51p4 (years : Nat) : Prop :=
  years = 1

/-- 제54조제1항. 사용종료 또는 폐쇄 후의 토지 이용 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제59조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제61조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem61 (item1 item2 item3 item4 item5 item5s2 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7

/-- 제62조의3. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle62s3 (years : Nat) : Prop :=
  years = 3

/-- 제63조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조. 벌칙 중 ‘7년 이하’. -/
abbrev bound63 (years : Nat) : Prop :=
  years ≤ 7

/-- 제63조. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount63 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제64조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 item4 item5 item6 item7 item8 item8s2 item8s3 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9

/-- 제64조. 벌칙 중 ‘5년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 5

/-- 제64조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제65조. 벌칙 중 ‘3년 이하’. -/
abbrev bound65 (years : Nat) : Prop :=
  years ≤ 3

/-- 제65조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount65 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제66조. 벌칙 중 ‘2년 이하’. -/
abbrev bound66 (years : Nat) : Prop :=
  years ≤ 2

/-- 제66조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount66 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제67조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare67 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제68조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1s2 item1s3 item1s4 item1s5 item1s6 item1s7 item3s2 item3s3 item3s4 item4 item5 item6 item6s2 item8 item9 item10 item11 : Prop) : Prop :=
  item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item1s7 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제68조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount68p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제68조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p2 (item1 item1s3 item5 item6 item7 item9 item9s2 item9s3 item9s4 item10 item11 item12 item12s2 item12s3 item12s4 : Prop) : Prop :=
  item1 ∨ item1s3 ∨ item5 ∨ item6 ∨ item7 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item9s4 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item12s3 ∨ item12s4

/-- 제68조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount68p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제68조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p3 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item7 item7s2 item8 item9 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item12 ∨ item13 ∨ item14

/-- 제68조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount68p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WasteDisposal
