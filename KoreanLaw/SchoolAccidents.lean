import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학교안전사고 예방 및 보상에 관한 법률 -/

namespace KoreanLaw.SchoolAccidents

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학교» : LegalTerm .schoolAccidents :=
  ⟨"학교", "제2조제1호", "\"학교\"라 함은 다음 각 목의 어느 하나에 해당하는 기관 또는 시설을 말한다.\n가. 「유아교육법」 제2조제2호의 규정에 따른 유치원(이하 \"유치원\"이라 한다)\n나. 「초ㆍ중등교육법」 제2조의 규정에 따른 학교(이하 \"초ㆍ중등학교\"라 한다)\n다. 「평생교육법」 제20조제2항의 규정에 따라 고등학교 졸업 이하의 학력이 인정되는 평생교육시설(이하 \"평생교육시설\"이라 한다)\n라. 「재외국민의 교육지원 등에 관한 법률」 제2조제3호에 따른 한국학교"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학생» : LegalTerm .schoolAccidents :=
  ⟨"학생", "제2조제2호", "\"학생\"이라 함은 학교에 입학하여 수학하고 있는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«교직원» : LegalTerm .schoolAccidents :=
  ⟨"교직원", "제2조제3호", "\"교직원\"이라 함은 고용형태 및 명칭을 불문하고 학교에서 학생의 교육 또는 학교의 행정을 담당하거나 보조하는 교원 및 직원 등을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«교육활동» : LegalTerm .schoolAccidents :=
  ⟨"교육활동", "제2조제4호", "\"교육활동\"이라 함은 다음 각 목의 어느 하나에 해당하는 활동을 말한다.\n가. 학교의 교육과정 또는 학교의 장(이하 \"학교장\"이라 한다)이 정하는 교육계획 및 교육방침에 따라 학교의 안팎에서 학교장의 관리ㆍ감독하에 행하여지는 수업ㆍ특별활동ㆍ재량활동ㆍ과외활동ㆍ수련활동ㆍ수학여행 등 현장체험활동 또는 체육대회 등의 활동\n나. 등ㆍ하교 및 학교장이 인정하는 각종 행사 또는 대회 등에 참가하여 행하는 활동\n다. 그 밖에 대통령령으로 정하는 시간 중의 활동으로서 가목 및 나목과 관련된 활동"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«교육활동참여자» : LegalTerm .schoolAccidents :=
  ⟨"교육활동참여자", "제2조제5호", "\"교육활동참여자\"란 학생 또는 교직원이 아닌 사람으로서 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 학교장의 승인 또는 학교장의 요청에 따라 교직원의 교육활동을 보조하거나 학생 또는 교직원과 함께 교육활동을 하는 사람\n나. 「비영리민간단체 지원법」 제4조제1항에 따라 등록된 비영리민간단체에서 학생의 등교ㆍ하교 시 교통지도활동 참여에 관하여 미리 서면으로 학교장에게 통지하여 학교장의 승인을 받거나 학교장의 요청에 따라 그 단체의 회원으로서 교통지도활동에 참여하는 사람"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«학교안전사고» : LegalTerm .schoolAccidents :=
  ⟨"학교안전사고", "제2조제6호", "\"학교안전사고\"라 함은 교육활동 중에 발생한 사고로서 학생ㆍ교직원 또는 교육활동참여자의 생명 또는 신체에 피해를 주는 모든 사고 및 학교급식 등 학교장의 관리ㆍ감독에 속하는 업무가 직접 원인이 되어 학생ㆍ교직원 또는 교육활동참여자에게 발생하는 질병으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제4조의2제1항. 설치 선언. -/
def «설치».«학교안전사고예방위원회» : Institution .schoolAccidents :=
  ⟨"학교안전사고예방위원회", "제4조의2제1항", .required, "교육부장관은 다음 각 호의 사항을 심의하기 위하여 교육부장관 소속으로 학교안전사고예방위원회(이하 \"예방위원회\"라 한다)를 둔다.\n1. 기본계획의 수립 및 시행에 대한 평가\n2. 학교안전교육 프로그램 및 교재 개발\n3. 학교안전사고 예방 관련 사업 추진\n4. 그 밖에 학교안전사고 예방과 관련하여 위원장이 회의에 부치는 사항"⟩

/-- 제4조의2제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .schoolAccidents :=
  ⟨"분과위원회", "제4조의2제4항", .optional, "예방위원회의 업무를 효율적으로 수행하기 위하여 예방위원회에 분야별로 분과위원회를 둘 수 있다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«학교안전공제회» : Institution .schoolAccidents :=
  ⟨"학교안전공제회", "제15조제1항", .required, "교육감은 학교안전공제 사업을 실시하기 위하여 해당 시ㆍ도에 학교안전공제회(이하 \"공제회\"라 한다)를 설립한다."⟩

