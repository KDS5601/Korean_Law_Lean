import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지능정보화 기본법 -/

namespace KoreanLaw.IntelligentInformatization

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«정보» : LegalTerm .intelligentInformatization :=
  ⟨"정보", "제2조제1호", "“정보”란 광(光) 또는 전자적 방식으로 처리되는 부호, 문자, 음성, 음향 및 영상 등으로 표현된 모든 종류의 자료 또는 지식을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«정보화» : LegalTerm .intelligentInformatization :=
  ⟨"정보화", "제2조제2호", "“정보화”란 정보를 생산ㆍ유통 또는 활용하여 사회 각 분야의 활동을 가능하게 하거나 그러한 활동의 효율화를 도모하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«정보통신» : LegalTerm .intelligentInformatization :=
  ⟨"정보통신", "제2조제3호", "“정보통신”이란 정보의 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신ㆍ수신 및 그 활용, 이에 관련되는 기기ㆍ기술ㆍ서비스 및 그 밖에 정보화를 촉진하기 위한 일련의 활동과 수단을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지능정보기술» : LegalTerm .intelligentInformatization :=
  ⟨"지능정보기술", "제2조제4호", "“지능정보기술” 이란 다음 각 목의 어느 하나에 해당하는 기술 또는 그 결합 및 활용 기술을 말한다.\n가. 전자적 방법으로 학습ㆍ추론ㆍ판단 등을 구현하는 기술\n나. 데이터(부호, 문자, 음성, 음향 및 영상 등으로 표현된 모든 종류의 자료 또는 지식을 말한다)를 전자적 방법으로 수집ㆍ분석ㆍ가공 등 처리하는 기술\n다. 물건 상호간 또는 사람과 물건 사이에 데이터를 처리하거나 물건을 이용ㆍ제어 또는 관리할 수 있도록 하는 기술\n라. 「클라우드컴퓨팅 발전 및 이용자 보호에 관한 법률」 제2조제2호에 따른 클라우드컴퓨팅기술\n마. 무선 또는 유ㆍ무선이 결합된 초연결지능정보통신기반 기술\n바. 그 밖에 대통령령으로 정하는 기술"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«지능정보화» : LegalTerm .intelligentInformatization :=
  ⟨"지능정보화", "제2조제5호", "“지능정보화”란 정보의 생산ㆍ유통 또는 활용을 기반으로 지능정보기술이나 그 밖의 다른 기술을 적용ㆍ융합하여 사회 각 분야의 활동을 가능하게 하거나 그러한 활동을 효율화ㆍ고도화하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«지능정보사회» : LegalTerm .intelligentInformatization :=
  ⟨"지능정보사회", "제2조제6호", "“지능정보사회”란 지능정보화를 통하여 산업ㆍ경제, 사회ㆍ문화, 행정 등 모든 분야에서 가치를 창출하고 발전을 이끌어가는 사회를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«지능정보서비스» : LegalTerm .intelligentInformatization :=
  ⟨"지능정보서비스", "제2조제7호", "“지능정보서비스”란 다음 각 목의 어느 하나에 해당하는 서비스를 말한다.\n가. 「전기통신사업법」 제2조제6호에 따른 전기통신역무와 이를 이용하여 정보를 제공하거나 정보의 제공을 매개하는 것\n나. 지능정보기술을 활용한 서비스\n다. 그 밖에 지능정보화를 가능하게 하는 서비스"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«정보통신망» : LegalTerm .intelligentInformatization :=
  ⟨"정보통신망", "제2조제8호", "“정보통신망”이란 「전기통신기본법」 제2조제2호에 따른 전기통신설비를 이용하거나 전기통신설비와 컴퓨터 및 컴퓨터의 이용기술을 활용하여 정보를 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신 또는 수신하는 정보통신체제를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«초연결지능정보통신망» : LegalTerm .intelligentInformatization :=
  ⟨"초연결지능정보통신망", "제2조제9호", "“초연결지능정보통신망”이란 정보통신 및 지능정보기술 관련 기기ㆍ서비스 등 모든 것이 언제 어디서나 연결[이하 “초연결”(超連結)이라 한다]되어 지능정보서비스를 이용할 수 있는 정보통신망을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«초연결지능정보통신기반» : LegalTerm .intelligentInformatization :=
  ⟨"초연결지능정보통신기반", "제2조제10호", "“초연결지능정보통신기반”이란 초연결지능정보통신망과 이에 접속되어 이용되는 정보통신 또는 지능정보기술 관련 기기ㆍ설비, 소프트웨어 및 데이터 등을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«정보문화» : LegalTerm .intelligentInformatization :=
  ⟨"정보문화", "제2조제11호", "“정보문화”란 지능정보화를 통하여 사회구성원에 의하여 형성되는 행동방식ㆍ가치관ㆍ규범 등의 생활양식을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«지능정보사회윤리» : LegalTerm .intelligentInformatization :=
  ⟨"지능정보사회윤리", "제2조제12호", "“지능정보사회윤리”란 지능정보기술의 개발, 지능정보서비스의 제공ㆍ이용 및 지능정보화의 추진 과정에서 인간 중심의 지능정보사회의 구현을 위하여 개인 또는 사회 구성원이 지켜야 하는 가치판단 기준을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«정보격차» : LegalTerm .intelligentInformatization :=
  ⟨"정보격차", "제2조제13호", "“정보격차”란 사회적ㆍ경제적ㆍ지역적 또는 신체적 여건 등으로 인하여 지능정보서비스, 그와 관련된 기기ㆍ소프트웨어에 접근하거나 이용할 수 있는 기회에 차이가 생기는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«지능정보서비스 과의존» : LegalTerm .intelligentInformatization :=
  ⟨"지능정보서비스 과의존", "제2조제14호", "“지능정보서비스 과의존”이란 지능정보서비스의 지나친 이용이 지속되어 이용자가 일상생활에 심각한 지장을 받는 상태를 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«정보보호» : LegalTerm .intelligentInformatization :=
  ⟨"정보보호", "제2조제15호", "“정보보호”란 정보의 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신 또는 수신 중 발생할 수 있는 정보의 훼손ㆍ변조ㆍ유출 등을 방지하기 위한 관리적ㆍ기술적 수단(이하 “정보보호시스템”이라 한다)을 마련하는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .intelligentInformatization :=
  ⟨"공공기관", "제2조제16호", "“공공기관”이란 다음 각 목의 어느 하나에 해당하는 기관을 말한다.\n가. 「공공기관의 운영에 관한 법률」에 따른 공공기관\n나. 「지방공기업법」에 따른 지방공사 및 지방공단\n다. 특별법에 따라 설립된 특수법인\n라. 「초ㆍ중등교육법」, 「고등교육법」 및 그 밖의 다른 법률에 따라 설치된 각급 학교\n마. 그 밖에 대통령령으로 정하는 법인ㆍ기관 및 단체"⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«한국지능정보사회진흥원» : Institution .intelligentInformatization :=
  ⟨"한국지능정보사회진흥원", "제12조제1항", .required, "과학기술정보통신부장관과 행정안전부장관은 지능정보사회 관련 정책의 개발과 국가기관등의 지능정보사회 시책 및 지능정보화 사업의 추진 등을 지원하기 위하여 한국지능정보사회진흥원(이하 “지능정보사회원”이라 한다)을 설립한다."⟩

