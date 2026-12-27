import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 학원의 설립ㆍ운영 및 과외교습에 관한 법률 -/

namespace KoreanLaw.PrivateAcademies

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«학원» : LegalTerm .privateAcademies :=
  ⟨"학원", "제2조제1호", "“학원”이란 사인(私人)이 대통령령으로 정하는 수 이상의 학습자 또는 불특정다수의 학습자에게 30일 이상의 교습과정(교습과정의 반복으로 교습일수가 30일 이상이 되는 경우를 포함한다. 이하 같다)에 따라 지식ㆍ기술(기능을 포함한다. 이하 같다)ㆍ예능을 교습(상급학교 진학에 필요한 컨설팅 등 지도를 하는 경우와 정보통신기술 등을 활용하여 원격으로 교습하는 경우를 포함한다. 이하 같다)하거나 30일 이상 학습장소로 제공되는 시설을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 시설은 제외한다.\n가. 「유아교육법」, 「초ㆍ중등교육법」, 「고등교육법」, 그 밖의 법령에 따른 학교\n나. 도서관ㆍ박물관 및 과학관\n다. 사업장 등의 시설로서 소속 직원의 연수를 위한 시설\n라. 「평생교육법」에 따라 인가ㆍ등록ㆍ신고 또는 보고된 평생교육시설\n마. 「국민 평생 직업능력 개발법」에 따른 직업능력개발훈련시설이나 그 밖에 평생교육에 관한 다른 법률에 따라 설치된 시설\n바. 「도로교통법」에 따른 자동차운전학원\n사. 「주택법」 제2조제3호에 따른 공동주택에 거주하는 자가 공동으로 관리하는 시설로서 「공동주택관리법」 제14조에 따른 입주자대표회의의 의결을 통하여 영리를 목적으로 하지 아니하고 입주민을 위한 교육을 하기 위하여 설치하거나 사용하는 시설"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«교습소» : LegalTerm .privateAcademies :=
  ⟨"교습소", "제2조제2호", "“교습소”란 제4호에 따른 과외교습을 하는 시설로서 학원 및 제1호 각 목의 시설이 아닌 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«개인과외교습자» : LegalTerm .privateAcademies :=
  ⟨"개인과외교습자", "제2조제3호", "“개인과외교습자”란 다음 각 목의 시설에서 교습비등을 받고 과외교습을 하는 자를 말한다.\n가. 학습자의 주거지 또는 교습자의 주거지로서 「건축법」 제2조제2항에 따른 단독주택 또는 공동주택\n나. 제1호사목에 따른 시설"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«과외교습» : LegalTerm .privateAcademies :=
  ⟨"과외교습", "제2조제4호", "“과외교습”이란 「유아교육법」 제2조제1호의 유아(이하 “유아”라 한다)와 초등학교ㆍ중학교ㆍ고등학교 또는 이에 준하는 학교의 학생이나 학교 입학 또는 학력 인정에 관한 검정을 위한 시험 준비생에게 지식ㆍ기술ㆍ예능을 교습하는 행위를 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 행위는 제외한다.\n가. 제1호가목부터 바목까지의 시설에서 그 설치목적에 따라 행하는 교습행위\n나. 같은 등록기준지 내의 친족이 하는 교습행위\n다. 대통령령으로 정하는 봉사활동에 속하는 교습행위"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«학습자» : LegalTerm .privateAcademies :=
  ⟨"학습자", "제2조제5호", "“학습자”란 다음 각 목의 자를 말한다.\n가. 학원이나 교습소에서 교습을 받는 자\n나. 30일 이상 학습장소로 제공되는 시설을 이용하는 자\n다. 개인과외교습자로부터 교습을 받는 자"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«교습비등» : LegalTerm .privateAcademies :=
  ⟨"교습비등", "제2조제6호", "“교습비등”이란 학습자가 다음 각 목의 자에게 교습이나 학습장소 이용의 대가로 납부하는 수강료ㆍ이용료 또는 교습료 등(이하 “교습비”라 한다)과 그 외에 추가로 납부하는 모든 경비(이하 “기타경비”라 한다)를 말한다.\n가. 학원을 설립ㆍ운영하는 자(이하 “학원설립ㆍ운영자”라 한다)\n나. 교습소를 설립ㆍ운영하는 자(이하 “교습자”라 한다)\n다. 개인과외교습자"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 학교 소속 교원의 과외교습 금지 및 고등교육법상 강사의 예외. -/
abbrev privateTutoring (schoolTeacher excludedLecturer tutorsPrivately : Prop) : Prop :=
  schoolTeacher ∧ ¬excludedLecturer → ¬tutorsPrivately

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제1호. ‘학원’의 정의 중 ‘30일 이상’. -/
abbrev bound2i1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제2조제1호. ‘학원’의 정의 중 ‘30일 이상’. -/
abbrev bound2i1n2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제2조제1호. ‘학원’의 정의 중 ‘30일 이상’. -/
abbrev bound2i1n3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제6조제6항. 학원 설립ㆍ운영의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제6항제1호. 학원 설립ㆍ운영의 등록 중 ‘1년 이내’. -/
abbrev bound6p6i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제9조제2항제2호. 결격사유 등 중 ‘3개월 이내’. -/
abbrev bound9p2i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제10조제1항. 휴원 및 폐원 등의 신고 중 ‘1개월 이상’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≥ 1

/-- 제13조의2제2호. 외국인강사의 채용 중 ‘1개월 이내’. -/
abbrev bound13s2i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제14조제2항. 교습소 설립ㆍ운영의 신고 등 중 ‘8일 이내’. -/
abbrev bound14p2 (days : Nat) : Prop :=
  days ≤ 8

/-- 제14조제9항. 교습소 설립ㆍ운영의 신고 등 중 ‘1개월 이상’. -/
abbrev bound14p9 (months : Nat) : Prop :=
  months ≥ 1

/-- 제14조제10항. 교습소 설립ㆍ운영의 신고 등 중 ‘1년 이내’. -/
abbrev bound14p10 (years : Nat) : Prop :=
  years ≤ 1

/-- 제14조의2제2항. 개인과외교습자의 신고 등 중 ‘5일 이내’. -/
abbrev bound14s2p2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제17조제1항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item8s2 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제17조제1항. 행정처분 중 ‘1년 이내’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항제5호. 행정처분 중 ‘2개월 이상’. -/
abbrev bound17p1i5 (months : Nat) : Prop :=
  months ≥ 2

/-- 제17조제2항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item1s2 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제17조제2항. 행정처분 중 ‘6개월 이내’. -/
abbrev bound17p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제17조제3항. 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제3항. 행정처분 중 ‘1년 이내’. -/
abbrev bound17p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조제1항. 학원 등에 대한 폐쇄 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound22p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound22p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount22p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제22조제3항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount22p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제23조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item1s2 item2 item2s2 item3 item3s2 item4 item5 item6s2 item6s3 item7 item7s2 item7s3 item7s4 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item7s4 ∨ item8 ∨ item9 ∨ item10

/-- 제23조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount23p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제23조제1항제5호. 과태료 중 ‘1개월 이내’. -/
abbrev bound23p1i5 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.PrivateAcademies
