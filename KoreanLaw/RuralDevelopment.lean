import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농어촌정비법 -/

namespace KoreanLaw.RuralDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«농어촌» : LegalTerm .ruralDevelopment :=
  ⟨"농어촌", "제2조제1호", "“농어촌”이란 「농업ㆍ농촌 및 식품산업 기본법」 제3조제5호에 따른 농촌과 「수산업ㆍ어촌 발전 기본법」 제3조제6호에 따른 어촌을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«준농어촌» : LegalTerm .ruralDevelopment :=
  ⟨"준농어촌", "제2조제2호", "“준농어촌”이란 광역시 관할 구역의 지방자치단체인 구(이하 “광역시 자치구”라 한다)의 구역 중 농어촌 외의 지역으로서 「농지법」에 따른 농업진흥지역과 「개발제한구역의 지정 및 관리에 관한 특별조치법」에 따른 개발제한구역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«농어촌용수» : LegalTerm .ruralDevelopment :=
  ⟨"농어촌용수", "제2조제3호", "“농어촌용수”란 농어촌지역에 필요한 생활용수, 농업용수, 공업용수, 수산용수와 환경오염을 방지하기 위한 용수를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«농어촌정비사업» : LegalTerm .ruralDevelopment :=
  ⟨"농어촌정비사업", "제2조제4호", "“농어촌정비사업”이란 다음 각 목의 사업을 말한다.\n가. 농업생산기반을 조성ㆍ확충하기 위한 농업생산기반 정비사업\n나. 생활환경을 개선하기 위한 농어촌 생활환경 정비사업\n다. 농어촌산업 육성사업\n라. 농어촌 관광휴양자원 개발사업\n마. 한계농지등의 정비사업"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«농업생산기반 정비사업» : LegalTerm .ruralDevelopment :=
  ⟨"농업생산기반 정비사업", "제2조제5호", "“농업생산기반 정비사업”이란 다음 각 목의 사업을 말한다.\n가. 농어촌용수 개발사업\n나. 경지 정리, 배수(排水) 개선, 농업생산기반시설의 개수ㆍ보수와 준설(浚渫) 등 농업생산기반 개량사업\n다. 농수산업을 주목적으로 간척, 매립, 개간 등을 하는 농지확대 개발사업\n라. 농업 주 생산단지의 조성과 영농시설 확충사업\n마. 저수지[농어촌용수를 확보할 목적으로 하천, 하천구역 또는 연안구역 등에 물을 가두어 두거나 관리하기 위한 시설과 홍수위(洪水位: 하천의 최고 수위) 이하의 수면 및 토지를 말한다. 이하 같다], 담수호 등 호수와 늪의 수질오염 방지사업과 수질개선 사업\n바. 농지의 토양개선사업\n사. 그 밖에 농지를 개발하거나 이용하는 데에 필요한 사업"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«농업생산기반시설» : LegalTerm .ruralDevelopment :=
  ⟨"농업생산기반시설", "제2조제6호", "“농업생산기반시설”이란 농업생산기반 정비사업으로 설치되거나 그 밖에 농지 보전이나 농업 생산에 이용되는 저수지, 양수장(揚水場), 관정(管井: 우물) 등 지하수 이용시설, 배수장, 취입보(取入洑: 하천에서 관개용수를 수로에 끌어 들이기 위하여 만든 저수시설), 용수로, 배수로, 유지(溜池: 웅덩이), 도로(「농어촌도로 정비법」 제4조에 따른 농도(農道) 등 농로를 포함한다. 이하 같다), 방조제, 제방(堤防: 둑) 등의 시설물 및 그 부대시설과 농수산물의 생산ㆍ가공ㆍ저장ㆍ유통시설 등 영농시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«안전점검» : LegalTerm .ruralDevelopment :=
  ⟨"안전점검", "제2조제7호", "“안전점검”이란 경험과 기술을 갖춘 자가 육안이나 점검기구 등으로 농업생산기반시설의 결함 등을 조사하는 행위를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«정밀안전진단» : LegalTerm .ruralDevelopment :=
  ⟨"정밀안전진단", "제2조제8호", "“정밀안전진단”이란 안전점검을 한 결과 농업생산기반시설의 물리적ㆍ기능적 결함을 발견하고, 그에 대한 조치를 신속하고 적절하게 하기 위하여 시설의 구조적 안정성 및 결함의 원인 등을 조사, 측정 및 평가하여 보수, 보강 등의 방안을 제시하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«안전관리» : LegalTerm .ruralDevelopment :=
  ⟨"안전관리", "제2조제9호", "“안전관리”란 농업생산기반시설의 안전을 위한 안전점검, 정밀안전진단, 유지ㆍ개수ㆍ보수, 사용 제한, 철거 등 모든 행위를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«생활환경정비사업» : LegalTerm .ruralDevelopment :=
  ⟨"생활환경정비사업", "제2조제10호", "“생활환경정비사업”이란 농어촌지역과 준농어촌지역의 생활환경, 생활기반 및 편익시설ㆍ복지시설 등을 종합적으로 정비하고 확충하며 농어업인 등의 복지를 향상하기 위한 다음 각 목의 사업을 말한다.\n가. 집단화된 농어촌 주택, 공동이용시설 등을 갖춘 새로운 농어촌마을 건설사업\n나. 기존 마을의 토지와 주택 등을 합리적으로 재배치하기 위한 농어촌마을 재개발사업\n다. 분산된 마을의 정비사업\n라. 간이 상수도, 마을하수도(「하수도법」 제2조제4호에 따른 공공하수도 중 농어촌지역에 마을 단위로 설치하는 공공하수도를 말한다) 및 오수ㆍ폐수 정화시설의 설치 등 농어촌 수질오염 방지를 위한 사업\n마. 주민생활의 거점이 되는 지역을 중점적으로 개발하는 정주생활권(定住生活圈) 개발사업\n바. 빈집의 정비(빈집의 철거ㆍ개량ㆍ활용 및 효율적 관리를 위한 사업 등을 말한다)\n사. 농어촌 임대주택의 공급 및 관리를 위한 사업\n아. 치산녹화(治山綠化) 등 국토보전시설의 정비ㆍ확충\n자. 농어촌 주택의 개량(신축ㆍ증축ㆍ개축 및 대수선을 말한다. 이하 같다)사업\n차. 슬레이트(석면이 포함된 슬레이트를 말한다. 이하 같다)가 사용된 농어촌 주택ㆍ공동이용시설 등 시설물에 대한 슬레이트의 해체ㆍ제거 및 처리 사업\n카. 그 밖에 농어촌지역과 준농어촌지역의 생활환경을 개선하기 위하여 필요한 사업"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«농어촌 주택» : LegalTerm .ruralDevelopment :=
  ⟨"농어촌 주택", "제2조제11호", "“농어촌 주택”이란 농어촌지역과 준농어촌지역에 위치하고 장기간 독립된 주거생활을 할 수 있는 구조로 된 건축물(이에 부속되는 건축물 및 토지를 포함한다)을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«빈집» : LegalTerm .ruralDevelopment :=
  ⟨"빈집", "제2조제12호", "“빈집”이란 시장(특별자치시의 경우에는 특별자치시장을 말하고, 특별자치도의 경우에는 특별자치도지사를 말한다. 이하 같다)ㆍ군수ㆍ구청장(광역시 자치구의 구청장을 말한다. 이하 같다)이 거주 또는 사용 여부를 확인한 날부터 1년 이상 아무도 거주하지 아니하거나 사용하지 아니하는 농어촌 주택이나 건축물을 말한다."⟩

