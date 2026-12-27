import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 발명교육의 활성화 및 지원에 관한 법률 -/

namespace KoreanLaw.InventionEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«발명» : LegalTerm .inventionEducation :=
  ⟨"발명", "제2조제1호", "\"발명\"이란 「발명진흥법」 제2조제1호에 따른 발명을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«발명교육» : LegalTerm .inventionEducation :=
  ⟨"발명교육", "제2조제2호", "\"발명교육\"이란 창의적 문제해결 능력과 사고력을 개발하고 발명에 대한 의욕을 증진시켜 발명을 생활화하며, 이를 권리화할 수 있는 역량을 기르는 모든 형태의 교육을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«각급학교» : LegalTerm .inventionEducation :=
  ⟨"각급학교", "제2조제3호", "\"각급학교\"란 「유아교육법」 제2조제2호에 따른 유치원, 「초ㆍ중등교육법」 제2조 및 「고등교육법」 제2조에 따른 학교를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교원» : LegalTerm .inventionEducation :=
  ⟨"교원", "제2조제4호", "\"교원\"이란 「유아교육법」 제22조 및 「초ㆍ중등교육법」 제21조에 따른 교원을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«산업재산권» : LegalTerm .inventionEducation :=
  ⟨"산업재산권", "제2조제5호", "\"산업재산권\"이란 「발명진흥법」 제2조제4호에 따른 산업재산권을 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«발명교육센터» : Institution .inventionEducation :=
  ⟨"발명교육센터", "제10조제1항", .optional, "국가 및 지방자치단체는 학생 등의 발명교육을 수행하기 위한 목적으로 「초ㆍ중등교육법」 제2조에 따른 학교 및 교육기관 등에 발명교육센터를 설치ㆍ운영할 수 있다."⟩

/-- 제10조제2항. 설치 선언. -/
def «설치».«광역발명교육지원센터» : Institution .inventionEducation :=
  ⟨"광역발명교육지원센터", "제10조제2항", .optional, "국가 및 지방자치단체는 시ㆍ도에 설치된 발명교육센터의 운영을 총괄하고 체험ㆍ심화 발명교육을 전문적으로 수행하기 위한 목적으로 교육기관 등에 광역발명교육지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제4항. 지식재산처장의 기본계획 변경 시 관계 중앙행정기관장 협의와 대통령령상 경미한 사항 예외. -/
abbrev revision (revising minor consulted : Prop) : Prop :=
  revising ∧ ¬minor → consulted

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 발명교육 기본계획 및 시행계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제2항. 발명교육 기본계획 및 시행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제2항. 정보체계의 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제5항. 교원 등의 전문성 제고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.InventionEducation
