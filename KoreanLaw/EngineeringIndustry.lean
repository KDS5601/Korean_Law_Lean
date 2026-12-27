import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 엔지니어링산업 진흥법 -/

namespace KoreanLaw.EngineeringIndustry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«엔지니어링활동» : LegalTerm .engineeringIndustry :=
  ⟨"엔지니어링활동", "제2조제1호", "“엔지니어링활동”이란 과학기술의 지식을 응용하여 수행하는 사업이나 시설물에 관한 다음 각 목의 활동을 말한다.\n가. 연구, 기획, 타당성 조사, 설계, 분석, 계약, 구매, 조달, 시험, 감리, 시험운전, 평가, 검사, 안전성 검토, 관리, 매뉴얼 작성, 자문, 지도, 유지 또는 보수\n나. 가목의 활동에 대한 사업관리\n다. 가목 및 나목에 준하는 것으로서 대통령령으로 정하는 활동"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«엔지니어링산업» : LegalTerm .engineeringIndustry :=
  ⟨"엔지니어링산업", "제2조제2호", "“엔지니어링산업”이란 엔지니어링활동을 통하여 경제적 또는 사회적 부가가치를 창출하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«엔지니어링사업» : LegalTerm .engineeringIndustry :=
  ⟨"엔지니어링사업", "제2조제3호", "“엔지니어링사업”이란 엔지니어링활동을 수행하는 사업을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«엔지니어링사업자» : LegalTerm .engineeringIndustry :=
  ⟨"엔지니어링사업자", "제2조제4호", "“엔지니어링사업자”란 엔지니어링활동을 영업의 수단으로 하려는 자로서 제21조에 따라 산업통상부장관에게 신고한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«엔지니어링기술» : LegalTerm .engineeringIndustry :=
  ⟨"엔지니어링기술", "제2조제5호", "“엔지니어링기술”이란 엔지니어링활동에 관한 과학기술로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«엔지니어링기술자» : LegalTerm .engineeringIndustry :=
  ⟨"엔지니어링기술자", "제2조제6호", "“엔지니어링기술자”란 엔지니어링기술에 관하여 「국가기술자격법」에 따른 국가기술자격을 취득한 사람 또는 엔지니어링기술 관련 학력이나 경력을 가진 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«발주청» : LegalTerm .engineeringIndustry :=
  ⟨"발주청", "제2조제7호", "“발주청”이란 엔지니어링사업을 발주하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 국가\n나. 지방자치단체\n다. 「공공기관의 운영에 관한 법률」 제4조제1항에 따른 공공기관(이하 “공공기관”이라 한다)\n라. 「사회기반시설에 대한 민간투자법」 제2조제1호에 따른 사회기반시설의 사업시행자 또는 사회기반시설의 사업시행자로부터 사업의 시행을 위탁받은 자. 다만, 사업의 시행을 위탁받은 자는 해당 사업시행자의 자본금의 2분의 1 이상을 출자한 자로서 관계 중앙행정기관의 장으로부터 발주청이 되는 것을 승인받은 자로 한정한다.\n마. 그 밖에 「지방공기업법」에 따른 지방공사 및 지방공단 등 대통령령으로 정하는 자"⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«엔지니어링산업 정책협의회» : Institution .engineeringIndustry :=
  ⟨"엔지니어링산업 정책협의회", "제6조제1항", .optional, "엔지니어링산업의 진흥 및 육성ㆍ지원, 진흥계획의 수립 등에 관한 중요 사항을 협의하기 위하여 산업통상부에 엔지니어링산업 정책협의회(이하 “정책협의회”라 한다)를 둘 수 있다."⟩

/-- 제34조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .engineeringIndustry :=
  ⟨"공제조합", "제34조제1항", .optional, "엔지니어링사업자는 자주적인 경제활동과 경제적 지위 향상을 도모하는 데에 필요한 보증과 융자(融資) 등을 원활히 하기 위하여 산업통상부장관의 인가를 받아 공제조합을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제47조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제46조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 엔지니어링산업진흥계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제2항. 엔지니어링산업진흥계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제4항. 엔지니어링산업진흥계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의2제2항. 엔지니어링데이터플랫폼 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제4항. 엔지니어링기술지원센터의 지정 등 중 ‘3개월 이내’. -/
abbrev bound12p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제12조제5항. 엔지니어링기술지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제5항제2호. 엔지니어링기술지원센터의 지정 등 중 ‘1년 이상’. -/
abbrev bound12p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제18조제1항. 자산운용의 방법 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조제1항. 자산운용의 방법 등 중 ‘100분의 50 이상’. -/
abbrev ratio18p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제20조. 진흥시설의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제2항. 엔지니어링사업자의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제2항제1호. 엔지니어링사업자의 신고 등 중 ‘60일 이내’. -/
abbrev bound21p2i1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제21조제2항제2호. 엔지니어링사업자의 신고 등 중 ‘30일 이내’. -/
abbrev bound21p2i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제2항제3호. 엔지니어링사업자의 신고 등 중 ‘30일 이내’. -/
abbrev bound21p2i3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제3항. 엔지니어링사업자의 신고 등 중 ‘30일 이내’. -/
abbrev bound21p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제3항. 엔지니어링사업자의 신고 등 중 ‘3개월 이내’. -/
abbrev bound21p3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조제1항. 신고의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 엔지니어링사업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제3항. 엔지니어링사업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제23조제3항. 엔지니어링사업자의 지위승계 중 ‘3개월 이내’. -/
abbrev bound23p3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제24조제1항. 엔지니어링사업자의 신고에 대한 효력상실처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제24조제1항. 엔지니어링사업자의 신고에 대한 효력상실처분 등 중 ‘6개월 이내’. -/
abbrev bound24p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2항. 엔지니어링사업자의 신고에 대한 효력상실처분 등 중 ‘30일 이상’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제24조제3항. 엔지니어링사업자의 신고에 대한 효력상실처분 등 중 ‘7일 이내’. -/
abbrev bound24p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제26조제4항. 엔지니어링기술자의 신고 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제37조제1항. 임원의 자격 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조. 벌칙 중 ‘1년 이하’. -/
abbrev bound46 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제47조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare47 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제48조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount48p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제48조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p2 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount48p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.EngineeringIndustry