/-- 제2조제12호의2. 정의 선언. -/
def «정의».«빈집우선정비구역» : LegalTerm .ruralDevelopment :=
  ⟨"빈집우선정비구역", "제2조제12호의2", "“빈집우선정비구역”이란 빈집이 증가하고 있거나 빈집 비율이 높은 지역을 관리하기 위하여 제64조의7에 따라 지정된 구역을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«마을정비구역» : LegalTerm .ruralDevelopment :=
  ⟨"마을정비구역", "제2조제13호", "“마을정비구역”이란 농어촌지역 또는 준농어촌지역에서 농어촌정비사업을 종합적ㆍ계획적으로 시행하기 위하여 제101조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«환지» : LegalTerm .ruralDevelopment :=
  ⟨"환지", "제2조제14호", "“환지(換地)”란 농어촌정비사업의 시행으로 종전의 토지를 대신하여 새로 정비된 토지를 지정하는 것을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«농어촌산업» : LegalTerm .ruralDevelopment :=
  ⟨"농어촌산업", "제2조제15호", "“농어촌산업”이란 농어촌의 특산물ㆍ전통문화ㆍ경관 등 유형ㆍ무형의 자원을 활용한 식품가공 등 제조업, 문화관광 등 서비스업 및 이와 관련된 산업을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«농어촌 관광휴양사업» : LegalTerm .ruralDevelopment :=
  ⟨"농어촌 관광휴양사업", "제2조제16호", "“농어촌 관광휴양사업”이란 다음 각 목의 사업을 말한다.\n가. 농어촌 관광휴양단지사업: 농어촌의 쾌적한 자연환경과 농어촌 특산물 등을 활용하여 전시관, 학습관, 지역 특산물 판매시설, 체육시설, 청소년 수련시설, 휴양시설 등을 갖추고 이용하게 하거나 휴양 콘도미니엄 등 숙박시설과 음식 등을 제공하는 사업\n나. 관광농원사업: 농어촌의 자연자원과 농림수산 생산기반을 이용하여 지역특산물 판매시설, 영농 체험시설, 체육시설, 휴양시설, 숙박시설, 음식 또는 용역을 제공하거나 그 밖에 이에 딸린 시설을 갖추어 이용하게 하는 사업\n다. 주말농원사업: 주말영농과 체험영농을 하려는 이용객에게 농지를 임대하거나 용역을 제공하고 그 밖에 이에 딸린 시설을 갖추어 이용하게 하는 사업\n라. 농어촌민박사업: 농어촌지역 또는 준농어촌지역의 주민이 소유 및 거주하고 있는 주택을 이용하여 농어촌 소득을 늘릴 목적으로 투숙객에게 숙박ㆍ취사시설ㆍ조식 등을 제공하는 사업"⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«한계농지» : LegalTerm .ruralDevelopment :=
  ⟨"한계농지", "제2조제17호", "“한계농지”란 「농지법」 제28조에 따른 농업진흥지역 밖의 농지 중에서 영농 조건이 불리하여 생산성이 낮은 농지로서 대통령령으로 정하는 기준에 해당하는 농지를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«한계농지등의 정비사업» : LegalTerm .ruralDevelopment :=
  ⟨"한계농지등의 정비사업", "제2조제18호", "“한계농지등의 정비사업”이란 농어촌지역의 한계농지와 그 주변산지 등 토지(이하 “한계농지등”이라 한다)를 활용하여 농림수산업적 이용, 농어촌 관광휴양자원 이용, 다목적 이용 등의 형태로 개발하는 사업을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제129조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제109조제1항, 제114조제6항, 제115조제1항 및 제2항에 따라 위탁받은 업무에 종사하는 관련기관 및 단체 등의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제131조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제130조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제12호. ‘빈집’의 정의 중 ‘1년 이상’. -/
