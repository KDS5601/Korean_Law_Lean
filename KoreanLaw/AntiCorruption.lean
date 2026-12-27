import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부패방지 및 국민권익위원회의 설치와 운영에 관한 법률 -/

namespace KoreanLaw.AntiCorruption

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공공기관» : LegalTerm .antiCorruption :=
  ⟨"공공기관", "제2조제1호", "\"공공기관\"이란 다음 각 목의 어느 하나에 해당하는 기관ㆍ단체를 말한다. 다만, 마목의 경우에는 제5장을 적용하는 경우에 한정하여 공공기관으로 본다.\n가. 「정부조직법」에 따른 각급 행정기관과 「지방자치법」에 따른 지방자치단체의 집행기관 및 지방의회\n나. 「지방교육자치에 관한 법률」에 따른 교육행정기관\n다. 「국회법」에 따른 국회, 「법원조직법」에 따른 각급 법원, 「헌법재판소법」에 따른 헌법재판소, 「선거관리위원회법」에 따른 각급 선거관리위원회, 「감사원법」에 따른 감사원, 「고위공직자범죄수사처 설치 및 운영에 관한 법률」에 따른 고위공직자범죄수사처(이하 \"수사처\"라 한다)\n라. 「공직자윤리법」 제3조의2에 따른 공직유관단체(이하 \"공직유관단체\"라 한다)\n마. 「초ㆍ중등교육법」, 「고등교육법」, 「유아교육법」, 그 밖의 다른 법령에 따라 설치된 각급 사립학교 및 「사립학교법」에 따른 학교법인으로서 국가나 지방자치단체로부터 출연금 또는 보조금을 받는 기관"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«행정기관등» : LegalTerm .antiCorruption :=
  ⟨"행정기관등", "제2조제2호", "\"행정기관등\"이란 중앙행정기관, 지방자치단체, 「공공기관의 운영에 관한 법률」 제4조에 따른 기관 및 법령에 따라 행정기관의 권한을 가지고 있거나 그 권한을 위임ㆍ위탁받은 법인ㆍ단체 또는 그 기관이나 개인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공직자» : LegalTerm .antiCorruption :=
  ⟨"공직자", "제2조제3호", "\"공직자\"란 다음 각 목의 어느 하나에 해당하는 자를 말한다. 다만, 다목의 경우에는 제5장을 적용하는 경우에 한정하여 공직자로 본다.\n가. 「국가공무원법」 및 「지방공무원법」에 따른 공무원과 그 밖의 다른 법률에 따라 그 자격ㆍ임용ㆍ교육훈련ㆍ복무ㆍ보수ㆍ신분보장 등에 있어서 공무원으로 인정된 자\n나. 공직유관단체의 장 및 그 직원\n다. 제1호마목에 따른 각급 사립학교의 장과 교직원 및 학교법인의 임직원"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«부패행위» : LegalTerm .antiCorruption :=
  ⟨"부패행위", "제2조제4호", "\"부패행위\"란 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 공직자가 직무와 관련하여 그 지위 또는 권한을 남용하거나 법령을 위반하여 자기 또는 제3자의 이익을 도모하는 행위\n나. 공공기관의 예산사용, 공공기관 재산의 취득ㆍ관리ㆍ처분 또는 공공기관을 당사자로 하는 계약의 체결 및 그 이행에 있어서 법령에 위반하여 공공기관에 대하여 재산상 손해를 가하는 행위\n다. 가목과 나목에 따른 행위나 그 은폐를 강요, 권고, 제의, 유인하는 행위"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«고충민원» : LegalTerm .antiCorruption :=
  ⟨"고충민원", "제2조제5호", "\"고충민원\"이란 행정기관등의 위법ㆍ부당하거나 소극적인 처분(사실행위 및 부작위를 포함한다) 및 불합리한 행정제도로 인하여 국민의 권리를 침해하거나 국민에게 불편 또는 부담을 주는 사항에 관한 민원(현역장병 및 군 관련 의무복무자의 고충민원을 포함한다)을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«신청인» : LegalTerm .antiCorruption :=
  ⟨"신청인", "제2조제6호", "\"신청인\"이란 이 법에 따른 국민권익위원회 또는 시민고충처리위원회에 대하여 고충민원을 신청한 개인ㆍ법인 또는 단체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«불이익조치» : LegalTerm .antiCorruption :=
  ⟨"불이익조치", "제2조제7호", "\"불이익조치\"란 다음 각 목의 어느 하나에 해당하는 조치를 말한다.\n가. 파면, 해임, 해고, 그 밖에 신분상실에 해당하는 불이익조치\n나. 징계, 정직, 감봉, 강등, 승진 제한, 그 밖에 부당한 인사조치\n다. 전보, 전근, 직무 미부여, 직무 재배치, 그 밖에 본인의 의사에 반하는 인사조치\n라. 성과평가 또는 동료평가 등의 차별과 그에 따른 임금 또는 상여금 등의 차별 지급\n마. 교육 또는 훈련 등 자기계발 기회의 취소, 예산 또는 인력 등 가용자원의 제한 또는 제거, 보안정보 또는 비밀정보 사용의 정지 또는 취급 자격의 취소, 그 밖에 근무조건 등에 부정적 영향을 미치는 차별 또는 조치\n바. 주의 대상자 명단 작성 또는 그 명단의 공개, 집단 따돌림, 폭행 또는 폭언, 그 밖에 정신적ㆍ신체적 손상을 가져오는 행위\n사. 직무에 대한 부당한 감사(監査) 또는 조사나 그 결과의 공개\n아. 인가ㆍ허가 등의 취소, 그 밖에 행정적 불이익을 주는 행위\n자. 물품계약 또는 용역계약의 해지(解止), 그 밖에 경제적 불이익을 주는 조치"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«시민사회단체» : LegalTerm .antiCorruption :=
  ⟨"시민사회단체", "제2조제8호", "\"시민사회단체\"란 「비영리민간단체 지원법」 제4조에 따라 중앙행정기관의 장, 시ㆍ도지사나 특례시의 장에게 등록을 한 비영리민간단체를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«시민고충처리위원회» : LegalTerm .antiCorruption :=
  ⟨"시민고충처리위원회", "제2조제9호", "\"시민고충처리위원회\"란 지방자치단체 및 그 소속 기관(법령에 따라 지방자치단체나 그 소속 기관의 권한을 위임 또는 위탁받은 법인ㆍ단체 또는 그 기관이나 개인을 포함한다. 이하 같다)에 대한 고충민원의 처리와 이에 관련된 제도개선을 위하여 제32조에 따라 설치되는 기관을 말한다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«국민권익위원회» : Institution .antiCorruption :=
  ⟨"국민권익위원회", "제11조제1항", .required, "고충민원의 처리와 이에 관련된 불합리한 행정제도를 개선하고, 부패의 발생을 예방하며 부패행위를 효율적으로 규제하도록 하기 위하여 국무총리 소속으로 국민권익위원회(이하 \"위원회\"라 한다)를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«소위원회» : Institution .antiCorruption :=
  ⟨"소위원회", "제20조제1항", .optional, "위원회는 고충민원의 처리와 관련하여 다음 각 호의 어느 하나에 해당되지 아니하는 사항을 심의ㆍ의결하게 하기 위하여 3인의 위원으로 구성하는 위원회(이하 \"소위원회\"라 한다)를 둘 수 있다.\n1. 제46조에 따른 시정을 권고하는 사항 중 다수인의 이해와 관련된 사안 등 대통령령으로 정하는 사항\n2. 제47조에 따른 제도개선을 권고하는 사항\n3. 제51조제1항에 따른 감사의뢰의 결정에 관한 사항\n4. 위원회의 종전 의결례를 변경할 필요가 있는 사항\n5. 소위원회가 위원회에서 직접 처리하도록 의결한 사항\n6. 그 밖에 위원회에서 처리하는 것이 필요하다고 위원장이 인정하는 사항"⟩

