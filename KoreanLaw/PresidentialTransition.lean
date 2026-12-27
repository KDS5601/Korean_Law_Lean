import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대통령직 인수에 관한 법률 -/

namespace KoreanLaw.PresidentialTransition

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대통령당선인» : LegalTerm .presidentialTransition :=
  ⟨"대통령당선인", "제2조제1호", "“대통령당선인”이란 「대한민국헌법」 제67조와 「공직선거법」 제187조에 따라 당선인으로 결정된 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대통령직» : LegalTerm .presidentialTransition :=
  ⟨"대통령직", "제2조제2호", "“대통령직”이란 「대한민국헌법」에 따라 대통령에게 부여된 직무를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«대통령직인수위원회» : Institution .presidentialTransition :=
  ⟨"대통령직인수위원회", "제6조제1항", .required, "대통령당선인을 보좌하여 대통령직 인수와 관련된 업무를 담당하기 위하여 대통령직인수위원회(이하 “위원회”라 한다)를 설치한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조. 인수위 활동 종료 후 백서의 공개 기한과 수록 내용. -/
abbrev whitePaper (activity spending disclosed : Prop) (days : Nat) : Prop :=
  activity ∧ spending ∧ disclosed ∧ days ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조제1항. 위원회의 구성 등 중 ‘24명 이내’. -/
abbrev bound8p1 (people : Nat) : Prop :=
  people ≤ 24

/-- 제16조. 백서 발간 중 ‘30일 이내’. -/
abbrev bound16 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.PresidentialTransition
