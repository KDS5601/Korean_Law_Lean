import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사회복지사 등의 처우 및 지위 향상을 위한 법률 -/

namespace KoreanLaw.SocialWorkers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«사회복지사 등» : LegalTerm .socialWorkers :=
  ⟨"사회복지사 등", "제2조", "\"사회복지사 등\"이란 다음 각 호의 어느 하나에 해당하는 법인 등(이하 \"사회복지법인 등\"이라 한다)에서 사회복지사업에 종사하는 자를 말한다.\n1. 「사회복지사업법」 제16조에 따라 사회복지사업을 행할 목적으로 설립된 사회복지법인\n2. 「사회복지사업법」 제2조에 따라 사회복지사업을 행할 목적으로 설치된 사회복지시설\n3. 그 밖에 대통령령으로 정하는 사회복지 관련 단체 또는 기관"⟩

/-- 제3조의2제1항. 설치 선언. -/
def «설치».«처우개선위원회» : Institution .socialWorkers :=
  ⟨"처우개선위원회", "제3조의2제1항", .qualified, "사회복지사 등의 처우개선 등에 관한 사항을 심의하기 위하여 보건복지부와 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 \"시ㆍ도\"라 한다) 및 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)에 각각 처우개선위원회를 둔다. 다만, 시ㆍ군ㆍ구에 두는 처우개선위원회는 그 기능을 담당하기에 적합한 다른 위원회가 있는 경우에는 시ㆍ군ㆍ구의 조례로 정하는 바에 따라 그 위원회가 처우개선위원회의 기능을 수행할 수 있다."⟩

/-- 제3조의3제1항. 설치 선언. -/
def «설치».«사회복지종사자 권익지원센터» : Institution .socialWorkers :=
  ⟨"사회복지종사자 권익지원센터", "제3조의3제1항", .optional, "보건복지부장관 또는 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다)는 사회복지사 등의 권익을 보호하기 위하여 사회복지종사자 권익지원센터(이하 \"권익지원센터\"라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조의4제1항. 업무상 적정범위를 넘는 고통 유발 또는 근무환경 악화의 금지. -/
abbrev workplaceRights (beyondScope physicalPain mentalPain worsenedEnvironment : Prop) : Prop :=
  beyondScope → ¬physicalPain ∧ ¬mentalPain ∧ ¬worsenedEnvironment

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조. 정의 중 각 호의 결합(어느 하나). -/
abbrev anyItem2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제3조제4항. 사회복지사 등의 처우개선과 신분보장 중 ‘3년마다’. -/
abbrev cycle3p4 (years : Nat) : Prop :=
  years = 3

/-- 제4조의3제1항. 회원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조. 재원 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제2항. 예산과 결산, 준비금의 적립 등 중 ‘3개월 이내’. -/
abbrev bound8p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제1항. 행정조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SocialWorkers
