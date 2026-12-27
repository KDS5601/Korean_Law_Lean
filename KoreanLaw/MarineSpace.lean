import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양공간계획 및 관리에 관한 법률 -/

namespace KoreanLaw.MarineSpace

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양공간» : LegalTerm .marineSpace :=
  ⟨"해양공간", "제2조제1호", "\"해양공간\"이란 「영해 및 접속수역법」에 따른 내수ㆍ영해, 「배타적 경제수역 및 대륙붕에 관한 법률」에 따른 배타적 경제수역ㆍ대륙붕 및 「해양조사와 해양정보 활용에 관한 법률」 제8조제1항제3호에 따른 해안선으로부터 지적공부에 등록된 지역까지의 사이를 포함한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양공간계획» : LegalTerm .marineSpace :=
  ⟨"해양공간계획", "제2조제2호", "\"해양공간계획\"이란 인간의 해양활동과 해양자원을 통합적으로 관리하기 위하여 해양수산부장관이 제5조에 따라 수립하는 해양공간기본계획과 해양수산부장관 또는 광역시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다)가 제7조에 따라 수립하는 해양공간관리계획을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해양공간정보» : LegalTerm .marineSpace :=
  ⟨"해양공간정보", "제2조제3호", "\"해양공간정보\"란 해양공간에 존재하는 자연적 또는 인공적인 객체에 대한 위치정보와 이와 관련된 공간적 인지 및 해양을 이용하는 데 필요한 권한이나 규제설정 등 의사결정에 필요한 정보를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«해양자원» : LegalTerm .marineSpace :=
  ⟨"해양자원", "제2조제4호", "\"해양자원\"이란 「해양수산발전 기본법」 제3조제2호에 따른 해양수산자원을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«해양용도구역» : LegalTerm .marineSpace :=
  ⟨"해양용도구역", "제2조제5호", "\"해양용도구역\"이란 해양공간의 이용ㆍ개발 및 보전 활동을 합리적으로 배분ㆍ관리하기 위하여 제12조제1항에 따라 지정하는 구역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«해양공간특성평가» : LegalTerm .marineSpace :=
  ⟨"해양공간특성평가", "제2조제6호", "\"해양공간특성평가\"란 해양공간의 지속가능한 이용ㆍ개발 및 보전 방향을 유도하고 결정하는 데 필요한 평가를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«해양공간관리지역위원회» : Institution .marineSpace :=
  ⟨"해양공간관리지역위원회", "제9조제1항", .required, "시ㆍ도지사가 수립하는 관리계획의 수립ㆍ변경과 그 밖에 해양공간 관리에 관한 중요 사항을 심의하기 위하여 시ㆍ도지사 소속으로 해양공간관리지역위원회(이하 \"지역위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 해양공간기본계획의 수립 등. 10년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 10 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 해양공간기본계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 10

/-- 제5조제4항. 해양공간기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle5p4 (years : Nat) : Prop :=
  years = 5

/-- 제7조제3항. 해양공간관리계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제15조제1항. 해양공간에 대한 적합성 협의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

end KoreanLaw.MarineSpace
