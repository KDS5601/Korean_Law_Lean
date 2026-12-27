import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애인 등에 대한 특수교육법 -/

namespace KoreanLaw.SpecialEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«특수교육» : LegalTerm .specialEducation :=
  ⟨"특수교육", "제2조제1호", "“특수교육”이란 특수교육대상자의 교육적 요구를 충족시키기 위하여 특성에 적합한 교육과정 및 제2호에 따른 특수교육 관련서비스 제공을 통하여 이루어지는 교육을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«특수교육 관련서비스» : LegalTerm .specialEducation :=
  ⟨"특수교육 관련서비스", "제2조제2호", "“특수교육 관련서비스”란 특수교육대상자의 교육을 효율적으로 실시하기 위하여 필요한 인적ㆍ물적 자원을 제공하는 서비스로서 상담지원ㆍ가족지원ㆍ치료지원ㆍ지원인력배치ㆍ보조공학기기지원ㆍ학습보조기기지원ㆍ통학지원 및 정보접근지원 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«특수교육대상자» : LegalTerm .specialEducation :=
  ⟨"특수교육대상자", "제2조제3호", "“특수교육대상자”란 제15조에 따라 특수교육이 필요한 사람으로 선정된 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«특수교육교원» : LegalTerm .specialEducation :=
  ⟨"특수교육교원", "제2조제4호", "“특수교육교원”이란 「초ㆍ중등교육법」 제2조제4호에 따른 특수학교 교원자격증을 가진 사람으로서 특수교육대상자의 교육을 담당하는 교원을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«보호자» : LegalTerm .specialEducation :=
  ⟨"보호자", "제2조제5호", "“보호자”란 친권자ㆍ후견인, 그 밖의 사람으로서 특수교육대상자를 사실상 보호하는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«통합교육» : LegalTerm .specialEducation :=
  ⟨"통합교육", "제2조제6호", "“통합교육”이란 특수교육대상자가 일반학교에서 장애유형ㆍ장애정도에 따라 차별을 받지 아니하고 또래와 함께 개개인의 교육적 요구에 적합한 교육을 받는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«개별화교육» : LegalTerm .specialEducation :=
  ⟨"개별화교육", "제2조제7호", "“개별화교육”이란 각급학교의 장이 특수교육대상자 개인의 능력을 계발하기 위하여 장애유형 및 장애특성에 적합한 교육목표ㆍ교육방법ㆍ교육내용ㆍ특수교육 관련서비스 등이 포함된 계획을 수립하여 실시하는 교육을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«순회교육» : LegalTerm .specialEducation :=
  ⟨"순회교육", "제2조제8호", "“순회교육”이란 특수교육교원 및 특수교육 관련서비스 담당 인력이 각급학교나 의료기관, 가정 또는 복지시설(장애인복지시설, 아동복지시설 등을 말한다. 이하 같다) 등에 있는 특수교육대상자를 직접 방문하여 실시하는 교육을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«진로 및 직업교육» : LegalTerm .specialEducation :=
  ⟨"진로 및 직업교육", "제2조제9호", "“진로 및 직업교육”이란 특수교육대상자의 학교에서 사회 등으로의 원활한 이동을 위하여 관련 기관의 협력을 통하여 직업재활훈련ㆍ 자립생활훈련 등을 실시하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«특수교육기관» : LegalTerm .specialEducation :=
  ⟨"특수교육기관", "제2조제10호", "“특수교육기관”이란 특수교육대상자에게 유치원ㆍ초등학교ㆍ중학교 또는 고등학교(전공과를 포함한다. 이하 같다)의 과정을 교육하는 특수학교 및 특수학급을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«특수학급» : LegalTerm .specialEducation :=
  ⟨"특수학급", "제2조제11호", "“특수학급”이란 특수교육대상자의 통합교육을 실시하기 위하여 일반학교에 설치된 학급을 말한다."⟩

/-- 제2조제11호의2. 정의 선언. -/
def «정의».«통합학급» : LegalTerm .specialEducation :=
  ⟨"통합학급", "제2조제11호의2", "“통합학급”이란 특수교육대상자와 또래 일반학생이 함께 편성된 학급을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«각급학교» : LegalTerm .specialEducation :=
  ⟨"각급학교", "제2조제12호", "“각급학교”란 「유아교육법」 제2조제2호에 따른 유치원 및 「초ㆍ중등교육법」 제2조에 따른 학교를 말한다."⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구특수교육운영위원회» : Institution .specialEducation :=
  ⟨"시ㆍ군ㆍ구특수교육운영위원회", "제10조제1항", .required, "제5조에 따른 국가 및 지방자치단체의 업무수행에 관한 주요 사항을 심의하기 위하여 교육부장관 소속으로 중앙특수교육운영위원회를, 교육감 소속으로 시ㆍ도특수교육운영위원회를, 교육장 소속으로 시ㆍ군ㆍ구특수교육운영위원회를 각각 둔다."⟩

