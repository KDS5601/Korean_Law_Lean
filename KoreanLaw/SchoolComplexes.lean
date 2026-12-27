import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교복합시설 설치 및 운영ㆍ관리에 관한 법률 -/

namespace KoreanLaw.SchoolComplexes

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학교» : LegalTerm .schoolComplexes :=
  ⟨"학교", "제2조제1호", "“학교”란 다음 각 목의 어느 하나에 해당하는 학교를 말한다.\n가. 「유아교육법」 제2조제2호에 따른 유치원\n나. 「초ㆍ중등교육법」 제2조에 따른 학교\n다. 「고등교육법」 제2조에 따른 학교 및 이와 같은 수준 이상의 학교로서 다른 법령에 따라 설치된 학교"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«감독기관장등» : LegalTerm .schoolComplexes :=
  ⟨"감독기관장등", "제2조제2호", "“감독기관장등”이란 다음 각 목의 구분에 따른 자를 말한다.\n가. 제1호가목에 따른 학교: 「유아교육법」 제18조제1항에 따른 지도ㆍ감독 기관의 장\n나. 제1호나목에 따른 학교: 「초ㆍ중등교육법」 제6조에 따른 지도ㆍ감독 기관의 장\n다. 제1호다목에 따른 학교: 다음의 구분에 따른 자\n1) 국가가 설립ㆍ경영하거나 국가가 국립대학 법인으로 설립하는 국립학교: 총장\n2) 지방자치단체가 설립ㆍ경영하는 공립학교: 총장\n3) 학교법인이 설립ㆍ경영하는 사립학교: 학교법인의 이사장"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«학교복합시설» : LegalTerm .schoolComplexes :=
  ⟨"학교복합시설", "제2조제3호", "“학교복합시설”이란 학교 또는 폐교(「폐교재산의 활용촉진을 위한 특별법」 제2조제1호에 따른 폐교를 말한다. 이하 같다)에 설치하여 학생과 지역주민이 함께 이용할 수 있는 교육ㆍ문화ㆍ복지ㆍ체육ㆍ주차 시설 등으로서 지방자치단체의 장과 감독기관장등이 협의하여 정하는 시설을 말한다. 다만, 「교육환경 보호에 관한 법률」 제9조에 따른 시설은 해당되지 아니한다.\n가. 삭제\n나. 삭제\n다. 삭제\n라. 삭제"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조의2제2항. 지원시스템에 필요한 정보 제공 요청에 대한 협조 의무. -/
abbrev information (requested justCause cooperated : Prop) : Prop :=
  requested ∧ ¬justCause → cooperated

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 학교복합시설의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조의2제2항. 학교복합시설지원시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.SchoolComplexes
