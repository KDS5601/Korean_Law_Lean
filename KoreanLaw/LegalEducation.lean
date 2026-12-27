import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 법교육지원법 -/

namespace KoreanLaw.LegalEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«법교육» : LegalTerm .legalEducation :=
  ⟨"법교육", "제2조제1호", "\"법교육\"이란 청소년 및 일반국민에게 법에 관한 지식과 기능, 법의 형성과정, 법의 체계, 법의 원리 및 가치 등의 제공을 통하여 민주시민으로서 필요한 법적 이해능력, 합리적 사고능력, 긍정적 참여의식, 질서의식, 헌법적 가치관 등을 함양함을 목적으로 하는 법과 관련된 일체의 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교 법교육» : LegalTerm .legalEducation :=
  ⟨"학교 법교육", "제2조제2호", "\"학교 법교육\"이란 「초ㆍ중등교육법」 제2조 및 「고등교육법」 제2조에 따른 학교에서 교육과정의 일환으로 행하는 모든 법교육을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사회 법교육» : LegalTerm .legalEducation :=
  ⟨"사회 법교육", "제2조제3호", "\"사회 법교육\"이란 법교육 관련 단체와 「평생교육법」 제2조제2호에 따른 평생교육기관 등에서 행하는 모든 법교육을 말한다."⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«법교육위원회» : Institution .legalEducation :=
  ⟨"법교육위원회", "제4조제1항", .required, "법교육에 관한 주요 정책 수립 및 사업추진과 예산의 효율적인 운영 등에 관한 사항을 심의하기 위하여 법무부에 법교육위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제3항. 법교육위원회 법무부장관 위촉과 위원 정원. -/
abbrev membership (commissionedByMinister : Prop) (members : Nat) : Prop :=
  commissionedByMinister ∧ members ≤ 25

/-- 제4조제4항. 법교육위원회 전체 위원 중 중앙행정기관 소속 공무원이 아닌 위원의 과반수. -/
abbrev outsideMembers (members nonCentralOfficials : Nat) : Prop :=
  nonCentralOfficials ≤ members ∧ majority nonCentralOfficials members

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제3항. 법교육위원회의 설치 등 중 ‘25인 이내’. -/
abbrev bound4p3 (people : Nat) : Prop :=
  people ≤ 25

/-- 제10조제2항. 공공기관에 대한 협조 요청 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation10p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.LegalEducation
