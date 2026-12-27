import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건설기술 진흥법 -/

namespace KoreanLaw.ConstructionTechnology

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«건설공사» : LegalTerm .constructionTechnology :=
  ⟨"건설공사", "제2조제1호", "\"건설공사\"란 「건설산업기본법」 제2조제4호에 따른 건설공사를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«건설기술» : LegalTerm .constructionTechnology :=
  ⟨"건설기술", "제2조제2호", "\"건설기술\"이란 다음 각 목의 사항에 관한 기술을 말한다. 다만, 「산업안전보건법」에서 근로자의 안전에 관하여 따로 정하고 있는 사항은 제외한다.\n가. 건설공사에 관한 계획ㆍ조사(지반조사를 포함한다. 이하 같다)ㆍ설계(「건축사법」 제2조제3호에 따른 설계는 제외한다. 이하 같다)ㆍ시공ㆍ감리ㆍ시험ㆍ평가ㆍ측량(해양조사를 포함한다. 이하 같다)ㆍ자문ㆍ지도ㆍ품질관리ㆍ안전점검 및 안전성 검토\n나. 시설물의 운영ㆍ검사ㆍ안전점검ㆍ정밀안전진단ㆍ유지ㆍ관리ㆍ보수ㆍ보강 및 철거\n다. 건설공사에 필요한 물자의 구매와 조달\n라. 건설장비의 시운전(試運轉)\n마. 건설사업관리\n바. 그 밖에 건설공사에 관한 사항으로서 대통령령으로 정하는 사항"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«건설엔지니어링» : LegalTerm .constructionTechnology :=
  ⟨"건설엔지니어링", "제2조제3호", "\"건설엔지니어링\"이란 다른 사람의 위탁을 받아 건설기술에 관한 업무를 수행하는 것을 말한다. 다만, 건설공사의 시공 및 시설물의 보수ㆍ철거 업무는 제외한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«건설사업관리» : LegalTerm .constructionTechnology :=
  ⟨"건설사업관리", "제2조제4호", "\"건설사업관리\"란 「건설산업기본법」 제2조제8호에 따른 건설사업관리를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«감리» : LegalTerm .constructionTechnology :=
  ⟨"감리", "제2조제5호", "\"감리\"란 건설공사가 관계 법령이나 기준, 설계도서 또는 그 밖의 관계 서류 등에 따라 적정하게 시행될 수 있도록 관리하거나 시공관리ㆍ품질관리ㆍ안전관리 등에 대한 기술지도를 하는 건설사업관리 업무를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«발주청» : LegalTerm .constructionTechnology :=
  ⟨"발주청", "제2조제6호", "\"발주청\"이란 건설공사 또는 건설엔지니어링을 발주(發注)하는 국가, 지방자치단체, 「공공기관의 운영에 관한 법률」 제5조에 따른 공기업ㆍ준정부기관, 「지방공기업법」에 따른 지방공사ㆍ지방공단, 그 밖에 대통령령으로 정하는 기관의 장을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«건설사업자» : LegalTerm .constructionTechnology :=
  ⟨"건설사업자", "제2조제7호", "\"건설사업자\"란 「건설산업기본법」 제2조제7호에 따른 건설사업자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«건설기술인» : LegalTerm .constructionTechnology :=
  ⟨"건설기술인", "제2조제8호", "\"건설기술인\"이란 「국가기술자격법」 등 관계 법률에 따른 건설공사 또는 건설엔지니어링에 관한 자격, 학력 또는 경력을 가진 사람으로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«건설엔지니어링사업자» : LegalTerm .constructionTechnology :=
  ⟨"건설엔지니어링사업자", "제2조제9호", "\"건설엔지니어링사업자\"란 건설엔지니어링을 영업의 수단으로 하려는 자로서 제26조에 따라 등록한 자를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«건설사고» : LegalTerm .constructionTechnology :=
  ⟨"건설사고", "제2조제10호", "\"건설사고\"란 건설공사를 시행하면서 대통령령으로 정하는 규모 이상의 인명피해나 재산피해가 발생한 사고를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«지반조사» : LegalTerm .constructionTechnology :=
  ⟨"지반조사", "제2조제11호", "\"지반조사\"란 건설공사 대상 지역의 지질구조 및 지반상태, 토질 등에 관한 정보를 획득할 목적으로 수행하는 일련의 행위를 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«무선안전장비» : LegalTerm .constructionTechnology :=
  ⟨"무선안전장비", "제2조제12호", "\"무선안전장비\"란 「전파법」 제2조제1항제5호에 따른 무선설비 및 같은 법 제2조제1항제5호의2에 따른 무선통신을 이용하여 건설사고의 위험을 낮추는 기능을 갖춘 장비를 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«중앙건설기술심의위원회» : Institution .constructionTechnology :=
  ⟨"중앙건설기술심의위원회", "제5조제1항", .required, "건설기술의 진흥ㆍ개발ㆍ활용 등 건설기술에 관한 사항을 심의하기 위하여 국토교통부에 중앙건설기술심의위원회(이하 \"중앙심의위원회\"라 한다)를 두고, 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 \"시ㆍ도\"라 한다)에 지방건설기술심의위원회(이하 \"지방심의위원회\"라 한다)를 둔다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«지방건설기술심의위원회» : Institution .constructionTechnology :=
  ⟨"지방건설기술심의위원회", "제5조제1항", .required, "건설기술의 진흥ㆍ개발ㆍ활용 등 건설기술에 관한 사항을 심의하기 위하여 국토교통부에 중앙건설기술심의위원회(이하 \"중앙심의위원회\"라 한다)를 두고, 특별시ㆍ광역시ㆍ특별자치시ㆍ도 및 특별자치도(이하 \"시ㆍ도\"라 한다)에 지방건설기술심의위원회(이하 \"지방심의위원회\"라 한다)를 둔다."⟩

