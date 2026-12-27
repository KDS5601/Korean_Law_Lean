import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국민투표법 -/

namespace KoreanLaw.Referendum

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«투표인» : LegalTerm .referendum :=
  ⟨"투표인", "제2조제1호", "“투표인”이란 투표권이 있는 사람으로서 투표인명부 또는 재외투표인명부에 올라 있는 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«헌법개정안» : LegalTerm .referendum :=
  ⟨"헌법개정안", "제2조제2호", "“헌법개정안”이란 「대한민국헌법」 제129조에 따라 대통령이 공고한 헌법개정안을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국민투표안» : LegalTerm .referendum :=
  ⟨"국민투표안", "제2조제3호", "“국민투표안”이란 「대한민국헌법」 제72조에 따라 외교ㆍ국방ㆍ통일 기타 국가안위에 관한 중요정책을 국민투표에 부치거나 「대한민국헌법」 제130조제1항 및 제2항에 따라 국회에서 의결된 헌법개정안을 국민투표에 부치기 위해서 제15조에 따라 대통령이 공고한 국민투표안을 말한다."⟩

/-- 제22조제1항. 정의 선언. -/
def «정의».«국민투표운동» : LegalTerm .referendum :=
  ⟨"국민투표운동", "제22조제1항", "이 법에서 “국민투표운동”이란 국민투표의 대상이 되는 사항에 관하여 찬성 또는 반대하게 하거나 여러 가지 사항 중 하나를 지지하게 하는 행위를 말한다."⟩

/-- 제32조제2항. 정의 선언. -/
def «정의».«대담» : LegalTerm .referendum :=
  ⟨"대담", "제32조제2항", "제1항에서 “대담”이란 1명의 대담자가 국민투표안에 관하여 사회자 또는 질문자의 질문에 대하여 답변하는 것을 말하고, “토론”이란 2명 이상의 토론자가 사회자의 주관하에 국민투표안에 관한 주제에 대하여 사회자를 통하여 질문ㆍ답변하는 것을 말한다."⟩

/-- 제52조제1항. 설치 선언. -/
def «설치».«재외국민투표관리위원회» : Institution .referendum :=
  ⟨"재외국민투표관리위원회", "제52조제1항", .required, "중앙선거관리위원회는 다음 각 호의 구분에 따른 날부터 10일 이내에 「공직선거법」 제218조제1항 본문에 따른 공관(이하 “공관”이라 한다)마다 재외국민투표의 공정한 관리를 위하여 재외국민투표관리위원회를 설치하고 국민투표일 후 30일까지 운영하여야 한다.\n1. 중요정책에 대한 국민투표: 대통령이 국민투표일을 공고한 날\n2. 헌법개정안에 대한 국민투표: 대통령이 헌법개정안을 공고한 날"⟩

/-- 제63조. 정의 선언. -/
def «정의».«동시실시» : LegalTerm .referendum :=
  ⟨"동시실시", "제63조", "이 법에서 “동시실시”란 국민투표와 「공직선거법」 제2조에 따른 선거 또는 「지방교육자치에 관한 법률」에 따른 교육감선거를 같은 날에 실시하는 것을 말한다."⟩

/-- 제93조제5항. 설치 선언. -/
def «설치».«전자국민투표추진협의회» : Institution .referendum :=
  ⟨"전자국민투표추진협의회", "제93조제5항", .optional, "중앙선거관리위원회는 제4항 본문의 협의를 위하여 국회에 교섭단체를 구성한 정당이 참여하는 전자국민투표추진협의회를 설치ㆍ운영할 수 있다."⟩

/-- 제119조제2항. 설치 선언. -/
def «설치».«포상금심사위원회» : Institution .referendum :=
  ⟨"포상금심사위원회", "제119조제2항", .required, "중앙선거관리위원회 및 시ㆍ도선거관리위원회는 제1항에 따른 포상금 지급의 심사를 위하여 중앙선거관리위원회규칙으로 정하는 바에 따라 각각 포상금심사위원회를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제2항. 명부 작성기간 만료일 후 사본 교부신청. -/
abbrev rollCopy (written toDistrictHead : Prop) (daysAfter : Nat) : Prop :=
  written ∧ toDistrictHead ∧ daysAfter ≤ 5

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 공정국민투표지원단 등 중 ‘10명 이하’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 10

/-- 제6조제2항. 공정국민투표지원단 등 중 ‘5명 이상 10명 이하’. -/
abbrev bound6p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 10

/-- 제7조. 투표참관인 등의 신분보장 중 ‘3년 이상’. -/
abbrev bound7 (years : Nat) : Prop :=
  years ≥ 3

/-- 제16조제1항. 투표인명부 작성 등 중 ‘5일 이내’. -/
abbrev bound16p1 (days : Nat) : Prop :=
  days ≤ 5

