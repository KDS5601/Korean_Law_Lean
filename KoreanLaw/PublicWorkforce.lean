import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공무직위원회 설치 및 운영에 관한 법률 -/

namespace KoreanLaw.PublicWorkforce

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공부문» : LegalTerm .publicWorkforce :=
  ⟨"공공부문", "제2조제1호", "“공공부문”이란 다음 각 목의 어느 하나에 해당하는 부문을 말한다. 이 경우 가목부터 라목까지에 해당하는 때에는 각 기관의 소속 기관을 포함하고, 마목과 바목에 해당하는 때에는 각 기관의 자회사를 포함한다.\n가. 중앙행정기관(대통령 소속 기관과 국무총리 소속 기관을 포함한다. 이하 같다) 및 「행정기관 소속 위원회의 설치ㆍ운영에 관한 법률」에 따른 위원회(이하 “중앙행정기관등”이라 한다)\n나. 지방자치단체\n다. 「유아교육법」 제7조제1호 및 제2호에 따른 국립ㆍ공립 유치원(이하 “유치원”이라 한다), 「초ㆍ중등교육법」ㆍ「고등교육법」 또는 그 밖의 다른 법령에 따라 설치된 각급 국립ㆍ공립 학교(이하 “학교”라 한다)\n라. 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다)의 교육관서\n마. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관(이하 “공공기관”이라 한다)\n바. 「지방공기업법」 제3조제1항에 따른 지방공기업, 「지방자치단체 출자ㆍ출연 기관의 운영에 관한 법률」에 따른 지방자치단체 출자ㆍ출연 기관(이하 “지방공공기관”이라 한다)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공무직근로자등» : LegalTerm .publicWorkforce :=
  ⟨"공무직근로자등", "제2조제2호", "“공무직근로자등”이란 공공부문에 종사하는 근로자로서 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 기간의 정함이 없는 근로계약을 체결한 공무직근로자\n나. 「기간제 및 단시간근로자 보호 등에 관한 법률」 제2조제1호에 따른 기간제근로자\n다. 「파견근로자 보호 등에 관한 법률」 제2조제5호에 따른 파견근로자\n라. 그 밖에 명칭과 관계없이 공공부문으로부터 업무를 도급받거나 업무의 처리를 위탁받은 사업주에 고용되어 해당 업무를 수행하는 사람으로서 공무직위원회에서 필요하다고 인정하는 사람"⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«공무직위원회» : Institution .publicWorkforce :=
  ⟨"공무직위원회", "제3조제1항", .required, "공무직근로자등의 체계적인 인사 및 노무 관리를 위한 주요 정책 등을 효율적으로 심의ㆍ조정하기 위하여 국무총리 소속으로 공무직위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제4조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .publicWorkforce :=
  ⟨"실무위원회", "제4조제4항", .optional, "위원회를 효율적으로 운영하고 위원회의 심의ㆍ조정 사항을 전문적으로 검토하기 위하여 위원회에 실무위원회(이하 “실무위원회”라 한다)를 둘 수 있다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«공무직발전협의회» : Institution .publicWorkforce :=
  ⟨"공무직발전협의회", "제9조제1항", .required, "위원회에 공무직근로자등에 대한 인사관리 정책 수립과 관련하여 그 이해관계자, 관계 전문가 및 행정기관 등의 의견을 수렴하고 정책방향을 협의하기 위하여 공무직발전협의회(이하 “발전협의회”라 한다)를 둔다."⟩

/-- 제9조제3항. 설치 선언. -/
def «설치».«분야별협의회» : Institution .publicWorkforce :=
  ⟨"분야별협의회", "제9조제3항", .required, "발전협의회에 중앙행정기관등, 지방자치단체, 유치원ㆍ학교, 시ㆍ도 교육관서, 공공기관, 지방공공기관 등 공무직근로자등이 종사하는 부문에 따라 분야별협의회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국무총리 소속 공무직위원회의 위원장 포함 정원. -/
abbrev composition (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ members ≤ 30

/-- 제4조제2항. 제2호의 근로자 대표와 사용자 대표 위촉 인원. -/
abbrev representation (workers employers : Nat) : Prop :=
  workers = employers ∧ 5 ≤ workers

/-- 제4조제6항. 실무위원회 의결 사항의 보고와 본위원회 심의 대체 요건. -/
abbrev review (reported reviewed minorByDecree substituted : Prop) : Prop :=
  reported ∧ (reviewed ∨ (minorByDecree ∧ substituted))

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항제7호. 위원회의 설치 및 기능 중 ‘1회 이상’. -/
abbrev bound3p2i7 (times : Nat) : Prop :=
  times ≥ 1

/-- 제4조제1항. 위원회의 구성 등 중 ‘30명 이내’. -/
abbrev bound4p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제4조제2항제2호. 위원회의 구성 등 중 ‘5명 이상’. -/
abbrev bound4p2i2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제4조제5항. 위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조. 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 회의 중 ‘3분의 1 이상’. -/
abbrev ratio8p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제8조제3항. 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes8p3 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제2항. 공무직발전협의회 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.PublicWorkforce
