import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 예술인의 지위와 권리의 보장에 관한 법률 -/

namespace KoreanLaw.ArtistsRights

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«예술 활동» : LegalTerm .artistsRights :=
  ⟨"예술 활동", "제2조제1호", "\"예술 활동\"이란 인상, 견문, 체험 등을 특정한 형식으로 표현하는 창의적 활동으로서 「문화예술진흥법」 제2조제1항제1호에 따른 문화예술 분야에서 이루어지는 창작(기획과 비평을 포함한다), 실연(연습과 훈련을 포함한다), 기술지원 등의 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«예술인» : LegalTerm .artistsRights :=
  ⟨"예술인", "제2조제2호", "\"예술인\"이란 다음 각 목의 사람을 말한다.\n가. 예술 활동을 업(業)으로 하여 국가를 문화적ㆍ사회적ㆍ경제적ㆍ정치적으로 풍요롭게 만드는 데 공헌하는 사람으로서 문화예술 분야에서 창작, 실연(實演), 기술지원 등의 활동을 하는 사람\n나. 예술 활동을 업으로 하기 위하여 대통령령으로 정하는 바에 따라 교육ㆍ훈련 등을 받았거나 받는 사람"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«예술교육활동» : LegalTerm .artistsRights :=
  ⟨"예술교육활동", "제2조제3호", "\"예술교육활동\"이란 예술인이 다른 사람에게 예술 활동에 필요한 기술 등을 교육하고 훈련시키는 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«예술지원사업» : LegalTerm .artistsRights :=
  ⟨"예술지원사업", "제2조제4호", "\"예술지원사업\"이란 국가기관ㆍ지방자치단체(이하 \"국가기관등\"이라 한다) 또는 제6호에 따른 예술지원기관이 예술 활동 또는 예술교육활동 지원을 목적으로 예산 또는 보조금 등을 지원하는 일체의 사업을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«예술교육기관» : LegalTerm .artistsRights :=
  ⟨"예술교육기관", "제2조제5호", "\"예술교육기관\"이란 「초ㆍ중등교육법」 제2조 또는 「고등교육법」 제2조에 따른 기관 중 예술 활동을 위한 교육ㆍ훈련을 목적으로 설립된 기관을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«예술지원기관» : LegalTerm .artistsRights :=
  ⟨"예술지원기관", "제2조제6호", "\"예술지원기관\"이란 다음 각 목의 어느 하나에 해당하는 기관 중 예술지원사업을 수행하는 기관을 말한다.\n가. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관\n나. 「지방공기업법」에 따른 지방공기업\n다. 「지방자치단체 출자ㆍ출연 기관의 운영에 관한 법률」에 따른 지방자치단체 출자ㆍ출연 기관\n라. 가목부터 다목까지의 기관 중 어느 하나에 해당하는 기관으로부터 업무를 위탁받아 예술지원사업을 수행하는 민간기관, 법인, 단체 등"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«예술사업자» : LegalTerm .artistsRights :=
  ⟨"예술사업자", "제2조제7호", "\"예술사업자\"란 예술인의 예술 활동을 기획ㆍ제작ㆍ유통하는 것을 업으로 하는 자로서 예술인과 계약을 체결한 자(법인의 경우 이를 사실상 지배하는 자를 포함하며, 사실상 지배에 관한 구체적인 판단기준은 대통령령으로 정한다)를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«성희롱» : LegalTerm .artistsRights :=
  ⟨"성희롱", "제2조제8호", "\"성희롱\"이란 예술인의 예술 활동 또는 예술교육활동과 관련하여 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 상대방으로 하여금 성적 굴욕감 또는 혐오감을 느끼게 하는 성적 언동이나 성적 요구를 하는 행위\n나. 상대방에게 성적 언동이나 성적 요구 등에 따르지 아니한다는 이유로 불이익을 주는 행위 또는 그에 따르는 것을 조건으로 이익 공여의 의사표시를 하는 행위"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«성폭력» : LegalTerm .artistsRights :=
  ⟨"성폭력", "제2조제9호", "\"성폭력\"이란 예술인의 예술 활동 또는 예술교육활동과 관련하여 「성폭력범죄의 처벌 등에 관한 특례법」 제2조제1항에 따른 성폭력범죄에 해당하는 행위를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«예술인권리침해행위» : LegalTerm .artistsRights :=
  ⟨"예술인권리침해행위", "제2조제10호", "\"예술인권리침해행위\"란 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 제7조제2항을 위반한 행위\n나. 제8조제2항을 위반한 행위\n다. 제9조를 위반한 행위\n라. 제13조제1항을 위반한 행위\n마. 제14조제4항을 위반한 행위"⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«예술인 권리보장 및 성희롱ㆍ성폭력 피해구제 위원회» : Institution .artistsRights :=
  ⟨"예술인 권리보장 및 성희롱ㆍ성폭력 피해구제 위원회", "제20조제1항", .required, "예술인의 사회적 지위와 권리의 보장에 관련된 사항 및 예술 활동 또는 예술교육활동에서의 성희롱ㆍ성폭력으로 인한 피해구제와 관련된 사항을 심의ㆍ의결하기 위하여 문화체육관광부장관 소속으로 예술인 권리보장 및 성희롱ㆍ성폭력 피해구제 위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제21조제5항. 설치 선언. -/
