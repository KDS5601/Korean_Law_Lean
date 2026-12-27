import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학생맞춤통합지원법 -/

namespace KoreanLaw.StudentSupport

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학생맞춤통합지원» : LegalTerm .studentSupport :=
  ⟨"학생맞춤통합지원", "제2조제1호", "\"학생맞춤통합지원\"이란 학생의 학습참여를 어렵게 하는 기초학력 미달, 경제적ㆍ심리적ㆍ정서적 어려움, 학교폭력, 경계선 지능, 아동학대 등 다양한 문제를 통합적으로 해소하고 학생의 전인적 성장과 교육받을 권리 향상을 위하여 이루어지는 지원으로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 제2호에 따른 지원대상학생에게 이루어지는 학습ㆍ복지ㆍ건강ㆍ진로ㆍ상담 등의 지원\n나. 그 밖에 학생 등의 학습참여를 도모하기 위하여 직접적 또는 간접적으로 이루어지는 지원으로서 대통령령으로 정하는 지원"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지원대상학생» : LegalTerm .studentSupport :=
  ⟨"지원대상학생", "제2조제2호", "\"지원대상학생\"이란 제10조에 따라 학생맞춤통합지원 대상으로 선정된 학생을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«학교» : LegalTerm .studentSupport :=
  ⟨"학교", "제2조제3호", "\"학교\"란 「초ㆍ중등교육법」 제2조 각 호에 따른 학교 및 「평생교육법」 제31조제2항에 따라 고등학교졸업 이하의 학력이 인정되는 학교형태의 평생교육시설을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .studentSupport :=
  ⟨"보호자", "제2조제4호", "\"보호자\"란 친권자, 후견인 및 그 밖에 법률에 따라 학생을 보호하거나 부양할 의무가 있는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«교육행정기관» : LegalTerm .studentSupport :=
  ⟨"교육행정기관", "제2조제5호", "\"교육행정기관\"이란 특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 \"시ㆍ도\"라 한다)의 교육 관서를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«시ㆍ도학생맞춤통합지원위원회» : Institution .studentSupport :=
  ⟨"시ㆍ도학생맞춤통합지원위원회", "제5조제1항", .required, "시ㆍ도의 학생맞춤통합지원에 관한 사항을 심의하기 위하여 교육감 소속으로 시ㆍ도학생맞춤통합지원위원회(이하 \"시ㆍ도위원회\"라 한다)를 둔다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«지역학생맞춤통합지원위원회» : Institution .studentSupport :=
  ⟨"지역학생맞춤통합지원위원회", "제6조제1항", .required, "「지방교육자치에 관한 법률」 제34조제4항에 따른 교육장(이하 \"교육장\"이라 한다)은 같은 법 제34조제1항에 따른 교육지원청의 학생맞춤통합지원에 관한 사항을 심의하기 위하여 교육지원청에 지역학생맞춤통합지원위원회(이하 \"지역위원회\"라 한다)를 둔다."⟩

/-- 제8조제1항. 설치 선언. -/
def «설치».«시ㆍ도학생맞춤통합지원센터» : Institution .studentSupport :=
  ⟨"시ㆍ도학생맞춤통합지원센터", "제8조제1항", .qualified, "교육감은 다음 각 호의 학생맞춤통합지원 업무를 수행하기 위하여 해당 시ㆍ도에 시ㆍ도위원회의 심의를 거쳐 시ㆍ도학생맞춤통합지원센터(이하 \"시ㆍ도지원센터\"라 한다)를 설치하여야 한다. 다만, 시ㆍ도지원센터를 설치할 수 없는 특별한 사유가 있는 경우에는 지정할 수 있다.\n1. 교육감 소관 학생맞춤통합지원 관련 시책의 총괄ㆍ조정\n2. 교육감 소관 학생맞춤통합지원 관련 센터 및 조직 등의 총괄ㆍ관리 및 센터 간의 연계\n3. 학생맞춤통합지원 업무의 수행\n4. 학교가 제11조에 따른 학생맞춤통합지원을 수행하는 데 필요한 지원\n5. 제2항에 따른 지역학생맞춤통합지원센터 운영의 지원\n6. 그 밖에 교육감이 필요하다고 정하는 업무"⟩

/-- 제8조제2항. 설치 선언. -/
def «설치».«지역학생맞춤통합지원센터» : Institution .studentSupport :=
  ⟨"지역학생맞춤통합지원센터", "제8조제2항", .qualified, "교육감은 다음 각 호의 학생맞춤통합지원 업무를 수행하기 위하여 교육지원청에 시ㆍ도위원회의 심의를 거쳐 지역학생맞춤통합지원센터(이하 \"지역지원센터\"라 한다)를 설치하여야 한다. 다만, 지역지원센터를 설치할 수 없는 특별한 사유가 있는 경우에는 지정할 수 있다.\n1. 교육장 소관 학생맞춤통합지원 관련 센터 및 조직 등의 총괄ㆍ관리 및 센터 간의 연계\n2. 학생맞춤통합지원 업무의 수행\n3. 학교가 제11조에 따른 학생맞춤통합지원을 수행하는 데 필요한 지원\n4. 그 밖에 교육감이 필요하다고 정하는 업무"⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제4항. 시ㆍ도학생맞춤통합지원위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제4항. 지역학생맞춤통합지원위원회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 중앙학생맞춤통합지원센터의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제4항. 시ㆍ도학생맞춤통합지원센터 및 지역학생맞춤통합지원센터의 설치ㆍ지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 학생맞춤통합지원을 위한 실태조사 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 학생맞춤통합지원을 위한 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제5항. 학생별 지원ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 학교 밖 청소년에 대한 학업복귀 지원 중 ‘매년’의 주기. -/
abbrev annual16p3 (years : Nat) : Prop :=
  years = 1

/-- 제17조제2항. 학생맞춤통합지원정보시스템의 구축ㆍ운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제17조제2항. 학생맞춤통합지원정보시스템의 구축ㆍ운영 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 정보의 요청 및 활용 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.StudentSupport
