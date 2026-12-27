import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 여성폭력방지기본법 -/

namespace KoreanLaw.ViolencePrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«여성폭력» : LegalTerm .violencePrevention :=
  ⟨"여성폭력", "제3조제1호", "“여성폭력”이란 성별에 기반한 여성에 대한 폭력으로 신체적ㆍ정신적 안녕과 안전할 수 있는 권리 등을 침해하는 행위로서 관계 법률에서 정하는 바에 따른 가정폭력, 성폭력, 성매매, 성희롱, 지속적 괴롭힘 행위와 그 밖에 친밀한 관계에 의한 폭력, 정보통신망을 이용한 폭력 등을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«여성폭력 피해자» : LegalTerm .violencePrevention :=
  ⟨"여성폭력 피해자", "제3조제2호", "“여성폭력 피해자”란 여성폭력 피해를 입은 사람과 그 배우자(사실상의 혼인관계를 포함한다), 직계친족 및 형제자매를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«2차 피해» : LegalTerm .violencePrevention :=
  ⟨"2차 피해", "제3조제3호", "“2차 피해”란 여성폭력 피해자(이하 “피해자”라 한다)가 다음 각 목의 어느 하나에 해당하는 피해를 입는 것을 말한다.\n가. 수사ㆍ재판ㆍ보호ㆍ진료ㆍ언론보도 등 여성폭력 사건처리 및 회복의 전 과정에서 입는 정신적ㆍ신체적ㆍ경제적 피해\n나. 집단 따돌림, 폭행 또는 폭언, 그 밖에 정신적ㆍ신체적 손상을 가져오는 행위로 인한 피해(정보통신망을 이용한 행위로 인한 피해를 포함한다)\n다. 사용자(사업주 또는 사업경영담당자, 그 밖에 사업주를 위하여 근로자에 관한 사항에 대한 업무를 수행하는 자를 말한다)로부터 폭력 피해 신고 등을 이유로 입은 다음 어느 하나에 해당하는 불이익조치\n1) 파면, 해임, 해고, 그 밖에 신분상실에 해당하는 신분상의 불이익조치\n2) 징계, 정직, 감봉, 강등, 승진 제한, 그 밖에 부당한 인사조치\n3) 전보, 전근, 직무 미부여, 직무 재배치, 그 밖에 본인의 의사에 반하는 인사조치\n4) 성과평가 또는 동료평가 등에서의 차별과 그에 따른 임금 또는 상여금 등의 차별 지급\n5) 교육 또는 훈련 등 자기계발 기회의 취소, 예산 또는 인력 등 가용자원의 제한 또는 제거, 보안정보 또는 비밀정보 사용의 정지 또는 취급 자격의 취소, 그 밖에 근무조건 등에 부정적 영향을 미치는 차별 또는 조치\n6) 주의 대상자 명단 작성 또는 그 명단의 공개, 집단 따돌림, 폭행 또는 폭언, 그 밖에 정신적ㆍ신체적 손상을 가져오는 행위\n7) 직무에 대한 부당한 감사 또는 조사나 그 결과의 공개\n8) 인허가 등의 취소, 그 밖에 행정적 불이익을 주는 행위\n9) 물품계약 또는 용역계약의 해지, 그 밖에 경제적 불이익을 주는 조치"⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«여성폭력방지위원회» : Institution .violencePrevention :=
  ⟨"여성폭력방지위원회", "제10조제1항", .required, "여성폭력방지정책에 관한 중요사항을 심의ㆍ조정하기 위하여 성평등가족부에 여성폭력방지위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조제6항. 설치 선언. -/
def «설치».«실무위원회» : Institution .violencePrevention :=
  ⟨"실무위원회", "제10조제6항", .required, "위원회에서 심의ㆍ조정할 사항을 미리 검토하거나 위임된 사항을 처리하는 등 위원회의 운영을 지원하기 위하여 실무위원회를 둔다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«지방여성폭력방지위원회» : Institution .violencePrevention :=
  ⟨"지방여성폭력방지위원회", "제11조제1항", .required, "여성폭력방지에 관한 지방자치단체의 주요 시책을 심의하기 위하여 시ㆍ도지사 소속으로 지방여성폭력방지위원회(이하 “지방위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 국가와 지방자치단체의 책무. -/
abbrev prevention (state localGov comprehensiveMeasures adopted implemented : Prop) : Prop :=
  (state ∨ localGov) → comprehensiveMeasures ∧ adopted ∧ implemented

/-- 제5조제1항. 권리와 의무. -/
abbrev freedom (person rightToSafety rightToFreedomFromViolence : Prop) : Prop :=
  person → rightToSafety ∧ rightToFreedomFromViolence

/-- 제7조제1항. 여성폭력방지정책 기본계획의 수립 등 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 여성폭력방지정책 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제8조제1항. 연도별 시행계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears8p1 : Nat := 1

/-- 제8조제2항. 연도별 시행계획의 수립 등 중 주기 ‘매년’. -/
def intervalYears8p2 : Nat := 1

/-- 제10조제3항. 여성폭력방지위원회 중 수치 기준 ‘30명 이내’. -/
abbrev bound10p3 (people : Nat) : Prop := people ≤ 30

/-- 제12조제2항. 실태조사 중 수치 기준 ‘3년마다’. -/
abbrev bound12p2 (years : Nat) : Prop := years = 3

end KoreanLaw.ViolencePrevention