/-- 제28조. 설치 선언. -/
def «설치».«학교안전공제중앙회» : Institution .schoolAccidents :=
  ⟨"학교안전공제중앙회", "제28조", .required, "교육부장관은 학교안전사고 예방 사업과 학교안전공제 사업을 효율적으로 수행하기 위하여 학교안전공제중앙회(이하 \"공제중앙회\"라 한다)를 설립한다."⟩

/-- 제58조제1항. 설치 선언. -/
def «설치».«학교안전공제보상심사위원회» : Institution .schoolAccidents :=
  ⟨"학교안전공제보상심사위원회", "제58조제1항", .required, "제57조의 규정에 따른 심사청구를 심리ㆍ결정하게 하기 위하여 공제회에 학교안전공제보상심사위원회(이하 \"심사위원회\"라 한다)를 둔다."⟩

/-- 제62조제1항. 설치 선언. -/
def «설치».«학교안전공제보상재심사위원회» : Institution .schoolAccidents :=
  ⟨"학교안전공제보상재심사위원회", "제62조제1항", .required, "제61조의 규정에 따른 재심사청구를 심리ㆍ재결하기 위하여 공제중앙회에 학교안전공제보상재심사위원회(이하 \"재심위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 학교안전사고 예방계획의 수립ㆍ시행 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제4조제2항. 학교안전사고 예방계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems4p2 (item1 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item5 ∧ item6

/-- 제4조제4항. 학교안전사고 예방계획의 수립ㆍ시행 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조제5항. 학교안전사고 예방계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p5 (years : Nat) : Prop :=
  years = 1

/-- 제4조제6항. 학교안전사고 예방계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p6 (years : Nat) : Prop :=
  years = 1

/-- 제4조제7항. 학교안전사고 예방계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual4p7 (years : Nat) : Prop :=
  years = 1

/-- 제4조의2제2항. 학교안전사고예방위원회 구성 중 ‘21명 이내’. -/
abbrev bound4s2p2 (people : Nat) : Prop :=
  people ≤ 21

/-- 제4조의2제3항. 학교안전사고예방위원회 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조의2제3항. 학교안전사고예방위원회 구성 중 ‘1명 이상’. -/
abbrev bound4s2p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제10조의2제4항. 학교안전사고 예방활동 단체에 대한 지원 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제1항. 학교안전공제의 피공제자 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제2항. 학교안전공제의 피공제자 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 공제회의 임원 등 중 ‘7인 이상 15인 이내’. -/
abbrev bound19p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제19조제1항. 공제회의 임원 등 중 ‘2인 이내’. -/
abbrev bound19p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제20조제2항. 공제회 임원의 임명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 공제회 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제5항. 이사회 중 ‘7일 이내’. -/
abbrev bound22p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제25조제2항. 지도ㆍ감독 중 ‘3개월 이내’. -/
abbrev bound25p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조제1항. 공제중앙회의 임원 등 중 ‘19인 이내’. -/
abbrev bound30p1 (people : Nat) : Prop :=
  people ≤ 19

/-- 제30조제1항. 공제중앙회의 임원 등 중 ‘2인 이내’. -/
abbrev bound30p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제41조제2항. 공제급여의 청구 및 지급 등 중 ‘14일 이내’. -/
abbrev bound41p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제41조제2항. 공제급여의 청구 및 지급 등 중 ‘14일 이내’. -/
abbrev bound41p2n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제43조제1항. 공제급여의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 피공제자 등에 대한 공제급여금의 청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 부당이득의 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 국가 등의 공제료 부담 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제2항. 심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound57p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제58조제2항. 학교안전공제보상심사위원회 중 ‘9인 이상 15인 이내’. -/
abbrev bound58p2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 15

/-- 제58조제3항. 학교안전공제보상심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제58조제3항제4호. 학교안전공제보상심사위원회 중 ‘5년 이상’. -/
abbrev bound58p3i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제58조제3항제5호. 학교안전공제보상심사위원회 중 ‘10년 이상’. -/
abbrev bound58p3i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제59조제1항. 심사청구에 대한 심리ㆍ결정 중 ‘60일 이내’. -/
abbrev bound59p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제61조제2항. 재심사청구의 제기 중 ‘90일 이내’. -/
abbrev bound61p2 (days : Nat) : Prop :=
  days ≤ 90

/-- 제62조제2항. 학교안전공제보상재심사위원회 중 ‘9인 이상 15인 이내’. -/
abbrev bound62p2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 15

/-- 제62조제3항. 학교안전공제보상재심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제62조제3항제4호. 학교안전공제보상재심사위원회 중 ‘10년 이상’. -/
abbrev bound62p3i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제62조제3항제5호. 학교안전공제보상재심사위원회 중 ‘15년 이상’. -/
abbrev bound62p3i5 (years : Nat) : Prop :=
  years ≥ 15

/-- 제64조. 재결의 효력 중 ‘60일 이내’. -/
abbrev bound64 (days : Nat) : Prop :=
  days ≤ 60

/-- 제71조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound71p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제71조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound71p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제71조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount71p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제72조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제72조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제72조제2항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount72p2 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.SchoolAccidents
