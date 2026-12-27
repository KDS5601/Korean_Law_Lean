import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 청년기본법 -/

namespace KoreanLaw.YoungAdults

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«청년» : LegalTerm .youngAdults :=
  ⟨"청년", "제3조제1호", "\"청년\"이란 19세 이상 34세 이하인 사람을 말한다. 다만, 다른 법령과 조례에서 청년에 대한 연령을 다르게 적용하는 경우에는 그에 따를 수 있다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«청년발전» : LegalTerm .youngAdults :=
  ⟨"청년발전", "제3조제2호", "\"청년발전\"이란 청년의 권리보호 및 신장, 정책결정과정 참여확대, 고용촉진, 능력개발, 복지향상 등을 통하여 정치ㆍ경제ㆍ사회ㆍ문화의 모든 영역에서 청년의 삶의 질을 향상시키는 것을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«청년지원» : LegalTerm .youngAdults :=
  ⟨"청년지원", "제3조제3호", "\"청년지원\"이란 청년발전을 위하여 청년에게 제공되는 사회적ㆍ경제적 지원을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«청년정책» : LegalTerm .youngAdults :=
  ⟨"청년정책", "제3조제4호", "\"청년정책\"이란 청년발전을 주된 목표로 하는 것으로서 국가 또는 지방자치단체가 시행하는 정책을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«취약계층 청년» : LegalTerm .youngAdults :=
  ⟨"취약계층 청년", "제3조제5호", "\"취약계층 청년\"이란 고용ㆍ교육ㆍ복지 등의 분야에서 어려움을 겪는 청년을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«청년단체» : LegalTerm .youngAdults :=
  ⟨"청년단체", "제3조제6호", "\"청년단체\"란 청년발전, 청년지원 또는 청년 참여 촉진을 주된 목적으로 설립된 법인이나 단체를 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«청년시설» : LegalTerm .youngAdults :=
  ⟨"청년시설", "제3조제7호", "\"청년시설\"이란 청년발전, 청년지원 또는 청년 참여 촉진을 위하여 제공되는 시설(청년지원을 위하여 운영되는 기관을 포함한다)을 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«청년정책조정위원회» : Institution .youngAdults :=
  ⟨"청년정책조정위원회", "제13조제1항", .required, "청년정책에 관한 주요 사항을 심의ㆍ조정하기 위하여 국무총리 소속으로 청년정책조정위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다."⟩

/-- 제13조제7항. 설치 선언. -/
def «설치».«실무위원회» : Institution .youngAdults :=
  ⟨"실무위원회", "제13조제7항", .required, "위원회를 효율적으로 운영하고 위원회의 심의사항을 전문적으로 검토하기 위하여 위원회에 실무위원회를 두며, 실무위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제13조제7항. 설치 선언. -/
def «설치».«전문위원회» : Institution .youngAdults :=
  ⟨"전문위원회", "제13조제7항", .optional, "위원회를 효율적으로 운영하고 위원회의 심의사항을 전문적으로 검토하기 위하여 위원회에 실무위원회를 두며, 실무위원회에 분야별 전문위원회를 둘 수 있다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«지방청년정책조정위원회» : Institution .youngAdults :=
  ⟨"지방청년정책조정위원회", "제14조제1항", .required, "시ㆍ도지사는 관할 지역의 청년정책에 관한 주요사항을 심의ㆍ조정하기 위하여 지방청년정책조정위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1호. 청년의 기본 연령 범위와 다른 법령ㆍ조례의 기준을 따를 수 있는 경우. -/
abbrev ageRule (age : Nat) (differentRule meetsOtherRule : Prop) : Prop :=
  (19 ≤ age ∧ age ≤ 34) ∨ (differentRule ∧ meetsOtherRule)

/-- 제4조제1항. 국가와 지방자치단체의 책무. -/
abbrev measures (state localGov legalMeasures institutionalMeasures implemented : Prop) : Prop :=
  (state ∨ localGov) → legalMeasures ∧ institutionalMeasures ∧ implemented

/-- 제8조제1항. 청년정책 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound8p1 (years : Nat) : Prop := years = 5

/-- 제8조제2항. 청년정책 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items8p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제9조제1항. 연도별 시행계획의 수립ㆍ시행 등 중 주기 ‘매년’. -/
def intervalYears9p1 : Nat := 1

/-- 제9조제2항. 연도별 시행계획의 수립ㆍ시행 등 중 주기 ‘매년’. -/
def intervalYears9p2 : Nat := 1

/-- 제13조제3항. 청년정책조정위원회 중 수치 기준 ‘40명 이내’. -/
abbrev bound13p3 (people : Nat) : Prop := people ≤ 40

/-- 제24조의4제4항. 청년지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev items24s4p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제2항. 국회 보고 중 주기 ‘매년’. -/
def intervalYears27p2 : Nat := 1

end KoreanLaw.YoungAdults
