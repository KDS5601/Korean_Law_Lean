import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 방위사업법 -/

namespace KoreanLaw.DefenseProcurement

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«방위력개선사업» : LegalTerm .defenseProcurement :=
  ⟨"방위력개선사업", "제3조제1호", "“방위력개선사업”이라 함은 군사력을 개선하기 위한 무기체계의 구매 및 신규개발ㆍ성능개량 등을 포함한 연구개발과 이에 수반되는 시설의 설치 등을 행하는 사업을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«군수품» : LegalTerm .defenseProcurement :=
  ⟨"군수품", "제3조제2호", "“군수품”이라 함은 국방부 및 그 직할부대ㆍ직할기관과 육ㆍ해ㆍ공군(이하 “각군”이라 한다)이 사용ㆍ관리하기 위하여 획득하는 물품으로서 무기체계 및 전력지원체계로 구분한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«무기체계» : LegalTerm .defenseProcurement :=
  ⟨"무기체계", "제3조제3호", "“무기체계”라 함은 유도무기ㆍ항공기ㆍ함정 등 전장(戰場)에서 전투력을 발휘하기 위한 무기와 이를 운영하는데 필요한 장비ㆍ부품ㆍ시설ㆍ소프트웨어 등 제반요소를 통합한 것으로서 대통령령이 정하는 것을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«전력지원체계» : LegalTerm .defenseProcurement :=
  ⟨"전력지원체계", "제3조제4호", "“전력지원체계”라 함은 무기체계 외의 장비ㆍ부품ㆍ시설ㆍ소프트웨어 그 밖의 물품 등 제반요소를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«획득» : LegalTerm .defenseProcurement :=
  ⟨"획득", "제3조제5호", "“획득”이라 함은 군수품을 구매(임차를 포함한다. 이하 같다)하여 조달하거나 연구개발ㆍ생산하여 조달하는 것을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«절충교역» : LegalTerm .defenseProcurement :=
  ⟨"절충교역", "제3조제6호", "“절충교역”이라 함은 국외로부터 무기 또는 장비 등을 구매할 때 국외의 계약상대방으로부터 관련 지식 또는 기술 등을 이전받거나 국외로 국산무기ㆍ장비 또는 부품 등을 수출하는 등 일정한 반대급부를 제공받을 것을 조건으로 하는 교역을 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«방위산업물자» : LegalTerm .defenseProcurement :=
  ⟨"방위산업물자", "제3조제7호", "“방위산업물자”라 함은 군수품 중 제34조의 규정에 의하여 지정된 물자를 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«방위산업» : LegalTerm .defenseProcurement :=
  ⟨"방위산업", "제3조제8호", "“방위산업”이라 함은 「방위산업 발전 및 지원에 관한 법률」 제2조제2호에 따른 방위산업을 말한다."⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«방위산업체» : LegalTerm .defenseProcurement :=
  ⟨"방위산업체", "제3조제9호", "“방위산업체”라 함은 방위산업물자를 생산하는 업체로서 제35조의 규정에 의하여 지정된 업체를 말한다."⟩

/-- 제3조제9호의2. 정의 선언. -/
def «정의».«일반업체» : LegalTerm .defenseProcurement :=
  ⟨"일반업체", "제3조제9호의2", "“일반업체”란 방위산업과 관련된 업체로서 방위산업체가 아닌 업체를 말한다."⟩

/-- 제3조제9호의3. 정의 선언. -/
def «정의».«방위산업과 관련없는 일반업체» : LegalTerm .defenseProcurement :=
  ⟨"방위산업과 관련없는 일반업체", "제3조제9호의3", "“방위산업과 관련없는 일반업체”란 군수품을 납품하는 업체로서 방위산업체 또는 일반업체가 아닌 업체를 말한다."⟩

/-- 제3조제10호. 정의 선언. -/
def «정의».«전문연구기관» : LegalTerm .defenseProcurement :=
  ⟨"전문연구기관", "제3조제10호", "“전문연구기관”이라 함은 방위산업물자의 연구개발ㆍ시험ㆍ측정, 방위산업물자의 시험 등을 위한 기계ㆍ기구의 제작ㆍ검정, 방위산업체의 경영분석 또는 방위산업과 관련되는 소프트웨어의 개발을 위하여 방위사업청장의 위촉을 받은 기관을 말한다."⟩

/-- 제3조제10호의2. 정의 선언. -/
def «정의».«일반연구기관» : LegalTerm .defenseProcurement :=
  ⟨"일반연구기관", "제3조제10호의2", "“일반연구기관”이란 전문연구기관이 아닌 연구기관을 말한다."⟩

