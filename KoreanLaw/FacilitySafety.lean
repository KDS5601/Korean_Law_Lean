import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 시설물의 안전 및 유지관리에 관한 특별법 -/

namespace KoreanLaw.FacilitySafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«시설물» : LegalTerm .facilitySafety :=
  ⟨"시설물", "제2조제1호", "\"시설물\"이란 건설공사를 통하여 만들어진 교량ㆍ터널ㆍ항만ㆍ댐ㆍ건축물 등 구조물과 그 부대시설로서 제7조 각 호에 따른 제1종시설물, 제2종시설물 및 제3종시설물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«관리주체» : LegalTerm .facilitySafety :=
  ⟨"관리주체", "제2조제2호", "\"관리주체\"란 관계 법령에 따라 해당 시설물의 관리자로 규정된 자나 해당 시설물의 소유자를 말한다. 이 경우 해당 시설물의 소유자와의 관리계약 등에 따라 시설물의 관리책임을 진 자는 관리주체로 보며, 관리주체는 공공관리주체(公共管理主體)와 민간관리주체(民間管理主體)로 구분한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공공관리주체» : LegalTerm .facilitySafety :=
  ⟨"공공관리주체", "제2조제3호", "\"공공관리주체\"란 다음 각 목의 어느 하나에 해당하는 관리주체를 말한다.\n가. 국가ㆍ지방자치단체\n나. 「공공기관의 운영에 관한 법률」 제4조에 따른 공공기관\n다. 「지방공기업법」에 따른 지방공기업"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«민간관리주체» : LegalTerm .facilitySafety :=
  ⟨"민간관리주체", "제2조제4호", "\"민간관리주체\"란 공공관리주체 외의 관리주체를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«안전점검» : LegalTerm .facilitySafety :=
  ⟨"안전점검", "제2조제5호", "\"안전점검\"이란 경험과 기술을 갖춘 자가 육안이나 점검기구 등으로 검사하여 시설물에 내재(內在)되어 있는 위험요인을 조사하는 행위를 말하며, 점검목적 및 점검수준을 고려하여 국토교통부령으로 정하는 바에 따라 정기안전점검 및 정밀안전점검으로 구분한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«정밀안전진단» : LegalTerm .facilitySafety :=
  ⟨"정밀안전진단", "제2조제6호", "\"정밀안전진단\"이란 시설물의 물리적ㆍ기능적 결함을 발견하고 그에 대한 신속하고 적절한 조치를 하기 위하여 구조적 안전성과 결함의 원인 등을 조사ㆍ측정ㆍ평가하여 보수ㆍ보강 등의 방법을 제시하는 행위를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«긴급안전점검» : LegalTerm .facilitySafety :=
  ⟨"긴급안전점검", "제2조제7호", "\"긴급안전점검\"이란 시설물의 붕괴ㆍ전도 등으로 인한 재난 또는 재해가 발생할 우려가 있는 경우에 시설물의 물리적ㆍ기능적 결함을 신속하게 발견하기 위하여 실시하는 점검을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«내진성능평가» : LegalTerm .facilitySafety :=
  ⟨"내진성능평가", "제2조제8호", "\"내진성능평가(耐震性能評價)\"란 지진으로부터 시설물의 안전성을 확보하고 기능을 유지하기 위하여 「지진ㆍ화산재해대책법」 제14조제1항에 따라 시설물별로 정하는 내진설계기준(耐震設計基準)에 따라 시설물이 지진에 견딜 수 있는 능력을 평가하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«도급» : LegalTerm .facilitySafety :=
  ⟨"도급", "제2조제9호", "\"도급(都給)\"이란 원도급ㆍ하도급ㆍ위탁, 그 밖에 명칭 여하에도 불구하고 안전점검ㆍ정밀안전진단이나 긴급안전점검, 유지관리 또는 성능평가를 완료하기로 약정하고, 상대방이 그 일의 결과에 대하여 대가를 지급하기로 한 계약을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«하도급» : LegalTerm .facilitySafety :=
  ⟨"하도급", "제2조제10호", "\"하도급\"이란 도급받은 안전점검ㆍ정밀안전진단이나 긴급안전점검, 유지관리 또는 성능평가 용역의 전부 또는 일부를 도급하기 위하여 수급인(受給人)이 제3자와 체결하는 계약을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«유지관리» : LegalTerm .facilitySafety :=
  ⟨"유지관리", "제2조제11호", "\"유지관리\"란 완공된 시설물의 기능을 보전하고 시설물이용자의 편의와 안전을 높이기 위하여 시설물을 일상적으로 점검ㆍ정비하고 손상된 부분을 원상복구하며 경과시간에 따라 요구되는 시설물의 개량ㆍ보수ㆍ보강에 필요한 활동을 하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«성능평가» : LegalTerm .facilitySafety :=
  ⟨"성능평가", "제2조제12호", "\"성능평가\"란 시설물의 기능을 유지하기 위하여 요구되는 시설물의 구조적 안전성, 내구성, 사용성 등의 성능을 종합적으로 평가하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«하자담보책임기간» : LegalTerm .facilitySafety :=
  ⟨"하자담보책임기간", "제2조제13호", "\"하자담보책임기간\"이란 「건설산업기본법」과 「공동주택관리법」 등 관계 법령에 따른 하자담보책임기간 또는 하자보수기간 등을 말한다."⟩

