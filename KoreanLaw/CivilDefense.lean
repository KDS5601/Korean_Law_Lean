import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 민방위기본법 -/

namespace KoreanLaw.CivilDefense

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«민방위» : LegalTerm .civilDefense :=
  ⟨"민방위", "제2조제1호", "“민방위”란 다음 각 목의 어느 하나에 해당하는 상황(이하 “민방위사태”라 한다)으로부터 주민의 생명과 재산을 보호하기 위하여 정부의 지도하에 주민이 수행하여야 할 방공(防空), 응급적인 방재(防災)ㆍ구조ㆍ복구 및 군사 작전상 필요한 노력 지원 등의 모든 자위적 활동을 말한다.\n가. 전시ㆍ사변 또는 이에 준하는 비상사태\n나. 「통합방위법」 제2조제3호에 따른 통합방위사태\n다. 「재난 및 안전관리 기본법」 제36조에 따른 재난사태 선포 또는 같은 법 제60조에 따른 특별재난지역 선포 등의 국가적 재난, 그 밖에 행정안전부장관이 정하는 재난사태"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중앙관서의 장» : LegalTerm .civilDefense :=
  ⟨"중앙관서의 장", "제2조제2호", "“중앙관서의 장”이란 「대한민국헌법」 또는 「정부조직법」, 그 밖의 법률에 따라 설치된 중앙행정기관의 장을 말한다. 다만, 국회사무총장, 법원행정처장, 헌법재판소사무처장 및 중앙선거관리위원회사무총장은 제외한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«중앙민방위협의회» : Institution .civilDefense :=
  ⟨"중앙민방위협의회", "제6조제1항", .required, "민방위에 관한 국가의 중요 정책을 심의하기 위하여 국무총리 소속으로 중앙민방위협의회를 둔다."⟩

/-- 제6조제3항. 설치 선언. -/
def «설치».«분과위원회» : Institution .civilDefense :=
  ⟨"분과위원회", "제6조제3항", .optional, "중앙민방위협의회는 필요에 따라 분과위원회를 둘 수 있다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«읍ㆍ면ㆍ동민방위협의회» : Institution .civilDefense :=
  ⟨"읍ㆍ면ㆍ동민방위협의회", "제7조제1항", .required, "민방위 업무에 필요한 사항을 심의하기 위하여 지역민방위협의회를 두되, 특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 소속으로 특별시ㆍ광역시ㆍ도민방위협의회(이하 “시ㆍ도협의회”라 한다)를, 시장ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구민방위협의회(이하 “시ㆍ군ㆍ구협의회”라 한다)를, 읍ㆍ면ㆍ동장 소속으로 읍ㆍ면ㆍ동민방위협의회(이하 “읍ㆍ면ㆍ동협의회”라 한다)를 각각 둔다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«지역민방위협의회» : Institution .civilDefense :=
  ⟨"지역민방위협의회", "제7조제1항", .required, "민방위 업무에 필요한 사항을 심의하기 위하여 지역민방위협의회를 두되, 특별시장ㆍ광역시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 소속으로 특별시ㆍ광역시ㆍ도민방위협의회(이하 “시ㆍ도협의회”라 한다)를, 시장ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구민방위협의회(이하 “시ㆍ군ㆍ구협의회”라 한다)를, 읍ㆍ면ㆍ동장 소속으로 읍ㆍ면ㆍ동민방위협의회(이하 “읍ㆍ면ㆍ동협의회”라 한다)를 각각 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 재정상의 조치. -/
abbrev funding (state localGov necessaryFinancialMeasures : Prop) : Prop :=
  (state ∨ localGov) → necessaryFinancialMeasures

/-- 제5조. 다른 법률과의 관계. -/
abbrev priority (civilDefenseMatter militaryNecessityLaw otherLawFirst thisActFirst : Prop) : Prop :=
  civilDefenseMatter → ((militaryNecessityLaw → otherLawFirst) ∧ (¬ militaryNecessityLaw → thisActFirst))

/-- 제19조제6항. 편성 중 수치 기준 ‘65세 이상’. -/
abbrev bound19p6 (age : Nat) : Prop := 65 ≤ age

/-- 제23조제3항. 민방위 대원의 교육훈련 중 각 호의 결합(어느 하나). -/
abbrev items23p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제3항. 동원 중 각 호의 결합(어느 하나). -/
abbrev items26p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 수치 기준 ‘2년 이하’. -/
abbrev bound35_1 (years : Nat) : Prop := years ≤ 2

/-- 제35조. 벌칙 중 수치 기준 ‘2천만원 이하’. -/
abbrev bound35_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 2

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items36 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound36_1 (years : Nat) : Prop := years ≤ 1

/-- 제36조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound36_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items37 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조. 벌칙 중 수치 기준 ‘6개월 이하’. -/
abbrev bound37_1 (months : Nat) : Prop := months ≤ 6

/-- 제37조. 벌칙 중 수치 기준 ‘500만원 이하’. -/
abbrev bound37_2 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 500

/-- 제38조. 벌칙 중 수치 기준 ‘30만원 이하’. -/
abbrev bound38 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 30

/-- 제39조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev items39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 과태료 중 수치 기준 ‘30만원 이하’. -/
abbrev bound39p1 (tenThousandWon : Nat) : Prop := tenThousandWon ≤ 30

end KoreanLaw.CivilDefense
