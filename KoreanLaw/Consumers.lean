import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소비자기본법 -/

namespace KoreanLaw.Consumers

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소비자» : LegalTerm .consumers :=
  ⟨"소비자", "제2조제1호", "\"소비자\"라 함은 사업자가 제공하는 물품 또는 용역(시설물을 포함한다. 이하 같다)을 소비생활을 위하여 사용(이용을 포함한다. 이하 같다)하는 자 또는 생산활동을 위하여 사용하는 자로서 대통령령이 정하는 자를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .consumers :=
  ⟨"사업자", "제2조제2호", "\"사업자\"라 함은 물품을 제조(가공 또는 포장을 포함한다. 이하 같다)ㆍ수입ㆍ판매하거나 용역을 제공하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«소비자단체» : LegalTerm .consumers :=
  ⟨"소비자단체", "제2조제3호", "\"소비자단체\"라 함은 소비자의 권익을 증진하기 위하여 소비자가 조직한 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사업자단체» : LegalTerm .consumers :=
  ⟨"사업자단체", "제2조제4호", "\"사업자단체\"라 함은 2 이상의 사업자가 공동의 이익을 증진할 목적으로 조직한 단체를 말한다."⟩

/-- 제23조. 설치 선언. -/
def «설치».«소비자정책위원회» : Institution .consumers :=
  ⟨"소비자정책위원회", "제23조", .required, "소비자의 권익증진 및 소비생활의 향상에 관한 기본적인 정책을 종합ㆍ조정하고 심의ㆍ의결하기 위하여 국무총리 소속으로 소비자정책위원회(이하 \"정책위원회\"라 한다)를 둔다."⟩

/-- 제25조제6항. 설치 선언. -/
def «설치».«전문위원회_제25조제6항» : Institution .consumers :=
  ⟨"전문위원회", "제25조제6항", .optional, "정책위원회는 업무를 효율적으로 수행하기 위하여 정책위원회에 실무위원회와 분야별 전문위원회를 둘 수 있다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«소비자안전센터» : Institution .consumers :=
  ⟨"소비자안전센터", "제51조제1항", .required, "소비자안전시책을 지원하기 위하여 한국소비자원에 소비자안전센터를 둔다."⟩

/-- 제60조제1항. 설치 선언. -/
def «설치».«소비자분쟁조정위원회» : Institution .consumers :=
  ⟨"소비자분쟁조정위원회", "제60조제1항", .required, "소비자와 사업자 사이에 발생한 분쟁을 조정하기 위하여 한국소비자원에 소비자분쟁조정위원회(이하 \"조정위원회\"라 한다)를 둔다."⟩

/-- 제61조제6항. 설치 선언. -/
def «설치».«전문위원회_제61조제6항» : Institution .consumers :=
  ⟨"전문위원회", "제61조제6항", .optional, "조정위원회의 업무를 효율적으로 수행하기 위하여 조정위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제79조제1항. 설치 선언. -/
def «설치».«소비자정보요청협의회» : Institution .consumers :=
  ⟨"소비자정보요청협의회", "제79조제1항", .required, "제78조제1항의 규정에 따른 소비자단체의 자료 및 정보의 제공요청과 관련한 다음 각 호의 사항을 협의ㆍ조정하기 위하여 한국소비자원에 소비자정보요청협의회(이하 \"협의회\"라 한다)를 둔다.\n1. 소비자단체가 요청하는 자료 및 정보의 범위ㆍ사용목적ㆍ사용절차에 관한 사항\n2. 그 밖에 대통령령이 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 소비자의 올바른 선택과 정당한 권리 행사. -/
abbrev choice (consumer awareOfRole properSelection legitimateExercise : Prop) : Prop :=
  consumer → awareOfRole ∧ properSelection ∧ legitimateExercise

/-- 제5조제2항. 지식과 정보 습득 노력. -/
abbrev knowledge (consumer seeksKnowledge seeksInformation : Prop) : Prop :=
  consumer → seeksKnowledge ∧ seeksInformation

