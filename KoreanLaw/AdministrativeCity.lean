import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 신행정수도 후속대책을 위한 연기ㆍ공주지역 행정중심복합도시 건설을 위한 특별법 -/

namespace KoreanLaw.AdministrativeCity

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«행정중심복합도시» : LegalTerm .administrativeCity :=
  ⟨"행정중심복합도시", "제2조제1호", "\"행정중심복합도시\"란 제16조의 이전계획에 따라 중앙행정기관과 그 소속 기관(대통령은 제외하며, 이하 \"중앙행정기관등\"이라 한다)을 이전하여 행정기능이 중심이 되는 복합도시로 새롭게 건설하는 도시로서, 제2호에 따른 예정지역과 제3호에 따른 주변지역으로 이루어지는 지역을 말한다. 다만, 제5조에 따라 법률로 행정구역이 정하여지는 경우에는 그 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«예정지역» : LegalTerm .administrativeCity :=
  ⟨"예정지역", "제2조제2호", "\"예정지역\"이란 제16조의 이전계획에 따른 중앙행정기관등의 이전과 그에 따른 시가지 조성을 위하여 제11조 및 제12조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«주변지역» : LegalTerm .administrativeCity :=
  ⟨"주변지역", "제2조제3호", "\"주변지역\"이란 예정지역과 맞닿은 지역으로서 예정지역의 개발로 인하여 영향을 받을 수 있는 지역 중 계획적인 관리가 필요하다고 인정되어 제11조 및 제12조에 따라 지정ㆍ고시된 지역을 말한다."⟩

/-- 제17조제14항. 설치 선언. -/
def «설치».«광역도시계획협의회» : Institution .administrativeCity :=
  ⟨"광역도시계획협의회", "제17조제14항", .optional, "건설청장은 행정중심복합도시 광역도시계획의 수립 또는 변경에 관한 협의, 조정 및 자문 등을 위하여 광역계획권 시ㆍ도지사와 광역도시계획협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제23조제5항. 설치 선언. -/
def «설치».«조정위원회» : Institution .administrativeCity :=
  ⟨"조정위원회", "제23조제5항", .optional, "대통령령으로 정하는 기반시설의 설치계획 및 일정 등을 조정ㆍ관리하기 위하여 건설청장 소속으로 기반시설 조정위원회를 둘 수 있다."⟩

/-- 제29조. 설치 선언. -/
def «설치».«추진위원회» : Institution .administrativeCity :=
  ⟨"추진위원회", "제29조", .required, "행정중심복합도시 건설을 효율적으로 추진하기 위한 관련 중요 정책을 심의하기 위하여 국토교통부장관 소속으로 행정중심복합도시건설 추진위원회를 둔다."⟩

/-- 제33조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .administrativeCity :=
  ⟨"소위원회", "제33조제1항", .optional, "제20조 및 제21조에 따른 개발계획ㆍ실시계획 및 지구단위계획 등에 관한 사항을 심의하기 위한 계획ㆍ설계 조정 소위원회 등 제30조에 따른 위원회의 심의사항 중 위원회가 위임하는 사항을 효율적으로 심의하기 위하여 위원회에 소위원회를 둘 수 있다."⟩

/-- 제35조제1항. 설치 선언. -/
def «설치».«자문위원회» : Institution .administrativeCity :=
  ⟨"자문위원회", "제35조제1항", .optional, "위원회의 권한에 속한 사항에 대한 자문을 위하여 위원회에 100명 이내의 자문위원으로 구성되는 자문위원회를 둘 수 있다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«행정중심복합도시건설청» : Institution .administrativeCity :=
  ⟨"행정중심복합도시건설청", "제38조제1항", .required, "행정중심복합도시 건설업무를 효율적으로 추진하기 위하여 국토교통부장관 소속으로 행정중심복합도시건설청(이하 \"건설청\"이라 한다)을 둔다."⟩

/-- 제60조제4항. 설치 선언. -/
def «설치».«도시계획위원회» : Institution .administrativeCity :=
  ⟨"도시계획위원회", "제60조제4항", .required, "예정지역등 안에서는 「국토의 계획 및 이용에 관한 법률」에 따른 지방도시계획위원회를 갈음하여 건설청에 행정중심복합도시 도시계획위원회를 둔다. 이 경우 「국토의 계획 및 이용에 관한 법률」을 적용할 때 \"시ㆍ도지사 또는 시장ㆍ군수ㆍ구청장\"은 \"건설청장\"으로 보며, \"시ㆍ도 또는 시ㆍ군ㆍ구\"는 \"건설청\"으로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제57조제3항. 제2항 후단의 협의 요청을 받은 관계 행정기관장의 필요 조치. -/
abbrev consultation (requested necessarySteps : Prop) (daysFromRequest : Nat) : Prop :=
  requested → necessarySteps ∧ daysFromRequest ≤ 60

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조제5항. 예정지역등의 지정 등 중 ‘1회 이상’. -/
abbrev bound11p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제14조제1항. 예정지역등 안에서의 행위제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제3항. 예정지역등 안에서의 행위제한 등 중 ‘1개월 이내’. -/
abbrev bound14p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제16조제3항. 중앙행정기관등의 이전계획 중 각 호의 결합(모두). -/
abbrev allItems16p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제17조제7항. 행정중심복합도시 광역도시계획 중 ‘30일 이내’. -/
abbrev bound17p7 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems19p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제20조제3항. 개발계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems20p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16

/-- 제22조제3항. 인ㆍ허가등의 의제 중 ‘20일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제31조제1항. 위원회의 조직 중 ‘30명 이내’. -/
abbrev bound31p1 (people : Nat) : Prop :=
  people ≤ 30

/-- 제33조제3항. 소위원회 중 ‘5명 이상 7명 이하’. -/
abbrev bound33p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 7

/-- 제34조의2제1항. 위원회 위원의 제척ㆍ기피ㆍ회피 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조의2제1항제5호. 위원회 위원의 제척ㆍ기피ㆍ회피 등 중 ‘3년 이내’. -/
abbrev bound34s2p1i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조의3. 위원회 위원의 해촉 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제1항. 자문위원회 중 ‘100명 이내’. -/
abbrev bound35p1 (people : Nat) : Prop :=
  people ≤ 100

/-- 제40조. 관계 기관 등에의 협조 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제57조제3항. 국유지ㆍ공유지의 처분 제한 등 중 ‘60일 이내’. -/
abbrev bound57p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제59조. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제60조의4제1항. 건축허가 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제3항. 광역교통개선대책의 수립에 관한 특례 중 ‘30일 이내’. -/
abbrev bound63p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제63조의9제9항. 공동캠퍼스 조성 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s9p9 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조의9제10항. 공동캠퍼스 조성 및 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s9p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제1항. 보고 및 검사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation64p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제69조. 업무상 비밀 누설죄 중 ‘5년 이하’. -/
abbrev bound69 (years : Nat) : Prop :=
  years ≤ 5

/-- 제69조. 업무상 비밀 누설죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount69 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제70조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조. 벌칙 중 ‘3년 이하’. -/
abbrev bound70 (years : Nat) : Prop :=
  years ≤ 3

/-- 제70조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount70 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제71조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare71 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.AdministrativeCity
