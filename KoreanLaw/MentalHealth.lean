import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률 -/

namespace KoreanLaw.MentalHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«정신질환자» : LegalTerm .mentalHealth :=
  ⟨"정신질환자", "제3조제1호", "“정신질환자”란 망상, 환각, 사고(思考)나 기분의 장애 등으로 인하여 독립적으로 일상생활을 영위하는 데 중대한 제약이 있는 사람을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«정신건강증진사업» : LegalTerm .mentalHealth :=
  ⟨"정신건강증진사업", "제3조제2호", "“정신건강증진사업”이란 정신건강 관련 교육ㆍ상담, 정신질환의 예방ㆍ치료, 정신질환자의 재활, 정신건강에 영향을 미치는 사회복지ㆍ교육ㆍ주거ㆍ근로 환경의 개선 등을 통하여 국민의 정신건강을 증진시키는 사업을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«정신건강복지센터» : LegalTerm .mentalHealth :=
  ⟨"정신건강복지센터", "제3조제3호", "“정신건강복지센터”란 정신건강증진시설, 「사회복지사업법」에 따른 사회복지시설(이하 “사회복지시설”이라 한다), 학교 및 사업장과 연계체계를 구축하여 지역사회에서의 정신건강증진사업 및 제33조부터 제38조까지, 제38조의2ㆍ제38조의3에 따른 정신질환자 복지서비스 지원사업(이하 “정신건강증진사업등”이라 한다)을 하는 다음 각 목의 기관 또는 단체를 말한다.\n가. 제15조제1항부터 제3항까지의 규정에 따라 국가 또는 지방자치단체가 설치ㆍ운영하는 기관\n나. 제15조제6항에 따라 국가 또는 지방자치단체로부터 위탁받아 정신건강증진사업등을 수행하는 기관 또는 단체"⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«정신건강증진시설» : LegalTerm .mentalHealth :=
  ⟨"정신건강증진시설", "제3조제4호", "“정신건강증진시설”이란 정신의료기관, 정신요양시설 및 정신재활시설을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«정신의료기관» : LegalTerm .mentalHealth :=
  ⟨"정신의료기관", "제3조제5호", "“정신의료기관”이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 「의료법」에 따른 정신병원\n나. 「의료법」에 따른 의료기관 중 제19조제1항 후단에 따른 기준에 적합하게 설치된 의원\n다. 「의료법」에 따른 병원급 의료기관에 설치된 정신건강의학과로서 제19조제1항 후단에 따른 기준에 적합한 기관"⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«정신요양시설» : LegalTerm .mentalHealth :=
  ⟨"정신요양시설", "제3조제6호", "“정신요양시설”이란 제22조에 따라 설치된 시설로서 정신질환자를 입소시켜 요양 서비스를 제공하는 시설을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«정신재활시설» : LegalTerm .mentalHealth :=
  ⟨"정신재활시설", "제3조제7호", "“정신재활시설”이란 제26조에 따라 설치된 시설로서 정신질환자 또는 정신건강상 문제가 있는 사람 중 대통령령으로 정하는 사람(이하 “정신질환자등”이라 한다)의 사회적응을 위한 각종 훈련과 생활지도를 하는 시설을 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«동료지원인» : LegalTerm .mentalHealth :=
  ⟨"동료지원인", "제3조제8호", "“동료지원인”이란 정신질환자등에 대한 상담 및 교육 등의 역할을 수행할 수 있도록 정신질환자이거나 정신질환자이었던 사람 중 보건복지부령으로 정하는 동료지원인 양성과정을 수료한 사람을 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«정신건강복지센터» : Institution .mentalHealth :=
  ⟨"정신건강복지센터", "제15조제1항", .optional, "보건복지부장관은 필요한 지역에서의 제12조제1항에 따른 소관 정신건강증진사업등의 제공 및 연계 사업을 전문적으로 수행하게 하기 위하여 정신건강복지센터를 설치ㆍ운영할 수 있다."⟩

/-- 제15조제2항. 설치 선언. -/
def «설치».«광역정신건강복지센터» : Institution .mentalHealth :=
  ⟨"광역정신건강복지센터", "제15조제2항", .optional, "시ㆍ도지사는 관할 구역에서의 제12조제2항에 따른 소관 정신건강증진사업등의 제공 및 연계 사업을 전문적으로 수행하게 하기 위하여 광역정신건강복지센터를 설치ㆍ운영할 수 있다."⟩