/-- 제11조. 광고의 기준 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem11
    (item1 : Prop) -- 용도ㆍ성분ㆍ성능ㆍ규격 또는 원산지 등을 광고하는 때에 허가 또는 공인된 내용만으로 광고를 제한할 필요가 있거나 특정내용을 소비자에게 반드시 알릴 필요가 있는 경우
    (item2 : Prop) -- 소비자가 오해할 우려가 있는 특정용어 또는 특정표현의 사용을 제한할 필요가 있는 경우
    (item3 : Prop) -- 광고의 매체 또는 시간대에 대하여 제한이 필요한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 소비자 불만ㆍ피해의 신속하고 공정한 처리를 위한 조치. -/
abbrev redress (state localGov measuresForPromptAndFairResolution : Prop) : Prop :=
  (state ∨ localGov) → measuresForPromptAndFairResolution

/-- 제19조제1항. 사업자의 위해 방지 조치. -/
abbrev safety (business protectsLife protectsBody protectsProperty : Prop) : Prop :=
  business → protectsLife ∧ protectsBody ∧ protectsProperty

/-- 제19조제2항. 선택 또는 이익을 침해할 우려가 있는 거래조건이나 방법 금지. -/
abbrev terms (business suppliesGoodsOrServices riskyTerms riskyMethod : Prop) : Prop :=
  business ∧ suppliesGoodsOrServices → ¬(riskyTerms ∨ riskyMethod)

/-- 제19조제3항. 사업자의 정보 제공 의무. -/
abbrev information (business goodFaith accuracy : Prop) : Prop :=
  business → goodFaith ∧ accuracy

/-- 제19조제5항. 하자와 채무불이행 등에 따른 구제. -/
abbrev remedy (business defectComplaintOrHarm resolved compensated lossFromDefaultOrSimilar damagesPaid : Prop) : Prop :=
  business → (defectComplaintOrHarm → resolved ∨ compensated) ∧
    (lossFromDefaultOrSimilar → damagesPaid)

/-- 제20조제1항. 안전기준 위반 물품 등의 제조ㆍ수입ㆍ판매ㆍ제공 금지. -/
abbrev safetyStandard (business violatesStandard manufactures importsGoods sells provides : Prop) : Prop :=
  business ∧ violatesStandard → ¬(manufactures ∨ importsGoods ∨ sells ∨ provides)

/-- 제20조의3제3항. 소비자중심경영사업자 지정 심사기관 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem20a3p3
    (item1 : Prop) -- 거짓이나 부정한 방법으로 지정을 받은 경우
    (item2 : Prop) -- 업무정지명령을 위반하여 그 정지기간 중 지정심사업무를 행한 경우
    (item3 : Prop) -- 고의 또는 중대한 과실로 제20조의2제7항에 따른 소비자중심경영사업자 지정의 기준 및 절차를 위반한 경우
    (item4 : Prop) -- 정당한 사유 없이 지정심사업무를 거부한 경우
    (item5 : Prop) -- 파산 또는 폐업한 경우
    (item6 : Prop) -- 그 밖에 휴업 또는 부도 등으로 인하여 지정심사업무를 수행하기 어려운 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조의3제3항. 소비자중심경영사업자 지정 심사기관 등의 수치 요건 ‘1년 이내’. -/
abbrev bound20a3p3 (years : Nat) : Prop := years ≤ 1

/-- 제20조의4제1항. 소비자중심경영사업자 지정의 취소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem20a4p1
    (item1 : Prop) -- 거짓이나 부정한 방법으로 소비자중심경영사업자 지정을 받은 경우
    (item2 : Prop) -- 제20조의2제7항에 따른 소비자중심경영사업자 지정의 기준에 적합하지 아니하게 된 경우
    (item3 : Prop) -- 소비자중심경영사업자 지정을 받은 후에 소비자의 생명ㆍ신체 또는 재산의 보호 등에 관한 법률로서 대통령령으로 정하는 법률을 위반하여 관계 중앙행정기관으로부터 시정명령 등 대통령령으로 정하는 조치를 받은 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조의4제2항. 소비자중심경영사업자 지정의 취소의 수치 요건 ‘3년 이내’. -/