/-- 제3조제11호. 정의 선언. -/
def «정의».«방위산업시설» : LegalTerm .defenseProcurement :=
  ⟨"방위산업시설", "제3조제11호", "“방위산업시설”이라 함은 방위산업체 및 전문연구기관에서 방위산업물자의 연구개발 또는 생산에 제공하는 토지 및 그 토지상의 정착물(장비 및 기기를 포함한다)을 말한다."⟩

/-- 제3조제12호. 정의 선언. -/
def «정의».«군수품무역대리업» : LegalTerm .defenseProcurement :=
  ⟨"군수품무역대리업", "제3조제12호", "“군수품무역대리업”이란 외국기업과 방위사업청장 간의 계약체결을 위하여 계약체결의 제반과정 및 계약이행과정에서 외국기업을 위해 중개 또는 대리하는 행위를 하는 업을 말한다."⟩

/-- 제3조제13호. 정의 선언. -/
def «정의».«전력화지원요소» : LegalTerm .defenseProcurement :=
  ⟨"전력화지원요소", "제3조제13호", "“전력화지원요소”란 무기체계가 획득되어 배치됨과 동시에 운용될 수 있도록 무기체계의 전력화를 위하여 확보되어야 하는 다음 각 목의 요소를 말한다.\n가. 획득된 무기체계가 전장에서 즉시 전투력을 발휘할 수 있도록 하기 위한 다음의 전투발전지원요소\n1) 부대시설, 무기체계의 상호운용에 필요한 하드웨어 및 소프트웨어 등\n2) 군사교리(軍事敎理), 부대편성을 위한 조직ㆍ장비, 교육훈련 및 주파수\n나. 획득된 무기체계를 전체 수명주기에 걸쳐 체계적으로 관리하는 데 필요한 수리부속품 및 사용설명서 등의 통합체계지원요소"⟩

/-- 제3조제14호. 정의 선언. -/
def «정의».«국방조달계약» : LegalTerm .defenseProcurement :=
  ⟨"국방조달계약", "제3조제14호", "“국방조달계약”이란 군수품 획득에 관한 계약을 말한다."⟩

/-- 제3조제15호. 정의 선언. -/
def «정의».«방위사업계약» : LegalTerm .defenseProcurement :=
  ⟨"방위사업계약", "제3조제15호", "“방위사업계약”이란 국방조달계약 중 다음 각 목과 관련하여 체결하는 계약을 말한다.\n가. 「국방과학기술혁신 촉진법」 제2조제5호에 따른 국방연구개발\n나. 무기체계의 양산 및 운용에 필수적인 전력화지원요소(부대시설, 군사교리, 부대편성을 위한 조직ㆍ장비, 교육훈련 및 주파수는 제외한다), 정비 관련 장비 또는 정비 용역\n다. 방위산업물자(이하 “방산물자”라 한다)\n라. 심각한 안보 위협, 테러 등의 긴급사태에 대응하기 위한 군수품으로서 대통령령으로 정하는 물품\n마. 장병의 생명 및 안전과 직결되는 군수품으로서 대통령령으로 정하는 물품"⟩

/-- 제3조제16호. 정의 선언. -/
def «정의».«장기계약» : LegalTerm .defenseProcurement :=
  ⟨"장기계약", "제3조제16호", "“장기계약”이란 계약기간이 2회계연도 이상의 기간에 걸치는 국방조달계약으로서 대통령령으로 정하는 계약을 말한다."⟩

/-- 제3조제17호. 정의 선언. -/
def «정의».«방위사업계약상대자» : LegalTerm .defenseProcurement :=
  ⟨"방위사업계약상대자", "제3조제17호", "“방위사업계약상대자”란 국가와 방위사업계약을 체결하는 사람, 법인 또는 단체를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«방위사업추진위원회» : Institution .defenseProcurement :=
  ⟨"방위사업추진위원회", "제9조제1항", .required, "국방부장관 소속하에 방위사업의 추진을 위한 주요정책과 재원의 운용 등을 심의ㆍ조정하기 위하여 방위사업추진위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«분과위원회» : Institution .defenseProcurement :=
  ⟨"분과위원회", "제10조제1항", .required, "위원회의 업무를 효율적으로 수행하기 위하여 분야별로 분과위원회를 둔다."⟩

