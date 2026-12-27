import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사립학교법 -/

namespace KoreanLaw.PrivateSchools

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사립학교» : LegalTerm .privateSchools :=
  ⟨"사립학교", "제2조제1호", "“사립학교”란 학교법인, 공공단체 외의 법인 또는 그 밖의 사인(私人)이 설치하는 「유아교육법」 제2조제2호, 「초ㆍ중등교육법」 제2조 및 「고등교육법」 제2조에 따른 학교를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«학교법인» : LegalTerm .privateSchools :=
  ⟨"학교법인", "제2조제2호", "“학교법인”이란 사립학교만을 설치ㆍ경영할 목적으로 이 법에 따라 설립되는 법인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사립학교경영자» : LegalTerm .privateSchools :=
  ⟨"사립학교경영자", "제2조제3호", "“사립학교경영자”란 「유아교육법」, 「초ㆍ중등교육법」, 「고등교육법」 및 이 법에 따라 사립학교를 설치ㆍ경영하는 공공단체 외의 법인(학교법인은 제외한다) 또는 사인을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«임용» : LegalTerm .privateSchools :=
  ⟨"임용", "제2조제4호", "“임용”이란 신규채용, 승진, 전보(轉補), 겸임, 파견, 강임(降任), 휴직, 직위해제, 정직(停職), 강등, 복직, 면직, 해임 및 파면을 말한다."⟩

/-- 제24조의2제1항. 설치 선언. -/
def «설치».«사학분쟁조정위원회» : Institution .privateSchools :=
  ⟨"사학분쟁조정위원회", "제24조의2제1항", .required, "제25조에 따른 임시이사의 선임과 제25조의2에 따른 임시이사의 해임 및 제25조의3에 따른 임시이사가 선임된 학교법인의 정상화 등에 관한 중요 사항을 심의하기 위하여 교육부장관 소속으로 사학분쟁조정위원회(이하 “조정위원회”라 한다)를 둔다."⟩

/-- 제32조의3제1항. 설치 선언. -/
def «설치».«기금운용심의회» : Institution .privateSchools :=
  ⟨"기금운용심의회", "제32조의3제1항", .required, "대학교육기관의 장 및 대학교육기관을 설치ㆍ경영하는 학교법인의 이사장은 제32조의2제3항에 따른 기금의 관리ㆍ운용에 관한 사항을 심의하기 위하여 기금운용심의회를 둔다."⟩

/-- 제35조의2제5항. 설치 선언. -/
def «설치».«사학정비심사위원회» : Institution .privateSchools :=
  ⟨"사학정비심사위원회", "제35조의2제5항", .required, "제1항에 따른 학교법인의 해산, 제2항에 따른 잔여재산의 처분 및 제4항에 따른 재정지원에 관한 사항을 심사하기 위하여 시ㆍ도 교육감 소속으로 사학정비심사위원회를 둔다."⟩

/-- 제53조의4제1항. 설치 선언. -/
def «설치».«교원인사위원회» : Institution .privateSchools :=
  ⟨"교원인사위원회", "제53조의4제1항", .required, "각급 학교(고등기술학교ㆍ고등공민학교ㆍ유치원과 이들에 준하는 각종학교는 제외한다)의 교원(학교의 장은 제외한다)의 임용 등 인사에 관한 중요 사항을 심의하기 위하여 해당 학교에 교원인사위원회를 둔다."⟩

/-- 제62조제1항. 설치 선언. -/
def «설치».«교원징계위원회» : Institution .privateSchools :=
  ⟨"교원징계위원회", "제62조제1항", .qualified, "사립학교 교원의 징계사건 및 제54조의3제6항 각 호 외의 부분 단서에 따른 교원의 임명에 관한 사항을 심의ㆍ의결하기 위하여 그 임용권자의 구분에 따라 학교법인ㆍ사립학교경영자 및 해당 학교에 교원징계위원회를 둔다. 다만, 사립유치원 교원의 징계사건은 「교육공무원법」 제50조에 따라 설치되는 교육공무원 징계위원회에서 심의ㆍ의결한다."⟩

