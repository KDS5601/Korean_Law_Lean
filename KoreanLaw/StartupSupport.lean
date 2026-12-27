import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업창업 지원법 -/

namespace KoreanLaw.StartupSupport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업» : LegalTerm .startupSupport :=
  ⟨"중소기업", "제2조제1호", "“중소기업”이란 「중소기업기본법」 제2조에 따른 중소기업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«창업» : LegalTerm .startupSupport :=
  ⟨"창업", "제2조제2호", "“창업”이란 대통령령으로 정하는 바에 따라 중소기업을 새로 설립하는 것을 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«국외 창업» : LegalTerm .startupSupport :=
  ⟨"국외 창업", "제2조제2호의2", "“국외 창업”이란 대한민국 국민(대한민국 법률에 따라 설립된 법인을 포함한다)이 외국의 법률에 따라 보유 주식 총수나 출자 지분 총액 등 대통령령으로 정하는 실질적인 지배력을 가지는 법인을 외국에 새로 설립하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«창업기업» : LegalTerm .startupSupport :=
  ⟨"창업기업", "제2조제3호", "“창업기업”이란 중소기업을 창업하여 사업을 개시한 날부터 7년이 지나지 아니한 기업(법인과 개인사업자를 포함한다)을 말한다. 이 경우 사업 개시에 관한 사항 등 창업기업의 범위에 관한 세부사항은 대통령령으로 정한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«국외 창업기업» : LegalTerm .startupSupport :=
  ⟨"국외 창업기업", "제2조제3호의2", "“국외 창업기업”이란 국외 창업하여 사업을 개시한 날부터 7년이 지나지 아니한 법인을 말한다. 이 경우 사업 개시에 관한 사항 등 국외 창업기업의 범위에 관한 세부사항은 대통령령으로 정한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«예비창업자» : LegalTerm .startupSupport :=
  ⟨"예비창업자", "제2조제4호", "“예비창업자”란 창업을 하려는 개인 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«재창업» : LegalTerm .startupSupport :=
  ⟨"재창업", "제2조제5호", "“재창업”이란 중소기업을 폐업하고 새로운 중소기업을 설립하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«재창업기업» : LegalTerm .startupSupport :=
  ⟨"재창업기업", "제2조제6호", "“재창업기업”이란 재창업하여 사업을 개시한 날부터 7년이 지나지 아니한 기업을 말한다. 이 경우 사업 개시에 관한 사항 등 재창업기업의 범위에 관한 세부사항은 대통령령으로 정한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«예비재창업자» : LegalTerm .startupSupport :=
  ⟨"예비재창업자", "제2조제7호", "“예비재창업자”란 재창업을 하려는 개인 등을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«신산업창업» : LegalTerm .startupSupport :=
  ⟨"신산업창업", "제2조제8호", "“신산업창업”이란 기존 산업을 융복합하거나 시장성, 파급효과, 성장 잠재력 및 국민경제 발전에 기여도가 높을 것으로 예상되는 산업(이하 “신산업”이라 한다)을 기반으로 하여 창업하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«기술창업» : LegalTerm .startupSupport :=
  ⟨"기술창업", "제2조제9호", "“기술창업”이란 창의적인 아이디어, 신기술, 과학기술 및 정보통신기술에 기반하여 문화 등 다양한 부문과의 융합을 촉진함으로써 새로운 사업영역을 개척하거나 도전하는 창업을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«초기창업기업» : LegalTerm .startupSupport :=
  ⟨"초기창업기업", "제2조제10호", "“초기창업기업”이란 창업하여 대통령령으로 정하는 기준에 따른 사업을 개시한 날부터 3년이 지나지 아니한 창업기업을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«청년창업기업» : LegalTerm .startupSupport :=
  ⟨"청년창업기업", "제2조제11호", "“청년창업기업”이란 창업기업 대표자의 연령이 39세 이하인 창업기업을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«예비청년창업자» : LegalTerm .startupSupport :=
  ⟨"예비청년창업자", "제2조제12호", "“예비청년창업자”란 창업을 하려는 39세 이하의 개인 등을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«중장년창업기업» : LegalTerm .startupSupport :=
  ⟨"중장년창업기업", "제2조제13호", "“중장년창업기업”이란 창업기업 대표자의 연령이 40세 이상인 창업기업을 말한다."⟩