abbrev bound20a4p2 (years : Nat) : Prop := years ≤ 3

/-- 제21조제1항. 기본계획의 수립 등의 주기 중 ‘3년마다’. -/
def intervalYears21p1 : Nat := 3

/-- 제21조제2항. 기본계획의 수립 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems21p2
    (item1 : Prop) -- 소비자정책과 관련된 경제ㆍ사회 환경의 변화
    (item2 : Prop) -- 소비자정책의 기본방향
    (item3 : Prop) -- 다음 각 목의 사항이 포함된 소비자정책의 목표
    (item4 : Prop) -- 소비자정책의 추진과 관련된 재원의 조달방법
    (item5 : Prop) -- 어린이 위해방지를 위한 연령별 안전기준의 작성
    (item6 : Prop) -- 그 밖에 소비자정책의 수립과 추진에 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제24조제1항. 정책위원회의 구성 등의 수치 요건 ‘25명 이내’. -/
abbrev bound24p1 (persons : Nat) : Prop := persons ≤ 25

/-- 제24조제3항. 정책위원회의 구성 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p3
    (item1 : Prop) -- 소비자문제에 관한 학식과 경험이 풍부한 자
    (item2 : Prop) -- 제29조의 규정에 따라 등록한 소비자단체(이하 "등록소비자단체"라 한다) 및 대통령령이 정하는 경제단체에서 추천하는 소비자대표 및 경제계대표
    : Prop :=
  item1 ∨ item2

/-- 제24조제4항. 정책위원회의 구성 등의 임기 연수. -/
def termYears24p4 : Nat := 3

/-- 제24조제6항. 정책위원회의 구성 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p6
    (item1 : Prop) -- 심신장애로 인하여 직무를 수행할 수 없게 된 경우
    (item2 : Prop) -- 직무와 관련된 비위사실이 있는 경우
    (item3 : Prop) -- 직무태만, 품위손상, 그 밖의 사유로 인하여 위원으로 적합하지 아니하다고 인정되는 경우
    (item4 : Prop) -- 위원 스스로 직무를 수행하는 것이 곤란하다고 의사를 밝히는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 소비자단체의 등록 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems29p1
    (item1 : Prop) -- 제28조제1항제2호 및 제5호의 업무를 수행할 것
    (item2 : Prop) -- 물품 및 용역에 대하여 전반적인 소비자문제를 취급할 것
    (item3 : Prop) -- 대통령령이 정하는 설비와 인력을 갖출 것
    (item4 : Prop) -- 「비영리민간단체 지원법」 제2조 각 호의 요건을 모두 갖출 것
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제34조. 정관 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems34
    (item1 : Prop) -- 목적
    (item2 : Prop) -- 명칭
    (item3 : Prop) -- 주된 사무소 및 지부에 관한 사항
    (item4 : Prop) -- 임원 및 직원에 관한 사항
    (item5 : Prop) -- 이사회의 운영에 관한 사항
    (item6 : Prop) -- 제51조의 규정에 따른 소비자안전센터에 관한 사항
    (item7 : Prop) -- 제60조의 규정에 따른 소비자분쟁조정위원회에 관한 사항
    (item8 : Prop) -- 업무에 관한 사항
    (item9 : Prop) -- 재산 및 회계에 관한 사항
    (item10 : Prop) -- 공고에 관한 사항
    (item11 : Prop) -- 정관의 변경에 관한 사항
    (item12 : Prop) -- 내부규정의 제정 및 개정ㆍ폐지에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11
    ∧ item12

