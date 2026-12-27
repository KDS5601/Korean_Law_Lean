import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산자원관리법 -/

namespace KoreanLaw.FishResources

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«수산자원» : LegalTerm .fishResources :=
  ⟨"수산자원", "제2조제1항제1호", "“수산자원”이란 수중에 서식하는 수산동식물로서 국민경제 및 국민생활에 유용한 자원을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«수산자원관리» : LegalTerm .fishResources :=
  ⟨"수산자원관리", "제2조제1항제2호", "“수산자원관리”란 수산자원의 보호ㆍ회복 및 조성 등의 행위를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«총허용어획량» : LegalTerm .fishResources :=
  ⟨"총허용어획량", "제2조제1항제3호", "“총허용어획량”이란 포획ㆍ채취할 수 있는 수산동물의 종별 연간 어획량의 최고한도를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«수산자원조성» : LegalTerm .fishResources :=
  ⟨"수산자원조성", "제2조제1항제4호", "“수산자원조성”이란 일정한 수역에 어초(魚礁)ㆍ해조장(海藻場) 등 수산생물의 번식에 유리한 시설을 설치하거나 수산종자를 풀어놓는 행위 등 인공적으로 수산자원을 풍부하게 만드는 행위를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«바다목장» : LegalTerm .fishResources :=
  ⟨"바다목장", "제2조제1항제5호", "“바다목장”이란 일정한 해역에 수산자원조성을 위한 시설을 종합적으로 설치하고 수산종자를 방류하는 등 수산자원을 조성한 후 체계적으로 관리하여 이를 포획ㆍ채취하는 장소를 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«바다숲» : LegalTerm .fishResources :=
  ⟨"바다숲", "제2조제1항제6호", "“바다숲”이란 갯녹음(백화현상) 등으로 해조류가 사라졌거나 사라질 우려가 있는 해역에 연안생태계 복원 및 어업생산성 향상을 위하여 해조류 등 수산종자를 이식하여 복원 및 관리하는 장소를 말한다[해중림(海中林)을 포함한다]."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«어업자협약운영위원회» : Institution .fishResources :=
  ⟨"어업자협약운영위원회", "제29조제1항", .optional, "어업자가 어업자협약을 체결ㆍ관리하기 위하여 필요하면 자율적 기구로서 어업자협약운영위원회를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제55조의7. 공단 이외의 자가 한국수산자원공단 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 바다식목일 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 수산자원관리기본계획 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제2항. 수산자원관리기본계획 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제7조제5항. 수산자원관리기본계획 중 ‘매년’의 주기. -/
abbrev annual7p5 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 수산자원관리시행계획 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제5항. 2중 이상 자망의 사용금지 등 중 ‘1년 이내’. -/
abbrev bound23p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제1항. 금지조항의 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제3항. 금지조항의 적용 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의2제1항. 포획ㆍ채취 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조의2제2항. 포획ㆍ채취 허가취소 등 중 ‘7일 이내’. -/
abbrev bound26s2p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제28조제2항. 협약의 체결 중 각 호의 결합(모두). -/
abbrev allItems28p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제38조제3항. 배분량의 관리 중 ‘6개월 이내’. -/
abbrev bound38p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조제1항. 조성금 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item6 item7 item8 item9 item10 : Prop) : Prop :=
  item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제44조제2항. 조성금 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p2 (item2 item4 : Prop) : Prop :=
  item2 ∨ item4

/-- 제45조제1항. 수산자원의 점용료ㆍ사용료의 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 수산자원의 점용료ㆍ사용료의 사용 중 ‘100분의 50 이상’. -/
abbrev ratio45p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제52조제2항. 수산자원보호구역에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제3항. 수산자원보호구역에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem52p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조의3제1항. 임원 중 ‘9명 이내’. -/
abbrev bound55s3p1 (people : Nat) : Prop :=
  people ≤ 9

/-- 제59조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem64 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제64조. 벌칙 중 ‘2년 이하’. -/
abbrev bound64 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount64 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65 (item1 item2 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제65조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount66 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제67조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제67조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount67 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제69조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare69 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제70조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제70조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제70조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.FishResources
