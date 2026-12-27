import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가연구개발혁신법 -/

namespace KoreanLaw.ResearchInnovation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가연구개발사업» : LegalTerm .researchInnovation :=
  ⟨"국가연구개발사업", "제2조제1호", "“국가연구개발사업”이란 중앙행정기관이 법령에 근거하여 연구개발을 위하여 예산 또는 기금으로 지원하는 사업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«연구개발과제» : LegalTerm .researchInnovation :=
  ⟨"연구개발과제", "제2조제2호", "“연구개발과제”란 국가연구개발사업을 추진하기 위하여 소관 중앙행정기관의 장이 정하는 과제를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«연구개발기관» : LegalTerm .researchInnovation :=
  ⟨"연구개발기관", "제2조제3호", "“연구개발기관”이란 다음 각 목의 기관ㆍ단체 중 국가연구개발사업을 수행하는 기관ㆍ단체를 말한다.\n가. 국가 또는 지방자치단체가 직접 설치하여 운영하는 연구기관\n나. 「고등교육법」 제2조에 따른 학교(이하 “대학”이라 한다)\n다. 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 정부출연연구기관\n라. 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 과학기술분야 정부출연연구기관\n마. 「지방자치단체출연 연구원의 설립 및 운영에 관한 법률」 제2조에 따른 지방자치단체출연 연구원\n바. 「특정연구기관 육성법」 제2조에 따른 특정연구기관\n사. 「상법」 제169조에 따른 회사\n아. 그 밖에 대통령령으로 정하는 기관ㆍ단체"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«전문기관» : LegalTerm .researchInnovation :=
  ⟨"전문기관", "제2조제4호", "“전문기관”이란 중앙행정기관의 국가연구개발사업의 추진을 위하여 제9조부터 제19조까지, 제21조, 제31조제3항, 제33조제1항, 제34조제2항에 따른 업무의 전부 또는 일부를 대행하는 기관으로서 제22조에 따라 지정된 기관을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«연구개발성과» : LegalTerm .researchInnovation :=
  ⟨"연구개발성과", "제2조제5호", "“연구개발성과”란 연구개발과제의 수행 과정에서 또는 그 결과로 인하여 창출 또는 파생되는 제품, 시설ㆍ장비, 지식재산권 등 대통령령으로 정하는 유형ㆍ무형의 성과를 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«연구개발성과소유기관» : LegalTerm .researchInnovation :=
  ⟨"연구개발성과소유기관", "제2조제5호의2", "“연구개발성과소유기관”이란 연구개발성과를 소유한 연구개발기관을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«연구개발정보» : LegalTerm .researchInnovation :=
  ⟨"연구개발정보", "제2조제6호", "“연구개발정보”란 다음 각 목의 어느 하나에 해당하는 정보를 말한다.\n가. 국가연구개발사업ㆍ연구개발과제 등 연구개발 수행에 관한 정보\n나. 연구개발기관ㆍ연구자 등 연구개발을 수행하는 주체에 관한 정보\n다. 연구개발성과의 명칭ㆍ종류ㆍ소유기관 등 연구개발성과에 관한 정보\n라. 그 밖에 국가연구개발사업의 추진에 필요한 정보로서 대통령령으로 정하는 정보"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«연구지원» : LegalTerm .researchInnovation :=
  ⟨"연구지원", "제2조제7호", "“연구지원”이란 연구개발기관이 소속 연구자가 연구개발에 전념할 수 있도록 연구개발과제의 신청ㆍ수행 및 성과 활용 등에 필요한 인력, 시설ㆍ장비, 전산시스템 등을 직접적ㆍ간접적으로 지원하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«국가연구개발활동» : LegalTerm .researchInnovation :=
  ⟨"국가연구개발활동", "제2조제8호", "“국가연구개발활동”이란 국가연구개발사업의 수행, 연구지원 및 국가연구개발사업과 관련한 다음 각 목의 행위를 말한다.\n가. 국가연구개발사업의 추진을 위한 연구개발 관련 수요조사에 수요를 제출하는 행위\n나. 국가연구개발사업의 추진 및 연구개발과제의 발굴을 위한 사전 기획에 참여하는 행위\n다. 국가연구개발사업의 연구개발과제 및 연구개발기관을 선정하기 위한 공모에 연구개발과제의 수행을 신청하는 행위\n라. 연구개발과제의 원활한 수행 및 관리를 위하여 소관 중앙행정기관의 장이 구성하여 운영하는 평가단, 위원회, 심의위원회 등에 참여하거나 활동하는 행위\n마. 삭제\n바. 삭제\n사. 삭제"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«기술료» : LegalTerm .researchInnovation :=
  ⟨"기술료", "제2조제9호", "“기술료”란 연구개발성과를 실시(연구개발성과를 사용ㆍ양도ㆍ대여 또는 수출하거나 연구개발성과의 양도 또는 대여의 청약을 하는 행위를 말한다. 이하 같다)하는 권리를 획득한 대가로 실시권자가 연구개발성과소유기관에 지급하는 금액을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«정부납부기술료» : LegalTerm .researchInnovation :=
  ⟨"정부납부기술료", "제2조제10호", "“정부납부기술료”란 연구개발성과소유기관이 기술료를 징수하거나 소유하고 있는 연구개발성과를 직접 실시하는 경우에 해당 국가연구개발사업의 연구개발비를 지원한 중앙행정기관의 장에게 납부하는 기술료의 일부 또는 연구개발성과로 인한 수익의 일부를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제33조제5항. 의견 접수일부터 제재 종류ㆍ수준 결정. -/
