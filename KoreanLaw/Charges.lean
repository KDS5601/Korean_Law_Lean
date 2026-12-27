import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부담금관리 기본법 -/

namespace KoreanLaw.Charges

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«부담금» : LegalTerm .charges :=
  ⟨"부담금", "제2조", "이 법에서 \"부담금\"이란 중앙행정기관의 장, 지방자치단체의 장, 행정권한을 위탁받은 공공단체 또는 법인의 장 등 법률에 따라 금전적 부담의 부과권한을 부여받은 자(이하 \"부과권자\"라 한다)가 분담금, 부과금, 기여금, 그 밖의 명칭에도 불구하고 재화 또는 용역의 제공과 관계없이 특정 공익사업과 관련하여 법률에서 정하는 바에 따라 부과하는 조세 외의 금전지급의무(특정한 의무이행을 담보하기 위한 예치금 또는 보증금의 성격을 가진 것은 제외한다)를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«부담금운용심의위원회» : Institution .charges :=
  ⟨"부담금운용심의위원회", "제9조제1항", .required, "부담금에 관한 주요정책과 그 운용방향 등을 심의하기 위하여 기획예산처장관 소속으로 부담금운용심의위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 부담금 설치의 제한. -/
abbrev statutoryBasis (chargeEstablished basedOnListedAct : Prop) : Prop :=
  chargeEstablished → basedOnListedAct

/-- 제5조제4항. 부담금 부과의 원칙 중 각 호의 결합(어느 하나). -/
abbrev items5p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의3제1항. 가산금 등. -/
abbrev surcharge (liable deadlineMissed mayAssessAndCollectUnderLaw : Prop) : Prop :=
  liable ∧ deadlineMissed → mayAssessAndCollectUnderLaw

/-- 제6조의2제1항. 부담금운용종합계획서의 국회제출 등 중 주기 ‘매년’. -/
def intervalYears6s2p1 : Nat := 1

/-- 제6조의2제2항. 부담금운용종합계획서의 국회제출 등 중 주기 ‘매년’. -/
def intervalYears6s2p2 : Nat := 1

/-- 제7조제1항. 부담금운용종합보고서의 국회제출 등 중 주기 ‘매년’. -/
def intervalYears7p1 : Nat := 1

/-- 제8조제1항. 부담금운용의 평가 중 수치 기준 ‘3년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 3

end KoreanLaw.Charges
