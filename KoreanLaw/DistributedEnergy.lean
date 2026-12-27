import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 분산에너지 활성화 특별법 -/

namespace KoreanLaw.DistributedEnergy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«분산에너지» : LegalTerm .distributedEnergy :=
  ⟨"분산에너지", "제2조제1호", "“분산에너지”란 에너지를 사용하는 공간ㆍ지역 또는 인근지역에서 공급하거나 생산하는 에너지로서 대통령령으로 정하는 일정 규모 이하의 에너지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«분산에너지사업» : LegalTerm .distributedEnergy :=
  ⟨"분산에너지사업", "제2조제2호", "“분산에너지사업”이란 분산에너지를 공급하는 사업으로서 다음 각 목의 어느 하나에 해당하는 사업을 말한다.\n가. 집단에너지사업: 「집단에너지사업법」 제2조제2호에 따른 사업\n나. 구역전기사업: 「전기사업법」 제2조제11호에 따른 구역전기사업\n다. 중소형 원자력 발전사업: 「원자력안전법」 제2조제8호에 따른 원자로를 활용한 발전사업으로서 대통령령으로 정하는 일정 규모 및 요건을 충족하는 사업\n라. 분산에너지 통합발전소사업: 「전기사업법」 제2조제12호의10에 따른 통합발전소사업 중 분산에너지자원을 활용한 사업\n마. 재생에너지사업: 「재생에너지 개발ㆍ이용ㆍ보급 촉진법」 제2조제2호에 따른 재생에너지 중 대통령령으로 정하는 에너지를 공급하는 사업\n바. 연료전지발전사업: 「수소경제 육성 및 수소 안전관리에 관한 법률」 제2조제6호에 따른 연료전지등 중 대통령령으로 정하는 전기를 공급하는 사업\n사. 수소발전사업: 「수소경제 육성 및 수소 안전관리에 관한 법률」 제2조제7호의3에 따른 수소발전을 하는 사업\n아. 저장전기판매사업: 전기를 전기저장장치에 저장하였다가 전력이 필요할 때 판매하는 사업\n자. 재생에너지전기공급사업: 「전기사업법」 제2조제12호의8에 따른 재생에너지전기공급사업\n차. 소규모전력중개사업: 「전기사업법」 제2조제12호의6에 따른 소규모전력중개사업\n카. 수요관리사업: 「전기사업법」 제31조제5항에 따른 수요관리 사업자가 수요반응자원을 이용하여 발전기의 전력생산 및 수급 조절 기능을 대체하는 사업"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«분산에너지사업자» : LegalTerm .distributedEnergy :=
  ⟨"분산에너지사업자", "제2조제3호", "“분산에너지사업자”란 분산에너지사업을 영위하는 자로서 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 제8조에 따라 분산에너지사업의 등록을 한 자\n나. 제8조제1항 각 호 외의 부분 단서에 따라 분산에너지사업의 등록을 한 것으로 보는 자"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«송전사업자» : LegalTerm .distributedEnergy :=
  ⟨"송전사업자", "제2조제4호", "“송전사업자”란 「전기사업법」 제2조제6호에 따른 송전사업자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«배전사업자» : LegalTerm .distributedEnergy :=
  ⟨"배전사업자", "제2조제5호", "“배전사업자”란 「전기사업법」 제2조제8호에 따른 배전사업자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«전기판매사업자» : LegalTerm .distributedEnergy :=
  ⟨"전기판매사업자", "제2조제6호", "“전기판매사업자”란 「전기사업법」 제2조제10호에 따른 전기판매사업자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«송전망» : LegalTerm .distributedEnergy :=
  ⟨"송전망", "제2조제7호", "“송전망”이란 송전사업자가 소유ㆍ관리하는 송전선로, 변압기, 개폐장치와 그 밖의 전기설비를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«배전망» : LegalTerm .distributedEnergy :=
  ⟨"배전망", "제2조제8호", "“배전망”이란 배전사업자가 소유ㆍ관리하는 배전선로, 변압기, 개폐장치와 그 밖의 전기설비를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전력계통영향평가» : LegalTerm .distributedEnergy :=
  ⟨"전력계통영향평가", "제2조제9호", "“전력계통영향평가”란 일정 규모 이상의 전기사용시설의 설치, 공동주택단지의 건설 등에 따라 「전기사업법」 제2조제14호에 따른 전력계통(이하 “전력계통”이라 한다)에 미치는 영향을 조사ㆍ예측ㆍ평가하여 전력공급 안정에 위험한 영향을 회피하게 하거나 제거 또는 감소시킬 수 있는 방안을 마련하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«분산에너지특화지역» : LegalTerm .distributedEnergy :=
  ⟨"분산에너지특화지역", "제2조제10호", "“분산에너지특화지역”이란 제36조에 따라 지정ㆍ고시된 지역을 말한다. 다만, 구역전기 공급구역(「전기사업법」 제2조제12호에 따른 구역전기사업자가 전기를 공급하는 특정한 구역을 말한다. 이하 이 호에서 같다)의 일부가 분산에너지특화지역에 포함되는 경우에는 해당 구역전기 공급구역 전체를 포함한다."⟩

