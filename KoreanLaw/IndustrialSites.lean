import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업입지 및 개발에 관한 법률 -/

namespace KoreanLaw.IndustrialSites

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공장» : LegalTerm .industrialSites :=
  ⟨"공장", "제2조제1호", "“공장”이란 「산업집적활성화 및 공장설립에 관한 법률」 제2조제1호에 따른 공장을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지식산업» : LegalTerm .industrialSites :=
  ⟨"지식산업", "제2조제2호", "“지식산업”이란 컴퓨터소프트웨어개발업ㆍ연구개발업ㆍ엔지니어링서비스업 등 전문 분야의 지식을 기반으로 하여 창의적 정신활동에 의하여 고부가가치의 지식서비스를 창출하는 데에 이바지할 수 있는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«문화산업» : LegalTerm .industrialSites :=
  ⟨"문화산업", "제2조제3호", "“문화산업”이란 「문화산업진흥 기본법」 제2조제1호에 따른 문화산업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«정보통신산업» : LegalTerm .industrialSites :=
  ⟨"정보통신산업", "제2조제4호", "“정보통신산업”이란 「정보통신산업 진흥법」 제2조제2호에 따른 정보통신산업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재활용산업» : LegalTerm .industrialSites :=
  ⟨"재활용산업", "제2조제5호", "“재활용산업”이란 「자원의 절약과 재활용촉진에 관한 법률」 제2조제11호에 따른 재활용산업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«자원비축시설» : LegalTerm .industrialSites :=
  ⟨"자원비축시설", "제2조제6호", "“자원비축시설”이란 석탄, 석유, 원자력, 천연가스 등 에너지자원의 비축ㆍ저장ㆍ공급 등을 위한 시설과 이에 관련된 시설을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«물류시설» : LegalTerm .industrialSites :=
  ⟨"물류시설", "제2조제7호", "“물류시설”이란 「물류시설의 개발 및 운영에 관한 법률」 제2조제1호에 따른 시설(물류단지는 제외한다)을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«산업시설용지» : LegalTerm .industrialSites :=
  ⟨"산업시설용지", "제2조제7호의2", "“산업시설용지”란 공장, 지식산업 관련 시설, 문화산업 관련 시설, 정보통신산업 관련 시설, 재활용산업 관련 시설, 자원비축시설, 물류시설, 교육ㆍ연구시설 및 그 밖에 대통령령으로 정하는 시설의 용지를 말한다."⟩