/-- 제17조제1항. 명부사본의 교부 중 ‘24시간 이내’. -/
abbrev bound17p1 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제23조제3항제1호. 투표운동의 원칙 및 한계 중 ‘20명 이하’. -/
abbrev bound23p3i1 (people : Nat) : Prop :=
  people ≤ 20

/-- 제24조. 투표운동을 할 수 없는 사람 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제24조제5호. 투표운동을 할 수 없는 사람 중 ‘100분의 50 이상’. -/
abbrev ratio24i5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제25조. 단체의 투표운동금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제26조. 전화 등 이용 투표운동 중 각 호의 결합(어느 하나). -/
abbrev anyItem26 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 언론기관 등의 대담ㆍ토론회 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제2항. 언론기관 등의 대담ㆍ토론회 중 ‘2명 이상’. -/
abbrev bound32p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제33조제1항. 중앙선거방송토론위원회 주관 토론회 중 ‘1회 이상’. -/
abbrev bound33p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제35조제1항. 시설물ㆍ인쇄물 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제2항. 시설물ㆍ인쇄물 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조. 투표운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제46조제1항. 무효투표 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조제2항. 무효투표 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제3항. 무효투표 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제3항제2호. 무효투표 중 ‘2회 이상’. -/
abbrev bound46p3i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제46조제4항. 무효투표 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제52조제1항. 재외국민투표관리위원회 설치 등 중 ‘10일 이내’. -/
abbrev bound52p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제53조제1항. 국외부재자신고 및 재외투표인 등록신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제2항. 국외부재자신고 및 재외투표인 등록신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조제2항. 국외투표운동 방법에 관한 특례 중 ‘5회 이내’. -/
abbrev bound56p2 (times : Nat) : Prop :=
  times ≤ 5

/-- 제57조. 재외투표소의 투표 중 ‘6일 이내’. -/
abbrev bound57 (days : Nat) : Prop :=
  days ≤ 6

/-- 제64조. 사이버공정국민투표지원단에 관한 특례 중 ‘10명 이하’. -/
abbrev bound64 (people : Nat) : Prop :=
  people ≤ 10

/-- 제75조제1항. 국민투표 무효의 소송 중 ‘20일 이내’. -/
abbrev bound75p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제80조제1항. 국민투표의 전부무효로 인한 재투표 중 ‘60일 이내’. -/
abbrev bound80p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제80조제2항. 국민투표의 전부무효로 인한 재투표 중 ‘10일 이내’. -/
abbrev bound80p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제81조제2항. 국민투표의 일부무효로 인한 재투표 중 ‘20일 이내’. -/
abbrev bound81p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제83조제3항. 천재지변 등으로 인한 재투표 중 ‘20일 이내’. -/
abbrev bound83p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제87조제3항. 정보통신망을 이용한 불법 게시물의 삭제 등 중 ‘3일 이내’. -/
abbrev bound87p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제88조제3항. 통신관련 국민투표범죄의 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem88p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조제5항. 통신관련 국민투표범죄의 조사 중 ‘30일 이내’. -/
abbrev bound88p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제88조제5항. 통신관련 국민투표범죄의 조사 중 ‘10일 이내’. -/
abbrev bound88p5n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제94조제1항. 매수 및 이해유도죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제94조제1항. 매수 및 이해유도죄 중 ‘5년 이하’. -/
abbrev bound94p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제94조제1항. 매수 및 이해유도죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount94p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제94조제2항. 매수 및 이해유도죄 중 ‘7년 이하’. -/
abbrev bound94p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제96조제1항. 국민투표자유방해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem96p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제96조제1항. 국민투표자유방해죄 중 ‘10년 이하’. -/
abbrev bound96p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제96조제1항. 국민투표자유방해죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount96p1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제96조제1항. 국민투표자유방해죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount96p1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제96조제2항. 국민투표자유방해죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound96p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제96조제2항. 국민투표자유방해죄 중 ‘5년 이하’. -/
abbrev bound96p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제96조제3항제1호. 국민투표자유방해죄 중 ‘5년 이상’. -/
abbrev bound96p3i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제96조제3항제2호. 국민투표자유방해죄 중 ‘3년 이상’. -/
abbrev bound96p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제96조제3항제3호. 국민투표자유방해죄 중 ‘7년 이하’. -/
abbrev bound96p3i3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제97조. 군인에 의한 국민투표자유방해죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound97 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제97조. 군인에 의한 국민투표자유방해죄 중 ‘5년 이하’. -/
abbrev bound97n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조. 직권남용에 의한 국민투표자유방해죄 중 ‘7년 이하’. -/
abbrev bound98 (years : Nat) : Prop :=
  years ≤ 7

