import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 경제안보를 위한 공급망 안정화 지원 기본법 -/

namespace KoreanLaw.SupplyChains

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«경제안보» : LegalTerm .supplyChains :=
  ⟨"경제안보", "제2조제1호", "“경제안보”란 국내외에서 발생하였거나 발생할 가능성이 있는 경제ㆍ통상ㆍ정치ㆍ외교적 상황 변화나 자연재해 등에도 불구하고 국내의 생산, 소비, 유통 등 국가 및 국민의 전반적인 경제활동에 필수적인 품목, 서비스, 기술 등이 원활히 유입되고, 부적절하게 해외로 유출되지 아니하도록 함으로써 국가의 안전보장이 유지되고 국가 및 국민의 경제활동에 지장이 초래되지 아니하는 상태를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공급망» : LegalTerm .supplyChains :=
  ⟨"공급망", "제2조제2호", "“공급망”이란 국내외에서 국가 및 국민의 경제활동을 위한 물자 또는 원재료(자원을 포함한다. 이하 같다) 등을 획득하고, 이를 중간생산물이나 최종생산물로 변환하며, 소비자에게 유통시키는 모든 체계와 과정을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공급망 안정화» : LegalTerm .supplyChains :=
  ⟨"공급망 안정화", "제2조제3호", "“공급망 안정화”란 공급망의 안정적 유지를 저해하는 위협요인의 예방ㆍ대비ㆍ대응을 포함하여 공급망의 탄력적 회복능력을 확보하기 위하여 수행하는 모든 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«경제안보품목» : LegalTerm .supplyChains :=
  ⟨"경제안보품목", "제2조제4호", "“경제안보품목”이란 해외 특정 국가 또는 특정 지역에 대한 수입 의존도가 높은 물자 또는 그 생산에 필요한 원재료, 부품, 설비, 기기, 장비 또는 소프트웨어(이하 “원재료등”이라 한다) 등 국민의 생활에 필수 불가결하거나 국민경제의 안정적 운영에 필수적인 것으로서 제13조에 따라 지정된 품목을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«경제안보서비스» : LegalTerm .supplyChains :=
  ⟨"경제안보서비스", "제2조제5호", "“경제안보서비스”란 그 안정적인 제공 및 운영에 장애가 발생하거나 발생할 우려가 있는 경우 제4호에 따른 경제안보품목의 원활한 도입ㆍ생산과 유통에 지장이 발생할 우려가 있는 서비스 또는 기반시설로서 제13조에 따라 지정된 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공급망 위험» : LegalTerm .supplyChains :=
  ⟨"공급망 위험", "제2조제6호", "“공급망 위험”이란 국내외 경제ㆍ통상ㆍ정치ㆍ외교적 상황의 변화, 자연재해나 물류상의 장애 등으로 공급망 안정성이 훼손될 우려가 있거나 훼손되어 상당한 기간 회복되지 못할 가능성을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«공급망 위기상황» : LegalTerm .supplyChains :=
  ⟨"공급망 위기상황", "제2조제7호", "“공급망 위기상황”이란 공급망이 정상적으로 작동하지 아니함으로써 국가 및 국민의 경제활동에 심각한 피해가 발생하거나 발생할 우려가 있어 국가가 긴급하게 대처할 필요가 있는 상황을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«위기품목» : LegalTerm .supplyChains :=
  ⟨"위기품목", "제2조제8호", "“위기품목”이란 천재지변, 수출입 및 물류ㆍ유통 여건의 급변 등으로 수급이나 가격 불안이 발생하거나 발생할 우려가 있는 경우 또는 국내 경제에 미치는 중대한 영향이나 피해를 줄이기 위하여 긴급한 조치가 필요한 경우 등 위기 시 대응을 위하여 관리가 필요한 품목으로서 제29조에 따라 지정된 것을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«공급망안정화위원회» : Institution .supplyChains :=
  ⟨"공급망안정화위원회", "제10조제1항", .required, "경제안보를 위한 공급망 안정화에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 부총리 겸 재정경제부장관 소속으로 공급망안정화위원회(이하 “위원회”라 한다)를 둔다.\n1. 경제안보를 위한 공급망 안정화 정책에 관한 사항\n2. 공급망 안정화 업무의 조정에 관한 사항\n3. 기본계획의 수립 및 중요사항의 변경에 관한 사항\n4. 시행계획의 조정에 관한 사항\n5. 제13조에 따른 경제안보품목등의 지정 등에 관한 사항\n6. 제18조에 따른 정보의 공개 등에 관한 사항\n7. 제29조에 따른 위기품목의 지정 등에 관한 사항\n8. 제35조에 따른 긴급수급조절물자의 지정 등에 관한 사항\n9. 제38조에 따른 공급망안정화기금의 관리ㆍ운용 등 기본정책에 관한 사항\n10. 이 법 또는 다른 법률에서 위원회의 심의를 거치도록 한 사항\n11. 그 밖에 공급망 안정화와 관련된 사항으로서 위원장이 필요하다고 인정하는 사항"⟩