/-- 제5조제2항. 설치 선언. -/
def «설치».«특별건설기술심의위원회» : Institution .constructionTechnology :=
  ⟨"특별건설기술심의위원회", "제5조제2항", .optional, "제1항에도 불구하고 국방ㆍ군사시설 건설공사에 관한 설계 사항을 심의하기 위하여 국방부에 특별건설기술심의위원회(이하 \"특별심의위원회\"라 한다)를 둘 수 있다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«기술자문위원회» : Institution .constructionTechnology :=
  ⟨"기술자문위원회", "제6조제1항", .optional, "건설공사의 설계 및 시공 등의 적정성에 관한 발주청의 자문에 응하게 하기 위하여 발주청에 기술자문위원회를 둘 수 있다."⟩

/-- 제10조의2제2항. 설치 선언. -/
def «설치».«스마트건설지원센터» : Institution .constructionTechnology :=
  ⟨"스마트건설지원센터", "제10조의2제2항", .optional, "국토교통부장관은 융ㆍ복합건설기술을 활성화하기 위하여 스마트건설지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제22조의3제2항. 설치 선언. -/
def «설치».«공정건설지원센터» : Institution .constructionTechnology :=
  ⟨"공정건설지원센터", "제22조의3제2항", .optional, "국토교통부장관은 제1항에 따른 신고의 접수, 처리 등에 관한 업무를 효율적으로 수행하기 위하여 공정건설지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제44조의2제2항. 설치 선언. -/
def «설치».«국가건설기준센터» : Institution .constructionTechnology :=
  ⟨"국가건설기준센터", "제44조의2제2항", .optional, "국토교통부장관은 건설기준을 효율적으로 관리하기 위하여 국가건설기준센터를 설치ㆍ운영할 수 있다."⟩

/-- 제52조제2항. 설치 선언. -/
def «설치».«사후평가위원회» : Institution .constructionTechnology :=
  ⟨"사후평가위원회", "제52조제2항", .required, "사후평가서의 적절성에 대한 발주청의 자문에 응하게 하기 위하여 발주청에 사후평가위원회를 둔다."⟩

/-- 제68조제1항. 설치 선언. -/
def «설치».«건설사고조사위원회» : Institution .constructionTechnology :=
  ⟨"건설사고조사위원회", "제68조제1항", .optional, "국토교통부장관, 발주청 및 인ㆍ허가기관의 장은 중대건설현장사고의 조사를 위하여 필요하다고 인정하는 경우에는 건설사고조사위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제74조제1항. 설치 선언. -/
def «설치».«공제조합» : Institution .constructionTechnology :=
  ⟨"공제조합", "제74조제1항", .optional, "건설사업관리(「건설산업기본법」 제26조제2항 단서에 따라 건설사업관리와 설계업무를 함께 수행하는 경우는 제외한다. 이하 이 조에서 같다)를 수행하는 건설엔지니어링사업자는 건설사업관리에 필요한 각종 보증과 융자 등을 위하여 국토교통부장관의 인가를 받아 공제조합을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제80조의2제1항. 제24조제1항 위반 종료 후 5년 경과에 따른 업무정지 제한과 제7호의 기간 내 요청 예외. -/
abbrev suspensionBar (item : Nat) (fiveYearsPassed timelyRequest : Prop) : Prop :=
  item ≠ 1 ∧ item ≠ 2 ∧ item ≠ 6 ∧ fiveYearsPassed ∧ ¬(item = 7 ∧ timelyRequest)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 건설기술진흥 기본계획 중 ‘5년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조제2항. 건설기술진흥 기본계획 중 각 호의 결합(모두). -/
