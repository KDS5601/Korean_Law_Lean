import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가축 및 축산물 이력관리에 관한 법률 -/

namespace KoreanLaw.LivestockTraceability

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«가축» : LegalTerm .livestockTraceability :=
  ⟨"가축", "제2조제1항제1호", "“가축”이란 「축산법」 제2조제1호에 따른 가축을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«축산물» : LegalTerm .livestockTraceability :=
  ⟨"축산물", "제2조제1항제2호", "“축산물”이란 「축산법」 제2조제3호에 따른 축산물을 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«이력관리» : LegalTerm .livestockTraceability :=
  ⟨"이력관리", "제2조제1항제3호", "“이력관리”란 가축의 출생ㆍ수입 등 사육과 축산물의 생산ㆍ수입부터 판매에 이르기까지 각 단계별로 정보를 기록ㆍ관리함으로써 가축과 축산물의 이동경로를 관리하는 것을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«이력관리대상가축» : LegalTerm .livestockTraceability :=
  ⟨"이력관리대상가축", "제2조제1항제4호", "“이력관리대상가축”이란 소, 돼지, 닭, 오리를 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«종돈» : LegalTerm .livestockTraceability :=
  ⟨"종돈", "제2조제1항제5호", "“종돈”이란 「축산법」 제2조제2호에 따른 종축 중 농림축산식품부령으로 정하는 등록기준에 따라 등록된 돼지를 말한다."⟩

/-- 제2조제1항제5호의2. 정의 선언. -/
def «정의».«씨알» : LegalTerm .livestockTraceability :=
  ⟨"씨알", "제2조제1항제5호의2", "“씨알”이란 「축산법」 제22조제1항에 따라 허가 받은 자의 사육시설에서 농림축산식품부령으로 정하는 닭 또는 오리 간의 교배에 의해 생산된 알을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«농장식별번호» : LegalTerm .livestockTraceability :=
  ⟨"농장식별번호", "제2조제1항제6호", "“농장식별번호”란 이력관리대상가축을 기르는 사육시설(이하 “가축사육시설”이라 한다)을 식별하기 위하여 농림축산식품부장관이 가축사육시설마다 부여하는 고유번호를 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«개체식별번호» : LegalTerm .livestockTraceability :=
  ⟨"개체식별번호", "제2조제1항제7호", "“개체식별번호”란 소, 돼지(종돈에 한정한다)의 개체를 식별하기 위하여 농림축산식품부장관이 가축 한 마리마다 부여하는 고유번호를 말한다."⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«이력관리대상축산물» : LegalTerm .livestockTraceability :=
  ⟨"이력관리대상축산물", "제2조제1항제8호", "“이력관리대상축산물”이란 다음 각 목의 어느 하나에 해당하는 축산물을 말한다.\n가. 국내산이력축산물\n1) 개체식별번호가 부여된 이력관리대상가축이나 농장식별번호가 부여된 가축사육시설에서 사육한 돼지, 닭, 오리를 도축 처리하여 얻은 축산물[지육(枝肉: 도살하여 머리, 내장, 다리를 잘라내고 아직 부위별로 나누지 않은 고기)이나 지육을 이용하여 생산한 정육 또는 포장육을 말한다]로서 식용으로 제공되는 것\n2) 농장식별번호가 부여된 가축사육시설에서 사육한 닭에서 판매를 목적으로 생산된 계란 중 식용으로 제공되는 것\n나. 수입산이력축산물: 이력번호가 부여된 수입 쇠고기나 수입 돼지고기(지육이나 지육을 이용하여 생산한 정육 또는 포장육 및 그 밖에 농림축산식품부령으로 정하는 부산물을 말한다)로서 식용으로 제공되는 것"⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«이력번호» : LegalTerm .livestockTraceability :=
  ⟨"이력번호", "제2조제1항제9호", "“이력번호”란 이력관리대상축산물의 이력을 관리하기 위하여 농림축산식품부장관이 이력관리대상축산물에 부여하는 번호를 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«귀표등» : LegalTerm .livestockTraceability :=
  ⟨"귀표등", "제2조제1항제10호", "“귀표등”이란 이력관리대상가축의 이력관리를 위한 개체식별번호를 표시하기 위하여 문자와 숫자 및 바코드[전자태그(RFID tag)를 포함한다] 등으로 기재하여 귀나 그 밖의 곳에 붙이거나 표시할 수 있도록 제작한 표 등을 말한다."⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«수입유통식별표» : LegalTerm .livestockTraceability :=
  ⟨"수입유통식별표", "제2조제1항제11호", "“수입유통식별표”란 수입산이력축산물의 유통이력 관리를 위한 이력번호 및 수입산이력축산물 관련 정보를 문자와 숫자 및 바코드[전자태그(RFID tag)를 포함한다]로 기재하여 수입산이력축산물의 포장박스 등 포장에 붙일 수 있도록 제작한 표를 말한다."⟩

/-- 제2조제1항제13호. 정의 선언. -/
def «정의».«수입» : LegalTerm .livestockTraceability :=
  ⟨"수입", "제2조제1항제13호", "“수입”이란 외국 가축이나 축산물을 우리나라에 반입(보세구역을 경유하는 경우에는 보세구역으로부터 반입하는 것을 말한다)하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조제3항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
제2항에 따라 위탁받은 업무에 종사하는 공공기관등의 임직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제33조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제32조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 출생 등의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제8조제1항. 농장식별번호의 표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의2제1항. 가금 농장식별번호의 표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제2항. 귀표등이 없는 가축의 이동 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조의2제2항. 농장식별번호가 없는 가축의 이동 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제1항. 계란의 신고 및 이력번호 표시ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조의2제2항. 계란의 신고 및 이력번호 표시ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제2항. 행정기관 간의 업무협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation28p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제32조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제32조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 item3s2 item4 item4s2 item5 item6 item6s2 item6s3 item6s4 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제32조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제33조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare33 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제35조제1항. 위반사실 공표 중 ‘2회 이상’. -/
abbrev bound35p1 (times : Nat) : Prop :=
  times ≥ 2

end KoreanLaw.LivestockTraceability
