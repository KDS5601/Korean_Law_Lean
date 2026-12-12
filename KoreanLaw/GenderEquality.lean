import KoreanLaw.Core

/-! 양성평등기본법 -/

namespace KoreanLaw.GenderEquality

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