/-- 제43조제3항. 설치 선언. -/
def «설치».«데이터통합지원센터» : Institution .intelligentInformatization :=
  ⟨"데이터통합지원센터", "제43조제3항", .qualified, "제2항 각 호의 데이터의 생산ㆍ수집ㆍ유통ㆍ활용 등을 지원하기 위하여 지능정보사회원에 데이터통합지원센터를 설치할 수 있다. 다만, 공공데이터에 관한 사항은 「공공데이터의 제공 및 이용 활성화에 관한 법률」에 따른다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 기본원칙과 목적을 고려한 지능정보사회 시책. -/
abbrev policies (state localGov considersPurpose considersPrinciples preparesMeasures : Prop) : Prop :=
  (state ∨ localGov) → considersPurpose ∧ considersPrinciples ∧ preparesMeasures

/-- 제4조제2항. 불필요한 규제의 개선. -/
abbrev regulation (state localGov unnecessary restrictsTechnology activelyImproved : Prop) : Prop :=
  (state ∨ localGov) ∧ unnecessary ∧ restrictsTechnology → activelyImproved

/-- 제4조제3항. 국가기관등의 안전성ㆍ신뢰성ㆍ공정성 확보 노력. -/
abbrev assurance (coveredBody develops usesTech providesService usesService safetyEffort reliabilityEffort fairnessEffort : Prop) : Prop :=
  coveredBody ∧ (develops ∨ usesTech ∨ providesService ∨ usesService) →
    safetyEffort ∧ reliabilityEffort ∧ fairnessEffort

/-- 제4조제4항. 불평등 해소 및 노동환경 변화에 대한 대응 노력. -/
abbrev work (state localGov equalityEffort laborResponseEffort : Prop) : Prop :=
  (state ∨ localGov) → equalityEffort ∧ laborResponseEffort

/-- 제6조제1항. 지능정보사회 종합계획의 단위 기간. -/
abbrev comprehensivePlan (established : Prop) (years : Nat) : Prop := established ∧ years = 3

/-- 제6조제4항. 지능정보사회 종합계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems6p4
    (item1 : Prop) -- 지능정보사회 정책의 기본방향 및 중장기 발전방향
    (item2 : Prop) -- 공공ㆍ민간ㆍ지역 등 분야별 지능정보화
    (item3 : Prop) -- 지능정보기술의 고도화 및 지능정보서비스의 이용촉진과 관련 과학기술 발전 지원
    (item4 : Prop) -- 전 산업의 지능정보화 추진, 지능정보기술 관련 산업의 육성, 규제개선 및 공정한 경쟁환경 조성 등을 통한 신산업ㆍ신서비스 창업생태계 조성
    (item5 : Prop) -- 정보의 공동활용ㆍ표준화 및 초연결지능정보통신망의 구축
    (item6 : Prop) -- 지능정보사회 관련 법ㆍ제도 개선
    (item7 : Prop) -- 지능정보화 및 지능정보사회 관련 교육ㆍ홍보ㆍ인력양성 및 국제협력
    (item8 : Prop) -- 건전한 정보문화 창달 및 지능정보사회윤리의 확립
    (item9 : Prop) -- 정보보호, 정보격차 해소, 제51조에 따른 기본계획의 수립에 관한 사항 등 역기능 해소, 이용자의 권익보호 및 지식재산권의 보호
    (item10 : Prop) -- 지능정보사회 구현을 위한 시책 추진에 필요한 재원의 조달ㆍ운용 및 인력확보 방안
    (item11 : Prop) -- 그 밖에 지능정보사회 구현을 위하여 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제7조제1항. 실행계획의 연도별 수립과 시행. -/
