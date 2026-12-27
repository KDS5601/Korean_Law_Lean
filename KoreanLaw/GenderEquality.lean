import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 양성평등기본법 -/

namespace KoreanLaw.GenderEquality

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«양성평등» : LegalTerm .genderEquality :=
  ⟨"양성평등", "제3조제1호", "\"양성평등\"이란 성별에 따른 차별, 편견, 비하 및 폭력 없이 인권을 동등하게 보장받고 모든 영역에 동등하게 참여하고 대우받는 것을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«성희롱» : LegalTerm .genderEquality :=
  ⟨"성희롱", "제3조제2호", "\"성희롱\"이란 업무, 고용, 그 밖의 관계에서 국가기관ㆍ지방자치단체 또는 대통령령으로 정하는 공공단체(이하 \"국가기관등\"이라 한다)의 종사자, 사용자 또는 근로자가 다음 각 목의 어느 하나에 해당하는 행위를 하는 경우를 말한다.\n가. 지위를 이용하거나 업무 등과 관련하여 성적 언동 또는 성적 요구 등으로 상대방에게 성적 굴욕감이나 혐오감을 느끼게 하는 행위\n나. 상대방이 성적 언동 또는 성적 요구에 따르지 아니한다는 이유로 불이익을 주거나 그에 따르는 것을 조건으로 이익 공여의 의사표시를 하는 행위"⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .genderEquality :=
  ⟨"사용자", "제3조제3호", "\"사용자\"란 사업주 또는 사업경영담당자, 그 밖에 사업주를 위하여 근로자에 관한 사항에 대한 업무를 수행하는 자를 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«양성평등위원회_제11조제1항» : Institution .genderEquality :=
  ⟨"양성평등위원회", "제11조제1항", .required, "양성평등정책에 관한 중요사항을 심의ㆍ조정하기 위하여 국무총리 소속으로 양성평등위원회(이하 이 조에서 \"위원회\"라 한다)를 둔다."⟩

/-- 제11조의2. 설치 선언. -/
def «설치».«양성평등위원회_제11조의2» : Institution .genderEquality :=
  ⟨"양성평등위원회", "제11조의2", .qualified, "특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 \"시ㆍ도\"라 한다)는 조례로 정하는 바에 따라 시ㆍ도의 양성평등정책에 관한 중요사항을 심의ㆍ조정하기 위하여 양성평등위원회(이하 \"시ㆍ도위원회\"라 한다)를 둘 수 있다. 다만, 시ㆍ도위원회의 기능을 담당하기에 적합한 다른 위원회가 있는 경우에는 해당 지방자치단체의 조례로 정하는 바에 따라 그 위원회가 시ㆍ도위원회의 기능을 대신하거나 시ㆍ도위원회의 기능을 포함하여 운영할 수 있다."⟩

/-- 제12조제1항. 설치 선언. -/
def «설치».«양성평등실무위원회» : Institution .genderEquality :=
  ⟨"양성평등실무위원회", "제12조제1항", .required, "제11조제2항 각 호의 사항을 미리 검토하고 양성평등위원회가 위임한 사항을 처리하기 위하여 양성평등위원회에 성평등가족부차관을 위원장으로 하는 양성평등실무위원회(이하 \"실무위원회\"라 한다)를 둔다."⟩

/-- 제12조제2항. 설치 선언. -/
def «설치».«분과위원회» : Institution .genderEquality :=
  ⟨"분과위원회", "제12조제2항", .optional, "양성평등위원회의 소관 사항을 전문적으로 검토하기 위하여 분과위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제1항. 양성평등정책 기본계획의 수립의 주기 중 ‘5년마다’. -/
def intervalYears7p1 : Nat := 5

/-- 제7조제2항. 양성평등정책 기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems7p2
    (item1 : Prop) -- 양성평등정책의 기본 목표와 추진방향
    (item2 : Prop) -- 양성평등정책의 추진과제와 추진방법
    (item3 : Prop) -- 양성평등정책 추진과 관련한 재원의 조달 및 운용 방안
    (item4 : Prop) -- 그 밖에 양성평등정책을 위하여 필요하다고 대통령령으로 정하는 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제1항. 연도별 시행계획. -/
