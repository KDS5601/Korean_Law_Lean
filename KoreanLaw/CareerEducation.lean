import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 진로교육법 -/

namespace KoreanLaw.CareerEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«진로교육» : LegalTerm .careerEducation :=
  ⟨"진로교육", "제2조제1호", "\"진로교육\"이란 국가 및 지방자치단체 등이 학생에게 자신의 소질과 적성을 바탕으로 직업 세계를 이해하고 자신의 진로를 탐색ㆍ설계할 수 있도록 학교와 지역사회의 협력을 통하여 진로수업, 진로심리검사, 진로상담, 진로정보 제공, 진로체험, 취업지원 등을 제공하는 활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«진로상담» : LegalTerm .careerEducation :=
  ⟨"진로상담", "제2조제2호", "\"진로상담\"이란 학생에게 진로정보를 제공하고 진로에 관한 조언과 지도 등을 하는 활동(온라인으로 하는 활동을 포함한다)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«진로체험» : LegalTerm .careerEducation :=
  ⟨"진로체험", "제2조제3호", "\"진로체험\"이란 학생이 직업 현장을 방문하여 직업인과의 대화, 견학 및 체험을 하는 직업체험과, 진로캠프ㆍ진로특강 등 학교 내외의 진로교육 프로그램에 참여하는 활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«진로정보» : LegalTerm .careerEducation :=
  ⟨"진로정보", "제2조제4호", "\"진로정보\"란 학생이 진로를 선택할 때 필요한 정보로 개인에 대한 정보, 직업에 대한 정보, 노동시장을 포함한 사회환경에 대한 정보 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«수업» : LegalTerm .careerEducation :=
  ⟨"수업", "제2조제5호", "\"수업\"이란 「초ㆍ중등교육법」 제24조에 따른 수업을 말한다."⟩

/-- 제14조제3항. 설치 선언. -/
def «설치».«진로교육협의회» : Institution .careerEducation :=
  ⟨"진로교육협의회", "제14조제3항", .optional, "대학의 장은 대학의 진로교육을 지원하고 자문하기 위하여 지방자치단체, 공공기관, 지역사회 단체 및 산업체 등이 참여하는 대학 내 진로교육협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«지역진로교육협의회» : Institution .careerEducation :=
  ⟨"지역진로교육협의회", "제17조제1항", .optional, "교육감은 지역의 진로교육을 지원하고 자문하기 위하여 지방자치단체, 공공기관, 대학, 지역사회단체 등이 참여하는 지역진로교육협의회를 구성ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 교육부장관의 진로교육 현황조사와 그 결과 공개. -/
abbrev survey (conducted resultsPublic : Prop) : Prop :=
  conducted ∧ resultsPublic

/-- 제7조. 현직 및 전직 담당자의 직무상 알게 된 사실 누설 금지. -/
abbrev confidentiality (current former learnedAtWork justified disclosed : Prop) : Prop :=
  (current ∨ former) ∧ learnedAtWork ∧ ¬justified → ¬disclosed

/-- 제10조제1항. 초ㆍ중등학교장의 진로심리검사 제공 권한. -/
abbrev testing (primaryHead secondaryHead mayProvide : Prop) : Prop :=
  primaryHead ∨ secondaryHead → mayProvide

/-- 제11조제1항. 초ㆍ중등학교장의 진로상담 제공 의무. -/
abbrev counseling (primaryHead secondaryHead provided : Prop) : Prop :=
  primaryHead ∨ secondaryHead → provided

/-- 제14조제1항. 진로교육을 실시할 수 있는 대학의 범위. -/
abbrev institutions (university industrialUniversity juniorCollege : Prop) : Prop :=
  university ∨ industrialUniversity ∨ juniorCollege

end KoreanLaw.CareerEducation
