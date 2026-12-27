import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림자원의 조성 및 관리에 관한 법률 -/

namespace KoreanLaw.ForestResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산림» : LegalTerm .forestResources :=
  ⟨"산림", "제2조제1호", "“산림”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다. 다만, 농지, 초지(草地), 주택지, 도로, 그 밖의 대통령령으로 정하는 토지에 있는 입목(立木)ㆍ대나무와 그 토지는 제외한다.\n가. 집단적으로 자라고 있는 입목ㆍ대나무와 그 토지\n나. 집단적으로 자라고 있던 입목ㆍ대나무가 일시적으로 없어지게 된 토지\n다. 입목ㆍ대나무를 집단적으로 키우는 데에 사용하게 된 토지\n라. 산림의 경영 및 관리를 위하여 설치한 도로[이하 “임도(林道)”라 한다]\n마. 가목부터 다목까지의 토지에 있는 암석지(巖石地)와 소택지(沼澤地: 늪과 연못으로 둘러싸인 습한 땅)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산림자원» : LegalTerm .forestResources :=
  ⟨"산림자원", "제2조제2호", "“산림자원”이란 다음 각 목의 자원으로서 국가경제와 국민생활에 유용한 것을 말한다.\n가. 산림에 있거나 산림에서 서식하고 있는 수목, 초본류(草本類), 이끼류, 버섯류 및 곤충류 등의 생물자원\n나. 산림에 있는 토석(土石)ㆍ물 등의 무생물자원\n다. 산림 휴양 및 경관 자원"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산림사업» : LegalTerm .forestResources :=
  ⟨"산림사업", "제2조제3호", "“산림사업”이란 산림의 조성ㆍ육성ㆍ이용ㆍ재해예방ㆍ복구ㆍ복원 등 산림의 기능을 유지ㆍ발전 또는 회복시키기 위하여 산림에서 이루어지는 사업과 도시숲ㆍ생활숲ㆍ가로수ㆍ수목원의 조성ㆍ관리 등 산림의 조성ㆍ육성 또는 관리를 위하여 필요한 사업으로서 대통령령으로 정하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«임산물» : LegalTerm .forestResources :=
  ⟨"임산물", "제2조제7호", "“임산물(林産物)”이란 목재, 수목, 낙엽, 토석 등 산림에서 생산되는 산물(産物), 그 밖의 조경수(造景樹), 분재수(盆栽樹) 등 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«산림용 종자» : LegalTerm .forestResources :=
  ⟨"산림용 종자", "제2조제8호", "“산림용 종자”란 산림 또는 제2호가목에 따른 산림자원으로부터 유래된 자원의 씨앗, 증식용 영양체, 종균, 포자 등을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«산림복원» : LegalTerm .forestResources :=
  ⟨"산림복원", "제2조제10호", "“산림복원”이란 자연적ㆍ인위적으로 훼손된 산림의 생태계 및 생물다양성이 원래의 상태에 가깝게 유지ㆍ증진될 수 있도록 그 구조와 기능을 회복시키는 것을 말한다."⟩

/-- 제36조의5제1항. 설치 선언. -/
def «설치».«입목벌채등의 심의위원회» : Institution .forestResources :=
  ⟨"입목벌채등의 심의위원회", "제36조의5제1항", .optional, "입목벌채등의 허가 사항을 심의하기 위하여 특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수ㆍ구청장이나 지방산림청장은 입목벌채등의 심의위원회를 둘 수 있다."⟩

/-- 제61조제1항. 설치 선언. -/
def «설치».«녹색자금운용심의회» : Institution .forestResources :=
  ⟨"녹색자금운용심의회", "제61조제1항", .required, "녹색자금의 운용ㆍ관리에 관하여 다음 각 호의 사항을 심의하기 위하여 산림청에 녹색자금운용심의회(이하 “심의회”라 한다)를 둔다.\n1. 녹색자금운용계획의 수립 및 결산보고서의 작성에 관한 사항\n2. 녹색자금운용계획의 변경에 관한 사항\n3. 제58조제4항에 따른 녹색자금의 사용에 관한 사항\n4. 그 밖에 산림청장이 녹색자금의 운용ㆍ관리에 관하여 중요하다고 인정하여 회의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제42조의8제1항. 산림복원사업 종료 후 산림청장·지자체장의 모니터링 기간과 대통령령상 규모 이하 제외. -/