/-- 제15조제3항. 설치 선언. -/
def «설치».«기초정신건강복지센터» : Institution .mentalHealth :=
  ⟨"기초정신건강복지센터", "제15조제3항", .optional, "시장ㆍ군수ㆍ구청장은 관할 구역에서의 제12조제3항에 따른 소관 정신건강증진사업등의 제공 및 연계 사업을 전문적으로 수행하게 하기 위하여 「지역보건법」에 따른 보건소(이하 “보건소”라 한다)에 기초정신건강복지센터를 설치ㆍ운영할 수 있다."⟩

/-- 제15조의2제1항. 설치 선언. -/
def «설치».«국가트라우마센터» : Institution .mentalHealth :=
  ⟨"국가트라우마센터", "제15조의2제1항", .optional, "보건복지부장관은 다음 각 호의 어느 하나에 해당하는 사람의 심리적 안정과 사회 적응을 지원(이하 이 조에서 “심리지원”이라 한다)하기 위하여 국가트라우마센터를 설치ㆍ운영할 수 있다.\n1. 재난이나 그 밖의 사고로 정신적 피해를 입은 사람과 그 가족\n2. 재난이나 사고 상황에서 구조, 복구, 치료, 수습, 조사, 자원봉사, 언론취재 등 현장대응업무에 참여한 사람으로서 정신적 피해를 입은 사람\n3. 그 밖에 재난이나 사고 상황에 참여하여 정신적 피해를 입은 사람으로서 대통령령으로 정하는 사람"⟩

/-- 제15조의3제1항. 설치 선언. -/
def «설치».«중독관리통합지원센터» : Institution .mentalHealth :=
  ⟨"중독관리통합지원센터", "제15조의3제1항", .optional, "보건복지부장관 또는 지방자치단체의 장은 알코올, 마약, 도박, 인터넷 등의 중독 문제와 관련한 종합적인 지원사업을 수행하기 위하여 중독관리통합지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제46조제1항. 설치 선언. -/
def «설치».«입원적합성심사위원회» : Institution .mentalHealth :=
  ⟨"입원적합성심사위원회", "제46조제1항", .required, "보건복지부장관은 제43조 및 제44조에 따른 입원등의 적합성을 심사하기 위하여 제21조에 따른 각 국립정신병원 등 대통령령으로 정하는 기관(이하 “국립정신병원등”이라 한다) 안에 입원적합성심사위원회를 설치하며, 각 국립정신병원등의 심사대상 관할 지역은 대통령령으로 정한다."⟩

/-- 제53조제1항. 설치 선언. -/
def «설치».«광역정신건강심의위원회» : Institution .mentalHealth :=
  ⟨"광역정신건강심의위원회", "제53조제1항", .qualified, "시ㆍ도지사와 시장ㆍ군수ㆍ구청장은 정신건강에 관한 중요한 사항을 심의 또는 심사하기 위하여 시ㆍ도지사 소속으로 광역정신건강심의위원회를 두고, 시장ㆍ군수ㆍ구청장 소속으로 기초정신건강심의위원회를 둔다. 다만, 정신의료기관등이 없는 시ㆍ군ㆍ구에는 기초정신건강심의위원회를 두지 아니할 수 있다."⟩

/-- 제53조제1항. 설치 선언. -/
def «설치».«기초정신건강심의위원회» : Institution .mentalHealth :=
  ⟨"기초정신건강심의위원회", "제53조제1항", .qualified, "시ㆍ도지사와 시장ㆍ군수ㆍ구청장은 정신건강에 관한 중요한 사항을 심의 또는 심사하기 위하여 시ㆍ도지사 소속으로 광역정신건강심의위원회를 두고, 시장ㆍ군수ㆍ구청장 소속으로 기초정신건강심의위원회를 둔다. 다만, 정신의료기관등이 없는 시ㆍ군ㆍ구에는 기초정신건강심의위원회를 두지 아니할 수 있다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«광역정신건강심사위원회» : Institution .mentalHealth :=
  ⟨"광역정신건강심사위원회", "제54조제1항", .required, "정신건강심의위원회의 업무 중 심사와 관련된 업무를 전문적으로 수행하기 위하여 광역정신건강심의위원회 안에 광역정신건강심사위원회를 두고, 기초정신건강심의위원회 안에 기초정신건강심사위원회를 둔다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«기초정신건강심사위원회» : Institution .mentalHealth :=
  ⟨"기초정신건강심사위원회", "제54조제1항", .required, "정신건강심의위원회의 업무 중 심사와 관련된 업무를 전문적으로 수행하기 위하여 광역정신건강심의위원회 안에 광역정신건강심사위원회를 두고, 기초정신건강심의위원회 안에 기초정신건강심사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제42조제2항. 동의입원 환자가 퇴원등을 신청한 경우 거부할 수 있는 사유와 최장 기간(시간). -/
