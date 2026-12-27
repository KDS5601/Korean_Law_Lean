import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 특수외국어 교육 진흥에 관한 법률 -/

namespace KoreanLaw.StrategicLanguages

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특수외국어» : LegalTerm .strategicLanguages :=
  ⟨"특수외국어", "제2조제1호", "“특수외국어”란 국가발전을 위하여 전략적으로 필요한 외국어로서 대통령령으로 정하는 언어를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«특수외국어 교육» : LegalTerm .strategicLanguages :=
  ⟨"특수외국어 교육", "제2조제2호", "“특수외국어 교육”이란 특수외국어를 사용하여 현지 문화와 지역의 사정을 이해하고 습득하는 데 필요한 어학적 지식에 관한 교육을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«특수외국어 전문인력» : LegalTerm .strategicLanguages :=
  ⟨"특수외국어 전문인력", "제2조제3호", "“특수외국어 전문인력”이란 특수외국어에 관한 전문지식과 구사 능력을 갖추어 해당 언어에 능통한 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«특수외국어 전문교육기관» : LegalTerm .strategicLanguages :=
  ⟨"특수외국어 전문교육기관", "제2조제4호", "“특수외국어 전문교육기관”이란 「고등교육법」 제2조에 따른 학교 중 특수외국어 전문인력을 양성하기 위하여 제8조제1항에 따라 지정된 학교를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«특수외국어 교원» : LegalTerm .strategicLanguages :=
  ⟨"특수외국어 교원", "제2조제5호", "“특수외국어 교원”은 「초ㆍ중등교육법」 제19조제1항에 따른 교원으로서 같은 법 제2조에 따른 학교에서 특수외국어 교육을 담당하는 사람 또는 「고등교육법」 제14조제2항에 따른 교원으로서 같은 법 제2조에 따른 학교에서 특수외국어 교육을 담당하는 사람을 말한다."⟩

/-- 제9조의2제1항. 설치 선언. -/
def «설치».«특수외국어 교육센터» : Institution .strategicLanguages :=
  ⟨"특수외국어 교육센터", "제9조의2제1항", .optional, "교육부장관 및 교육감은 학생의 특수외국어 교육을 전문적ㆍ체계적으로 지원하기 위하여 「초ㆍ중등교육법」 제2조에 따른 학교 및 교육기관 등에 특수외국어 교육센터(이하 이 조에서 “교육센터”라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제1항. 고등교육법 제2조 학교의 특수외국어 전문성·교육역량과 교육부장관의 전문교육기관 지정 재량. -/
abbrev designation (school expertise capacity mayDesignate : Prop) : Prop :=
  school ∧ expertise ∧ capacity → mayDesignate

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제1항. 특수외국어 교육 진흥 기본계획 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 특수외국어 교육 진흥 기본계획 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제2항. 특수외국어 교육 진흥 시행계획 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제8조제1항. 전문교육기관의 지정 등 중 ‘3년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제2항. 전문교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제11조. 자료 제공의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조. 국회 보고 중 ‘2년마다’. -/
abbrev cycle12 (years : Nat) : Prop :=
  years = 2

end KoreanLaw.StrategicLanguages