/-- 제62조의3제1항. 설치 선언. -/
def «설치».«징계심의위원회» : Institution .privateSchools :=
  ⟨"징계심의위원회", "제62조의3제1항", .required, "제66조의2 및 제70조의6에 따른 재심의를 위하여 시ㆍ도 교육청에 징계심의위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제2항. 학교법인이 등기사항을 제3자에게 대항하기 위한 등기 요건. -/
abbrev opposability (assertedAgainstThirdParty registered : Prop) : Prop :=
  assertedAgainstThirdParty → registered

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 학교법인이 아니면 설립할 수 없는 사립학교 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제1항. 관할청 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조제3항. 관할청 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 임원 중 ‘7명 이상’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≥ 7

/-- 제14조제1항. 임원 중 ‘2명 이상’. -/
abbrev bound14p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제1항. 임원 중 ‘5명 이상’. -/
abbrev bound14p1n3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제14조제1항. 임원 중 ‘1명 이상’. -/
abbrev bound14p1n4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제14조제4항. 임원 중 ‘5명 이상’. -/
abbrev bound14p4 (people : Nat) : Prop :=
  people ≥ 5

/-- 제14조제5항. 임원 중 ‘30일 이내’. -/
abbrev bound14p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제17조제2항. 이사회의 소집 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 이사회의 소집 중 ‘20일 이내’. -/
abbrev bound17p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제17조제4항. 이사회의 소집 중 ‘7일 이상’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≥ 7

/-- 제20조의2제1항. 임원 취임의 승인취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의3제1항. 임원의 직무집행정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제1항. 임원 선임의 제한 중 ‘2분의 1 이상’. -/
abbrev ratio21p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제21조제1항. 임원 선임의 제한 중 ‘3분의 2 미만’. -/
abbrev ratio21p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part < 2 * base

/-- 제21조제3항. 임원 선임의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제3항. 임원 선임의 제한 중 ‘3년 이상’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제21조제3항. 임원 선임의 제한 중 ‘3분의 1 이상’. -/
abbrev ratio21p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제21조제7항. 임원 선임의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제7항. 임원 선임의 제한 중 ‘3분의 2 이상’. -/
abbrev ratio21p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제22조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조. 임원의 보충 중 ‘2개월 이내’. -/
abbrev bound24 (months : Nat) : Prop :=
  months ≤ 2

/-- 제24조의4제1항. 조정위원회 위원의 자격 기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조의4제1항제1호. 조정위원회 위원의 자격 기준 중 ‘15년 이상’. -/
abbrev bound24s4p1i1 (years : Nat) : Prop :=
  years ≥ 15

/-- 제24조의4제1항제2호. 조정위원회 위원의 자격 기준 중 ‘15년 이상’. -/
abbrev bound24s4p1i2 (years : Nat) : Prop :=
  years ≥ 15

/-- 제24조의4제1항제3호. 조정위원회 위원의 자격 기준 중 ‘15년 이상’. -/
abbrev bound24s4p1i3 (years : Nat) : Prop :=
  years ≥ 15

/-- 제24조의4제1항제4호. 조정위원회 위원의 자격 기준 중 ‘15년 이상’. -/
abbrev bound24s4p1i4 (years : Nat) : Prop :=
  years ≥ 15

/-- 제24조의4제1항제5호. 조정위원회 위원의 자격 기준 중 ‘15년 이상’. -/
abbrev bound24s4p1i5 (years : Nat) : Prop :=
  years ≥ 15

/-- 제25조제1항. 임시이사의 선임 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의2. 임시이사의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의3제4항. 임시이사가 선임된 학교법인의 정상화 중 ‘1회 이상’. -/
abbrev bound25s3p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제25조의3제4항. 임시이사가 선임된 학교법인의 정상화 중 ‘매년’의 주기. -/
abbrev annual25s3p4 (years : Nat) : Prop :=
  years = 1

/-- 제26조제2항. 임원의 보수 제한 중 ‘3분의 1 이상’. -/
abbrev ratio26p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제32조제1항. 재산목록 등의 비치 중 ‘2개월 이내’. -/
abbrev bound32p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제32조의3제2항. 기금운용심의회의 설치 등 중 ‘15명 이내’. -/
abbrev bound32s3p2 (people : Nat) : Prop :=
  people ≤ 15