abbrev mayDelayDischarge (guardianAgrees specialistFindsNeed : Prop) (delayHours : Nat) : Prop :=
  ¬guardianAgrees ∧ specialistFindsNeed ∧ delayHours ≤ 72

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 국가계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제3항. 국가계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제7조제4항. 국가계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제6항. 국가계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p6 (years : Nat) : Prop :=
  years = 5

/-- 제8조제1항. 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle10p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제3항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제1항제3호. 학교 등에서의 정신건강증진사업 실시 중 ‘300명 이상’. -/
abbrev bound13p1i3 (people : Nat) : Prop :=
  people ≥ 300

/-- 제14조제1항. 정신건강의 날 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제1항. 국가트라우마센터의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem15s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제7항. 정신건강전문요원의 자격 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제7항. 정신건강전문요원의 자격 등 중 ‘6개월 이내’. -/
abbrev bound17p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조의2제1항. 수련기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의2제1항제3호. 수련기관의 지정 중 ‘100분의 10 이상’. -/
abbrev ratio17s2p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제17조의3제2항. 수련기관평가 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조의4제1항. 수련기관 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조의4제1항제1호. 수련기관 지정취소 등 중 ‘1년 이상’. -/
abbrev bound17s4p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제17조의4제2항. 수련기관 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조의4제2항제3호. 수련기관 지정취소 등 중 ‘2회 이상’. -/
abbrev bound17s4p2i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제18조. 정신건강전문요원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제19조제2항. 정신의료기관의 개설ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제3항. 정신의료기관의 개설ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제4항. 정신의료기관의 개설ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조의2제2항. 급성기 정신질환 집중치료병원의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 과징금처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount20p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제21조의2제6항. 공립 정신병원의 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제3항. 정신요양시설의 설치ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 정신요양시설 사업의 정지, 설치허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 정신재활시설의 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의3제1항. 성년후견제 이용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 보호의무자 중 ‘2명 이상’. -/
abbrev bound39p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제41조제3항. 자의입원등 중 ‘2개월마다’. -/
abbrev cycle41p3 (months : Nat) : Prop :=
  months = 2

/-- 제42조제4항. 동의입원등 중 ‘2개월마다’. -/
abbrev cycle42p4 (months : Nat) : Prop :=
  months = 2

/-- 제43조제1항. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제1항. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제4항. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제4항. 보호의무자에 의한 입원등 중 ‘1명 이상’. -/
abbrev bound43p4n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제43조제5항. 보호의무자에 의한 입원등 중 ‘3개월 이내’. -/
abbrev bound43p5 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제5항제1호. 보호의무자에 의한 입원등 중 ‘3개월 이내’. -/
abbrev bound43p5i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제43조제5항제2호. 보호의무자에 의한 입원등 중 ‘6개월 이내’. -/
abbrev bound43p5i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제6항제1호. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p6i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제6항제1호. 보호의무자에 의한 입원등 중 ‘1명 이상’. -/
abbrev bound43p6i1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제43조제6항제2호. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p6i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제11항. 보호의무자에 의한 입원등 중 ‘2명 이상’. -/
abbrev bound43p11 (people : Nat) : Prop :=
  people ≥ 2

/-- 제44조제6항. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원 중 ‘2명 이상’. -/
abbrev bound44p6 (people : Nat) : Prop :=
  people ≥ 2

/-- 제44조제7항. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원 중 ‘2명 이상’. -/
abbrev bound44p7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제45조제2항. 입원등의 입원적합성심사위원회 신고 등 중 ‘3일 이내’. -/
abbrev bound45p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제46조제3항. 입원적합성심사위원회의 설치 및 운영 등 중 ‘10명 이상 30명 이내’. -/
abbrev bound46p3 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 30