abbrev bound2i12 (years : Nat) : Prop :=
  years ≥ 1

/-- 제4조제2항. 농어촌 정비 종합계획 등 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조제1항. 농업생산기반 정비계획과 예정지 조사 중 ‘10년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 10

/-- 제7조제1항. 농업생산기반 정비계획과 예정지 조사 중 ‘5년마다’. -/
abbrev cycle7p1n2 (years : Nat) : Prop :=
  years = 5

/-- 제9조제3항. 농업생산기반 정비사업 시행계획의 수립 등 중 ‘3분의 2 이상’. -/
abbrev ratio9p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제4항. 농업생산기반 정비사업 시행계획의 수립 등 중 ‘3분의 2 이상’. -/
abbrev ratio9p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제9조제5항. 농업생산기반 정비사업 시행계획의 수립 등 중 ‘30일 이내’. -/
abbrev bound9p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제9조제5항. 농업생산기반 정비사업 시행계획의 수립 등 중 ‘30일 이내’. -/
abbrev bound9p5n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조. 토지에 대한 권리를 가지고 있는 자 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조의2제1항. 도서지역 등의 농어촌용수 실태조사 등 중 ‘매년’의 주기. -/
abbrev annual15s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제15조의2제3항. 도서지역 등의 농어촌용수 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제16조제2항. 국가 등이 시행한 농업생산기반시설의 관리와 이관 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제4항. 국가 등이 시행한 농업생산기반시설의 관리와 이관 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제3항. 농업생산기반시설의 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의3제2항. 농업생산기반시설정보체계 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의3제3항. 농업생산기반시설정보체계 구축ㆍ운영 중 ‘매년’의 주기. -/
abbrev annual18s3p3 (years : Nat) : Prop :=
  years = 1