/-- 제35조제5항. 업무의 수치 요건 ‘30일 이내’. -/
abbrev bound35p5 (days : Nat) : Prop := days ≤ 30

/-- 제38조제1항. 임원 및 임기의 수치 요건 ‘10인 이내’. -/
abbrev bound38p1 (persons : Nat) : Prop := persons ≤ 10

/-- 제38조제7항. 임원 및 임기의 임기 연수. -/
def termYears38p7 : Nat := 3

/-- 제43조. 벌칙 적용에서 공무원 의제 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem43
    (item1 : Prop) -- 한국소비자원의 임원
    (item2 : Prop) -- 제35조제1항제2호ㆍ제5호의 업무에 종사하는 직원
    (item3 : Prop) -- 제52조제1항ㆍ제2항의 업무에 종사하는 직원
    (item4 : Prop) -- 제60조에 따른 소비자분쟁조정위원회의 위원
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제1항. 결함정보의 보고의무 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem47p1
    (item1 : Prop) -- 제조ㆍ수입ㆍ판매 또는 제공한 물품등에 소비자의 생명ㆍ신체 또는 재산에 위해를 끼치거나 끼칠 우려가 있는 제조ㆍ설계 또는 표시 등의 중대한 결함이 있다는 사실을 알게 된 경우
    (item2 : Prop) -- 제조ㆍ수입ㆍ판매 또는 제공한 물품등과 동일한 물품등에 대하여 외국에서 결함이 발견되어 사업자가 다음 각 목의 어느 하나에 해당하는 조치를 한 경우 또는 외국의 다른 사업자가 해당 조치를 한 사실을 알게 된 경우
    : Prop :=
  item1 ∨ item2

/-- 제52조제5항. 위해정보의 수집 및 처리 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem52p5
    (item1 : Prop) -- 원장이 소비자의 생명ㆍ신체 또는 재산에 긴급하고 현저한 위해를 끼치거나 끼칠 우려가 있어 긴급한 조치가 필요하다고 인정하여 소관 중앙행정기관의 장에게 위해정보를 제출하는 경우
    (item2 : Prop) -- 중앙행정기관의 장이 소관 물품등의 위해로부터 소비자의 생명ㆍ신체 또는 재산상의 안전을 보호하기 위하여 긴급한 조치가 필요하다고 인정하여 원장에게 위해정보의 제출을 요청하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제55조제3항. 피해구제의 신청 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem55p3
    (item1 : Prop) -- 소비자로부터 피해구제의 신청을 받은 날부터 30일이 경과하여도 합의에 이르지 못하는 경우
    (item2 : Prop) -- 한국소비자원에 피해구제의 처리를 의뢰하기로 소비자와 합의한 경우
    (item3 : Prop) -- 그 밖에 한국소비자원의 피해구제의 처리가 필요한 경우로서 대통령령이 정하는 사유에 해당하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조제1항. 처리기간의 수치 요건 ‘30일 이내’. -/
abbrev bound58p1 (days : Nat) : Prop := days ≤ 30

/-- 제58조제2항. 처리기간의 수치 요건 ‘60일 이내’. -/
abbrev bound58p2 (days : Nat) : Prop := days ≤ 60

/-- 제61조제1항. 조정위원회의 구성의 수치 요건 ‘150명 이내’. -/
abbrev bound61p1 (persons : Nat) : Prop := persons ≤ 150

/-- 제61조제2항. 조정위원회의 구성 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem61p2
    (item1 : Prop) -- 대학이나 공인된 연구기관에서 부교수 이상 또는 이에 상당하는 직에 있거나 있었던 자로서 소비자권익 관련분야를 전공한 자
    (item2 : Prop) -- 4급 이상의 공무원 또는 이에 상당하는 공공기관의 직에 있거나 있었던 자로서 소비자권익과 관련된 업무에 실무경험이 있는 자
    (item3 : Prop) -- 판사ㆍ검사 또는 변호사의 자격이 있는 자
    (item4 : Prop) -- 소비자단체의 임원의 직에 있거나 있었던 자
    (item5 : Prop) -- 사업자 또는 사업자단체의 임원의 직에 있거나 있었던 자
    (item6 : Prop) -- 그 밖에 소비자권익과 관련된 업무에 관한 학식과 경험이 풍부한 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제61조제5항. 조정위원회의 구성의 임기 연수. -/