/-- 제2조제7호의3. 정의 선언. -/
def «정의».«복합용지» : LegalTerm .industrialSites :=
  ⟨"복합용지", "제2조제7호의3", "“복합용지”란 제7호의2와 제9호나목부터 자목까지의 시설을 하나의 용지에 일부 또는 전부를 설치하기 위한 용지를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«산업단지» : LegalTerm .industrialSites :=
  ⟨"산업단지", "제2조제8호", "“산업단지”란 제7호의2에 따른 시설과 이와 관련된 교육ㆍ연구ㆍ업무ㆍ지원ㆍ정보처리ㆍ유통 시설 및 이들 시설의 기능 향상을 위하여 주거ㆍ문화ㆍ환경ㆍ공원녹지ㆍ의료ㆍ관광ㆍ체육ㆍ복지 시설 등을 집단적으로 설치하기 위하여 포괄적 계획에 따라 지정ㆍ개발되는 일단(一團)의 토지로서 다음 각 목의 것을 말한다.\n가. 국가산업단지: 국가기간산업, 첨단과학기술산업 등을 육성하거나 개발 촉진이 필요한 낙후지역이나 둘 이상의 특별시ㆍ광역시ㆍ특별자치시 또는 도에 걸쳐 있는 지역을 산업단지로 개발하기 위하여 제6조에 따라 지정된 산업단지\n나. 일반산업단지: 산업의 적정한 지방 분산을 촉진하고 지역경제의 활성화를 위하여 제7조에 따라 지정된 산업단지\n다. 도시첨단산업단지: 지식산업ㆍ문화산업ㆍ정보통신산업, 그 밖의 첨단산업의 육성과 개발 촉진을 위하여 「국토의 계획 및 이용에 관한 법률」에 따른 도시지역에 제7조의2에 따라 지정된 산업단지\n라. 농공단지(農工團地): 대통령령으로 정하는 농어촌지역에 농어민의 소득 증대를 위한 산업을 유치ㆍ육성하기 위하여 제8조에 따라 지정된 산업단지"⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«스마트그린산업단지» : LegalTerm .industrialSites :=
  ⟨"스마트그린산업단지", "제2조제8호의2", "“스마트그린산업단지”란 입주기업과 기반시설ㆍ주거시설ㆍ지원시설 및 공공시설 등의 디지털화, 에너지 자립 및 친환경화를 추진하는 산업단지를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«산업단지개발사업» : LegalTerm .industrialSites :=
  ⟨"산업단지개발사업", "제2조제9호", "“산업단지개발사업”이란 산업단지를 조성하기 위하여 시행하는 다음 각 목의 사업을 말한다.\n가. 제7호의2에 따른 시설의 용지조성사업 및 건축사업\n나. 첨단과학기술산업의 발전을 위한 교육ㆍ연구시설용지 조성사업 및 건축사업\n다. 산업단지의 효율 증진을 위한 업무시설ㆍ정보처리시설ㆍ지원시설ㆍ전시시설ㆍ유통시설 등의 용지조성사업 및 건축사업\n라. 산업단지의 기능 향상을 위한 주거시설ㆍ문화시설ㆍ의료복지시설ㆍ체육시설ㆍ교육시설ㆍ관광휴양시설 등의 용지조성사업 및 건축사업과 공원조성사업\n마. 공업용수와 생활용수의 공급시설사업\n바. 도로ㆍ철도ㆍ항만ㆍ궤도ㆍ운하ㆍ유수지(溜水池) 및 저수지 건설사업\n사. 전기ㆍ통신ㆍ가스ㆍ유류ㆍ증기 및 원료 등의 수급시설사업\n아. 하수도ㆍ폐기물처리시설, 그 밖의 환경오염방지시설 사업\n자. 그 밖에 가목부터 아목까지의 사업에 부대되는 사업"⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«산업단지 재생사업지구» : LegalTerm .industrialSites :=
  ⟨"산업단지 재생사업지구", "제2조제10호", "“산업단지 재생사업지구”(이하 “재생사업지구”라 한다)란 제39조의2 및 제39조의3에 따라 산업기능의 활성화를 위하여 산업단지 또는 공업지역(「국토의 계획 및 이용에 관한 법률」 제36조제1항제1호다목에 해당하는 공업지역을 말한다. 이하 같다) 및 산업단지 또는 공업지역의 주변 지역에 지정ㆍ고시되는 지구를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«산업단지 재생사업» : LegalTerm .industrialSites :=
  ⟨"산업단지 재생사업", "제2조제11호", "“산업단지 재생사업”(이하 “재생사업”이라 한다)이란 재생사업지구에서 산업입지기능을 발전시키고 기반시설과 지원시설 및 편의시설을 확충ㆍ개량하기 위한 사업을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«준산업단지» : LegalTerm .industrialSites :=
  ⟨"준산업단지", "제2조제12호", "“준산업단지”란 도시 또는 도시 주변의 특정 지역에 입지하는 개별 공장들의 밀집도가 다른 지역에 비하여 높아 포괄적 계획에 따라 계획적 관리가 필요하여 제8조의3에 따라 지정된 일단의 토지 및 시설물을 말한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«산업입지정책심의회» : Institution .industrialSites :=
  ⟨"산업입지정책심의회", "제3조제1항", .required, "산업입지정책에 관한 중요 사항을 심의하기 위하여 국토교통부에 산업입지정책심의회(이하 “심의회”라 한다)를 둔다."⟩

/-- 제3조제3항. 설치 선언. -/
def «설치».«지방산업입지심의회» : Institution .industrialSites :=
  ⟨"지방산업입지심의회", "제3조제3항", .optional, "산업단지의 지정ㆍ개발에 관하여 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사 및 특별자치도지사(이하 “시ㆍ도지사”라 한다)와 시장ㆍ군수ㆍ구청장(자치구의 구청장을 말한다. 이하 같다)의 자문을 위하여 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 “시ㆍ도”라 한다)와 시ㆍ군ㆍ자치구에 지방산업입지심의회를 둘 수 있다."⟩

/-- 제39조의20제1항. 설치 선언. -/
def «설치».«산업단지재생추진협의회» : Institution .industrialSites :=
  ⟨"산업단지재생추진협의회", "제39조의20제1항", .optional, "재생사업을 신속하게 추진하거나 창의적인 개발을 도모하기 위하여 입주기업으로부터 제안 또는 자문을 듣거나, 중요 사항에 대한 협의 또는 갈등을 조정하기 위하여 산업단지재생추진협의회(이하 “추진협의회”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제38조의2제3항. 원형지개발자의 대통령령상 매각제한 기간 상한과 지정권자 사전 승인 예외. -/
abbrev resale (withinRestriction prescribedCase priorApproval sold : Prop) (restrictionMonths : Nat)
    : Prop :=
  restrictionMonths ≤ 120 ∧ (withinRestriction ∧ ¬(prescribedCase ∧ priorApproval) → ¬sold)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 기초조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조제2항. 산업입지개발지침 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제5조의2제2항. 산업입지수급계획 등 중 각 호의 결합(모두). -/
