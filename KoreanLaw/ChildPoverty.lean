import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 아동의 빈곤예방 및 지원 등에 관한 법률 -/

namespace KoreanLaw.ChildPoverty

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«아동» : LegalTerm .childPoverty :=
  ⟨"아동", "제3조제1호", "“아동”이란 「아동복지법」 제3조제1호에 따른 아동을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«아동빈곤» : LegalTerm .childPoverty :=
  ⟨"아동빈곤", "제3조제2호", "“아동빈곤”이란 아동이 일상적인 생활여건과 자원이 결핍하여 사회적ㆍ경제적ㆍ문화적 불이익을 받는 빈곤한 상태를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«빈곤아동» : LegalTerm .childPoverty :=
  ⟨"빈곤아동", "제3조제3호", "“빈곤아동”이란 생활여건과 자원의 결핍으로 인한 복지ㆍ보건의료ㆍ교육ㆍ문화 등의 격차를 해소하기 위하여 지원이 필요한 아동을 말하며, 그 구체적인 기준은 보건복지부령으로 정한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«아동빈곤예방위원회» : Institution .childPoverty :=
  ⟨"아동빈곤예방위원회", "제8조제1항", .required, "종합적인 빈곤아동정책의 수립 및 관계 기관 간의 연계ㆍ조정과 상호협력을 위하여 「아동복지법」 제10조제1항에 따른 아동정책조정위원회의 분과위원회로 아동빈곤예방위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«지역아동빈곤예방위원회» : Institution .childPoverty :=
  ⟨"지역아동빈곤예방위원회", "제10조제1항", .qualified, "아동빈곤의 예방 및 빈곤아동의 지원에 관한 중요 사항을 심의하기 위하여 특별시ㆍ광역시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다) 및 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 지역아동빈곤예방위원회(이하 “지역위원회”라 한다)를 둔다. 다만, 지역위원회는 그 기능의 수행에 적합한 다른 위원회가 있는 경우에는 시ㆍ도 또는 시ㆍ군ㆍ구의 조례로 정하는 바에 따라 그 위원회가 지역위원회의 업무를 수행할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제3항. 아동빈곤예방위원회 위원의 임기와 공무원 재임기간 예외. -/
abbrev memberTerm (official : Bool) (inOfficeMonths months : Nat) : Prop :=
  months = (if official then inOfficeMonths else 24)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2제1항. 실태조사 중 ‘5년마다’. -/
abbrev cycle5s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조의2제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제9조제1항. 위원회의 구성 등 중 ‘15명 이내’. -/
abbrev bound9p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제10조제2항. 지역아동빈곤예방위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.ChildPoverty