abbrev allItems3p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제8조. 건설기술의 연구ㆍ개발 등의 권고 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 신기술 지정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제2항. 건설공사 지원 통합정보체계의 구축 중 각 호의 결합(모두). -/
abbrev allItems19p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제20조의4제1항. 교육ㆍ훈련 대행의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조의4제1항. 교육ㆍ훈련 대행의 취소 중 ‘1년 이내’. -/
abbrev bound20s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조의4제2항. 교육ㆍ훈련 대행의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제1항. 건설기술인의 업무정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제24조제1항. 건설기술인의 업무정지 등 중 ‘2년 이내’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조제1항제3호. 건설기술인의 업무정지 등 중 ‘3회 이상’. -/
abbrev bound24p1i3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제27조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제1항. 건설엔지니어링사업자의 영업 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조제2항. 건설엔지니어링사업자의 영업 양도 등 중 ‘30일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조제4항. 건설엔지니어링사업자의 영업 양도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 건설엔지니어링의 실적 관리 중 ‘10일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제31조제1항. 건설엔지니어링사업자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제31조제1항. 건설엔지니어링사업자의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제1항제2호. 건설엔지니어링사업자의 등록취소 등 중 ‘3회 이상’. -/
abbrev bound31p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제31조제1항제4호. 건설엔지니어링사업자의 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound31p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제31조제1항제7호. 건설엔지니어링사업자의 등록취소 등 중 ‘50일 이내’. -/
abbrev bound31p1i7 (days : Nat) : Prop :=
  days ≤ 50

/-- 제31조제2항. 건설엔지니어링사업자의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제31조제2항. 건설엔지니어링사업자의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound31p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조제1항. 과징금 중 ‘2억원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제32조제1항. 과징금 중 ‘6천만원 이하’(원 단위). -/
abbrev amount32p1n2 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제33조제2항. 등록취소처분 등을 받은 건설엔지니어링사업자의 업무 계속 중 ‘30일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제39조제1항. 건설사업관리 등의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제5항. 건설사업관리 등의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조의2제2항. 시공단계의 건설사업관리계획 등 중 각 호의 결합(모두). -/
abbrev allItems39s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제39조의2제3항. 시공단계의 건설사업관리계획 등 중 ‘100억원 이상’(원 단위). -/
abbrev amount39s2p3 (won : Nat) : Prop :=
  won ≥ 10000000000

/-- 제41조제1항. 총괄관리자의 선정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제47조제4항. 건설공사의 타당성 조사 중 ‘100분의 30 이상’. -/
abbrev ratio47p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제51조제3항. 우수건설엔지니어링사업자 등의 선정 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제53조제1항. 건설공사 등의 부실 측정 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제3항. 건설공사현장 등의 점검 중 ‘3일 이내’. -/
abbrev bound54p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제55조제3항. 건설공사의 품질관리 중 ‘7일 이내’. -/
abbrev bound55p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제57조제1항. 건설자재ㆍ부재의 품질 확보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제3항. 건설자재ㆍ부재의 품질 확보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제1항. 공장인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제3항. 품질검사의 대행 등 중 ‘7일 이내’. -/
abbrev bound60p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제61조제5항. 품질검사의 대행에 대한 평가기관 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation61p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제62조제16항. 건설공사의 안전관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation62p16 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제62조의3제3항. 스마트 안전관리 보조ㆍ지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조의3제4항. 스마트 안전관리 보조ㆍ지원 중 ‘3년 이내’. -/
abbrev bound62s3p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제70조제1항. 협회의 설립인가 등 중 ‘50명 이상’. -/
abbrev bound70p1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제70조제1항. 협회의 설립인가 등 중 ‘10분의 1 이상’. -/
abbrev ratio70p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제79조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제80조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제85조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound85p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제85조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound85p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제85조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount85p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제86조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound86p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제86조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount86p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제86조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound86p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제86조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount86p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제87조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound87p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제87조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount87p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제87조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound87p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제87조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount87p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제87조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem87s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound87s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제87조의2. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount87s2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제88조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem88 (item1 item1s2 item1s3 item1s4 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10

/-- 제88조. 벌칙 중 ‘2년 이하’. -/
abbrev bound88 (years : Nat) : Prop :=
  years ≤ 2

/-- 제88조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount88 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제89조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem89 (item1 item1s2 item2 item3 item4 item4s2 item4s3 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item5s2 ∨ item6

/-- 제89조. 벌칙 중 ‘1년 이하’. -/
abbrev bound89 (years : Nat) : Prop :=
  years ≤ 1

/-- 제89조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount89 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제90조제1항. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제90조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare90p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제90조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare90p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제91조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제91조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount91p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제91조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p2 (item1 item1s2 item2 item3 item3s2 item3s3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5

/-- 제91조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount91p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제91조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item12s2 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제91조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount91p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ConstructionTechnology
