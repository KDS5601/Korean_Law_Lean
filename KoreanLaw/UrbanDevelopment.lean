import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도시개발법 -/

namespace KoreanLaw.UrbanDevelopment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«도시개발구역» : LegalTerm .urbanDevelopment :=
  ⟨"도시개발구역", "제2조제1항제1호", "\"도시개발구역\"이란 도시개발사업을 시행하기 위하여 제3조와 제9조에 따라 지정ㆍ고시된 구역을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«도시개발사업» : LegalTerm .urbanDevelopment :=
  ⟨"도시개발사업", "제2조제1항제2호", "\"도시개발사업\"이란 도시개발구역에서 주거, 상업, 산업, 유통, 정보통신, 생태, 문화, 보건 및 복지 등의 기능이 있는 단지 또는 시가지를 조성하기 위하여 시행하는 사업을 말한다."⟩

/-- 제21조의4제1항. 설치 선언. -/
def «설치».«도시개발사업분쟁조정위원회» : Institution .urbanDevelopment :=
  ⟨"도시개발사업분쟁조정위원회", "제21조의4제1항", .qualified, "도시개발사업으로 인한 분쟁을 조정하기 위하여 도시개발구역이 지정된 특별자치도 또는 시ㆍ군ㆍ구에 도시개발사업분쟁조정위원회(이하 \"분쟁조정위원회\"라 한다)를 둘 수 있다. 다만, 해당 지방자치단체에 「도시 및 주거환경정비법」 제116조에 따른 도시분쟁조정위원회가 이미 설치되어 있는 경우에는 대통령령으로 정하는 바에 따라 분쟁조정위원회의 기능을 대신하도록 할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 시ㆍ도지사 또는 대도시 시장의 구역 지정ㆍ고시 후 국토교통부장관 통보 의무. -/
abbrev zoneNotice (designated announced ministerNotified : Prop) : Prop :=
  designated ∧ announced → ministerNotified

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 도시개발구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제3조제3항. 도시개발구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제4조제4항. 개발계획의 수립 및 변경 중 ‘3분의 2 이상’. -/
abbrev ratio4p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제4조제4항. 개발계획의 수립 및 변경 중 ‘2분의 1 이상’. -/
abbrev ratio4p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제4조제6항. 개발계획의 수립 및 변경 중 ‘3분의 2 이상’. -/
abbrev ratio4p6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제4조제6항. 개발계획의 수립 및 변경 중 ‘2분의 1 이상’. -/
abbrev ratio4p6n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제5조제1항. 개발계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item7s2 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17

/-- 제9조제6항. 도시개발구역지정의 고시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제1항. 도시개발구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제2항. 도시개발구역 지정의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항제5호. 시행자 등 중 ‘3분의 2 이상’. -/
abbrev ratio11p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제2항. 시행자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조제2항제3호. 시행자 등 중 ‘2분의 1 이상’. -/
abbrev ratio11p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제11조제2항제3호. 시행자 등 중 ‘2분의 1 이상’. -/
abbrev ratio11p2i3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제11조제3항. 시행자 등 중 ‘2인 이상’. -/
abbrev bound11p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제11조제5항. 시행자 등 중 ‘3분의 2 이상’. -/
abbrev ratio11p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제5항. 시행자 등 중 ‘2분의 1 이상’. -/
abbrev ratio11p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제11조제6항. 시행자 등 중 ‘3분의 2 이상’. -/
abbrev ratio11p6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제8항. 시행자 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제8항제1호. 시행자 등 중 ‘2년 이내’. -/
abbrev bound11p8i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제1항. 조합 설립의 인가 중 ‘7명 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 7

/-- 제13조제3항. 조합 설립의 인가 중 ‘3분의 2 이상’. -/
abbrev ratio13p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제13조제3항. 조합 설립의 인가 중 ‘2분의 1 이상’. -/
abbrev ratio13p3n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제14조제3항. 조합원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제3항. 도시개발사업에 관한 공사의 감리 중 ‘7일 이내’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제21조제2항. 도시개발사업의 시행 방식 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 토지등의 수용 또는 사용 중 ‘3분의 2 이상’. -/
abbrev ratio22p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조제1항. 토지등의 수용 또는 사용 중 ‘2분의 1 이상’. -/
abbrev ratio22p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제25조의2제1항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조의2제1항. 원형지의 공급과 개발 중 ‘3분의 1 이내’. -/
abbrev ratio25s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≤ 1 * base