abbrev monitoring (smallByDecree monitored : Prop) (yearsAfterCompletion : Nat) : Prop :=
  ¬smallByDecree → monitored ∧ yearsAfterCompletion ≥ 10

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제1항. 산림조림계획의 수립ㆍ시행 등 중 ‘10년마다’. -/
abbrev cycle6s2p1 (years : Nat) : Prop :=
  years = 10

/-- 제6조의2제2항. 산림조림계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems6s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제6조의2제9항. 산림조림계획의 수립ㆍ시행 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 산림의 기능별 구분ㆍ관리 중 ‘14일 이상’. -/
abbrev bound8p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제8조의2제2항. 임상도의 작성 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 벌채지 등에서의 산림 조성 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제4항. 산림경영계획의 실행 중 ‘5일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제15조. 산림경영계획 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 종묘생산업자의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제3항. 종묘생산업자의 등록 중 ‘2년 이내’. -/
abbrev bound16p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제3항제3호. 종묘생산업자의 등록 중 ‘1년 이내’. -/
abbrev bound16p3i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제3항제3호. 종묘생산업자의 등록 중 ‘1년 이상’. -/
abbrev bound16p3i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조의2제1항. 과징금의 처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount16s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제18조제2항. 산림용 종자의 개발ㆍ등록 중 ‘30일 이상’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제19조제3항. 채종림등의 지정ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제6항. 채종림등의 지정ㆍ관리 등 중 ‘7일 이내’. -/
abbrev bound19p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제22조제1항. 산림사업의 시행 중 ‘30일 이상’. -/
abbrev bound22p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제22조제2항. 산림사업의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제3항. 산림사업의 시행 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation22p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제4항. 산림사업의 시행 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제2항. 산림사업의 대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제2항. 산림사업의 대행 등 중 ‘30일 이상’. -/
abbrev bound23p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제23조제3항. 산림사업의 대행 등 중 ‘30일 이상’. -/
abbrev bound23p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제23조제4항. 산림사업의 대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의2제5항. 국유림영림단의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조의2제5항. 국유림영림단의 운영 중 ‘6개월 이내’. -/
abbrev bound23s2p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조의2제5항제2호. 국유림영림단의 운영 중 ‘3회 이상’. -/
abbrev bound23s2p5i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제23조의4제2항. 산림사업의 관리업무대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s4p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제23조의4제2항. 산림사업의 관리업무대행 중 ‘6개월 이내’. -/
abbrev bound23s4p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제1항. 산림사업법인의 등록 중 각 호의 결합(모두). -/
abbrev allItems24p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제24조제7항. 산림사업법인의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제25조제1항. 산림사업법인의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제25조제2항. 산림사업법인의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제2항. 산림사업법인의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제2항. 산림사업법인의 등록취소 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제25조제3항. 산림사업법인의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조제3항제3호. 산림사업법인의 등록취소 등 중 ‘3회 이상’. -/
abbrev bound25p3i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제26조제3항. 영업정지처분 등을 받은 후의 산림사업 시행 중 ‘30일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제4항. 특수산림사업지구의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제29조제1항. 특수산림사업지구의 지정해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제34조제7항. 산림과학기술 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual34p7 (years : Nat) : Prop :=
  years = 1

/-- 제35조의2제1항. 무궁화진흥계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle35s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제35조의2제2항. 무궁화진흥계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems35s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제35조의3제1항. 연차별 시행계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual35s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제35조의4제2항. 무궁화에 관한 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation35s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제6항. 입목벌채등의 허가 및 신고 등 중 ‘30일 이내’. -/
abbrev bound36p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제6항. 입목벌채등의 허가 및 신고 등 중 ‘7일 이내’. -/
abbrev bound36p6n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제36조제11항. 입목벌채등의 허가 및 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p11 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제36조의2. 벌칙 적용에서의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조의3. 입목벌채등의 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제3항. 기업경영림의 경영 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제8항. 기업경영림의 경영 중 ‘7일 이내’. -/
abbrev bound38p8 (days : Nat) : Prop :=
  days ≤ 7