/-- 제21조. 설치 선언. -/
def «설치».«분과위원회» : Institution .antiCorruption :=
  ⟨"분과위원회", "제21조", .optional, "위원회의 업무를 효율적으로 수행하기 위하여 위원회에 분야별로 분과위원회를 둘 수 있다."⟩

/-- 제32조제1항. 설치 선언. -/
def «설치».«시민고충처리위원회» : Institution .antiCorruption :=
  ⟨"시민고충처리위원회", "제32조제1항", .optional, "지방자치단체 및 그 소속 기관에 관한 고충민원의 처리와 행정제도의 개선 등을 위하여 각 지방자치단체에 시민고충처리위원회를 둘 수 있다."⟩

/-- 제69조제1항. 설치 선언. -/
def «설치».«보상심의위원회» : Institution .antiCorruption :=
  ⟨"보상심의위원회", "제69조제1항", .required, "위원회는 제68조에 따른 포상금ㆍ보상금ㆍ구조금의 지급에 관한 사항을 심의ㆍ의결하기 위하여 보상심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제13조제2항. 위원회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제13조제2항제1호. 위원회의 구성 중 ‘8년 이상’. -/
abbrev bound13p2i1 (years : Nat) : Prop :=
  years ≥ 8

/-- 제13조제2항제2호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound13p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제13조제2항제4호. 위원회의 구성 중 ‘10년 이상’. -/
abbrev bound13p2i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제13조제2항제5호. 위원회의 구성 중 ‘4년 이상’. -/
abbrev bound13p2i5 (years : Nat) : Prop :=
  years ≥ 4

