import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 초ㆍ중등교육법 -/

namespace KoreanLaw.SchoolEducation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제18조의3제1항. 설치 선언. -/
def «설치».«시ㆍ도학생징계조정위원회» : Institution .schoolEducation :=
  ⟨"시ㆍ도학생징계조정위원회", "제18조의3제1항", .required, "제18조의2제1항에 따른 재심청구를 심사ㆍ결정하기 위하여 교육감 소속으로 시ㆍ도학생징계조정위원회(이하 “징계조정위원회”라 한다)를 둔다."⟩

/-- 제29조제1항. 정의 선언. -/
def «정의».«교과용 도서» : LegalTerm .schoolEducation :=
  ⟨"교과용 도서", "제29조제1항", "이 법에서 “교과용 도서”란 제1호에 따른 교과서와 제2호에 따른 지도서를 말한다.\n1. 교과서: 학교에서 학생들의 교육을 위하여 사용하는 학생용의 도서로서 국가가 저작권을 가지고 있거나 교육부장관이 검정 또는 인정한 것\n2. 지도서: 학교에서 학생들의 교육을 위하여 사용하는 교사용의 도서로서 국가가 저작권을 가지고 있거나 교육부장관이 검정 또는 인정한 것"⟩

/-- 제29조의2제1항. 정의 선언. -/
def «정의».«교육 자료» : LegalTerm .schoolEducation :=
  ⟨"교육 자료", "제29조의2제1항", "이 법에서 “교육 자료”란 교과용 도서 외에 학교에서 교육과정을 운영하기 위하여 사용하는 다음 각 호의 어느 하나에 해당하는 것을 말한다.\n1. 「저작권법」 제2조제1호에 따른 저작물(제2호에 따른 학습지원 소프트웨어를 제외한다)\n2. 「지능정보화 기본법」 제2조제4호에 따른 지능정보기술을 활용한 학습지원 소프트웨어\n3. 그 밖에 교육과정을 운영하기 위하여 필요한 자료로서 교육감이 정하는 것"⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«학교운영위원회» : Institution .schoolEducation :=
  ⟨"학교운영위원회", "제31조제1항", .required, "학교운영의 자율성을 높이고 지역의 실정과 특성에 맞는 다양하고도 창의적인 교육을 할 수 있도록 초등학교ㆍ중학교ㆍ고등학교ㆍ특수학교 및 각종학교에 학교운영위원회를 구성ㆍ운영하여야 한다."⟩

/-- 제35조제1항. 정의 선언. -/
def «정의».«학교민원» : LegalTerm .schoolEducation :=
  ⟨"학교민원", "제35조제1항", "이 법에서 “학교민원”이란 학생 또는 보호자 등이 학교에 대하여 다음 각 호의 어느 하나에 해당하는 행위를 하는 것을 말한다.\n1. 제18조의5에 따른 학생의 정서ㆍ행동 지원에 관련된 요구\n2. 제20조의2에 따른 학생생활지도에 관련된 요구\n3. 「학교안전사고 예방 및 보상에 관한 법률」 제2조제4호의 교육활동에 관련된 요구\n4. 그 밖에 학교의 운영에 관련된 요구"⟩

/-- 제48조의2제1항. 설치 선언. -/
def «설치».«고교학점제 지원센터» : Institution .schoolEducation :=
  ⟨"고교학점제 지원센터", "제48조의2제1항", .optional, "교육부장관과 교육감은 고교학점제 운영과 지원을 위하여 고교학점제 지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제60조제1항. 정의 선언. -/
def «정의».«각종학교» : LegalTerm .schoolEducation :=
  ⟨"각종학교", "제60조제1항", "“각종학교”란 제2조제1호부터 제4호까지의 학교와 유사한 교육기관을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제21조의5제2항. 교원 자격 취소 후 2년 미경과 시 검정 제한. -/
abbrev examinationBar (cancelled twoYearsPassed : Prop) : Prop :=
  cancelled ∧ ¬twoYearsPassed

/-- 제31조제3항. 학교운영위원회 정원은 규모 등을 반영한 대통령령상 인원과 같고 법정 범위 안에 있다. -/
abbrev schoolCouncil (members prescribed : Nat) : Prop :=
  5 ≤ members ∧ members ≤ 15 ∧ members = prescribed