/-- 제38조의2제1항. 기업경영림 경영계획구의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조의3제1항. 산림복원 기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle42s3p1 (years : Nat) : Prop :=
  years = 10

/-- 제42조의3제2항. 산림복원 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems42s3p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제42조의3제8항. 산림복원 기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation42s3p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조의5제1항. 산림복원 대상지의 실태조사 중 ‘매년’의 주기. -/
abbrev annual42s5p1 (years : Nat) : Prop :=
  years = 1

/-- 제42조의5제2항. 산림복원 대상지의 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation42s5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제42조의7제3항. 산림복원사업의 계획ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems42s7p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제42조의8제1항. 산림복원지의 사후 모니터링 중 ‘10년 이상’. -/
abbrev bound42s8p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제42조의8제4항. 산림복원지의 사후 모니터링 중 ‘2년마다’. -/
abbrev cycle42s8p4 (years : Nat) : Prop :=
  years = 2

/-- 제42조의8제5항. 산림복원지의 사후 모니터링 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s8p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조의8제6항. 산림복원지의 사후 모니터링 중 ‘1년 이내’. -/
abbrev bound42s8p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조의8제6항. 산림복원지의 사후 모니터링 중 ‘3년 이내’. -/
abbrev bound42s8p6n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조의11제3항. 산림복원지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s11p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조의12제5항. 자생식물 종자 공급센터 지정 등 중 ‘2년마다’. -/
abbrev cycle42s12p5 (years : Nat) : Prop :=
  years = 2

/-- 제42조의12제6항. 자생식물 종자 공급센터 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s12p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조의12제7항. 자생식물 종자 공급센터 지정 등 중 ‘1년 이내’. -/
abbrev bound42s12p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조의12제7항. 자생식물 종자 공급센터 지정 등 중 ‘3년 이내’. -/
abbrev bound42s12p7n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조의13제1항. 자생식물 종자의 생산대행 및 피해보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조의15. 자생식물 종자의 인증취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s15 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제4항. 시험림의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조의3. 특별수종육성권역의 지정 변경 또는 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조의5제1항. 기후변화에 따른 산림 영향 및 취약성 조사ㆍ평가 중 ‘5년마다’. -/
abbrev cycle51s5p1 (years : Nat) : Prop :=
  years = 5

/-- 제51조의5제3항. 기후변화에 따른 산림 영향 및 취약성 조사ㆍ평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation51s5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조의2. 녹색자금결산서의 국회 보고 중 ‘2개월 이내’. -/
abbrev bound59s2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제61조제2항. 녹색자금운용심의회의 구성 및 운영 중 ‘10명 이내’. -/
abbrev bound61p2 (people : Nat) : Prop :=
  people ≤ 10

/-- 제65조제1항. 산림사업보조금의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조의2. 자금지원의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제1항. 보고ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 item3s2 item3s3 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item6 ∨ item7

/-- 제68조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item2s2 item2s3 item3 item4 item5s2 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제71조제1항. 벌칙 중 ‘7년 이상 15년 이하’. -/
abbrev bound71p1 (years : Nat) : Prop :=
  years ≥ 7 ∧ years ≤ 15

/-- 제73조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound73p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제73조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount73p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제73조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제73조제3항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound73p3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제74조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound74p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제74조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제74조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item2 item3 item5 item6 : Prop) : Prop :=
  item2 ∨ item3 ∨ item5 ∨ item6

/-- 제74조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound74p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제74조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount74p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제76조. 벌칙 중 ‘2년 이하’. -/
abbrev bound76 (years : Nat) : Prop :=
  years ≤ 2

/-- 제76조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount76 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제77조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 item4 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제77조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount77p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제78조. 양벌규정 중 ‘2천만원 이하’(원 단위). -/
abbrev amount78 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제78조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare78 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제79조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount79p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제79조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p2 (item1 item5 : Prop) : Prop :=
  item1 ∨ item5

/-- 제79조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount79p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ForestResources