abbrev sanction (opinionReceived consideredReview sanctionDecided : Prop) (days : Nat) : Prop :=
  opinionReceived → consideredReview ∧ sanctionDecided ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 적용 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제9조제1항. 예고 및 공모 등 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조제4항. 연구개발과제의 수행 및 관리 중 ‘매년’의 주기. -/
abbrev annual12p4 (years : Nat) : Prop :=
  years = 1

/-- 제13조제7항. 연구개발비의 지급 및 사용 등 중 ‘매년’의 주기. -/
abbrev annual13p7 (years : Nat) : Prop :=
  years = 1

/-- 제13조제8항. 연구개발비의 지급 및 사용 등 중 ‘3개월 이내’. -/
abbrev bound13p8 (months : Nat) : Prop :=
  months ≤ 3

/-- 제14조제2항제2호. 연구개발과제의 평가 등 중 ‘3년 이내’. -/
abbrev bound14p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제6항. 연구개발과제의 평가 등 중 ‘10일 이내’. -/
abbrev bound14p6 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조제7항. 연구개발과제의 평가 등 중 ‘30일 이내’. -/
abbrev bound14p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제15조제1항. 특별평가를 통한 연구개발과제의 변경 및 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제15조제2항. 특별평가를 통한 연구개발과제의 변경 및 중단 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제3항. 연구개발성과의 소유ㆍ관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제3항. 기술료의 징수 및 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제3항. 연구개발정보의 처리 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조의2제4항. 연구보안 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제4항. 연구보안 전담기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound21s2p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제2항. 전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 연구지원 체계의 확립 중 각 호의 결합(모두). -/
abbrev allItems24p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제25조제1항. 연구지원체계평가 중 ‘매년’의 주기. -/
abbrev annual25p1 (years : Nat) : Prop :=
  years = 1

/-- 제28조제1항. 국가연구개발행정제도 관련 의견 수렴 등 중 ‘매년’의 주기. -/
abbrev annual28p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제1항. 국가연구개발행정제도 개선의 체계화 중 ‘매년’의 주기. -/
abbrev annual29p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제2항. 국가연구개발행정제도 개선의 체계화 중 ‘매년’의 주기. -/
abbrev annual29p2 (years : Nat) : Prop :=
  years = 1

/-- 제29조제3항. 국가연구개발행정제도 개선의 체계화 중 ‘매년’의 주기. -/
abbrev annual29p3 (years : Nat) : Prop :=
  years = 1

/-- 제31조제3항. 국가연구개발사업 관련 부정행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 부정행위 등에 대한 제재처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제1항. 부정행위 등에 대한 제재처분 중 ‘10년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제33조제3항. 제재처분의 절차 및 재검토 요청 등 중 ‘20일 이내’. -/
abbrev bound33p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제33조제5항. 제재처분의 절차 및 재검토 요청 등 중 ‘30일 이내’. -/
abbrev bound33p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제33조제7항. 제재처분의 절차 및 재검토 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제7항제1호. 제재처분의 절차 및 재검토 요청 등 중 ‘5년 이상’. -/
abbrev bound33p7i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제33조제7항제2호. 제재처분의 절차 및 재검토 요청 등 중 ‘3배 이상’. -/
abbrev bound33p7i2 (multiple : Nat) : Prop :=
  multiple ≥ 3

/-- 제37조. 수사기관의 수사 등 개시ㆍ종료 통보 중 ‘10일 이내’. -/
abbrev bound37 (days : Nat) : Prop :=
  days ≤ 10

/-- 제39조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조. 벌칙 중 ‘2년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.ResearchInnovation