/-- 제21조의2제2항. 설치 선언. -/
def «설치».«결과보고서 작성 준수사항 위반자 명단 공표심의위원회» : Institution .facilitySafety :=
  ⟨"결과보고서 작성 준수사항 위반자 명단 공표심의위원회", "제21조의2제2항", .required, "제1항에 따른 명단 공표 여부를 심의하기 위하여 국토교통부에 결과보고서 작성 준수사항 위반자 명단 공표심의위원회(이하 이 조에서 \"심의위원회\"라 한다)를 둔다."⟩

/-- 제38조의2제1항. 설치 선언. -/
def «설치».«안전진단전문협회» : Institution .facilitySafety :=
  ⟨"안전진단전문협회", "제38조의2제1항", .optional, "안전진단전문기관은 시설물 안전 산업의 건전한 발전과 시설물의 안전 및 유지관리에 관한 기술개발 등을 위하여 안전진단전문협회(이하 \"협회\"라 한다)를 설립할 수 있다."⟩

/-- 제58조제4항. 설치 선언. -/
def «설치».«중앙시설물사고조사위원회» : Institution .facilitySafety :=
  ⟨"중앙시설물사고조사위원회", "제58조제4항", .optional, "국토교통부장관은 대통령령으로 정하는 규모 이상의 피해가 발생한 시설물의 사고조사 등을 위하여 필요하다고 인정되는 때에는 중앙시설물사고조사위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제58조제5항. 설치 선언. -/
def «설치».«시설물사고조사위원회» : Institution .facilitySafety :=
  ⟨"시설물사고조사위원회", "제58조제5항", .optional, "중앙행정기관의 장이나 지방자치단체의 장은 해당 기관이 지도ㆍ감독하는 관리주체의 시설물에 대한 붕괴ㆍ파손 등의 사고조사 등을 위하여 필요하다고 인정되는 때에는 시설물사고조사위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제60조제3항. 설치 선언. -/
def «설치».«정밀안전점검ㆍ정밀안전진단평가위원회» : Institution .facilitySafety :=
  ⟨"정밀안전점검ㆍ정밀안전진단평가위원회", "제60조제3항", .required, "제2항제2호에 따른 정밀안전점검 또는 정밀안전진단 실시결과의 평가에 관한 권한을 위탁받은 기관은 평가의 공정성과 전문성을 확보하기 위하여 대통령령으로 정하는 바에 따라 정밀안전점검ㆍ정밀안전진단평가위원회를 설치하고 그 심의를 거쳐야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조제2항. 제3종시설물 지정ㆍ고시 후 서류 제출 의무와 기한. -/
abbrev filing (designated announced submitted : Prop) (monthsElapsed : Nat) : Prop :=
  designated ∧ announced → submitted ∧ monthsElapsed ≤ 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제2항. 국가 등의 책무 중 ‘매년’의 주기. -/
