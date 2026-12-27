import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지역 산업위기 대응 및 지역경제 회복을 위한 특별법 -/

namespace KoreanLaw.RegionalIndustryCrisis

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«주된 산업» : LegalTerm .regionalIndustryCrisis :=
  ⟨"주된 산업", "제2조제1호", "“주된 산업”이란 지역경제에서 차지하는 비중이 높은 산업으로서 지역경제 및 관련 산업에 대한 파급효과가 큰 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«산업위기선제대응지역» : LegalTerm .regionalIndustryCrisis :=
  ⟨"산업위기선제대응지역", "제2조제2호", "“산업위기선제대응지역”이란 예상치 못한 대내외 충격, 지역의 주된 산업 내 기업의 도산ㆍ구조조정 등으로 인하여 지역의 주된 산업의 현저한 악화가 예상되는 지역으로서 제8조에 따라 지정된 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«산업위기대응특별지역» : LegalTerm .regionalIndustryCrisis :=
  ⟨"산업위기대응특별지역", "제2조제3호", "“산업위기대응특별지역”이란 지역의 주된 산업의 침체로 인하여 지역경제 여건이 현저하게 악화된 지역으로서 제10조에 따라 지정된 지역을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«산업위기대응 심의위원회» : Institution .regionalIndustryCrisis :=
  ⟨"산업위기대응 심의위원회", "제5조제1항", .required, "지역 산업위기 대응 및 지역경제 회복에 관한 사항을 심의하기 위하여 산업통상부에 산업위기대응 심의위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조제5항. 산업위기대응특별지역 지정기간 상한. -/
abbrev duration (years : Nat) : Prop :=
  years ≤ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제3항. 지역 산업 실태조사 및 정보시스템의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조제2항. 산업위기선제대응지역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 산업위기대응특별지역의 지정 신청 등 중 각 호의 결합(모두). -/
abbrev allItems9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제4항. 산업위기대응특별지역의 지정 신청 등 중 ‘20일 이상’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≥ 20

/-- 제10조제8항. 산업위기대응특별지역의 지정 등 중 ‘6개월마다’. -/
abbrev cycle10p8 (months : Nat) : Prop :=
  months = 6

/-- 제12조제1항. 산업위기대응특별지역의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조. 벌칙 중 ‘1년 이하’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.RegionalIndustryCrisis
