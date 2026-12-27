import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 자격기본법 -/

namespace KoreanLaw.Qualifications

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«자격» : LegalTerm .qualifications :=
  ⟨"자격", "제2조제1호", "\"자격\"이란 직무수행에 필요한 지식ㆍ기술ㆍ소양 등의 습득정도가 일정한 기준과 절차에 따라 평가 또는 인정된 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국가직무능력표준» : LegalTerm .qualifications :=
  ⟨"국가직무능력표준", "제2조제2호", "\"국가직무능력표준\"이란 산업현장에서 직무를 수행하기 위하여 요구되는 지식ㆍ기술ㆍ소양 등의 내용을 국가가 산업부문별ㆍ수준별로 체계화한 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«자격체제» : LegalTerm .qualifications :=
  ⟨"자격체제", "제2조제3호", "\"자격체제\"란 국가직무능력표준을 바탕으로 학교교육ㆍ직업훈련(이하 \"교육훈련\"이라 한다) 및 자격이 상호 연계될 수 있도록 한 자격의 수준체계를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국가자격» : LegalTerm .qualifications :=
  ⟨"국가자격", "제2조제4호", "\"국가자격\"이란 법령에 따라 국가가 신설하여 관리ㆍ운영하는 자격을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«민간자격» : LegalTerm .qualifications :=
  ⟨"민간자격", "제2조제5호", "\"민간자격\"이란 국가 외의 자가 신설하여 관리ㆍ운영하는 자격을 말한다."⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«등록자격» : LegalTerm .qualifications :=
  ⟨"등록자격", "제2조제5호의2", "\"등록자격\"이란 제17조제2항에 따라 해당 주무부장관에게 등록한 민간자격 중 공인자격을 제외한 자격을 말한다."⟩

/-- 제2조제5호의3. 정의 선언. -/
def «정의».«공인자격» : LegalTerm .qualifications :=
  ⟨"공인자격", "제2조제5호의3", "\"공인자격\"이란 제19조제1항에 따라 주무부장관이 공인한 민간자격을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국가자격관리자» : LegalTerm .qualifications :=
  ⟨"국가자격관리자", "제2조제6호", "\"국가자격관리자\"란 해당 국가자격을 관리ㆍ운영하는 중앙행정기관의 장을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«민간자격관리자» : LegalTerm .qualifications :=
  ⟨"민간자격관리자", "제2조제7호", "\"민간자격관리자\"란 해당 민간자격을 관리ㆍ운영하는 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«주무부장관» : LegalTerm .qualifications :=
  ⟨"주무부장관", "제2조제8호", "\"주무부장관\"이란 소관 민간자격을 등록받거나 공인하고 이를 지도ㆍ감독하는 중앙행정기관의 장을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자격검정» : LegalTerm .qualifications :=
  ⟨"자격검정", "제2조제9호", "\"자격검정\"이란 자격을 부여하기 위하여 필요한 직무수행능력을 평가하는 과정을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«공인» : LegalTerm .qualifications :=
  ⟨"공인", "제2조제10호", "\"공인\"이란 자격의 관리ㆍ운영 수준이 국가자격과 같거나 비슷한 민간자격을 이 법에서 정한 절차에 따라 국가가 인정하는 행위를 말한다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«자격정책심의회» : Institution .qualifications :=
  ⟨"자격정책심의회", "제8조제1항", .required, "자격에 관한 다음 각 호의 사항을 심의하기 위하여 교육부에 자격정책심의회(이하 \"심의회\"라 한다)를 둔다.\n1. 자격정책의 기본방향 및 조정에 관한 사항\n2. 기본계획의 수립 및 추진에 관한 사항\n3. 제11조제3항에 따른 국가자격의 신설ㆍ변경 또는 폐지에 관한 사항\n4. 제17조제1항에 따라 민간자격으로 운영하는 것이 적합하지 아니한 분야에 관한 사항\n5. 민간자격의 공인에 관한 사항\n6. 그 밖에 자격에 대한 주요 정책에 관하여 위원장이 필요하다고 인정하여 심의에 부치는 사항"⟩

/-- 제8조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .qualifications :=
  ⟨"실무위원회", "제8조제5항", .required, "심의회의 심의를 효율적으로 지원하기 위하여 심의회에 실무위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 국가직무능력표준. -/
abbrev standards (government internationalCriteriaConsidered technologyChangesConsidered developed improved : Prop) : Prop :=
  government → internationalCriteriaConsidered ∧ technologyChangesConsidered ∧ developed ∧ improved

/-- 제5조제2항. 국가직무능력표준 중 각 호의 결합(모두). -/
abbrev items5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제7조제2항. 자격관리ㆍ운영기본계획 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제8조제2항. 자격정책심의회 설치 등 중 수치 기준 ‘20명 이내’. -/
abbrev bound8p2 (people : Nat) : Prop := people ≤ 20

/-- 제11조제1항. 국가자격의 신설 등 중 각 호의 결합(어느 하나). -/
abbrev items11p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조. 국가자격 검정의 면제 중 각 호의 결합(어느 하나). -/
abbrev items13 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev items18 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조의3제1항. 등록의 취소 또는 자격검정등의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev items18s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의4. 등록취소 등의 공고 중 수치 기준 ‘20일 이내’. -/
abbrev bound18s4 (days : Nat) : Prop := days ≤ 20

/-- 제19조제2항. 민간자격의 공인 중 각 호의 결합(어느 하나). -/
abbrev items19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 공인의 취소 또는 자격검정등의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev items26p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조. 공인의 공고 중 각 호의 결합(어느 하나). -/
abbrev items28 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조. 공인의 공고 중 수치 기준 ‘20일 이내’. -/
abbrev bound28 (days : Nat) : Prop := days ≤ 20

/-- 제36조. 청문 중 각 호의 결합(어느 하나). -/
abbrev items36 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev items37 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items39 (item1 item1s2 item1s3 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조. 벌칙 중 수치 기준 ‘3년 이하’. -/
abbrev bound39_1 (years : Nat) : Prop := years ≤ 3

/-- 제39조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound39_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev items40 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조. 벌칙 중 수치 기준 ‘1년 이하’. -/
abbrev bound40_1 (years : Nat) : Prop := years ≤ 1

/-- 제40조. 벌칙 중 수치 기준 ‘1천만원 이하’. -/
abbrev bound40_2 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 1

/-- 제41조. 벌칙 중 수치 기준 ‘3천만원 이하’. -/
abbrev bound41 (tenMillionWon : Nat) : Prop := tenMillionWon ≤ 3

end KoreanLaw.Qualifications
