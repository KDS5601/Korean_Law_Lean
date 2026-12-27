import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제과학비즈니스벨트 조성 및 지원에 관한 특별법 -/

namespace KoreanLaw.ScienceBelt

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국제과학비즈니스벨트» : LegalTerm .scienceBelt :=
  ⟨"국제과학비즈니스벨트", "제2조제1호", "“국제과학비즈니스벨트”란 기초연구와 비즈니스를 융합하여 종합적ㆍ체계적으로 발전시키기 위하여 거점지구와 기능지구를 연계한 지역으로서 제10조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«거점지구» : LegalTerm .scienceBelt :=
  ⟨"거점지구", "제2조제2호", "“거점지구”란 국제과학비즈니스벨트 안의 지역으로서 기초연구분야의 거점기능을 수행하기 위하여 제10조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기능지구» : LegalTerm .scienceBelt :=
  ⟨"기능지구", "제2조제3호", "“기능지구”란 국제과학비즈니스벨트 안의 지역으로서 거점지구와 연계하여 응용연구, 개발연구 및 사업화 등을 수행하기 위하여 제10조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«외국인» : LegalTerm .scienceBelt :=
  ⟨"외국인", "제2조제4호", "“외국인”이란 「외국인투자 촉진법」 제2조제1항제1호에 해당하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«외국인투자기업» : LegalTerm .scienceBelt :=
  ⟨"외국인투자기업", "제2조제5호", "“외국인투자기업”이란 「외국인투자 촉진법」 제2조제1항제6호에 해당하는 기업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«외국연구기관» : LegalTerm .scienceBelt :=
  ⟨"외국연구기관", "제2조제6호", "“외국연구기관”이란 연구개발을 수행하기 위하여 「외국인투자 촉진법」에 따라 외국투자가 또는 외국인투자기업이 출자한 연구기관을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«외국교육기관» : LegalTerm .scienceBelt :=
  ⟨"외국교육기관", "제2조제7호", "“외국교육기관”이란 외국의 법령에 근거하여 설립ㆍ운영되는 학교(분교를 포함한다)를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«국제과학비즈니스벨트위원회» : Institution .scienceBelt :=
  ⟨"국제과학비즈니스벨트위원회", "제5조제1항", .required, "국제과학비즈니스벨트의 조성 및 지원에 관한 다음 각 호의 사항을 심의하기 위하여 과학기술정보통신부에 국제과학비즈니스벨트위원회(이하 “위원회”라 한다)를 둔다.\n1. 국제과학비즈니스벨트에 관한 기본정책과 제도에 관한 사항\n2. 제8조에 따른 기본계획의 수립 및 변경에 관한 사항\n3. 제11조에 따른 시행계획의 수립 및 추진실적에 관한 사항\n4. 국제과학비즈니스벨트의 조성 및 지원에 필요한 재정지원에 관한 사항\n5. 국제과학비즈니스벨트와 관련한 관계 중앙행정기관, 지방자치단체 및 관계 기관 간의 의견조정에 관한 사항\n6. 그 밖에 국제과학비즈니스벨트의 조성 및 지원을 위하여 필요한 사항으로서 위원회의 위원장이 회의에 부치는 사항"⟩

/-- 제5조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .scienceBelt :=
  ⟨"분과위원회", "제5조제4항", .optional, "위원회의 효율적 운영을 위하여 위원회에 분과위원회를 둘 수 있다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«국제과학비즈니스벨트협의회» : Institution .scienceBelt :=
  ⟨"국제과학비즈니스벨트협의회", "제7조제1항", .optional, "국제과학비즈니스벨트 안의 관련 기관 및 단체의 공동발전방안을 협의하기 위하여 국제과학비즈니스벨트협의회를 둘 수 있다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«기초과학연구원» : Institution .scienceBelt :=
  ⟨"기초과학연구원", "제14조제1항", .required, "세계적 수준의 기초과학연구를 통한 창조적 지식 및 원천기술을 확보하기 위하여 기초과학연구원(이하 “연구원”이라 한다)을 설립한다."⟩

/-- 제19조제6항. 설치 선언. -/
def «설치».«과학자문위원회» : Institution .scienceBelt :=
  ⟨"과학자문위원회", "제19조제6항", .optional, "연구원은 제15조제1항 각 호의 사업 등에 대한 원장의 자문에 응하기 위하여 정관으로 정하는 바에 따라 과학자문위원회를 둘 수 있다."⟩

/-- 제42조제7항. 정의 선언. -/
def «정의».«외국학교법인» : LegalTerm .scienceBelt :=
  ⟨"외국학교법인", "제42조제7항", "제1항 및 제2항에서 “외국학교법인”이란 외국에서 외국법령에 따라 유아ㆍ초등ㆍ중등 및 고등교육기관을 설립ㆍ운영하고 있는 국가ㆍ지방자치단체 또는 영리를 목적으로 하지 아니하는 법인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제5항. 국제과학비즈니스벨트 기본계획의 수립 등. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

/-- 제14조제6항. 연구원 이외의 자가 기초과학연구원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제51조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제50조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제3항. 국제과학비즈니스벨트 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems8p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제8조제5항. 국제과학비즈니스벨트 기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제2항. 국제과학비즈니스벨트 및 지구의 지정 중 ‘14일 이상’. -/
abbrev bound10p2 (days : Nat) : Prop :=
  days ≥ 14

/-- 제11조제3항. 시행계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의2제2항. 지구의 관리ㆍ육성계획 수립 등 중 각 호의 결합(모두). -/
abbrev allItems12s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제12조의3제2항. 거점지구 토지의 용도 구분 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의4제3항. 입주의 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s4p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조의4제3항. 입주의 승인 등 중 ‘6개월 이내’. -/
abbrev bound12s4p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조의4제3항제1호. 입주의 승인 등 중 ‘1년 이내’. -/
abbrev bound12s4p3i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조의4제3항제3호. 입주의 승인 등 중 ‘6개월 이내’. -/
abbrev bound12s4p3i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조의4제3항제3호. 입주의 승인 등 중 ‘6개월 이상’. -/
abbrev bound12s4p3i3n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제16조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제31조제2항. 국유ㆍ공유 재산의 사용ㆍ수익ㆍ대부 및 매각 등의 특례 중 ‘50년 이내’. -/
abbrev bound31p2 (years : Nat) : Prop :=
  years ≤ 50

/-- 제44조제1항. 외국의료기관 또는 외국인전용 약국의 개설 중 각 호의 결합(모두). -/
abbrev allItems44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제44조제1항제2호. 외국의료기관 또는 외국인전용 약국의 개설 중 ‘100분의 50 이상’. -/
abbrev ratio44p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제50조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제50조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound50p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제50조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제50조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound50p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare51 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제52조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount52p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제52조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount52p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.ScienceBelt