/-- 제10조제3항. 설치 선언. -/
def «설치».«실무위원회» : Institution .defenseProcurement :=
  ⟨"실무위원회", "제10조제3항", .optional, "분과위원회에 그 업무를 지원하기 위하여 실무위원회를 둘 수 있다."⟩

/-- 제28조의2제1항. 정의 선언. -/
def «정의».«위조부품등» : LegalTerm .defenseProcurement :=
  ⟨"위조부품등", "제28조의2제1항", "이 법에서 “위조부품등”이라 함은 이 법에 따른 계약에 사용하는 물품으로서 다음 각 호의 어느 하나에 해당하는 경우를 말한다.\n1. 「상표법」 제108조에 따른 상표권을 침해하는 물품\n2. 「부정경쟁방지 및 영업비밀보호에 관한 법률」 제2조제1호에 따른 부정경쟁행위에 해당하는 물품\n3. 「대외무역법」 제33조를 위반한 물품\n4. 「대외무역법」 제38조를 위반한 물품"⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«국방기술품질원» : Institution .defenseProcurement :=
  ⟨"국방기술품질원", "제32조제1항", .required, "국방과학기술 및 군수품에 관한 정보의 확보ㆍ유통ㆍ관리와 품질보증 등의 업무를 효율적으로 수행하기 위하여 국방기술품질원을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제59조제3항. 제1항제1·2호 입찰참가자격 제한 시 타 중앙관서장 즉시 통보와 통보 기간의 2년 상한. -/
abbrev restrictions (restricted immediateNotice : Prop) (actualMonths notifiedMonths : Nat) : Prop
    :=
  (restricted → immediateNotice) ∧ (restricted → notifiedMonths = min actualMonths 24)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항제6호. 청렴서약제 및 옴부즈만제도 중 ‘10억원 이상’(원 단위). -/
abbrev amount6p1i6 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제6조제1항제6호. 청렴서약제 및 옴부즈만제도 중 ‘10억원 이상’(원 단위). -/
abbrev amount6p1i6n2 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제6조제2항. 청렴서약제 및 옴부즈만제도 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제6항. 청렴서약제 및 옴부즈만제도 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제6항. 청렴서약제 및 옴부즈만제도 중 ‘2년 이내’. -/
abbrev bound6p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조제6항제2호. 청렴서약제 및 옴부즈만제도 중 ‘3년 이상’. -/
abbrev bound6p6i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제6조제9항. 청렴서약제 및 옴부즈만제도 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의2제1항. 방산업체 지정취소 확인 등을 위한 범죄경력조회의 요청 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의2제2항. 방산업체 지정취소 확인 등을 위한 범죄경력조회의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제3항. 방위사업추진위원회 중 ‘25명 이내’. -/
abbrev bound9p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제9조제3항. 방위사업추진위원회 중 ‘4명 이내’. -/
abbrev bound9p3n2 (people : Nat) : Prop :=
  people ≤ 4

/-- 제14조의2제1항. 사업타당성조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제2항. 사업타당성조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제3항. 절충교역 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조제4항. 시험평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의2제1항. 위조부품등의 정의 및 취급 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조의2제1항. 품질경영체제인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조의3. 품질경영인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조의2제2항. 군수품ㆍ국유재산 및 공유재산의 사용허가 등에 관한 특례 중 ‘20년 이내’. -/
abbrev bound32s2p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제35조제2항. 방산업체의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제46조의4제2항. 지체상금의 부과 및 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조. 방산업체 지정의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem47 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제48조제3항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조. 비밀의 엄수 중 각 호의 결합(어느 하나). -/
abbrev anyItem50 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조의3제2항. 방산업체의 외국인 및 복수국적자 임원 선임 등의 승인 중 ‘60일 이내’. -/
abbrev bound50s3p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제51조의2제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제5항. 수출 허가 등 중 ‘20일 이내’. -/
abbrev bound57p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제57조의3제1항. 군수품무역대리업의 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제1항. 부당이득의 환수 등 중 ‘2배 이내’. -/
abbrev bound58p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제59조제1항. 입찰참가자격 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제59조제1항. 입찰참가자격 제한 등 중 ‘5년 이내’. -/
abbrev bound59p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제60조제1항. 공무원 의제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound62p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제62조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount62p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제62조제3항. 벌칙 중 ‘5년 이하’. -/
abbrev bound62p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제62조제3항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount62p3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제62조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p4 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제62조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound62p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제62조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제62조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p5 (item1 item1s2 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제62조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound62p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount62p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제62조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조제6항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount62p6 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제63조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare63 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제64조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.DefenseProcurement