abbrev annualPlan (agencyHead localHead followsPlan established implemented : Prop) : Prop :=
  (agencyHead ∨ localHead) → followsPlan ∧ established ∧ implemented

/-- 제8조제1항. 지능정보화책임관 임명. -/
abbrev appointment (agencyHead localHead designatedOfficerAppointed : Prop) : Prop :=
  (agencyHead ∨ localHead) → designatedOfficerAppointed

/-- 제19조제1항. 지식재산권 보호 시책. -/
abbrev intellectualProperty (coveredBody pursuingInformatization protectiveMeasures : Prop) : Prop :=
  coveredBody ∧ pursuingInformatization → protectiveMeasures

/-- 제20조제2항. 지능정보기술의 개발 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem20p2
    (item1 : Prop) -- 국ㆍ공립 연구기관
    (item2 : Prop) -- 「특정연구기관 육성법」의 적용을 받는 연구기관
    (item3 : Prop) -- 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 정부출연연구기관 또는 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 과학기술분야 정부출연연구기관
    (item4 : Prop) -- 「고등교육법」 제2조 각 호에 따른 학교
    (item5 : Prop) -- 대통령령으로 정하는 기준에 따른 기업부설연구소
    (item6 : Prop) -- 「산업기술연구조합 육성법」에 따른 산업기술연구조합
    (item7 : Prop) -- 지능정보화에 관한 사업을 영위하는 사업자
    (item8 : Prop) -- 그 밖에 대통령령으로 정하는 기관이나 단체 또는 사업자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제23조제3항. 전문인력의 양성 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23p3
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 전문인력 양성기관으로 지정받은 경우
    (item2 : Prop) -- 제4항에 따른 지정 요건에 적합하지 아니하게 된 경우
    (item3 : Prop) -- 정당한 사유 없이 전문인력 양성기관 지정일부터 1년 이상 교육 실적이 없는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제1항. 교육공무원 등의 휴직 허용 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p1
    (item1 : Prop) -- 「고등교육법」에 따른 대학(산업대학과 전문대학을 포함한다. 이하 같다)의 교원(대학부설연구소의 연구원을 포함한다. 이하 같다)
    (item2 : Prop) -- 국ㆍ공립 연구기관의 연구원
    (item3 : Prop) -- 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조제1항에 따른 연구기관의 연구원
    (item4 : Prop) -- 「과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제8조제1항에 따른 연구기관의 연구원
    (item5 : Prop) -- 「특정연구기관 육성법」 제2조에 따른 연구기관의 연구원
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제2항. 교육공무원 등의 휴직 허용의 수치 요건 ‘3년 이내’. -/
abbrev bound24p2n1 (years : Nat) : Prop := years ≤ 3

/-- 제24조제2항. 교육공무원 등의 휴직 허용의 수치 요건 ‘3년 이내’. -/
abbrev bound24p2n2 (years : Nat) : Prop := years ≤ 3

/-- 제24조제3항. 교육공무원 등의 휴직 허용의 수치 요건 ‘6개월 이상’. -/
abbrev bound24p3 (months : Nat) : Prop := months ≥ 6

/-- 제33조제4항. 선도사업 거점지구의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem33p4
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 지정을 받은 경우
    (item2 : Prop) -- 거점지구 지정의 목적을 달성하기 어렵다고 판단할 만한 상당한 이유가 있는 경우
    : Prop :=
  item1 ∨ item2

/-- 제51조제1항. 지능정보서비스 과의존의 예방 및 해소 계획 수립의 주기 중 ‘3년마다’. -/
def intervalYears51p1 : Nat := 3

/-- 제54조제2항. 지능정보서비스 과의존 관련 교육 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem54p2
    (item1 : Prop) -- 「영유아보육법」 제2조제3호에 따른 어린이집: 연 1회 이상
    (item2 : Prop) -- 「유아교육법」 제2조제2호에 따른 유치원: 연 1회 이상
    (item3 : Prop) -- 「초ㆍ중등교육법」 제2조 각 호에 따른 학교: 반기별 1회 이상
    (item4 : Prop) -- 「고등교육법」 제2조 각 호에 따른 학교: 연 1회 이상
    (item5 : Prop) -- 그 밖에 대통령령으로 정하는 공공기관: 연 1회 이상
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

end KoreanLaw.IntelligentInformatization