/-- 제32조의3제2항. 기금운용심의회의 설치 등 중 ‘2명 이상’. -/
abbrev bound32s3p2n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제32조의3제2항. 기금운용심의회의 설치 등 중 ‘2명 이상’. -/
abbrev bound32s3p2n3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제34조제1항. 해산 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제2항. 해산 사유 중 ‘3분의 2 이상’. -/
abbrev ratio34p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제35조제3항. 잔여재산의 귀속 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제3항제1호. 잔여재산의 귀속 중 ‘10년 이내’. -/
abbrev bound35p3i1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제35조의2제3항. 해산 및 잔여재산 귀속에 관한 특례 중 ‘3분의 2 이상’. -/
abbrev ratio35s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제35조의2제4항. 해산 및 잔여재산 귀속에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2제4항제1호. 해산 및 잔여재산 귀속에 관한 특례 중 ‘100분의 30 이내’. -/
abbrev ratio35s2p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제36조제1항. 합병 절차 중 ‘3분의 2 이상’. -/
abbrev ratio36p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제37조제1항. 합병 절차 중 ‘15일 이내’. -/
abbrev bound37p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제37조제2항. 합병 절차 중 ‘2개월 이상’. -/
abbrev bound37p2 (months : Nat) : Prop :=
  months ≥ 2

/-- 제45조제1항. 정관 변경 등 중 ‘3분의 2 이상’. -/
abbrev ratio45p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제45조제2항. 정관 변경 등 중 ‘14일 이내’. -/
abbrev bound45p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제45조제3항. 정관 변경 등 중 ‘30일 이내’. -/
abbrev bound45p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제46조. 수익사업의 정지명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem46 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 해산명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제2항. 학교의 장의 임용 중 ‘3분의 2 이상’. -/
abbrev ratio53p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제53조의2제5항. 학교의 장이 아닌 교원의 임용 중 ‘15일 이내’. -/
abbrev bound53s2p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제53조의2제7항. 학교의 장이 아닌 교원의 임용 중 ‘15일 이상’. -/
abbrev bound53s2p7 (days : Nat) : Prop :=
  days ≥ 15

/-- 제53조의2제9항. 학교의 장이 아닌 교원의 임용 중 ‘30일 이내’. -/
abbrev bound53s2p9 (days : Nat) : Prop :=
  days ≤ 30

/-- 제54조제1항. 임용에 관한 보고 및 해임 등의 요구 중 ‘7일 이내’. -/
abbrev bound54p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제54조제3항. 임용에 관한 보고 및 해임 등의 요구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation54p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제54조의2제1항. 해임 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조의2제1항. 해임 요구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation54s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제54조의3제1항. 임명의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조의3제2항. 임명의 제한 중 ‘3분의 2 이상’. -/
abbrev ratio54s3p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조의3제3항. 임명의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조의3제3항. 임명의 제한 중 ‘3분의 2 이상’. -/
abbrev ratio54s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조의3제4항. 임명의 제한 중 ‘3개월 이내’. -/
abbrev bound54s3p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제54조의3제4항. 임명의 제한 중 ‘3분의 2 이상’. -/
abbrev ratio54s3p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조의3제6항. 임명의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s3p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조의3제7항. 임명의 제한 중 ‘3분의 2 이상’. -/
abbrev ratio54s3p7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조의4제1항. 기간제교원 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조의4제1항제2호. 기간제교원 중 ‘1개월 이상’. -/
abbrev bound54s4p1i2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제54조의4제3항. 기간제교원 중 ‘1년 이내’. -/
abbrev bound54s4p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조제2항. 당연퇴직의 사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount57p2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제58조제1항. 면직의 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조의2제1항. 직위의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조의2제3항. 직위의 해제 중 ‘3개월 이내’. -/
abbrev bound58s2p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제59조제1항. 휴직의 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제59조제1항제5호. 휴직의 사유 중 ‘1년 이상’. -/
abbrev bound59p1i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제59조제1항제7호. 휴직의 사유 중 ‘8세 이하’. -/
abbrev bound59p1i7 (age : Nat) : Prop :=
  age ≤ 8

/-- 제59조제1항제7호의2. 휴직의 사유 중 ‘19세 미만’. -/
abbrev bound59p1i7s2 (age : Nat) : Prop :=
  age < 19

