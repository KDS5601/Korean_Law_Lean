import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산림기본법 -/

namespace KoreanLaw.Forestry

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«지속가능한 산림경영» : LegalTerm .forestry :=
  ⟨"지속가능한 산림경영", "제3조제1호", "\"지속가능한 산림경영\"이란 산림의 생태적 건전성과 산림자원의 장기적인 유지ㆍ증진을 통하여 현재 세대뿐만 아니라 미래 세대의 사회적ㆍ경제적ㆍ생태적ㆍ문화적 및 정신적으로 다양한 산림수요를 충족하게 할 수 있도록 산림을 보호하고 경영하는 것을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«산촌» : LegalTerm .forestry :=
  ⟨"산촌", "제3조제2호", "\"산촌\"이란 산림면적의 비율이 현저히 높고 인구밀도가 낮은 지역으로서 대통령령으로 정하는 지역을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«산림복지» : LegalTerm .forestry :=
  ⟨"산림복지", "제3조제3호", "\"산림복지\"란 국민에게 산림을 기반으로 산림문화ㆍ휴양, 산림교육 및 치유 등의 서비스를 창출ㆍ제공함으로써 국민의 복리 증진에 기여하기 위한 경제적ㆍ사회적ㆍ정서적 지원을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«탄소흡수원» : LegalTerm .forestry :=
  ⟨"탄소흡수원", "제3조제4호", "\"탄소흡수원\"이란 「탄소흡수원 유지 및 증진에 관한 법률」 제2조제10호에 따른 탄소흡수원을 말한다."⟩

/-- 제11조의2제1항. 설치 선언. -/
def «설치».«산림정책협의회» : Institution .forestry :=
  ⟨"산림정책협의회", "제11조의2제1항", .optional, "산림청장은 다음 각 호의 사항에 관한 의견을 듣기 위하여 필요한 경우 산림청에 산림정책협의회를 구성ㆍ운영할 수 있다.\n1. 제11조제1항 후단에 따른 산림기본계획의 수립에 관한 사항\n2. 제11조제3항 후단에 따른 산림기본계획의 변경에 관한 사항\n3. 제11조제5항 후단에 따른 산림기본계획 및 지역산림계획의 추진실적 평가에 관한 사항\n4. 그 밖에 산림의 보전과 이용에 관한 사항으로서 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 산림의 합리적 보전 및 이용. -/
abbrev balance (state localGov pursuingForestPolicyOrProject effortToBalanceConservationAndUse : Prop) : Prop :=
  (state ∨ localGov) ∧ pursuingForestPolicyOrProject → effortToBalanceConservationAndUse

/-- 제7조. 임업의 육성. -/
abbrev livelihoods (state localGov competitivenessEffort incomeImprovementEffort : Prop) : Prop :=
  (state ∨ localGov) → competitivenessEffort ∧ incomeImprovementEffort

/-- 제11조제3항. 산림기본계획의 수립ㆍ시행 중 수치 기준 ‘20년마다’. -/
abbrev bound11p3 (years : Nat) : Prop := years = 20

/-- 제12조. 산림과 임업동향에 관한 연차보고 중 주기 ‘매년’. -/
def intervalYears12 : Nat := 1

end KoreanLaw.Forestry