/-- 제45조제6항. 설치 선언. -/
def «설치».«창업민원처리협의회» : Institution .startupSupport :=
  ⟨"창업민원처리협의회", "제45조제6항", .optional, "중소벤처기업부장관은 공장 설립계획의 승인업무에 관한 지원 및 협의를 위하여 지방중소벤처기업청에 창업민원처리협의회를 둘 수 있다. 이 경우 창업민원처리협의회의 구성 및 업무 등에 필요한 사항은 대통령령으로 정한다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«창업진흥원» : Institution .startupSupport :=
  ⟨"창업진흥원", "제51조제1항", .required, "창업을 촉진하고 창업기업의 성장을 효율적으로 지원하기 위하여 창업진흥원을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제11호. ‘청년창업기업’의 정의 중 ‘39세 이하’. -/
abbrev bound2i11 (age : Nat) : Prop :=
  age ≤ 39

/-- 제2조제12호. ‘예비청년창업자’의 정의 중 ‘39세 이하’. -/
abbrev bound2i12 (age : Nat) : Prop :=
  age ≤ 39

/-- 제2조제13호. ‘중장년창업기업’의 정의 중 ‘40세 이상’. -/
abbrev bound2i13 (age : Nat) : Prop :=
  age ≥ 40

/-- 제7조제1항. 창업지원종합계획의 수립 등 중 ‘3년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 3

/-- 제7조제2항. 창업지원종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제8조제1항. 창업지원시행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 연령별 창업지원시책의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제13조제1항. 실태조사 및 통계작성 중 ‘매년’의 주기. -/
abbrev annual13p1 (years : Nat) : Prop :=
  years = 1

/-- 제21조제3항. 창업저해 규제의 발굴 및 개선 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation21p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제3항. 창업절차 및 비용 등 부담 완화 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation22p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제4항제7호. 창업기업의 부담금 면제 중 ‘20억원 미만’(원 단위). -/
abbrev amount23p4i7 (won : Nat) : Prop :=
  won < 2000000000

/-- 제25조제4항. 유망 신산업ㆍ기술 창업기업 집중 육성 중 ‘10년 이내’. -/
abbrev bound25p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제39조제2항. 창업기업의 확인 등 중 ‘3년 이내’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제3항. 창업기업의 확인 등 중 ‘1년 이내’. -/
abbrev bound39p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 창업기업 확인의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조제3항. 창업기업의 공장 설립계획의 승인 중 ‘20일 이내’. -/
abbrev bound45p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제45조제3항. 창업기업의 공장 설립계획의 승인 중 ‘20일 이내’. -/
abbrev bound45p3n2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제49조제1항. 창업기업 공장 설립승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조. 사업분리에 의한 창업기업의 공장등록 특례 중 각 호의 결합(모두). -/
abbrev allItems50 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제53조제1항제2호. 창업보육센터사업자의 지정 등 중 ‘2명 이상’. -/
abbrev bound53p1i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제53조제4항. 창업보육센터사업자의 지정 등 중 ‘100분의 1 이상’. -/
abbrev ratio53p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제54조제2항. 중소기업상담회사의 등록 등 중 각 호의 결합(모두). -/
abbrev allItems54p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제56조제1항. 지정 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항제3호. 지정 등의 취소 중 ‘1년 이상’. -/
abbrev bound56p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제56조제2항. 지정 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제2항제3호. 지정 등의 취소 중 ‘1년 이상’. -/
abbrev bound56p2i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제56조제3항. 지정 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제3항제3호. 지정 등의 취소 중 ‘1년 이상’. -/
abbrev bound56p3i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제56조제4항. 지정 등의 취소 중 ‘2년 이내’. -/
abbrev bound56p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제56조제5항. 지정 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제6항. 지정 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제56조제7항. 지정 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제7항제2호. 지정 등의 취소 중 ‘6개월 이내’. -/
abbrev bound56p7i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제56조제7항제4호. 지정 등의 취소 중 ‘1년 이상’. -/
abbrev bound56p7i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제62조제1항. 자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation62p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제62조제3항. 자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation62p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제63조제1항. 창업지원사업에 대한 참여제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제64조. 벌칙 중 ‘5년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 5

/-- 제64조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제65조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare65 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제66조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제66조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제66조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount66p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.StartupSupport