/-- 제55조제1항. 설치 선언. -/
def «설치».«분산에너지지원센터» : Institution .distributedEnergy :=
  ⟨"분산에너지지원센터", "제55조제1항", .optional, "분산에너지와 관련된 상담ㆍ안내ㆍ홍보ㆍ조사ㆍ연구와 민원사무의 처리 및 대행, 창업보육, 그 밖에 분산에너지사업을 하는 기업에 대한 지원업무를 종합적으로 수행하기 위하여 지방자치단체에 분산에너지지원센터(이하 이 조에서 “지원센터”라 한다)를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조제3항. 변경신고 수령일부터 수리 여부 결정 및 통지 기한. -/
abbrev decision (determined notified : Prop) (days : Nat) : Prop :=
  determined ∧ notified ∧ days ≤ 180

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 분산에너지 활성화 기본계획 등 중 ‘10년 이상’. -/
abbrev bound5p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제5조제2항. 분산에너지 활성화 기본계획 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제5조제4항. 분산에너지 활성화 기본계획 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제3항. 분산에너지사업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 사업의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조제4항. 사업의 승계 등 중 ‘30일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제3항. 등록의 취소 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount10p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제11조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제12조. 업무방법 등의 개선명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제1항. 분산에너지 사용량의 할당 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제5항. 분산에너지 사용량의 할당 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound14p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound14p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조제2항. 이의신청 중 ‘30일 이내’. -/
abbrev bound14p2n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제4항. 배전사업자의 적정설비 설치ㆍ관리 의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제3항. 배전망 증설ㆍ운영 계획의 제출 등 중 ‘10억원 이하’(원 단위). -/
abbrev amount18p3 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제20조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제1항. 과징금 중 ‘10억원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제24조제5항. 전력계통영향평가서의 제출ㆍ검토 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제6항. 전력계통영향평가서의 제출ㆍ검토 등 중 ‘3개월 이내’. -/
abbrev bound24p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조제2항. 이행의무사항의 이행 여부 확인 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제3항. 사후관리 중 ‘180일 이내’. -/
abbrev bound31p3 (days : Nat) : Prop :=
  days ≤ 180

/-- 제35조제2항. 분산에너지특화지역계획의 수립 중 ‘30일 이상’. -/
abbrev bound35p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제36조제2항. 분산에너지특화지역의 지정 등 중 ‘30일 이내’. -/
abbrev bound36p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제40조제1항. 분산에너지특화지역의 지정해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제2항. 분산에너지특화지역의 운영에 대한 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation41p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제47조제1항. 보조ㆍ융자 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 분산에너지사업 등에 대한 기금의 투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제3항. 분산에너지진흥센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제3항. 보험가입 중 ‘3개월 이내’. -/
abbrev bound56p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제56조제3항. 보험가입 중 ‘3년마다’. -/
abbrev cycle56p3 (years : Nat) : Prop :=
  years = 3

/-- 제57조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제64조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound64p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제64조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DistributedEnergy