/-- 제10조제5항. 설치 선언. -/
def «설치».«전문위원회» : Institution .supplyChains :=
  ⟨"전문위원회", "제10조제5항", .optional, "위원회는 공급망 안정화에 관한 사항을 전문적으로 검토하기 위하여 위원회의 위원 또는 외부 전문가 등으로 구성되는 분야별 전문위원회를 둘 수 있다."⟩

/-- 제43조제1항. 설치 선언. -/
def «설치».«공급망안정화기금운용심의회» : Institution .supplyChains :=
  ⟨"공급망안정화기금운용심의회", "제43조제1항", .required, "기금에 관한 다음 각 호의 사항을 심의하기 위하여 한국수출입은행에 공급망안정화기금운용심의회(이하 “기금운용심의회”라 한다)를 둔다.\n1. 기금의 관리ㆍ운용에 관한 세부방향\n2. 기금운용계획\n3. 제42조에 따른 자금지원에 관한 사항\n4. 결산보고사항\n5. 그 밖에 기금운용심의회가 필요하다고 인정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가 및 지방자치단체의 책무. -/
abbrev protection (state localGov economicProtectionEffort : Prop) : Prop :=
  (state ∨ localGov) → economicProtectionEffort

/-- 제6조제1항. 다른 법률과의 관계. -/
abbrev applicability (economicSecurity supplyChain specialRule thisActApplies : Prop) : Prop :=
  (economicSecurity ∨ supplyChain) ∧ ¬ specialRule → thisActApplies

/-- 제7조제1항. 기본계획의 수립ㆍ시행 중 수치 기준 ‘3년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 3

/-- 제7조제4항. 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev items7p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제8조제1항. 시행계획의 수립ㆍ시행 등 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제10조제2항. 경제안보를 위한 공급망안정화위원회 중 수치 기준 ‘26명 이내’. -/
abbrev bound10p2 (people : Nat) : Prop := people ≤ 26

/-- 제15조제1항. 조기경보시스템 운영 중 각 호의 결합(어느 하나). -/
abbrev items15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제2항. 국가 등의 정보보호의무 중 수치 기준 ‘20일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop := days ≤ 20

/-- 제20조제1항. 공급망 안정화 선도사업자의 선정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev items20p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제4항. 경제안보품목등에 대한 지원 특례 중 각 호의 결합(어느 하나). -/
abbrev items27p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제1항. 위기품목의 지정 및 해제 중 각 호의 결합(어느 하나). -/
abbrev items29p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제2항. 공급망안정화기금운용심의회의 설치 등 중 수치 기준 ‘7명 이내’. -/
abbrev bound43p2 (people : Nat) : Prop := people ≤ 7

/-- 제43조의2제1항. 연차보고 중 주기 ‘매년’. -/
def intervalYears43s2p1 : Nat := 1

/-- 제43조의2제2항. 연차보고 중 각 호의 결합(모두). -/
abbrev items43s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제46조제2항. 자료의 비공개 중 각 호의 결합(어느 하나). -/
abbrev items46p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제47조. 비밀준수의 의무 중 각 호의 결합(어느 하나). -/
abbrev items47 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev items48 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제1항. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound49p1_1 (years : Nat) : Prop := years ≤ 3

/-- 제49조제1항. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound49p1_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

/-- 제50조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound50_1 (years : Nat) : Prop := years ≤ 3

/-- 제50조. 벌칙 중 수치 기준 ‘1억원 이하’. -/
abbrev bound50_2 (hundredMillionWon : Nat) : Prop := hundredMillionWon ≤ 1

end KoreanLaw.SupplyChains