/-- 제99조제1항. 선장 등에 의한 국민투표자유방해죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조제1항. 선장 등에 의한 국민투표자유방해죄 등 중 ‘1년 이상 10년 이하’. -/
abbrev bound99p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제99조제2항. 선장 등에 의한 국민투표자유방해죄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제99조제2항. 선장 등에 의한 국민투표자유방해죄 등 중 ‘10년 이하’. -/
abbrev bound99p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제99조제2항. 선장 등에 의한 국민투표자유방해죄 등 중 ‘500만원 이상’(원 단위). -/
abbrev amount99p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제99조제2항. 선장 등에 의한 국민투표자유방해죄 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount99p2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제100조제1항. 현수막, 그 밖의 선전시설 등에 대한 방해죄 중 ‘2년 이하’. -/
abbrev bound100p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제100조제1항. 현수막, 그 밖의 선전시설 등에 대한 방해죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount100p1 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제100조제2항. 현수막, 그 밖의 선전시설 등에 대한 방해죄 중 ‘3년 이하’. -/
abbrev bound100p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제100조제2항. 현수막, 그 밖의 선전시설 등에 대한 방해죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount100p2 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제101조제1항. 투표의 비밀침해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제101조제1항. 투표의 비밀침해죄 중 ‘3년 이하’. -/
abbrev bound101p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제101조제1항. 투표의 비밀침해죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount101p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제101조제2항. 투표의 비밀침해죄 중 ‘5년 이하’. -/
abbrev bound101p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제102조제1항. 투표ㆍ개표의 간섭 및 방해죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제102조제1항. 투표ㆍ개표의 간섭 및 방해죄 중 ‘3년 이하’. -/
abbrev bound102p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제102조제2항. 투표ㆍ개표의 간섭 및 방해죄 중 ‘5년 이하’. -/
abbrev bound102p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제102조제3항. 투표ㆍ개표의 간섭 및 방해죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound102p3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제103조제1항. 공무원의 재외투표사무 간섭죄 중 ‘3년 이하’. -/
abbrev bound103p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제103조제1항. 공무원의 재외투표사무 간섭죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount103p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제103조제2항. 공무원의 재외투표사무 간섭죄 중 ‘1년 이상 5년 이하’. -/
abbrev bound103p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제104조제1항. 투표함 등에 관한 죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound104p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제104조제2항. 투표함 등에 관한 죄 중 ‘2년 이상 10년 이하’. -/
abbrev bound104p2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 10

/-- 제105조. 국민투표사무관계자나 시설 등에 대한 폭행ㆍ교란죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem105 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제105조. 국민투표사무관계자나 시설 등에 대한 폭행ㆍ교란죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound105 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제105조. 국민투표사무관계자나 시설 등에 대한 폭행ㆍ교란죄 중 ‘500만원 이상’(원 단위). -/
abbrev amount105 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제105조. 국민투표사무관계자나 시설 등에 대한 폭행ㆍ교란죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount105n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제106조제1항. 투표소 등에서의 무기휴대죄 중 ‘7년 이하’. -/
abbrev bound106p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제106조제2항. 투표소 등에서의 무기휴대죄 중 ‘3년 이하’. -/
abbrev bound106p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제106조제2항. 투표소 등에서의 무기휴대죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount106p2 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제107조제1항제1호. 다수인의 투표방해죄 중 ‘3년 이상’. -/
abbrev bound107p1i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제107조제1항제2호. 다수인의 투표방해죄 중 ‘2년 이상 10년 이하’. -/
abbrev bound107p1i2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 10

/-- 제107조제1항제3호. 다수인의 투표방해죄 중 ‘5년 이하’. -/
abbrev bound107p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제107조제2항. 다수인의 투표방해죄 중 ‘3회 이상’. -/
abbrev bound107p2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제107조제2항. 다수인의 투표방해죄 중 ‘5년 이하’. -/
abbrev bound107p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제107조제2항. 다수인의 투표방해죄 중 ‘1년 이하’. -/
abbrev bound107p2n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제107조제2항. 다수인의 투표방해죄 중 ‘200만원 이하’(원 단위). -/
abbrev amount107p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제108조제1항. 사위등재ㆍ허위날인죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제108조제1항. 사위등재ㆍ허위날인죄 중 ‘3년 이하’. -/
abbrev bound108p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제108조제1항. 사위등재ㆍ허위날인죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount108p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제108조제2항. 사위등재ㆍ허위날인죄 중 ‘5년 이하’. -/
abbrev bound108p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제108조제2항. 사위등재ㆍ허위날인죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount108p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제109조제1항. 사위투표죄 중 ‘5년 이하’. -/
abbrev bound109p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제109조제1항. 사위투표죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount109p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제109조제2항. 사위투표죄 중 ‘7년 이하’. -/
abbrev bound109p2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제110조제1항. 투표위조 또는 증감죄 중 ‘1년 이상 7년 이하’. -/
abbrev bound110p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 7