abbrev annual3p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제1항. 시설물의 안전 및 유지관리 기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 시설물의 안전 및 유지관리 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제2항. 시설물의 안전 및 유지관리계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조제8항. 시설물의 안전 및 유지관리계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제9조제2항. 설계도서 등의 제출 등 중 ‘1개월 이내’. -/
abbrev bound9p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제9조제5항. 설계도서 등의 제출 등 중 ‘10일 이상 60일 이내’. -/
abbrev bound9p5 (days : Nat) : Prop :=
  days ≥ 10 ∧ days ≤ 60

/-- 제9조제8항. 설계도서 등의 제출 등 중 ‘1개월 이내’. -/
abbrev bound9p8 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제3항. 설계도서 등의 열람 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제2항. 정밀안전진단의 실시 중 ‘1년 이내’. -/
abbrev bound12p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제12조제3항. 정밀안전진단의 실시 중 각 호의 결합(모두). -/
abbrev allItems12p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제18조제2항. 정밀안전점검 또는 정밀안전진단 실시결과에 대한 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제19조제6항. 소규모 취약시설의 안전점검 등 중 ‘매년’의 주기. -/
abbrev annual19p6 (years : Nat) : Prop :=
  years = 1

/-- 제21조의2제1항. 결과보고서 작성 준수사항 위반자에 대한 명단 공표 중 ‘3회 이상’. -/
abbrev bound21s2p1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제21조의2제3항. 결과보고서 작성 준수사항 위반자에 대한 명단 공표 중 ‘1개월 이상’. -/
abbrev bound21s2p3 (months : Nat) : Prop :=
  months ≥ 1

/-- 제24조제1항. 시설물의 보수ㆍ보강 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제3항. 안전점검등의 대행 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 하도급 제한 등 중 ‘100분의 50 이하’. -/
abbrev ratio27p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 50 * base

/-- 제28조제3항. 안전진단전문기관의 등록 등 중 ‘30일 이내’. -/
abbrev bound28p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제28조제6항. 안전진단전문기관의 등록 등 중 ‘1년 이상’. -/
abbrev bound28p6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제31조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제31조제1항. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound31p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제31조제1항제2호. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound31p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제31조제1항제10호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound31p1i10 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조제2항. 행정처분 후의 업무수행 중 ‘30일 이내’. -/
abbrev bound33p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제36조제2항. 안전점검등 및 성능평가 실적의 관리 등 중 ‘매년’의 주기. -/
abbrev annual36p2 (years : Nat) : Prop :=
  years = 1

/-- 제38조의3제1항. 협회 설립의 인가 절차 등 중 ‘50인 이상’. -/
abbrev bound38s3p1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제40조제2항. 시설물의 성능평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조. 시설물의 안전 및 유지관리 예산의 확보 중 ‘매년’의 주기. -/
abbrev annual57 (years : Nat) : Prop :=
  years = 1

/-- 제59조제2항. 실태점검 중 ‘1회 이상’. -/
abbrev bound59p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제59조제3항. 실태점검 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제61조의2제1항. 이행강제금 중 각 호의 결합(어느 하나). -/
abbrev anyItem61s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조의2제1항. 이행강제금 중 ‘100만원 이하’(원 단위). -/
abbrev amount61s2p1 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제62조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem62 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제63조제1항. 벌칙 중 ‘1년 이상 10년 이하’. -/
abbrev bound63p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제63조제2항. 벌칙 중 ‘5년 이상’. -/
abbrev bound63p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제64조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제64조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount64p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제64조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound64p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제64조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount64p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제65조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제65조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound65p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제65조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount65p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제65조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제65조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound65p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제65조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount65p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제65조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p3 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제65조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound65p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제65조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount65p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제66조제1항. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount66p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제67조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제67조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount67p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제67조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p2 (item1 item2 item2s2 item2s3 item3 item3s2 item4 item5 item6 item6s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item8

/-- 제67조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount67p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제67조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p3 (item1 item2 item2s2 item2s3 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3

/-- 제67조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제67조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p4 (item1 item2 item6 item8 item9 item10 item11 item12 item13 item14 item15 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item6 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item17

/-- 제67조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount67p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.FacilitySafety