/-- 제25조의2제7항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2제8항. 원형지의 공급과 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제6항. 환지 계획의 인가 등 중 ‘60일 이내’. -/
abbrev bound29p6 (days : Nat) : Prop :=
  days ≤ 60

/-- 제30조제2항. 동의 등에 따른 환지의 제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제2항제4호. 동의 등에 따른 환지의 제외 중 ‘100분의 15 이상’. -/
abbrev ratio30p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제32조제4항. 입체 환지 중 ‘30일 이상 60일 이하’. -/
abbrev bound32p4 (days : Nat) : Prop :=
  days ≥ 30 ∧ days ≤ 60

/-- 제32조의2제1항. 환지 지정 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조의3제2항제2호. 입체 환지에 따른 주택 공급 등 중 ‘2명 이상’. -/
abbrev bound32s3p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제32조의3제3항. 입체 환지에 따른 주택 공급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조의3제4항. 입체 환지에 따른 주택 공급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조의2제1항. 환지 예정지 지정 전 토지 사용 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조의2제2항제1호. 환지 예정지 지정 전 토지 사용 중 ‘100분의 5 이상’. -/
abbrev ratio36s2p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제36조의2제2항제3호. 환지 예정지 지정 전 토지 사용 중 ‘100분의 60 이하’. -/
abbrev ratio36s2p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 60 * base

/-- 제37조제2항. 사용ㆍ수익의 정지 중 ‘30일 이상’. -/
abbrev bound37p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제38조제5항. 장애물 등의 이전과 제거 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 등기 중 ‘14일 이내’. -/
abbrev bound43p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제53조의2제1항. 개발이익의 재투자 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조의2제2항. 개발이익의 재투자 중 ‘매년’의 주기. -/
abbrev annual53s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제58조제5항. 도시개발구역 밖의 기반시설의 설치 비용 중 ‘20일 이내’. -/
abbrev bound58p5 (days : Nat) : Prop :=
  days ≤ 20

/-- 제58조제5항. 도시개발구역 밖의 기반시설의 설치 비용 중 ‘15일 이내’. -/
abbrev bound58p5n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제63조제1항. 도시개발채권의 매입 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제3항. 국공유지의 처분 제한 등 중 ‘30일 이내’. -/
abbrev bound68p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제71조의2제1항. 결합개발 등에 관한 적용 기준 완화의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem71s2p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제71조의2제1항제6호. 결합개발 등에 관한 적용 기준 완화의 특례 중 ‘100분의 70 이상’. -/
abbrev ratio71s2p1i6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제74조제4항. 보고 및 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조. 법률 등의 위반자에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item8s2 item9 item10 item10s2 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12

/-- 제79조의2제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound79s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제79조의2제1항. 벌칙 중 ‘3배 이상 5배 이하’. -/
abbrev bound79s2p1n2 (multiple : Nat) : Prop :=
  multiple ≥ 3 ∧ multiple ≤ 5

/-- 제79조의2제1항. 벌칙 중 ‘10억원 이하’(원 단위). -/
abbrev amount79s2p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제79조의2제2항. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount79s2p2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제79조의2제2항제1호. 벌칙 중 ‘5년 이상’. -/
abbrev bound79s2p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제79조의2제2항제1호. 벌칙 중 ‘50억원 이상’(원 단위). -/
abbrev amount79s2p2i1 (won : Nat) : Prop :=
  won ≥ 5000000000

/-- 제79조의2제2항제2호. 벌칙 중 ‘3년 이상’. -/
abbrev bound79s2p2i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제79조의2제2항제2호. 벌칙 중 ‘5억원 이상’(원 단위). -/
abbrev amount79s2p2i2 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제79조의2제2항제2호. 벌칙 중 ‘50억원 미만’(원 단위). -/
abbrev amount79s2p2i2n2 (won : Nat) : Prop :=
  won < 5000000000

/-- 제80조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제80조. 벌칙 중 ‘3년 이하’. -/
abbrev bound80 (years : Nat) : Prop :=
  years ≤ 3

/-- 제80조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount80 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제81조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조. 벌칙 중 ‘2년 이하’. -/
abbrev bound81 (years : Nat) : Prop :=
  years ≤ 2

/-- 제81조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount81 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제82조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem82 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제82조. 벌칙 중 ‘1년 이하’. -/
abbrev bound82 (years : Nat) : Prop :=
  years ≤ 1

/-- 제82조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount82 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제83조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare83 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제85조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount85p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제85조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제85조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount85p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.UrbanDevelopment