/-- 제15조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제3항. 직무상 독립과 신분보장 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제4항. 직무상 독립과 신분보장 중 ‘3분의 2 이상’. -/
abbrev ratio16p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제18조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제1항. 위원회의 의결 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes19p1 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제20조제1항. 소위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조제1항. 운영상황의 보고 및 공표 등 중 ‘매년’의 주기. -/
abbrev annual26p1 (years : Nat) : Prop :=
  years = 1

/-- 제29조제2항. 의견청취 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항. 시민고충처리위원회 위원의 자격요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제33조제1항제4호. 시민고충처리위원회 위원의 자격요건 등 중 ‘5년 이상’. -/
abbrev bound33p1i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제33조제3항. 시민고충처리위원회 위원의 자격요건 등 중 ‘30일 이내’. -/
abbrev bound33p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제1항. 운영상황의 보고 및 공표 등 중 ‘매년’의 주기. -/
abbrev annual37p1 (years : Nat) : Prop :=
  years = 1

/-- 제39조제3항. 고충민원의 신청 및 접수 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제1항. 고충민원의 이송 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제50조제1항. 처리결과의 통보 등 중 ‘30일 이내’. -/
abbrev bound50p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제54조제1항. 권익위원회 상호간의 관계 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation54p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조제3항제3호. 신고내용의 확인 및 이첩 등 중 ‘2회 이상’. -/
abbrev bound59p3i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제59조제8항. 신고내용의 확인 및 이첩 등 중 ‘60일 이내’. -/
abbrev bound59p8 (days : Nat) : Prop :=
  days ≤ 60

/-- 제59조제8항. 신고내용의 확인 및 이첩 등 중 ‘30일 이내’. -/
abbrev bound59p8n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제60조제1항. 조사결과의 처리 중 ‘60일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제60조제2항. 조사결과의 처리 중 ‘10일 이내’. -/
abbrev bound60p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제60조제5항. 조사결과의 처리 중 ‘30일 이내’. -/
abbrev bound60p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제60조제6항. 조사결과의 처리 중 ‘7일 이내’. -/
abbrev bound60p6 (days : Nat) : Prop :=
  days ≤ 7

