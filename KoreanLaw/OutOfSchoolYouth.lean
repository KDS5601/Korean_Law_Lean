import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교 밖 청소년 지원에 관한 법률 -/

namespace KoreanLaw.OutOfSchoolYouth

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .outOfSchoolYouth :=
  ⟨"청소년", "제2조제1호", "\"청소년\"이란 「청소년 기본법」 제3조제1호 본문에 해당하는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교 밖 청소년» : LegalTerm .outOfSchoolYouth :=
  ⟨"학교 밖 청소년", "제2조제2호", "\"학교 밖 청소년\"이란 다음 각 목의 어느 하나에 해당하는 청소년을 말한다.\n가. 「초ㆍ중등교육법」 제2조의 초등학교ㆍ중학교 또는 이와 동일한 과정을 교육하는 학교에 입학한 후 3개월 이상 결석하거나 같은 법 제14조제1항에 따라 취학의무를 유예한 청소년\n나. 「초ㆍ중등교육법」 제2조의 고등학교 또는 이와 동일한 과정을 교육하는 학교에서 같은 법 제18조에 따른 제적ㆍ퇴학처분을 받거나 자퇴한 청소년\n다. 「초ㆍ중등교육법」 제2조의 고등학교 또는 이와 동일한 과정을 교육하는 학교에 진학하지 아니한 청소년"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«학교 밖 청소년 지원 프로그램» : LegalTerm .outOfSchoolYouth :=
  ⟨"학교 밖 청소년 지원 프로그램", "제2조제3호", "\"학교 밖 청소년 지원 프로그램\"이란 학교 밖 청소년의 개인적 특성과 수요를 고려한 상담지원, 교육지원, 직업체험 및 취업지원, 자립지원 등의 프로그램을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«학교 밖 청소년 지원 위원회» : Institution .outOfSchoolYouth :=
  ⟨"학교 밖 청소년 지원 위원회", "제7조제1항", .required, "학교 밖 청소년 지원에 관한 다음 각 호의 사항을 심의하기 위하여 성평등가족부장관 소속으로 학교 밖 청소년 지원 위원회(이하 \"지원위원회\"라 한다)를 둔다.\n1. 학교 밖 청소년 지원정책의 목표 및 기본방향에 관한 사항\n2. 학교 밖 청소년 지원을 위한 법령 및 제도의 개선에 관한 사항\n3. 학교 밖 청소년 지원계획의 수립에 관한 사항\n4. 관련 기관 간 협력체계 및 지역사회 중심의 지원체계 구축에 관한 사항\n5. 그 밖에 학교 밖 청소년 지원에 관하여 협의가 필요한 사항"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 학교 밖 청소년 지원계획 중 각 호의 결합(모두). -/
abbrev allItems5p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 실태조사 중 ‘2년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 2

/-- 제6조제3항. 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 학교 밖 청소년 지원 위원회 중 ‘15명 이내’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제12조의2제1항. 지원센터의 평가 중 ‘3년마다’. -/
abbrev cycle12s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제13조제1항. 지원센터의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제5항. 지원센터에의 연계 중 ‘6개월 이내’. -/
abbrev bound15p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제15조제5항. 지원센터에의 연계 중 ‘6개월 이내’. -/
abbrev bound15p5n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제20조. 벌칙 중 ‘3년 이하’. -/
abbrev bound20 (years : Nat) : Prop :=
  years ≤ 3

/-- 제20조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount20 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제21조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount21p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.OutOfSchoolYouth
