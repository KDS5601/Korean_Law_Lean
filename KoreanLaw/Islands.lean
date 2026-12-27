import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 섬 발전 촉진법 -/

namespace KoreanLaw.Islands

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«섬» : LegalTerm .islands :=
  ⟨"섬", "제2조제1항", "이 법에서 “섬”이란 만조(滿潮) 시에 바다로 둘러싸인 지역을 말한다. 다만, 다음 각 호의 어느 하나에 해당하는 지역은 제외한다.\n1. 제주특별자치도 본도(本島)\n2. 방파제 또는 교량 등으로 육지와 연결된 때부터 대통령령으로 정하는 기간이 지난 섬"⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«섬발전심의위원회» : Institution .islands :=
  ⟨"섬발전심의위원회", "제14조제1항", .required, "다음 각 호의 사항을 심의하기 위하여 행정안전부에 섬발전심의위원회를 둔다.\n1. 제4조에 따른 섬의 지정\n2. 제6조제2항에 따른 사업계획 작성을 위한 지침과 기준\n3. 제6조에 따른 사업계획\n4. 「울릉도ㆍ흑산도 등 국토외곽 먼섬 지원 특별법」 제5조 및 제6조에 따른 종합발전계획 및 연도별 시행계획\n5. 그 밖에 위원장이 필요하다고 인정하는 사항"⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«한국섬진흥원» : Institution .islands :=
  ⟨"한국섬진흥원", "제15조제1항", .required, "섬지역에 대한 종합적이고 체계적인 조사ㆍ연구ㆍ정책수립ㆍ진흥을 위하여 한국섬진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제14조제2항. 섬발전심의위원회의 위원장·부위원장을 포함한 정원. -/
abbrev composition (members chairs deputies : Nat) : Prop :=
  chairs = 1 ∧ deputies = 1 ∧ chairs + deputies ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조의2제1항. 섬의 날 중 ‘매년’의 주기. -/
abbrev annual2s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제3항. 사업계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p3 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item6s2 ∧ item7 ∧ item8 ∧ item9

/-- 제8조제1항. 연도별 사업계획의 확정 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조제2항. 섬발전심의위원회의 설치 중 ‘20명 이내’. -/
abbrev bound14p2 (people : Nat) : Prop :=
  people ≤ 20

end KoreanLaw.Islands
