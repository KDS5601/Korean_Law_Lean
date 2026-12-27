import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 잔류성오염물질 관리법 -/

namespace KoreanLaw.PersistentPollutants

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«잔류성오염물질» : LegalTerm .persistentPollutants :=
  ⟨"잔류성오염물질", "제2조제1호", "“잔류성오염물질” 이란 독성ㆍ잔류성ㆍ생물농축성 및 장거리이동성 등의 특성을 지니고 있어 사람과 생태계를 위태롭게 하는 물질로서 「잔류성유기오염물질에 관한 스톡홀름협약」(이하 “스톡홀름협약”이라 한다) 및 「수은에 관한 미나마타협약」(이하 “미나마타협약”이라 한다)에서 정하는 것을 말하며, 그 구체적인 물질은 기후에너지환경부장관이 정하여 고시한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«배출시설» : LegalTerm .persistentPollutants :=
  ⟨"배출시설", "제2조제2호", "“배출시설”이란 잔류성오염물질을 배출하는 시설물ㆍ기계ㆍ기구 그 밖의 물체로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«잔류성오염물질함유폐기물» : LegalTerm .persistentPollutants :=
  ⟨"잔류성오염물질함유폐기물", "제2조제3호", "“잔류성오염물질함유폐기물”이란 「폐기물관리법」 제2조제3호의 사업장폐기물 중 기후에너지환경부령으로 정하는 잔류성오염물질 함유량 기준을 초과하는 잔류성오염물질에 오염된 쓰레기ㆍ연소재ㆍ오니(汚泥)ㆍ폐유ㆍ폐산ㆍ폐알칼리 등으로서 사람의 생활이나 사업활동에 필요하지 아니하게 된 물질 중 대통령령으로 정하는 폐기물을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제3항. 체납 과징금 징수 시 시·도지사에 대한 권한 위임 여부에 따른 적용 절차. -/
abbrev collection (delegated : Bool) (municipalTax nationalTax : Prop) : Prop :=
  if delegated then municipalTax else nationalTax

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 잔류성오염물질관리기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 잔류성오염물질관리기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제1항. 잔류성오염물질시행계획 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제3항. 잔류성오염물질의 제조ㆍ수출입ㆍ사용의 금지와 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제5항. 잔류성오염물질의 제조ㆍ수출입ㆍ사용의 금지와 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 배출시설의 설치기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 과징금처분 중 ‘3억원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제18조제2항. 배출원과 배출량 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제1항. 잔류성오염물질의 측정과 주변지역 영향조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 잔류성오염물질의 측정과 주변지역 영향조사 등 중 ‘3년마다’. -/
abbrev cycle19p2 (years : Nat) : Prop :=
  years = 3

/-- 제19조의2제4항. 잔류성오염물질 측정분석 전문기관 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의2제4항. 잔류성오염물질 측정분석 전문기관 지정 등 중 ‘1년 이내’. -/
abbrev bound19s2p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 시설 설치 등의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의2제1항. 연차보고서의 제출 중 ‘매년’의 주기. -/
abbrev annual29s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제32조. 벌칙 중 ‘5년 이하’. -/
abbrev bound32 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount32 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제32조의2. 벌칙 중 ‘5년 이하’. -/
abbrev bound32s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조의2. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32s2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조. 벌칙 중 ‘3년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2 (item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제33조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound33s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount33s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제34조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조. 벌칙 중 ‘2년 이하’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount34 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제35조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제36조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare36 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제37조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount37p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조제2항. 과태료 중 ‘3백만원 이하’(원 단위). -/
abbrev amount37p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제37조제3항. 과태료 중 ‘1백만원 이하’(원 단위). -/
abbrev amount37p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.PersistentPollutants