/-- 제59조제1항제12호. 휴직의 사유 중 ‘10년 이상’. -/
abbrev bound59p1i12 (years : Nat) : Prop :=
  years ≥ 10

/-- 제59조제2항. 휴직의 사유 중 ‘3년 이내’. -/
abbrev bound59p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제59조제2항. 휴직의 사유 중 ‘6개월 이내’. -/
abbrev bound59p2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제60조의3제1항. 명예퇴직 중 ‘20년 이상’. -/
abbrev bound60s3p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제61조제1항. 징계의 사유 및 종류 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제61조제4항. 징계의 사유 및 종류 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound61p4 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제61조제5항. 징계의 사유 및 종류 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound61p5 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제61조의2제4항. 의원면직을 신청한 교원의 징계 사유 확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem61s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조제2항. 교원징계위원회의 설치 및 구성 등 중 ‘5명 이상 11명 이하’. -/
abbrev bound62p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 11

/-- 제62조제4항제1호. 교원징계위원회의 설치 및 구성 등 중 ‘2명 이상’. -/
abbrev bound62p4i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제62조제4항제4호. 교원징계위원회의 설치 및 구성 등 중 ‘1명 이상’. -/
abbrev bound62p4i4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제62조의2제2항. 외부위원의 임기 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조의3제2항. 징계심의위원회의 설치 및 구성 등 중 ‘5명 이상 9명 이하’. -/
abbrev bound62s3p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제62조의3제3항제1호. 징계심의위원회의 설치 및 구성 등 중 ‘5년 이상’. -/
abbrev bound62s3p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제62조의3제3항제3호. 징계심의위원회의 설치 및 구성 등 중 ‘20년 이상’. -/
abbrev bound62s3p3i3 (years : Nat) : Prop :=
  years ≥ 20

/-- 제65조제1항. 진상조사 및 의견진술 중 ‘2회 이상’. -/
abbrev bound65p1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제66조제3항. 징계의결 중 ‘3분의 2 이상’. -/
abbrev ratio66p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제66조제4항. 징계의결 중 ‘15일 이내’. -/
abbrev bound66p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제66조의2제5항. 징계의결의 재심의 중 ‘15일 이내’. -/
abbrev bound66s2p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제66조의3제1항. 감사원 조사와의 관계 등 중 ‘10일 이내’. -/
abbrev bound66s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제66조의4제1항. 징계 사유의 시효 중 ‘5년 이내’. -/
abbrev bound66s4p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조의4제1항. 징계 사유의 시효 중 ‘10년 이내’. -/
abbrev bound66s4p1n2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제66조의4제2항. 징계 사유의 시효 중 ‘1개월 미만’. -/
abbrev bound66s4p2 (months : Nat) : Prop :=
  months < 1

/-- 제66조의4제3항. 징계 사유의 시효 중 ‘3개월 미만’. -/
abbrev bound66s4p3 (months : Nat) : Prop :=
  months < 3

/-- 제66조의4제3항. 징계 사유의 시효 중 ‘3개월 이내’. -/
abbrev bound66s4p3n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제66조의6제1항. 보직 등 관리의 원칙 중 ‘5년 이상 10년 이하’. -/
abbrev bound66s6p1 (years : Nat) : Prop :=
  years ≥ 5 ∧ years ≤ 10

/-- 제70조의5제3항. 사무직원에 대한 징계의결 요구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation70s5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제70조의7제1항. 사무직원에 대한 해임 요구 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s7p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제70조의7제1항. 사무직원에 대한 해임 요구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation70s7p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제72조의5제2항. 사학기관 행동강령 중 각 호의 결합(모두). -/
abbrev allItems72s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제72조의5제4항. 사학기관 행동강령 중 각 호의 결합(어느 하나). -/
abbrev anyItem72s5p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제73조. 벌칙 중 ‘3년 이하’. -/
abbrev bound73 (years : Nat) : Prop :=
  years ≤ 3

/-- 제73조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount73 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제73조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조의2. 벌칙 중 ‘2년 이하’. -/
abbrev bound73s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제73조의2. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount73s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제74조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제74조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제74조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제74조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount74p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제74조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount74p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제74조제4항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount74p4 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.PrivateSchools