/-- 제29조제1항. 설치 선언. -/
def «설치».«특별지원위원회» : Institution .specialEducation :=
  ⟨"특별지원위원회", "제29조제1항", .required, "대학의 장은 다음 각 호의 사항을 심의ㆍ결정하기 위하여 특별지원위원회(이하 “특별지원위원회”라 한다)를 설치ㆍ운영하여야 한다.\n1. 대학의 장애학생 지원을 위한 계획\n2. 심사청구 사건에 대한 심사ㆍ결정\n3. 그 밖에 장애학생 지원을 위하여 대통령령으로 정하는 사항"⟩

/-- 제30조제1항. 설치 선언. -/
def «설치».«장애학생지원센터» : Institution .specialEducation :=
  ⟨"장애학생지원센터", "제30조제1항", .qualified, "대학의 장은 장애학생의 교육 및 생활에 관한 지원을 총괄ㆍ담당하는 장애학생지원센터를 설치ㆍ운영하여야 한다. 다만, 장애학생이 재학하고 있지 아니하거나 대통령령으로 정하는 바에 따라 장애학생 수가 일정 인원 이하인 소규모 대학 등은 장애학생 지원부서를 둠으로써 이를 갈음할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제2항. 의무교육 연령. 단서에 해당하지 않으면 연장 연수는 0으로 입력. -/
abbrev compulsoryAge (age extensionYears : Nat) : Prop :=
  3 ≤ age ∧ age ≤ 17 + extensionYears

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 의무교육 등 중 ‘3세미만’. -/
abbrev bound3p1 (age : Nat) : Prop :=
  age < 3

/-- 제7조제2항. 위탁교육기관의 변경신청 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제12조제1항. 특수교육에 관한 연차보고서 중 ‘매년’의 주기. -/
abbrev annual12p1 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 특수교육 실태조사 중 ‘3년마다’. -/
abbrev cycle13p1 (years : Nat) : Prop :=
  years = 3

/-- 제13조제2항. 특수교육 실태조사 중 ‘3년마다’. -/
abbrev cycle13p2 (years : Nat) : Prop :=
  years = 3

/-- 제13조제3항. 특수교육 실태조사 중 ‘매년’의 주기. -/
abbrev annual13p3 (years : Nat) : Prop :=
  years = 1

/-- 제13조제4항. 특수교육 실태조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 특수교육대상자의 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제16조제1항. 특수교육대상자의 선정절차 및 교육지원 내용의 결정 중 ‘30일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제1항. 특수교육대상자의 배치 및 교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제1항. 장애영아의 교육지원 중 ‘3세 미만’. -/
abbrev bound18p1 (age : Nat) : Prop :=
  age < 3

/-- 제18조제2항. 장애영아의 교육지원 중 ‘3세 미만’. -/
abbrev bound18p2 (age : Nat) : Prop :=
  age < 3

/-- 제22조제3항. 개별화교육 중 ‘14일 이내’. -/
abbrev bound22p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제24조제1항. 전공과의 설치ㆍ운영 중 ‘1년 이상’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제26조제1항. 방과후 과정을 운영하는 유치원 과정의 교육기관 중 ‘1인 이상’. -/
abbrev bound26p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제27조제1항제1호. 특수학교의 학급 및 각급학교의 특수학급 설치 기준 중 ‘1인 이상 4인 이하’. -/
abbrev bound27p1i1 (people : Nat) : Prop :=
  people ≥ 1 ∧ people ≤ 4

/-- 제27조제1항제2호. 특수학교의 학급 및 각급학교의 특수학급 설치 기준 중 ‘1인 이상 6인 이하’. -/
abbrev bound27p1i2 (people : Nat) : Prop :=
  people ≥ 1 ∧ people ≤ 6

/-- 제27조제1항제3호. 특수학교의 학급 및 각급학교의 특수학급 설치 기준 중 ‘1인 이상 7인 이하’. -/
abbrev bound27p1i3 (people : Nat) : Prop :=
  people ≥ 1 ∧ people ≤ 7

/-- 제35조제2항. 대학의 심사청구 등 중 ‘2주 이내’. -/
abbrev bound35p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제35조제4항. 대학의 심사청구 등 중 ‘2주 이내’. -/
abbrev bound35p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제36조제1항. 고등학교 과정 이하의 심사청구 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 고등학교 과정 이하의 심사청구 중 ‘3개월 이상’. -/
abbrev bound36p2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제36조제3항. 고등학교 과정 이하의 심사청구 중 ‘30일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제6항. 고등학교 과정 이하의 심사청구 중 ‘90일 이내’. -/
abbrev bound36p6 (days : Nat) : Prop :=
  days ≤ 90

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조. 벌칙 중 ‘1년 이하’. -/
abbrev bound38 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제38조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2 (item2 item4 item5 : Prop) : Prop :=
  item2 ∨ item4 ∨ item5

/-- 제38조의2. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount38s2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SpecialEducation