def «설치».«예술인 성희롱ㆍ성폭력 피해구제 분과위원회» : Institution .artistsRights :=
  ⟨"예술인 성희롱ㆍ성폭력 피해구제 분과위원회", "제21조제5항", .required, "위원회의 업무를 전문적으로 수행하기 위하여 위원회에 예술인 권리보장 분과위원회와 예술인 성희롱ㆍ성폭력 피해구제 분과위원회를 둔다."⟩

/-- 제21조제5항. 설치 선언. -/
def «설치».«예술인 권리보장 분과위원회» : Institution .artistsRights :=
  ⟨"예술인 권리보장 분과위원회", "제21조제5항", .required, "위원회의 업무를 전문적으로 수행하기 위하여 위원회에 예술인 권리보장 분과위원회와 예술인 성희롱ㆍ성폭력 피해구제 분과위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제23조제2항. 당사자의 기피신청 결정 주체. 위원장이 결정하기 부적절한 경우 위원회 의결. -/
abbrev recusalProcedure (chairUnsuitable byChair byCommittee : Prop) : Prop :=
  (chairUnsuitable ∧ byCommittee) ∨ (¬chairUnsuitable ∧ byChair ∧ ¬byCommittee)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제1항. 불공정행위의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조제1항. 예술인조합 활동방해의 금지 중 ‘2명 이상’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제4항. 예술인조합 활동방해의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제3항. 성평등한 예술 환경의 조성 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제4항. 성희롱ㆍ성폭력 예방 및 피해구제 지원기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항. 성희롱ㆍ성폭력 실태조사 등 중 ‘2년마다’. -/
abbrev cycle19p1 (years : Nat) : Prop :=
  years = 2

/-- 제19조제2항. 성희롱ㆍ성폭력 실태조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제1항. 위원회의 구성 등 중 ‘15명 이내’. -/
abbrev bound21p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제21조제2항. 위원회의 구성 등 중 ‘10년 이상’. -/
abbrev bound21p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제22조제3항. 위원의 임기와 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제1항. 위원의 제척 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제2항. 위원의 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제5항. 신고 사실의 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조제1항. 조사절차의 종결 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제4항. 구제절차의 종결 등 중 ‘14일 이내’. -/
abbrev bound31p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제32조제4항. 구제조치 중 ‘14일 이내’. -/
abbrev bound32p4 (days : Nat) : Prop :=
  days ≤ 14

/-- 제33조제2항. 시정권고 중 ‘10일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제35조제1항. 재정지원의 중단 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 재정지원의 중단 등 중 ‘5년 이내’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제41조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ArtistsRights