abbrev annualPlan (basedOnMasterPlan prepared implemented : Prop) : Prop :=
  basedOnMasterPlan ∧ prepared ∧ implemented

/-- 제10조제1항. 양성평등 실태조사 등의 주기 중 ‘5년마다’. -/
def intervalYears10p1 : Nat := 5

/-- 제11조제3항. 양성평등위원회의 구성. -/
abbrev commission (members chairs viceChairs : Nat) : Prop :=
  chairs = 1 ∧ viceChairs = 1 ∧ 2 ≤ members ∧ members ≤ 30

/-- 제21조제2항. 위촉직 위원의 특정 성별 비율 상한 원칙. -/
abbrev genderLimit (appointed ofOneGender : Nat) : Prop :=
  ofOneGender ≤ appointed ∧ 10 * ofOneGender ≤ 6 * appointed

/-- 제31조제5항. 성희롱 예방교육 등 방지조치 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31p5
    (item1 : Prop) -- 국가기관등에서 성희롱 사건을 은폐한 사실
    (item2 : Prop) -- 성희롱에 관한 국가기관등의 고충처리 또는 구제과정 등에서 피해자의 학습권ㆍ근로권 등에 대한 추가적인 피해가 발생한 사실
    : Prop :=
  item1 ∨ item2

/-- 제31조의2제1항. 성희롱 사건 발생 시 조치의 수치 요건 ‘3개월 이내’. -/
abbrev bound31a2p1 (months : Nat) : Prop := months ≤ 3

/-- 제31조의2제4항. 성희롱 사건 발생 시 조치 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem31a2p4
    (item1 : Prop) -- 파면, 해임, 해고, 그 밖에 신분상실에 해당하는 불이익조치
    (item2 : Prop) -- 징계, 정직, 감봉, 강등, 승진 제한, 그 밖의 부당한 인사조치
    (item3 : Prop) -- 전보, 전근, 직무 미부여, 직무 재배치, 그 밖에 본인의 의사에 반하는 인사조치
    (item4 : Prop) -- 성과평가 또는 동료평가 등에서의 차별이나 그에 따른 임금 또는 상여금 등의 차별 지급
    (item5 : Prop) -- 직업능력 개발 및 향상을 위한 교육훈련 기회의 제한, 예산 또는 인력 등 가용자원의 제한 또는 제거, 보안정보 또는 비밀정보 사용의 정지 또는 취급자격의 취소, 그 밖에 근무조건 등에 부정적 영향을 미치는 차별 또는 조치
    (item6 : Prop) -- 주의 대상자 명단 작성 또는 그 명단의 공개, 집단 따돌림, 폭행 또는 폭언 등 정신적ㆍ신체적 손상을 가져오는 행위 또는 그 행위의 발생을 방치하는 행위
    (item7 : Prop) -- 직무에 대한 부당한 감사 또는 조사나 그 결과의 공개
    (item8 : Prop) -- 그 밖에 본인의 의사에 반하는 불이익조치
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제32조제1항. 성희롱 실태조사의 주기 중 ‘3년마다’. -/
def intervalYears32p1 : Nat := 3

/-- 제38조제1항. 여성의 날과 양성평등주간. -/
def womensDay : Nat × Nat := (3, 8)
def equalityWeekLength : Nat := 1

/-- 제38조제2항. 여권통문의 날. -/
def declarationDay : Nat × Nat := (9, 1)

/-- 제48조제1항. 여성인력개발센터의 지정취소 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem48p1
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 지정받은 경우
    (item2 : Prop) -- 제47조제4항에 따른 지정기준에 적합하지 아니한 경우
    (item3 : Prop) -- 사업실적 부진 등 대통령령으로 정하는 사유에 해당하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound54 (years : Nat) : Prop := years ≤ 3

end KoreanLaw.GenderEquality