/-- 제46조제3항. 입원적합성심사위원회의 설치 및 운영 등 중 ‘1명 이상’. -/
abbrev bound46p3n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제46조제4항. 입원적합성심사위원회의 설치 및 운영 등 중 ‘5명 이상 15명 이내’. -/
abbrev bound46p4 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 15

/-- 제46조제5항. 입원적합성심사위원회의 설치 및 운영 등 중 ‘1회 이상’. -/
abbrev bound46p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제47조제3항. 입원적합성심사위원회의 심사 및 심사결과 통지 등 중 ‘1개월 이내’. -/
abbrev bound47p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조제4항. 정신건강심의위원회의 설치ㆍ운영 중 ‘10명 이상 20명 이내’. -/
abbrev bound53p4 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 20

/-- 제53조제4항. 정신건강심의위원회의 설치ㆍ운영 중 ‘6명 이상 12명 이내’. -/
abbrev bound53p4n2 (people : Nat) : Prop :=
  people ≥ 6 ∧ people ≤ 12

/-- 제53조제5항. 정신건강심의위원회의 설치ㆍ운영 중 ‘1명 이상’. -/
abbrev bound53p5 (people : Nat) : Prop :=
  people ≥ 1

/-- 제53조제5항. 정신건강심의위원회의 설치ㆍ운영 중 ‘3명 이상’. -/
abbrev bound53p5n2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제53조제5항. 정신건강심의위원회의 설치ㆍ운영 중 ‘2명 이상’. -/
abbrev bound53p5n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제53조제7항. 정신건강심의위원회의 설치ㆍ운영 중 ‘1회 이상’. -/
abbrev bound53p7 (times : Nat) : Prop :=
  times ≥ 1

/-- 제54조제2항. 정신건강심사위원회의 설치ㆍ운영 중 ‘5명 이상 9명 이내’. -/
abbrev bound54p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제54조제2항. 정신건강심사위원회의 설치ㆍ운영 중 ‘1명 이상’. -/
abbrev bound54p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제54조제2항. 정신건강심사위원회의 설치ㆍ운영 중 ‘2명 이상’. -/
abbrev bound54p2n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제54조제3항. 정신건강심사위원회의 설치ㆍ운영 중 ‘1회 이상’. -/
abbrev bound54p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제59조제1항. 퇴원등 명령의 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제59조제1항. 퇴원등 명령의 통지 등 중 ‘15일 이내’. -/
abbrev bound59p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제60조제1항. 재심사의 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제1항. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원의 해제 중 ‘3개월 이내’. -/
abbrev bound62p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제62조제2항. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원의 해제 중 ‘2명 이상’. -/
abbrev bound62p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제62조제2항제1호. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원의 해제 중 ‘3개월 이내’. -/
abbrev bound62p2i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제62조제2항제2호. 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장에 의한 입원의 해제 중 ‘6개월 이내’. -/
abbrev bound62p2i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제63조제1항. 임시 퇴원등 중 ‘2명 이상’. -/
abbrev bound63p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제64조제5항. 외래치료 지원 등 중 ‘14일 이내’. -/
abbrev bound64p5 (days : Nat) : Prop :=
  days ≤ 14

/-- 제64조제7항. 외래치료 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조제1항. 보고ㆍ검사 등 중 ‘1회 이상’. -/
abbrev bound66p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제70조제4항. 인권교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제4항. 인권교육 중 ‘6개월 이내’. -/
abbrev bound70p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제73조제2항. 특수치료의 제한 중 ‘2명 이상’. -/
abbrev bound73p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제81조의2제2항. 상속인 없는 재산의 처리 중 ‘3개월 이상’. -/
abbrev bound81s2p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제84조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제84조. 벌칙 중 ‘5년 이하’. -/
abbrev bound84 (years : Nat) : Prop :=
  years ≤ 5

/-- 제84조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount84 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제85조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제85조. 벌칙 중 ‘3년 이하’. -/
abbrev bound85 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount85 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제86조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item1s2 item1s3 item1s4 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제86조. 벌칙 중 ‘1년 이하’. -/
abbrev bound86 (years : Nat) : Prop :=
  years ≤ 1

/-- 제86조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount86 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제87조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount87 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제88조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare88 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제89조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem89p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제89조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount89p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.MentalHealth