def termYears61p5 : Nat := 3

/-- 제62조. 위원의 신분보장 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem62
    (item1 : Prop) -- 자격정지 이상의 형을 선고받은 경우
    (item2 : Prop) -- 신체상ㆍ정신상 또는 그 밖의 사유로 직무를 수행할 수 없는 경우
    : Prop :=
  item1 ∨ item2

/-- 제63조제3항. 조정위원회의 회의의 수치 요건 ‘1명 이상’. -/
abbrev bound63p3 (persons : Nat) : Prop := persons ≥ 1

/-- 제63조의3제1항. 단독조정 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem63a3p1
    (item1 : Prop) -- 소비자분쟁의 사실관계 및 법률관계 등에 대하여 당사자 간에 큰 이견이 없는 경우
    (item2 : Prop) -- 소비자분쟁의 사실관계 및 쟁점이 간단한 경우
    (item3 : Prop) -- 당사자 모두가 합의의사를 명백히 밝힌 경우
    (item4 : Prop) -- 그 밖에 제1호부터 제3호까지에 준하는 경우로서 대통령령으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제1항. 위원의 제척ㆍ기피ㆍ회피 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem64p1
    (item1 : Prop) -- 위원 또는 그 배우자나 배우자이었던 자가 그 사건의 당사자가 되거나 그 사건에 관하여 공동의 권리자 또는 의무자의 관계에 있는 경우
    (item2 : Prop) -- 위원이 그 사건의 당사자와 친족관계에 있거나 있었던 경우
    (item3 : Prop) -- 위원이 그 사건에 관하여 증언이나 감정을 한 경우
    (item4 : Prop) -- 위원이 그 사건에 관하여 당사자의 대리인으로서 관여하거나 관여하였던 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제1항. 분쟁조정 신청 요건과 신청권자. -/
abbrev mediation (unresolvedBeforeBody failedRecommendedSettlement party bodyHead associationHead mayApply : Prop) : Prop :=
  (unresolvedBeforeBody ∨ failedRecommendedSettlement) ∧
    (party ∨ bodyHead ∨ associationHead) → mayApply

/-- 제66조제1항. 분쟁조정의 기간의 수치 요건 ‘30일 이내’. -/
abbrev bound66p1 (days : Nat) : Prop := days ≤ 30

/-- 제66조제2항. 분쟁조정의 기간의 수치 요건 ‘30일 이내’. -/
abbrev bound66p2 (days : Nat) : Prop := days ≤ 30

/-- 제67조제1항. 분쟁조정 완료에 따른 통지. -/
abbrev notice (finished notifiedParties withoutDelay : Prop) : Prop :=
  finished → notifiedParties ∧ withoutDelay

/-- 제67조제2항. 통지를 받은 뒤 의사표시 기한. -/
abbrev responsePeriod (daysFromReceipt : Nat) : Prop := daysFromReceipt ≤ 15

/-- 제67조제2항. 기간 내 의사표시가 없을 때의 수락 간주. -/
abbrev deemedAcceptance (receivedNotice periodElapsed respondedWithinPeriod deemedAccepted : Prop) : Prop :=
  receivedNotice ∧ periodElapsed ∧ ¬respondedWithinPeriod → deemedAccepted

