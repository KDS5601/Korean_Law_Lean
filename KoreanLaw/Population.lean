import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인구전략기본법 -/

namespace KoreanLaw.Population

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«저출생» : LegalTerm .population :=
  ⟨"저출생", "제3조제1호", "\"저출생\"이란 일정한 기간에 태어난 사람의 수가 현저히 적은 현상을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«고령화» : LegalTerm .population :=
  ⟨"고령화", "제3조제2호", "\"고령화\"란 전체인구에서 노인의 인구비율이 증가하는 현상을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«인구위기» : LegalTerm .population :=
  ⟨"인구위기", "제3조제3호", "\"인구위기\"란 저출생, 고령화 및 인구의 국가 간 이동 등에 따른 인구구조 변화(인구의 총량 및 구성이 변화하는 것을 말한다. 이하 같다)로 인한 성장 잠재력의 감소, 복지제도의 안정성 저하, 지역별ㆍ업종별 인력의 불균형, 학령기 인구 및 병역 자원의 감소, 지역소멸 위기 등 국가 및 지방자치단체의 지속가능성에 심각한 위기를 초래하거나 초래할 것이 예상되어 국가 및 지방자치단체가 긴급하게 대처할 필요가 있는 상황을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«인구전략» : LegalTerm .population :=
  ⟨"인구전략", "제3조제4호", "\"인구전략\"이란 인구위기에 대응하거나 인구구조 변화 과정에서 경제 성장과 삶의 질 향상을 위하여 미래를 기획하는 전략을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«인구정책» : LegalTerm .population :=
  ⟨"인구정책", "제3조제5호", "\"인구정책\"이란 저출생, 고령화 및 인구의 국가 간 이동 등에 따른 인구의 구조와 규모를 분석하고 인구의 변동을 예측하여 인구구조 변화의 사회적ㆍ경제적인 영향과 파급효과에 대응하며 미래를 기획하는 전략을 수립ㆍ시행하는 정책을 말한다."⟩

/-- 제36조제1항. 설치 선언. -/
def «설치».«인구전략위원회» : Institution .population :=
  ⟨"인구전략위원회", "제36조제1항", .required, "인구정책에 관한 중요사항을 심의하기 위하여 대통령 소속으로 인구전략위원회를 둔다."⟩

/-- 제36조제6항. 설치 선언. -/
def «설치».«전문위원회» : Institution .population :=
  ⟨"전문위원회", "제36조제6항", .optional, "인구전략위원회는 소관 사무를 전문적으로 수행하기 위하여 분야별 전문위원회를 둘 수 있다."⟩

/-- 제38조. 설치 선언. -/
def «설치».«시ㆍ도 인구전략위원회» : Institution .population :=
  ⟨"시ㆍ도 인구전략위원회", "제38조", .qualified, "특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 \"시ㆍ도\"라 한다)는 조례로 정하는 바에 따라 시ㆍ도의 인구정책에 관한 중요사항을 심의ㆍ조정하기 위하여 시ㆍ도 인구전략위원회(이하 \"시ㆍ도위원회\"라 한다)를 둘 수 있다. 다만, 시ㆍ도위원회의 기능을 담당하기에 적합한 다른 위원회가 있는 경우에는 해당 지방자치단체의 조례로 정하는 바에 따라 그 위원회가 시ㆍ도위원회의 기능을 대신하거나 시ㆍ도위원회의 기능을 포함하여 운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가 및 지방자치단체의 책무. -/
abbrev policy (state nationalPolicyAdopted nationalPolicyImplemented localGov fitsNationalPolicy fitsLocalConditions localPolicyAdopted localPolicyImplemented : Prop) : Prop :=
  (state → nationalPolicyAdopted ∧ nationalPolicyImplemented) ∧ (localGov → fitsNationalPolicy ∧ fitsLocalConditions ∧ localPolicyAdopted ∧ localPolicyImplemented)

/-- 제32조제1항. 인구전략 기본계획 중 수치 기준 ‘5년마다’. -/
abbrev bound32p1 (years : Nat) : Prop := years = 5

/-- 제32조제3항. 인구전략 기본계획 중 각 호의 결합(모두). -/
abbrev items32p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12

/-- 제33조제3항. 연도별 시행계획 등 중 주기 ‘매년’. -/
def intervalYears33p3 : Nat := 1

/-- 제33조제4항. 연도별 시행계획 등 중 주기 ‘매년’. -/
def intervalYears33p4 : Nat := 1

/-- 제36조제3항. 인구전략위원회 중 수치 기준 ‘40명 이내’. -/
abbrev bound36p3 (people : Nat) : Prop := people ≤ 40

/-- 제41조제1항. 인구정책에 대한 조사ㆍ분석ㆍ평가 중 주기 ‘매년’. -/
def intervalYears41p1 : Nat := 1

/-- 제42조제4항. 전문기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev items42p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Population