/-- 제13조제1항. 여섯 살이 된 해의 다음 해 3월 1일이 원칙이다. -/
abbrev regularEntry (yearTurningSix year month day : Nat) :=
  year = yearTurningSix + 1 ∧ month = 3 ∧ day = 1

/-- 제13조제2항. 원칙과 별도로 허용한 조기·늦은 입학의 연도.
입학한 해 3월 1일부터 졸업할 때까지의 취학의무는 남는다. -/
abbrev alternateEntry (yearTurningSix year : Nat) :=
  year = yearTurningSix ∨ year = yearTurningSix + 2

/-- 제14조제1항. 의무교육대상자에 대하여 대통령령에 따른 면제 또는 유예가 가능한 사유.
질병이 있다는 사실만으로 취학이 불가능하다고 보지 않는다. -/
abbrev mayExcuse (unavoidable cannotAttend decreeCriteria : Prop) :=
  unavoidable ∧ cannotAttend ∧ decreeCriteria

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제11조의2제1항. 교육통계조사 등 중 ‘매년’의 주기. -/
abbrev annual11s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조의2제3항. 교육통계조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제11조의2제5항. 교육통계조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의2제1항. 재심청구 중 ‘15일 이내’. -/
abbrev bound18s2p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제18조의2제1항. 재심청구 중 ‘10일 이내’. -/
abbrev bound18s2p1n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조의2제2항. 재심청구 중 ‘30일 이내’. -/
abbrev bound18s2p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제18조의2제3항. 재심청구 중 ‘60일 이내’. -/
abbrev bound18s2p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제19조제1항제1호. 교직원의 구분 중 ‘100명 이하’. -/
abbrev bound19p1i1 (people : Nat) : Prop :=
  people ≤ 100

/-- 제19조제4항. 교직원의 구분 중 ‘매년’의 주기. -/
abbrev annual19p4 (years : Nat) : Prop :=
  years = 1

/-- 제20조의4제7항. 개별학생교육지원 중 ‘매년’의 주기. -/
abbrev annual20s4p7 (years : Nat) : Prop :=
  years = 1

/-- 제21조제3항. 교원의 자격 중 ‘15년 이상’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제21조의2. 교사 자격 취득의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제3호. 교사 자격 취득의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount21s2i3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제21조의5제1항. 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 학업에 어려움을 겪는 학생에 대한 교육 중 ‘매년’의 주기. -/
abbrev annual28p2 (years : Nat) : Prop :=
  years = 1

/-- 제29조제5항. 교과용 도서 중 ‘30일 이내’. -/
abbrev bound29p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제29조의2제1항. 교육 자료 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조의3제1항. 학교회계의 운영 중 ‘매년’의 주기. -/
abbrev annual30s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조의3제5항. 학교회계의 운영 중 ‘2개월 이내’. -/
abbrev bound30s3p5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제31조제3항. 학교운영위원회의 설치 중 ‘5명 이상 15명 이하’. -/
abbrev bound31p3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 15

/-- 제31조의3제3항. 결격사유 확인을 위한 범죄경력 등 조회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation31s3p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제1항. 학교민원의 정의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제44조제2항. 고등공민학교 중 ‘1년 이상 3년 이하’. -/
abbrev bound44p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 3

/-- 제52조제2항. 근로청소년을 위한 특별학급 등 중 ‘매년’의 주기. -/
abbrev annual52p2 (years : Nat) : Prop :=
  years = 1

/-- 제52조제3항. 근로청소년을 위한 특별학급 등 중 ‘매년’의 주기. -/
abbrev annual52p3 (years : Nat) : Prop :=
  years = 1

/-- 제54조제2항. 고등기술학교 중 ‘1년 이상 3년 이하’. -/
abbrev bound54p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 3

/-- 제54조제4항. 고등기술학교 중 ‘1년 이상’. -/
abbrev bound54p4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제60조의5제1항. 교육비 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조의10. 교육비 지원을 위한 자료 등의 수집 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조제1항. 학교 등의 폐쇄 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조제1항제3호. 학교 등의 폐쇄 중 ‘3개월 이상’. -/
abbrev bound65p1i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제65조의2제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount65s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound67p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제67조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제67조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound67p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제67조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound67p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제67조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound67p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제68조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조제1항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount68p1 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.SchoolEducation