/-- 제67조제3항. 조정조서 작성 및 당사자의 기명날인ㆍ서명 생략. -/
abbrev record (accepted deemedAccepted recorded chairSignedOrSealed partiesSignedOrSealed : Prop) : Prop :=
  (accepted ∨ deemedAccepted) → recorded ∧ chairSignedOrSealed ∧
    (deemedAccepted ∨ partiesSignedOrSealed)

/-- 제67조제4항. 재판상 화해와 동일한 효력. -/
abbrev settlement (accepted deemedAccepted effectOfJudicialSettlement : Prop) : Prop :=
  (accepted ∨ deemedAccepted) → effectOfJudicialSettlement

/-- 제68조제2항. 분쟁조정의 특례 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem68p2
    (item1 : Prop) -- 제1항의 요건을 갖추지 못한 사건
    (item2 : Prop) -- 기존의 집단분쟁조정결정이 있는 사건으로서 개시의결을 반복할 필요가 없다고 인정되는 사건
    (item3 : Prop) -- 신청인의 신청내용이 이유가 없다고 명백하게 인정되는 사건
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제2항. 분쟁조정의 특례의 수치 요건 ‘60일 이내’. -/
abbrev bound68p2 (days : Nat) : Prop := days ≤ 60

/-- 제68조제3항. 분쟁조정의 특례 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem68p3
    (item1 : Prop) -- 피해의 원인규명에 시험, 검사 또는 조사가 필요한 사건
    (item2 : Prop) -- 피해의 원인규명을 위하여 제68조의2에 따른 대표당사자가 집단분쟁조정 절차개시 결정의 보류를 신청하는 사건
    : Prop :=
  item1 ∨ item2

/-- 제68조제7항. 분쟁조정의 특례의 수치 요건 ‘30일 이내’. -/
abbrev bound68p7 (days : Nat) : Prop := days ≤ 30

/-- 제68조의2제1항. 대표당사자의 선임 등의 수치 요건 ‘3명 이하’. -/
abbrev bound68a2p1 (persons : Nat) : Prop := persons ≤ 3

/-- 제68조의3제1항. 시효의 중단 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem68a3p1
    (item1 : Prop) -- 당사자가 분쟁조정 또는 집단분쟁조정의 내용을 수락하거나 수락한 것으로 보는 경우
    (item2 : Prop) -- 당사자의 일방 또는 쌍방이 분쟁조정 또는 집단분쟁조정의 내용을 수락하지 아니한 경우
    : Prop :=
  item1 ∨ item2

/-- 제68조의3제1항. 시효의 중단의 수치 요건 ‘1개월 이내’. -/
abbrev bound68a3p1 (months : Nat) : Prop := months ≤ 1

/-- 제68조의5제1항. 소송지원 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem68a5p1
    (item1 : Prop) -- 사업자가 제67조제1항에 따라 통지받은 분쟁조정의 내용을 수락하지 아니한 사건
    (item2 : Prop) -- 사업자가 법원에 소를 제기하여 제59조제2항에 따라 피해구제절차가 중지된 사건 또는 제65조제5항에 따라 분쟁조정절차가 중지된 사건
    : Prop :=
  item1 ∨ item2

