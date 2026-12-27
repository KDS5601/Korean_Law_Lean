import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인ㆍ노인 등을 위한 보조기기 지원 및 활용촉진에 관한 법률 -/

namespace KoreanLaw.AssistiveDevices

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«장애인등» : LegalTerm .assistiveDevices :=
  ⟨"장애인등", "제3조제1호", "“장애인등”이란 「장애인복지법」 제2조에 따른 장애인, 「노인장기요양보험법」 제2조제1호에 따른 노인등, 「국가유공자 등 예우 및 지원에 관한 법률」 제4조에 따른 국가유공자 등을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«보조기기» : LegalTerm .assistiveDevices :=
  ⟨"보조기기", "제3조제2호", "“보조기기”란 장애인등의 신체적ㆍ정신적 기능을 향상ㆍ보완하고 일상 활동의 편의를 돕기 위하여 사용하는 각종 기계ㆍ기구ㆍ장비로서 보건복지부령으로 정하는 것을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«보조기기 서비스» : LegalTerm .assistiveDevices :=
  ⟨"보조기기 서비스", "제3조제3호", "“보조기기 서비스”란 장애인등이 보조기기를 확보하고 효율적으로 활용할 수 있도록 제공되는 일련의 지원을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«중앙보조기기센터» : Institution .assistiveDevices :=
  ⟨"중앙보조기기센터", "제13조제1항", .required, "보건복지부장관은 보조기기의 지원과 활용촉진 등에 필요한 다음 각 호의 사업을 수행하기 위하여 중앙보조기기센터(이하 “중앙센터”라 한다)를 설치ㆍ운영하여야 한다.\n1. 보조기기 관련 정책의 연구 및 개발 사업\n2. 보조기기 전문인력에 대한 교육ㆍ연수 및 보조기기 정책 홍보\n3. 보조기기 관련 정보의 수집ㆍ관리 및 데이터베이스 구축ㆍ제공\n4. 지역보조기기센터의 운영 및 관리 지원\n5. 보조기기 이용자 및 이용실태 관련 모니터링\n6. 보조기기 관련 국제협력\n7. 그 밖에 보조기기 지원 및 활용촉진을 위하여 필요한 사업으로서 보건복지부장관이 정하는 사업"⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«지역보조기기센터» : Institution .assistiveDevices :=
  ⟨"지역보조기기센터", "제14조제1항", .optional, "특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다)는 다음 각 호의 업무를 수행하기 위하여 지역보조기기센터(이하 “지역센터”라 한다)를 설치ㆍ운영할 수 있다.\n1. 보조기기 관련 상담ㆍ평가ㆍ적용ㆍ자원연계 및 사후관리 등 사례관리 사업\n2. 보조기기 전시ㆍ체험장 운영\n3. 보조기기 정보제공 및 교육ㆍ홍보\n4. 보조기기 서비스 관련 지역 연계 프로그램 운영\n5. 보조기기 장기 및 단기 대여, 수리, 맞춤 개조와 제작, 보완 및 재사용 사업\n6. 다른 법률에 따른 보조기기 교부 등에 관한 협조\n7. 중앙센터가 수행하는 사업에 대한 협력\n8. 그 밖에 보건복지부장관이 정하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제4항. 보조기기 실태조사와 장애실태조사 병행 허용. -/
abbrev survey (conducted mayCombineWithDisabilitySurvey : Prop) (years : Nat) : Prop :=
  (conducted ∧ years = 3) ∧ mayCombineWithDisabilitySurvey

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 기본계획 수립 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제3항. 기본계획 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조제4항. 기본계획 수립 등 중 ‘3년마다’. -/
abbrev cycle5p4 (years : Nat) : Prop :=
  years = 3

/-- 제8조제1항. 보조기기 교부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조. 자격취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조. 자격정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2호. 자격정지 중 ‘2회 이상’. -/
abbrev bound19i2 (times : Nat) : Prop :=
  times ≥ 2

end KoreanLaw.AssistiveDevices