abbrev allItems5s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제5조의2제6항. 산업입지수급계획 등 중 각 호의 결합(모두). -/
abbrev allItems5s2p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제6조제5항. 국가산업단지의 지정 중 각 호의 결합(모두). -/
abbrev allItems6p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제8항. 국가산업단지의 지정 중 ‘100분의 50 이상’. -/
abbrev ratio6p8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제6조제8항. 국가산업단지의 지정 중 ‘100분의 40 이상’. -/
abbrev ratio6p8n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제6조제8항. 국가산업단지의 지정 중 ‘100분의 70 이하’. -/
abbrev ratio6p8n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 70 * base

/-- 제7조의3제1항. 도시첨단산업단지의 지정특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제12조제2항. 행위 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 산업단지 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의4제1항제3호. 준공된 산업단지의 개발행위에 관한 특례 중 ‘100분의 10 이상’. -/
abbrev ratio13s4p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제13조의4제1항제3호. 준공된 산업단지의 개발행위에 관한 특례 중 ‘100분의 10 이상’. -/
abbrev ratio13s4p1i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제13조의4제1항제4호. 준공된 산업단지의 개발행위에 관한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio13s4p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제13조의4제1항제6호. 준공된 산업단지의 개발행위에 관한 특례 중 ‘100분의 50이상’. -/
abbrev ratio13s4p1i6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제13조의4제1항제6호. 준공된 산업단지의 개발행위에 관한 특례 중 ‘100분의 50 이상’. -/
abbrev ratio13s4p1i6n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제16조제2항. 산업단지개발사업의 시행자 중 ‘2년 이내’. -/
abbrev bound16p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조의2. 조합의 설립 등 중 ‘2분의 1 이상’. -/
abbrev ratio16s2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제16조의2. 조합의 설립 등 중 ‘2분의 1 이상’. -/
abbrev ratio16s2n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제21조제2항. 다른 법령에 따른 인ㆍ허가등의 의제 등 중 ‘15일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조제4항. 토지수용 중 ‘100분의 50 이상’. -/
abbrev ratio22p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제23조제2항. 「국토의 계획 및 이용에 관한 법률」 등의 적용특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 토지소유자에 대한 환지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제3항. 국유지ㆍ공유지의 처분 제한 등 중 ‘30일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제2항. 기반시설 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 이의신청 등 중 ‘60일 이내’. -/
abbrev bound34p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제34조제2항. 이의신청 등 중 ‘15일 이내’. -/
abbrev bound34p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제35조제2항. 시설부담금의 부과ㆍ징수 및 납부 등 중 ‘10일 이내’. -/
abbrev bound35p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제38조제1항. 개발한 토지ㆍ시설 등의 처분 중 ‘20일 이내’. -/
abbrev bound38p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제38조제9항제2호. 개발한 토지ㆍ시설 등의 처분 중 ‘100분의 50 이상’. -/
abbrev ratio38p9i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제38조제10항. 개발한 토지ㆍ시설 등의 처분 중 ‘5년 이내’. -/
abbrev bound38p10 (years : Nat) : Prop :=
  years ≤ 5

/-- 제38조의2제1항. 원형지의 공급과 개발 중 ‘3분의 1 이내’. -/
abbrev ratio38s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

/-- 제39조제1항. 특수지역개발사업에의 준용 중 ‘100분의 25 이상’. -/
abbrev ratio39p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제39조의2제1항. 재생사업지구의 지정 중 ‘20년 이상’. -/
abbrev bound39s2p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제39조의2제6항. 재생사업지구의 지정 중 각 호의 결합(모두). -/
abbrev allItems39s2p6 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제39조의6. 재생사업의 시행방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조의8제1항. 토지소유자 등의 동의 중 ‘2분의 1 이상’. -/
abbrev ratio39s8p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제39조의8제1항. 토지소유자 등의 동의 중 ‘2분의 1 이상’. -/
abbrev ratio39s8p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제39조의12제3항. 재생사업 활성화구역의 지정 중 각 호의 결합(모두). -/
abbrev allItems39s12p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제39조의17제5항. 재생사업 지원을 위한 특례 중 ‘100분의 40 이상’. -/
abbrev ratio39s17p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제39조의21제1항. 이의신청 등 중 ‘60일 이내’. -/
abbrev bound39s21p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제39조의21제2항. 이의신청 등 중 ‘15일 이내’. -/
abbrev bound39s21p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제46조의7제4항. 임대전용산업단지의 적용특례 중 ‘5년 이상’. -/
abbrev bound46s7p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제48조제1항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조제2항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound51p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제51조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제51조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound51p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제51조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제51조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound51p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제51조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제52조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare52 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.IndustrialSites