/-- 제70조. 단체소송의 대상등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem70
    (item1 : Prop) -- 제29조의 규정에 따라 공정거래위원회에 등록한 소비자단체로서 다음 각 목의 요건을 모두 갖춘 단체
    (item2 : Prop) -- 제33조에 따라 설립된 한국소비자원
    (item3 : Prop) -- 「상공회의소법」에 따른 대한상공회의소, 「중소기업협동조합법」에 따른 중소기업협동조합중앙회 및 전국 단위의 경제단체로서 대통령령이 정하는 단체
    (item4 : Prop) -- 「비영리민간단체 지원법」 제2조의 규정에 따른 비영리민간단체로서 다음 각 목의 요건을 모두 갖춘 단체
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제74조제1항. 소송허가요건 등 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems74p1
    (item1 : Prop) -- 물품등의 사용으로 인하여 소비자의 생명ㆍ신체 또는 재산에 피해가 발생하거나 발생할 우려가 있는 등 다수 소비자의 권익보호 및 피해예방을 위한 공익상의 필요가 있을 것
    (item2 : Prop) -- 제73조의 규정에 따른 소송허가신청서의 기재사항에 흠결이 없을 것
    (item3 : Prop) -- 소제기단체가 사업자에게 소비자권익 침해행위를 금지ㆍ중지할 것을 서면으로 요청한 후 14일이 경과하였을 것
    : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제75조. 확정판결의 효력 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem75
    (item1 : Prop) -- 판결이 확정된 후 그 사안과 관련하여 국가 또는 지방자치단체가 설립한 기관에 의하여 새로운 연구결과나 증거가 나타난 경우
    (item2 : Prop) -- 기각판결이 원고의 고의로 인한 것임이 밝혀진 경우
    : Prop :=
  item1 ∨ item2

/-- 제77조제1항. 검사ㆍ시료수거와 자료제출 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem77p1
    (item1 : Prop) -- 제8조제2항의 규정에 따라 국가가 정한 기준을 사업자가 준수하는지 여부를 시험ㆍ검사 또는 조사하기 위하여 필요한 경우
    (item2 : Prop) -- 제13조의 규정에 따라 소비자에게 정보제공을 하기 위하여 필요한 경우
    (item3 : Prop) -- 제16조제1항의 규정에 따라 소비자의 불만 및 피해를 처리하기 위하여 필요한 경우
    (item4 : Prop) -- 이 법의 위반 여부를 확인하기 위하여 필요한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제83조제2항. 권한의 위임ㆍ위탁 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem83p2
    (item1 : Prop) -- 제17조제2항의 규정에 따라 한국소비자원에 시험ㆍ검사 또는 조사를 의뢰하는 경우
    (item2 : Prop) -- 제55조제1항 내지 제3항의 규정에 따라 한국소비자원에 신청 또는 의뢰된 피해구제사건을 처리함에 있어서 사실확인을 위하여 필요하다고 인정되는 경우
    (item3 : Prop) -- 원장이 제35조제1항제2호 및 제52조제2항제1호부터 제3호까지의 조치를 하기 위하여 필요하다고 요청하는 경우
    (item4 : Prop) -- 제81조제1항에 따라 한국소비자원에 조사를 의뢰하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제84조제1항. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem84p1
    (item1 : Prop) -- 제50조 또는 제80조의 규정에 따른 명령을 위반한 자
    (item2 : Prop) -- 제77조제5항(제83조제3항의 규정에 따라 준용되는 경우를 포함한다)의 규정을 위반하여 검사 등으로 알게 된 내용을 이 법의 시행을 위한 목적이 아닌 용도로 사용한 자
    (item3 : Prop) -- 제78조제5항의 규정을 위반하여 제공된 자료 및 정보를 사용목적이 아닌 용도 또는 사용절차가 아닌 방법으로 사용한 자
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조제1항. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound84p1 (years : Nat) : Prop := years ≤ 3

/-- 제84조제2항. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound84p2 (years : Nat) : Prop := years ≤ 1

/-- 제86조제1항. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem86p1
    (item1 : Prop) -- 제20조의 규정을 위반한 자
    (item2 : Prop) -- 제37조의 규정을 위반하여 동일 또는 유사명칭을 사용한 자
    (item3 : Prop) -- 제47조제1항의 규정을 위반하여 보고의무를 이행하지 아니하거나 거짓으로 이행한 자
    (item4 : Prop) -- 제77조제1항 또는 제3항의 규정에 따른 검사ㆍ시료수거ㆍ출입을 거부ㆍ방해ㆍ기피한 자, 업무에 관한 보고를 하지 아니하거나 거짓으로 보고한 자 또는 관계 물품ㆍ서류 등을 제출하지 아니하거나 거짓으로 제출한 자
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.Consumers