/-- 제20조제1항. 농업생산기반시설에 대한 비상대처계획의 수립 등 중 ‘1년 이내’. -/
abbrev bound20p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제21조제3항. 농어촌용수 오염 방지와 수질 개선 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제2항. 저수지 상류지역에서의 공장 설립 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 농업생산기반시설의 폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제3항. 농업생산기반시설의 폐지 중 ‘6개월 이내’. -/
abbrev bound24p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제4항. 환지계획 중 각 호의 결합(모두). -/
abbrev allItems25p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제25조제6항. 환지계획 중 ‘100분의 20 이내’. -/
abbrev ratio25p6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제26조제2항. 환지계획의 인가 중 ‘14일 이상’. -/
abbrev bound26p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제26조제2항. 환지계획의 인가 중 ‘3분의 2 이상’. -/
abbrev ratio26p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제26조제3항. 환지계획의 인가 중 ‘15일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제26조제4항. 환지계획의 인가 중 ‘15일 이내’. -/
abbrev bound26p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제29조. 환지사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제1항. 환지사 자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 환지 업무 대행법인의 등록 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 환지 업무 대행법인의 등록 취소 등 중 ‘3년 이내’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제37조제5항. 환지 처분의 효과와 청산금 중 ‘90일 이내’. -/
abbrev bound37p5 (days : Nat) : Prop :=
  days ≤ 90

/-- 제43조제1항. 교환ㆍ분할ㆍ합병의 시행 중 ‘2명 이상’. -/
abbrev bound43p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제4항. 교환ㆍ분할ㆍ합병의 시행 중 ‘2명 이상’. -/
abbrev bound43p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제54조제1항. 생활환경정비계획의 수립 중 ‘5년마다’. -/
abbrev cycle54p1 (years : Nat) : Prop :=
  years = 5

/-- 제55조. 생활환경정비계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems55 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제56조제4항. 생활환경정비사업 시행자 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제2항. 마을정비조합의 설립 및 추진위원회의 구성 중 ‘3분의 2 이상’. -/
abbrev ratio57p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제60조. 생활환경정비사업 시행계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems60 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제64조제4항. 빈집정비계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual64p4 (years : Nat) : Prop :=
  years = 1

/-- 제64조의5제2항. 빈집에 관한 자료 또는 정보의 이용 및 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation64s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제64조의6제3항. 빈집정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation64s6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제64조의7제1항. 빈집우선정비구역 중 각 호의 결합(모두). -/
abbrev allItems64s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제65조의3제1항. 특정빈집에 대한 신고 및 확인ㆍ조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조의5제1항. 특정빈집에 대한 조치 등 중 ‘60일 이내’. -/
abbrev bound65s5p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제65조의5제1항. 특정빈집에 대한 조치 등 중 ‘60일 이내’. -/
abbrev bound65s5p1n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제65조의5제3항. 특정빈집에 대한 조치 등 중 ‘1회 이상’. -/
abbrev bound65s5p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제65조의5제3항. 특정빈집에 대한 조치 등 중 ‘60일 이내’. -/
abbrev bound65s5p3n2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제67조제3항. 농어촌주택개량자금의 조성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조제3항. 농어촌산업 육성 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems73p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제74조제1항. 농어촌산업 육성 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual74p1 (years : Nat) : Prop :=
  years = 1

