import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자연유산의 보존 및 활용에 관한 법률 -/

namespace KoreanLaw.NaturalHeritage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자연유산» : LegalTerm .naturalHeritage :=
  ⟨"자연유산", "제2조제1호", "“자연유산”이란 자연물 또는 자연환경과의 상호작용으로 조성된 문화적 유산으로서 역사적ㆍ경관적ㆍ학술적 가치가 큰 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 동물(그 서식지, 번식지 및 도래지를 포함한다)\n나. 식물(그 군락지를 포함한다)\n다. 지형, 지질, 생물학적 생성물 또는 자연현상\n라. 천연보호구역\n마. 자연경관: 자연 그 자체로서 심미적 가치가 인정되는 공간\n바. 역사문화경관: 자연환경과 사회ㆍ경제ㆍ문화적 요인 간의 조화를 보여주는 공간 또는 생활장소\n사. 복합경관: 자연의 뛰어난 경치에 인문적 가치가 부여된 공간"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«천연기념물» : LegalTerm .naturalHeritage :=
  ⟨"천연기념물", "제2조제2호", "“천연기념물”이란 제1호가목부터 라목까지의 자연유산 중 역사적ㆍ경관적ㆍ학술적 가치가 인정되어 제11조에 따라 국가유산청장이 지정하고 제14조에 따라 고시한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«명승» : LegalTerm .naturalHeritage :=
  ⟨"명승", "제2조제3호", "“명승”이란 제1호마목부터 사목까지의 자연유산 중 역사적ㆍ경관적ㆍ학술적 가치가 인정되어 제12조에 따라 국가유산청장이 지정하고 제14조에 따라 고시한 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«시ㆍ도자연유산» : LegalTerm .naturalHeritage :=
  ⟨"시ㆍ도자연유산", "제2조제4호", "“시ㆍ도자연유산”이란 천연기념물 및 명승이 아닌 자연유산 중 역사적ㆍ경관적ㆍ학술적 가치가 인정되어 제40조제1항에 따라 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)가 지정하고 제42조에 따라 준용되는 제14조에 따라 고시한 것을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«자연유산자료» : LegalTerm .naturalHeritage :=
  ⟨"자연유산자료", "제2조제4호의2", "“자연유산자료”란 제2호부터 제4호까지에 따라 지정되지 아니한 자연유산 중 역사적ㆍ경관적ㆍ학술적 가치가 인정되어 제40조제2항에 따라 시ㆍ도지사가 지정하고 제42조에 따라 준용되는 제14조에 따라 고시한 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«천연기념물등» : LegalTerm .naturalHeritage :=
  ⟨"천연기념물등", "제2조제5호", "“천연기념물등”이란 천연기념물, 명승, 시ㆍ도자연유산 또는 자연유산자료를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«보호물» : LegalTerm .naturalHeritage :=
  ⟨"보호물", "제2조제6호", "“보호물”이란 자연유산을 보호하기 위하여 제13조에 따라 지정되고 제14조에 따라 고시된 건물이나 시설물을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«보호구역» : LegalTerm .naturalHeritage :=
  ⟨"보호구역", "제2조제7호", "“보호구역”이란 일정한 지역이 천연기념물등으로 지정된 경우 지정된 면적을 제외한 지역으로서 그 천연기념물등을 보호하기 위하여 제13조에 따라 지정되고 제14조에 따라 고시된 구역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«역사문화환경» : LegalTerm .naturalHeritage :=
  ⟨"역사문화환경", "제2조제8호", "“역사문화환경”이란 자연유산 주변의 자연경관이나 역사적ㆍ문화적 가치가 뛰어난 공간으로서 자연유산과 함께 보호할 필요가 있는 주변 환경을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전통조경» : LegalTerm .naturalHeritage :=
  ⟨"전통조경", "제2조제9호", "“전통조경”이란 우리나라 고유의 역사ㆍ문화ㆍ사상 등을 담아 수목을 식재하거나 건축물을 배치하는 등 전통적인 기법으로 외부공간을 조성하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 자연유산 보호계획의 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 자연유산 보호계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 자연유산 보호 시행계획 수립 중 ‘매년’의 주기. -/
abbrev annual7p2 (years : Nat) : Prop :=
  years = 1

/-- 제16조제2항. 임시지정 중 ‘6개월 이내’. -/
abbrev bound16p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제1항. 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제5항. 허가 중 ‘30일 이내’. -/
abbrev bound17p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제1항. 허가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 천연기념물 수출 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 천연기념물 수출 등의 금지 중 ‘2년 이내’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제20조제6항. 천연기념물 수출 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제7항. 천연기념물 수출 등의 금지 중 ‘30일 이내’. -/
abbrev bound20p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제1항. 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제21조제4항. 신고 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조제6항. 천연기념물 또는 명승의 공개 중 ‘30일 이내’. -/
abbrev bound23p6 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제1항. 정기조사 중 ‘5년마다’. -/
abbrev cycle28p1 (years : Nat) : Prop :=
  years = 5

/-- 제31조제3항. 질병관리 중 ‘매년’의 주기. -/
abbrev annual31p3 (years : Nat) : Prop :=
  years = 1

/-- 제31조제5항. 질병관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제5항. 질병관리 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation31p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제33조제1항. 천연기념물 동물치료소의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제2항. 천연기념물 동물치료소의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제37조제2항. 명승 정비계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems37p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제43조제1항. 통지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제2항. 공개동굴의 관람환경 조성 중 ‘매년’의 주기. -/
abbrev annual54p2 (years : Nat) : Prop :=
  years = 1

/-- 제61조제1항. 손실의 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item2 item3 item4 item5 item6 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조. 벌칙 중 ‘5년 이하’. -/
abbrev bound66 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount66 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제67조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조. 벌칙 중 ‘3년 이하’. -/
abbrev bound67 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제68조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제68조. 벌칙 중 ‘2년 이하’. -/
abbrev bound68 (years : Nat) : Prop :=
  years ≤ 2

/-- 제68조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount68 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제70조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제70조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제70조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount70p3 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.NaturalHeritage