/-- 제62조의2제2항. 신분보장 등의 조치 신청 등 중 ‘1년 이내’. -/
abbrev bound62s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조의2제2항. 신분보장 등의 조치 신청 등 중 ‘1년 이내’. -/
abbrev bound62s2p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제62조의2제3항. 신분보장 등의 조치 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조의2제4항. 신분보장 등의 조치 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조의3제1항. 신분보장 등의 조치 결정 등 중 ‘30일 이내’. -/
abbrev bound62s3p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제62조의3제2항. 신분보장 등의 조치 결정 등 중 ‘30일 이내’. -/
abbrev bound62s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제62조의4제1항. 행정소송의 제기 등 중 ‘30일 이내’. -/
abbrev bound62s4p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제62조의5제1항. 불이익조치 절차의 일시정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제62조의5제1항. 불이익조치 절차의 일시정지 중 ‘45일 이내’. -/
abbrev bound62s5p1 (days : Nat) : Prop :=
  days ≤ 45

/-- 제62조의6제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount62s6p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제64조제3항. 신고자의 비밀보장 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation64p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제68조제3항. 포상 및 보상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제68조제6항. 포상 및 보상 등 중 ‘3년 이내’. -/
abbrev bound68p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제68조의2제2항. 자료요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation68s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제70조제1항. 보상금의 지급결정 등 중 ‘90일 이내’. -/
abbrev bound70p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제70조의2제1항. 보상금 등의 상환 및 환수 중 ‘3개월 이내’. -/
abbrev bound70s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제70조의2제2항. 보상금 등의 상환 및 환수 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제72조제1항. 감사청구권 중 ‘18세 이상’. -/
abbrev bound72p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제74조제2항. 감사실시의 결정 중 ‘30일 이내’. -/
abbrev bound74p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제74조제3항. 감사실시의 결정 중 ‘10일 이내’. -/
abbrev bound74p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제75조제1항. 감사청구에 의한 감사 중 ‘60일 이내’. -/
abbrev bound75p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제75조제2항. 감사청구에 의한 감사 중 ‘10일 이내’. -/
abbrev bound75p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제82조제1항. 비위면직자 등의 취업제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제1항제2호. 비위면직자 등의 취업제한 중 ‘300만원 이상’(원 단위). -/
abbrev amount82p1i2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제87조. 업무상 비밀누설죄 중 ‘5년 이하’. -/
abbrev bound87 (years : Nat) : Prop :=
  years ≤ 5

/-- 제87조. 업무상 비밀누설죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount87 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제88조. 인적사항 공개 등 금지 위반의 죄 중 ‘5년 이하’. -/
abbrev bound88 (years : Nat) : Prop :=
  years ≤ 5

/-- 제88조. 인적사항 공개 등 금지 위반의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount88 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제88조의2. 자료ㆍ정보의 목적 외 사용 등 금지 위반의 죄 중 ‘2년 이하’. -/
abbrev bound88s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제88조의2. 자료ㆍ정보의 목적 외 사용 등 금지 위반의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount88s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제89조. 비위면직자등의 취업제한 위반의 죄 중 ‘2년 이하’. -/
abbrev bound89 (years : Nat) : Prop :=
  years ≤ 2

/-- 제89조. 비위면직자등의 취업제한 위반의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount89 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제90조제1항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제1항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘3년 이하’. -/
abbrev bound90p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제90조제1항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount90p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제90조제2항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제90조제2항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘2년 이하’. -/
abbrev bound90p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제90조제2항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount90p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제90조제3항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘1년 이하’. -/
abbrev bound90p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제90조제3항. 불이익조치 및 신분보장등조치결정 불이행의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount90p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제91조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount91p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제91조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount91p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제91조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount91p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.AntiCorruption