/-- 제110조제2항. 투표위조 또는 증감죄 중 ‘3년 이상 10년 이하’. -/
abbrev bound110p2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 10

/-- 제111조제1항. 방송ㆍ신문 등 부정이용죄 중 ‘3년 이하’. -/
abbrev bound111p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제111조제1항. 방송ㆍ신문 등 부정이용죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount111p1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제111조제2항. 방송ㆍ신문 등 부정이용죄 중 ‘2년 이하’. -/
abbrev bound111p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제111조제2항. 방송ㆍ신문 등 부정이용죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount111p2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제112조. 허위사실공표죄 중 ‘5년 이하’. -/
abbrev bound112 (years : Nat) : Prop :=
  years ≤ 5

/-- 제112조. 허위사실공표죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount112 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제113조. 국민투표범죄선동죄 중 ‘3년 이하’. -/
abbrev bound113 (years : Nat) : Prop :=
  years ≤ 3

/-- 제113조. 국민투표범죄선동죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount113 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제114조제1항. 각종 제한규정의 위반죄 중 ‘7년 이하’. -/
abbrev bound114p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제114조제1항. 각종 제한규정의 위반죄 중 ‘1천만원 이상’(원 단위). -/
abbrev amount114p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제114조제1항. 각종 제한규정의 위반죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount114p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제114조제2항. 각종 제한규정의 위반죄 중 ‘5년 이하’. -/
abbrev bound114p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제114조제3항. 각종 제한규정의 위반죄 중 ‘5년 이하’. -/
abbrev bound114p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제114조제3항. 각종 제한규정의 위반죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount114p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제114조제4항. 각종 제한규정의 위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제114조제4항. 각종 제한규정의 위반죄 중 ‘3년 이하’. -/
abbrev bound114p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제114조제4항. 각종 제한규정의 위반죄 중 ‘600만원 이하’(원 단위). -/
abbrev amount114p4 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제114조제5항. 각종 제한규정의 위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제114조제5항. 각종 제한규정의 위반죄 중 ‘2년 이하’. -/
abbrev bound114p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제114조제5항. 각종 제한규정의 위반죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount114p5 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제114조제5항제16호. 각종 제한규정의 위반죄 중 ‘2회 이상’. -/
abbrev bound114p5i16 (times : Nat) : Prop :=
  times ≥ 2

/-- 제114조제6항. 각종 제한규정의 위반죄 중 ‘2년 이하’. -/
abbrev bound114p6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제114조제6항. 각종 제한규정의 위반죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount114p6 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제114조제6항. 각종 제한규정의 위반죄 중 ‘400만원 이하’(원 단위). -/
abbrev amount114p6n2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제114조제7항. 각종 제한규정의 위반죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제114조제7항. 각종 제한규정의 위반죄 중 ‘1년 이하’. -/
abbrev bound114p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제114조제7항. 각종 제한규정의 위반죄 중 ‘200만원 이하’(원 단위). -/
abbrev amount114p7 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제115조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare115p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제115조제2항. 양벌규정 중 ‘3천만원 이하’(원 단위). -/
abbrev amount115p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제115조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare115p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제116조제1항. 과태료의 부과ㆍ징수 등 중 ‘1천만원 이하’(원 단위). -/
abbrev amount116p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제116조제2항. 과태료의 부과ㆍ징수 등 중 ‘500만원 이하’(원 단위). -/
abbrev amount116p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제116조제3항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제116조제3항. 과태료의 부과ㆍ징수 등 중 ‘300만원 이하’(원 단위). -/
abbrev amount116p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제116조제3항제3호. 과태료의 부과ㆍ징수 등 중 ‘2회 이상’. -/
abbrev bound116p3i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제116조제4항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제116조제4항. 과태료의 부과ㆍ징수 등 중 ‘200만원 이하’(원 단위). -/
abbrev amount116p4 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제116조제5항. 과태료의 부과ㆍ징수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제116조제5항. 과태료의 부과ㆍ징수 등 중 ‘100만원 이하’(원 단위). -/
abbrev amount116p5 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제117조제1항. 자수자에 대한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제3항. 국민투표범죄신고자에 대한 포상금 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제119조제4항. 국민투표범죄신고자에 대한 포상금 지급 중 ‘30일 이내’. -/
abbrev bound119p4 (days : Nat) : Prop :=
  days ≤ 30

end KoreanLaw.Referendum