/-- 제75조제4항. 농어촌산업 육성 지원기구의 지정 중 ‘2개월 이내’. -/
abbrev bound75p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제75조제5항. 농어촌산업 육성 지원기구의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조제5항제2호. 농어촌산업 육성 지원기구의 지정 중 ‘1년 이상’. -/
abbrev bound75p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제78조제2항. 농공단지 개발의 지원 중 ‘매년’의 주기. -/
abbrev annual78p2 (years : Nat) : Prop :=
  years = 1

/-- 제86조제2항. 농어촌민박사업자의 신고 중 각 호의 결합(모두). -/
abbrev allItems86p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제86조제2항제2호. 농어촌민박사업자의 신고 중 ‘6개월 이상’. -/
abbrev bound86p2i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제86조제3항. 농어촌민박사업자의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제3항제1호. 농어촌민박사업자의 신고 중 ‘3년 이상’. -/
abbrev bound86p3i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제86조제3항제1호. 농어촌민박사업자의 신고 중 ‘2년 이상’. -/
abbrev bound86p3i1n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제86조제3항제1호. 농어촌민박사업자의 신고 중 ‘1개월 이상’. -/
abbrev bound86p3i1n3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제86조제3항제2호. 농어촌민박사업자의 신고 중 ‘3년 이상’. -/
abbrev bound86p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제86조제3항제2호. 농어촌민박사업자의 신고 중 ‘2년 이상’. -/
abbrev bound86p3i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제86조제4항. 농어촌민박사업자의 신고 중 ‘10일 이내’. -/
abbrev bound86p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제86조의2제5호. 농어촌민박사업자의 준수사항 중 ‘매년’의 주기. -/
abbrev annual86s2i5 (years : Nat) : Prop :=
  years = 1

/-- 제87조제1항. 농어촌관광휴양지사업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조제2항. 농어촌관광휴양지사업의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제87조제4항. 농어촌관광휴양지사업의 승계 중 ‘1개월 이내’. -/
abbrev bound87p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제89조제1항. 사업장 폐쇄 등 중 ‘6개월 이내’. -/
abbrev bound89p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제89조제1항제1호. 사업장 폐쇄 등 중 ‘1년 이상’. -/
abbrev bound89p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제89조제1항제2호. 사업장 폐쇄 등 중 ‘1년 이상’. -/
abbrev bound89p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제90조제1항. 행정제재처분 효과의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제101조제3항. 마을정비계획 수립 및 마을정비구역의 지정 중 각 호의 결합(모두). -/
abbrev allItems101p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19

/-- 제106조제5항. 다른 법률에 따른 지정 등의 의제 중 ‘30일 이내’. -/
abbrev bound106p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제111조제2항. 마을정비구역 등에서의 행위 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem111p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제116조제1항. 허가 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제117조제1항. 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제118조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem118 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제118조제1호. 청문 중 ‘3년 이내’. -/
abbrev bound118i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제118조제2호. 청문 중 ‘3년 이내’. -/
abbrev bound118i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제118조제6호. 청문 중 ‘6개월 이내’. -/
abbrev bound118i6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제130조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem130p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제130조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound130p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제130조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount130p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제130조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound130p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제130조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount130p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제130조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound130p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제130조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount130p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제130조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem130p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제130조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound130p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제130조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount130p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제130조제4항제5호. 벌칙 중 ‘2년 이상’. -/
abbrev bound130p4i5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제131조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare131 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제132조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p1 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제132조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount132p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제133조제1항. 이행강제금 중 ‘500만원 이하’(원 단위). -/
abbrev amount133p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제133조제2항. 이행강제금 중 ‘2회 이내’. -/
abbrev bound133p2 (times : Nat) : Prop :=
  times ≤ 2

end KoreanLaw.RuralDevelopment
