import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경보건법 -/

namespace KoreanLaw.EnvironmentalHealth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«환경보건» : LegalTerm .environmentalHealth :=
  ⟨"환경보건", "제2조제1호", "“환경보건”이란 「환경정책기본법」 제3조제4호에 따른 환경오염과 「화학물질관리법」 제2조제7호에 따른 유해화학물질 등(이하 “환경유해인자”라 한다)이 사람의 건강과 생태계에 미치는 영향을 조사ㆍ평가하고 이를 예방ㆍ관리하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«환경성질환» : LegalTerm .environmentalHealth :=
  ⟨"환경성질환", "제2조제2호", "“환경성질환”이란 역학조사(疫學調査) 등을 통하여 환경유해인자와 상관성이 있다고 인정되는 질환으로서 제9조에 따른 환경보건위원회 심의를 거쳐 기후에너지환경부령으로 정하는 질환을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«위해성평가» : LegalTerm .environmentalHealth :=
  ⟨"위해성평가", "제2조제3호", "“위해성평가”란 환경유해인자가 사람의 건강이나 생태계에 미치는 영향을 예측하기 위하여 환경유해인자에의 노출과 환경유해인자의 독성(毒性) 정보를 체계적으로 검토ㆍ평가하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«역학조사» : LegalTerm .environmentalHealth :=
  ⟨"역학조사", "제2조제4호", "“역학조사”란 특정 인구집단이나 특정 지역에서 환경유해인자로 인한 건강피해가 발생하였거나 발생할 우려가 있는 경우에 질환과 사망 등 건강피해의 발생 규모를 파악하고 환경유해인자와 질환 사이의 상관관계를 확인하여 그 원인을 규명하기 위한 활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«환경매체» : LegalTerm .environmentalHealth :=
  ⟨"환경매체", "제2조제5호", "“환경매체”란 환경유해인자를 수용체(受容體)에 전달하는 대기, 물, 토양 등을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수용체» : LegalTerm .environmentalHealth :=
  ⟨"수용체", "제2조제6호", "“수용체”란 환경매체를 통하여 전달되는 환경유해인자에 따라 영향을 받는 사람과 동식물을 포함한 생태계를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«어린이» : LegalTerm .environmentalHealth :=
  ⟨"어린이", "제2조제7호", "“어린이”란 13세 미만인 사람을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«어린이활동공간» : LegalTerm .environmentalHealth :=
  ⟨"어린이활동공간", "제2조제8호", "“어린이활동공간”이란 어린이가 주로 활동하거나 머무르는 공간으로서 어린이놀이시설, 어린이집 등 영유아 보육시설, 유치원, 초등학교 등 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«환경보건이용권» : LegalTerm .environmentalHealth :=
  ⟨"환경보건이용권", "제2조제9호", "“환경보건이용권”이란 어린이, 노인, 임산부 등 환경유해인자의 노출에 민감한 취약계층(이하 “환경보건취약계층”이라 한다)이 환경성질환과 관련한 실내환경개선, 진료지원 등 환경보건서비스를 이용하기 위한 금액이나 수량이 기재(전자적 또는 자기적 방법에 의한 기록을 포함한다. 이하 같다)된 증표를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«환경보건위원회» : Institution .environmentalHealth :=
  ⟨"환경보건위원회", "제9조제1항", .required, "환경보건의 증진에 관한 주요 사항을 심의하기 위하여 기후에너지환경부장관 소속으로 환경보건위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조제4항. 설치 선언. -/
def «설치».«전문위원회» : Institution .environmentalHealth :=
  ⟨"전문위원회", "제10조제4항", .optional, "위원회의 심의 사항을 보다 전문적으로 연구ㆍ검토하고 위원회의 업무를 효율적으로 수행하기 위하여 필요하면 위원회에 전문위원회를 둘 수 있다."⟩

/-- 제10조의2제1항. 설치 선언. -/
def «설치».«지역환경보건위원회» : Institution .environmentalHealth :=
  ⟨"지역환경보건위원회", "제10조의2제1항", .optional, "지역의 환경보건 증진에 관한 주요 사항을 심의하기 위하여 시ㆍ도지사 소속으로 지역환경보건위원회(이하 “지역위원회”라 한다)를 둘 수 있다."⟩

/-- 제27조의2제1항. 설치 선언. -/
def «설치».«환경성질환 예방ㆍ관리센터» : Institution .environmentalHealth :=
  ⟨"환경성질환 예방ㆍ관리센터", "제27조의2제1항", .optional, "기후에너지환경부장관 및 지방자치단체의 장은 환경성질환 및 그 밖에 환경유해인자에 대한 적절한 시책 마련과 조치가 필요한 질환의 예방ㆍ관리에 관한 정보의 보급과 의료지원 및 교육ㆍ체험활동 등의 운영을 위하여 권역별로 환경성질환 예방ㆍ관리센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제7호. ‘어린이’의 정의 중 ‘13세 미만’. -/
abbrev bound2i7 (age : Nat) : Prop :=
  age < 13

/-- 제6조제1항. 환경보건종합계획의 수립 중 ‘10년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조제2항. 환경보건종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제8조제2항. 계획 수립의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제1항. 위원회의 구성 및 운영 중 ‘20명 이내’. -/
abbrev bound10p1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조의2제3항. 지역환경보건위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제3항. 새로운 기술 및 물질의 적용 또는 사용 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제1항. 국민환경보건 기초조사 등 중 ‘3년마다’. -/
abbrev cycle14p1 (years : Nat) : Prop :=
  years = 3

/-- 제14조제2항. 국민환경보건 기초조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제4항. 국민환경보건 기초조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 환경 관련 건강피해의 건강영향조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조의3제2항. 환경보건이용권의 발급 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제20조의5제1항. 전담기관 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조의6제1항. 과징금 처분 중 ‘1천만원 이하’(원 단위). -/
abbrev amount20s6p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제23조제6항. 어린이활동공간의 위해성 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조의2제5항. 검사기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제23조의2제5항. 검사기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound23s2p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의2제5항제4호. 검사기관의 지정 등 중 ‘1년 이내’. -/
abbrev bound23s2p5i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의2제5항제4호. 검사기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound23s2p5i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제23조의4제2항. 어린이활동공간 환경안심 인증 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조의2제5항. 관련 사업자의 보고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조의2제4항. 환경보건센터의 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제1항. 환경보건센터의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제1항. 보고와 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제31조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제31조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound31p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount31p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제31조제4항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound31p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제31조제4항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount31p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제31조제5항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount31p5 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제33조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제33조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount33p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount33p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.EnvironmentalHealth
