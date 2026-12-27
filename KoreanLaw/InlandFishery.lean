import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 내수면어업법 -/

namespace KoreanLaw.InlandFishery

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«내수면» : LegalTerm .inlandFishery :=
  ⟨"내수면", "제2조제1호", "“내수면”이란 하천, 댐, 호수, 늪, 저수지와 그 밖에 인공적으로 조성된 민물이나 기수(汽水: 바닷물과 민물이 섞인 물)의 물흐름 또는 수면을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공공용 수면(公共用 水面)» : LegalTerm .inlandFishery :=
  ⟨"공공용 수면(公共用 水面)", "제2조제2호", "“공공용 수면(公共用 水面)”이란 국가, 지방자치단체 또는 대통령령으로 정하는 공공단체가 소유하고 있거나 관리하는 내수면을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사유수면» : LegalTerm .inlandFishery :=
  ⟨"사유수면", "제2조제3호", "“사유수면(私有水面)”이란 사유토지에 자연적으로 생기거나 인공적으로 조성된 내수면을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수면관리자» : LegalTerm .inlandFishery :=
  ⟨"수면관리자", "제2조제4호", "“수면관리자”란 공공용 수면 또는 사유수면을 소유 또는 점유하거나 그 밖의 방법으로 실질적으로 지배하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«내수면어업» : LegalTerm .inlandFishery :=
  ⟨"내수면어업", "제2조제5호", "“내수면어업”이란 내수면에서 수산동식물을 포획ㆍ채취하는 사업을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«어도» : LegalTerm .inlandFishery :=
  ⟨"어도", "제2조제6호", "“어도(魚道)”란 하천에서 서식하는 회유성(回遊性) 어류 등 수산생물이 원활하게 이동할 수 있도록 인공적으로 만들어진 수로 또는 장치를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 기본계획 수립. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 수립 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 기본계획 수립 중 ‘매년’의 주기. -/
abbrev annual5p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 기본계획 수립 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 면허어업 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제7조제4항. 어업권 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항. 허가어업 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7

/-- 제10조제3항. 우선순위 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제3항. 신고어업 중 ‘5일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제13조제2항. 어업의 유효기간 중 ‘5년 이내’. -/
abbrev bound13p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조제3항. 어업의 유효기간 중 ‘2회 이상’. -/
abbrev bound13p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제15조제2항. 내수면어업계 중 ‘5명 이상’. -/
abbrev bound15p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제16조제1항. 공익을 위한 어업 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조의2제1항. 회유성 어류 등 수산생물의 이동통로 확보 중 ‘5분의 1 이상’. -/
abbrev ratio19s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제19조의3제4항. 어도종합관리계획 등의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual19s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제19조의3제5항. 어도종합관리계획 등의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual19s3p5 (years : Nat) : Prop :=
  years = 1

/-- 제21조제1항. 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제24조제3항. 권한의 위임 및 위탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount25p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제25조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 item3 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제25조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound25p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제27조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제27조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.InlandFishery
