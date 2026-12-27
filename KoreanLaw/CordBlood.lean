import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 제대혈 관리 및 연구에 관한 법률 -/

namespace KoreanLaw.CordBlood

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인간제대혈» : LegalTerm .cordBlood :=
  ⟨"인간제대혈", "제2조제1호", "“인간제대혈(이하 \"제대혈\"이라 한다)”이란 산모가 신생아를 분만할 때 분리된 탯줄 및 태반에 존재하는 혈액을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«제대혈제제» : LegalTerm .cordBlood :=
  ⟨"제대혈제제", "제2조제2호", "“제대혈제제”란 이식 등에 사용하기 위하여 채취한 제대혈에서 유효성분을 분리하여 제조한 조혈모세포와 그 밖에 대통령령으로 정하는 제제(製劑)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«제대혈관리업무» : LegalTerm .cordBlood :=
  ⟨"제대혈관리업무", "제2조제3호", "“제대혈관리업무”란 제대혈의 기증ㆍ위탁을 받고 채취ㆍ검사 및 등록 등을 하거나 제대혈제제를 제조ㆍ보관ㆍ품질관리 및 공급하는 업무를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«제대혈이식» : LegalTerm .cordBlood :=
  ⟨"제대혈이식", "제2조제4호", "“제대혈이식”이란 치료 등의 목적으로 제대혈제제를 환자에게 이식하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«제대혈기증» : LegalTerm .cordBlood :=
  ⟨"제대혈기증", "제2조제5호", "“제대혈기증”이란 산모가 비혈연(非血緣) 간 질병치료 또는 의학적 연구 등을 위하여 분만과정에서 발생한 제대혈을 대가(代價) 없이 제대혈은행에 제공하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«제대혈위탁» : LegalTerm .cordBlood :=
  ⟨"제대혈위탁", "제2조제6호", "“제대혈위탁”이란 산모가 신생아 또는 혈연 간의 질병치료를 위하여 분만과정에서 발생한 제대혈을 제대혈은행에 일정 기간 보관하도록 위탁하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«제대혈은행» : LegalTerm .cordBlood :=
  ⟨"제대혈은행", "제2조제7호", "“제대혈은행”이란 제대혈기증으로 기증된 제대혈(이하 “기증제대혈”이라 한다)의 제대혈관리업무를 하는 제대혈은행(이하 “기증제대혈은행”이라 한다) 또는 제대혈위탁으로 위탁된 제대혈(이하 “가족제대혈”이라 한다)의 제대혈관리업무를 하는 제대혈은행(이하 “가족제대혈은행”이라 한다)으로서 제11조제1항에 따라 허가받은 기관을 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«제대혈정보센터» : Institution .cordBlood :=
  ⟨"제대혈정보센터", "제23조제1항", .required, "보건복지부장관은 기증제대혈 등의 효과적인 관리를 위하여 제대혈정보센터를 설치하고 운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조제3항. 제2항 검사계획의 사전 통지 기한과 예외. -/
abbrev notice (urgent frustrated notified : Prop) (leadDays : Nat) : Prop :=
  ¬urgent ∧ ¬frustrated → notified ∧ 5 ≤ leadDays

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 제대혈등 매매행위 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 제대혈 채취 등의 금지요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 의료책임자 중 ‘1명 이상’. -/
abbrev bound19p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제22조제1항. 제대혈등의 이관 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제5항. 지도ㆍ감독 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제1항. 제대혈은행의 심사 등 중 ‘2년마다’. -/
abbrev cycle31p1 (years : Nat) : Prop :=
  years = 2

/-- 제32조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제33조. 업무정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8

/-- 제33조. 업무정지 중 ‘1년 이내’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조제1항. 허가 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제40조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제40조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제40조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound40p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제40조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제40조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound40p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조. 자격정지의 병과 중 ‘10년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 10

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제43조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제43조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제43조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제43조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount43p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제43조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount43p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.CordBlood
