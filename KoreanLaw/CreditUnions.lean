import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 신용협동조합법 -/

namespace KoreanLaw.CreditUnions

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«신용협동조합» : LegalTerm .creditUnions :=
  ⟨"신용협동조합", "제2조제1호", "“신용협동조합”(이하 “조합”이라 한다)이란 제1조의 목적을 달성하기 위하여 이 법에 따라 설립된 비영리법인을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«신용협동조합중앙회» : LegalTerm .creditUnions :=
  ⟨"신용협동조합중앙회", "제2조제2호", "“신용협동조합중앙회”(이하 “중앙회”라 한다)란 조합의 공동이익을 도모하기 위하여 이 법에 따라 설립된 비영리법인을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공동유대» : LegalTerm .creditUnions :=
  ⟨"공동유대", "제2조제3호", "“공동유대”란 조합의 설립과 구성원의 자격을 결정하는 단위를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«조합원» : LegalTerm .creditUnions :=
  ⟨"조합원", "제2조제4호", "“조합원”이란 제11조제1항 및 제2항에 따른 자격이 있는 자로서 조합의 정관(定款)에서 정하는 바에 따라 조합에 가입한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«불법ㆍ부실대출» : LegalTerm .creditUnions :=
  ⟨"불법ㆍ부실대출", "제2조제5호", "“불법ㆍ부실대출”이란 다음 각 목의 어느 하나에 해당하는 조합의 대출ㆍ어음할인(이하 “대출등”이라 한다) 및 가지급(假支給)한 금액(이하 이 호에서 “가지급금”이라 한다)을 말한다.\n가. 제42조를 위반하여 한 대출등\n나. 대출등 및 가지급금 중 그 회수가 곤란하거나 불가능하다고 인정되는 것으로서 금융위원회가 정하는 기준에 해당되는 것(이하 “부실대출”이라 한다)"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«표준정관» : LegalTerm .creditUnions :=
  ⟨"표준정관", "제2조제6호", "“표준정관”이란 조합의 설립 및 운영에 필요한 사항을 규정하여 모든 조합에 공통적으로 적용하기 위하여 중앙회가 정하는 정관을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«표준규정» : LegalTerm .creditUnions :=
  ⟨"표준규정", "제2조제7호", "“표준규정”이란 조합의 운영에 필요한 세부적인 사항을 규정하여 모든 조합에 공통적으로 적용하기 위하여 중앙회가 정하는 규정을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«지역조합» : LegalTerm .creditUnions :=
  ⟨"지역조합", "제2조제8호", "“지역조합”이란 동일한 행정구역ㆍ경제권 또는 생활권을 공동유대로 하는 조합을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .creditUnions :=
  ⟨"자기자본", "제2조제9호", "“자기자본”이란 자본금, 적립금, 그 밖의 잉여금 등의 합계액으로서 대통령령으로 정하는 금액을 말한다."⟩

/-- 제27조의3제1항. 설치 선언. -/
def «설치».«조합선거관리위원회» : Institution .creditUnions :=
  ⟨"조합선거관리위원회", "제27조의3제1항", .required, "조합은 임원 선거를 공정하게 관리하기 위하여 대통령령으로 정하는 바에 따라 조합선거관리위원회를 구성ㆍ운영한다."⟩

/-- 제71조의3제1항. 설치 선언. -/
def «설치».«인사추천위원회» : Institution .creditUnions :=
  ⟨"인사추천위원회", "제71조의3제1항", .required, "중앙회에 제71조의2제3항에 따른 전문이사를 추천하기 위한 인사추천위원회를 둔다."⟩

/-- 제76조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .creditUnions :=
  ⟨"감사위원회", "제76조제1항", .required, "중앙회는 이사회에 중앙회의 업무집행 및 회계 등을 감사하기 위한 위원회(이하 “감사위원회”라 한다)를 설치하여야 한다."⟩

/-- 제80조제1항. 설치 선언. -/
def «설치».«인사관리위원회» : Institution .creditUnions :=
  ⟨"인사관리위원회", "제80조제1항", .optional, "조합 간의 인사교류 등을 위하여 인사관리위원회를 둘 수 있다."⟩

/-- 제80조의2제3항. 설치 선언. -/
def «설치».«기금관리위원회» : Institution .creditUnions :=
  ⟨"기금관리위원회", "제80조의2제3항", .required, "중앙회는 기금의 운용에 관한 중요 사항을 심의ㆍ결정하기 위하여 기금관리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조제1항. 임원 임기와 이사장의 연임 상한. -/
abbrev officerTerm (chair : Prop) (years renewals : Nat) : Prop :=
  years = 4 ∧ (chair → renewals ≤ 2)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 설립 중 ‘30인 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 30

/-- 제7조제2항. 설립 중 ‘3분의 2 이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조. 정관 기재사항 중 각 호의 결합(모두). -/
abbrev allItems10 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제11조제2항. 조합원의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제3항. 조합원의 자격 중 ‘100인 이상’. -/
abbrev bound11p3 (people : Nat) : Prop :=
  people ≥ 100

/-- 제16조제2항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항. 제명 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 의결권 및 선거권 등 중 ‘6개월 미만’. -/
abbrev bound19p1 (months : Nat) : Prop :=
  months < 6

/-- 제22조제1항. 결의취소 등의 청구 중 ‘1개월 이내’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제22조제1항. 결의취소 등의 청구 중 ‘10분의 1 이상’. -/
abbrev ratio22p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제22조제2항. 결의취소 등의 청구 중 ‘3개월 이내’. -/
abbrev bound22p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제1항. 총회의 개의와 결의 중 ‘251인 이상’. -/
abbrev bound25p1 (people : Nat) : Prop :=
  people ≥ 251

/-- 제25조제2항. 총회의 개의와 결의 중 ‘3분의 2 이상’. -/
abbrev ratio25p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제26조제1항. 총회의 소집 청구 중 ‘5분의 1 이상’. -/
abbrev ratio26p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제26조제3항. 총회의 소집 청구 중 ‘15일 이내’. -/
abbrev bound26p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제26조의2제2항제1호. 총회 결의의 특례 중 ‘251인 이상’. -/
abbrev bound26s2p2i1 (people : Nat) : Prop :=
  people ≥ 251

/-- 제26조의2제2항제1호. 총회 결의의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio26s2p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제1항. 임원 중 ‘5명 이상 9명 이하’. -/
abbrev bound27p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제27조제2항. 임원 중 ‘3분의 2 이상’. -/
abbrev ratio27p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제27조제6항. 임원 중 ‘1명 이상’. -/
abbrev bound27p6 (people : Nat) : Prop :=
  people ≥ 1

/-- 제27조의2제1항. 임원의 선거운동 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 임원 등의 자격 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 item5s2 item6 item6s2 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제28조제1항제5호의2. 임원 등의 자격 제한 중 ‘100만원 이상’(원 단위). -/
abbrev amount28p1i5s2 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제32조. 채무를 이행하지 아니한 임원에 대한 제재 중 ‘3개월 이내’. -/
abbrev bound32 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조제2항. 이사회의 소집 중 ‘2명 이상’. -/
abbrev bound35p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제37조제1항. 감사의 임무 중 ‘1회 이상’. -/
abbrev bound37p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제37조제2항. 감사의 임무 중 ‘1회 이상’. -/
abbrev bound37p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제37조제3항. 감사의 임무 중 ‘2명 이상’. -/
abbrev bound37p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제43조제1항. 상환준비금 중 ‘100분의 10 이상’. -/
abbrev ratio43p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제44조. 여유자금의 운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem44 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조제4항. 회계 및 결산 중 ‘30일 이내’. -/
abbrev bound47p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제47조제5항. 회계 및 결산 중 ‘매년’의 주기. -/
abbrev annual47p5 (years : Nat) : Prop :=
  years = 1

/-- 제49조제1항. 법정적립금 중 ‘100분의 10 이상’. -/
abbrev ratio49p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제50조제5항. 임의적립금 중 ‘7일 이내’. -/
abbrev bound50p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제52조제2항. 손실금의 처리 중 ‘3분의 2 이상’. -/
abbrev ratio52p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제3항. 해산 중 ‘14일 이내’. -/
abbrev bound54p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제57조제2항. 청산인 중 ‘14일 이내’. -/
abbrev bound57p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제59조제2항. 청산인의 임무 등 중 ‘2회 이상’. -/
abbrev bound59p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제64조. 정관 기재사항 중 각 호의 결합(모두). -/
abbrev allItems64 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제68조제3항. 총회 중 ‘매년’의 주기. -/
abbrev annual68p3 (years : Nat) : Prop :=
  years = 1

/-- 제69조제1항제7호. 총회의 결의사항 중 ‘5분의 1 이상’. -/
abbrev ratio69p1i7 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제70조제4항. 대의원회 중 ‘200명 이내’. -/
abbrev bound70p4 (people : Nat) : Prop :=
  people ≤ 200

/-- 제71조제1항. 임원의 정수 등 중 ‘15명 이상 25명 이하’. -/
abbrev bound71p1 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 25

/-- 제71조의2제1항. 임원의 선임 및 자격요건 중 ‘3분의 1 이상’. -/
abbrev ratio71s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제74조제3항. 이사회 중 ‘5명 이상’. -/
abbrev bound74p3 (people : Nat) : Prop :=
  people ≥ 5

/-- 제74조제4항. 이사회 중 ‘3명 이상’. -/
abbrev bound74p4 (people : Nat) : Prop :=
  people ≥ 3

/-- 제75조제1항제7호. 이사회 결의사항 중 ‘3분의 1 이상’. -/
abbrev ratio75p1i7 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제76조제2항. 감사위원회 중 ‘3명 이상’. -/
abbrev bound76p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제76조제2항. 감사위원회 중 ‘3분의 2 이상’. -/
abbrev ratio76p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제76조의2제1항. 감사위원회의 임무 등 중 ‘1회 이상’. -/
abbrev bound76s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제76조의3제2항. 내부통제기준 등 중 ‘1명 이상’. -/
abbrev bound76s3p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제79조제1항. 자금의 운용 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제80조의5제1항. 손해배상청구권의 행사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem80s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제81조제3항. 사업예산 및 결산 등 중 ‘3개월 이내’. -/
abbrev bound81p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제81조제4항. 사업예산 및 결산 등 중 ‘2주 이내’. -/
abbrev bound81p4 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제83조의5제3항. 운영의 공개 중 ‘100인 이상’. -/
abbrev bound83s5p3 (people : Nat) : Prop :=
  people ≥ 100

/-- 제83조의5제3항. 운영의 공개 중 ‘100분의 3 이상’. -/
abbrev ratio83s5p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제85조제1항. 조합 등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제2항. 조합 등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제85조제2항. 조합 등에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound85p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제85조제2항제5호. 조합 등에 대한 행정처분 중 ‘1년 이상’. -/
abbrev bound85p2i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제85조제2항제5호. 조합 등에 대한 행정처분 중 ‘100인 미만’. -/
abbrev bound85p2i5n2 (people : Nat) : Prop :=
  people < 100

/-- 제85조제2항제6호. 조합 등에 대한 행정처분 중 ‘1년 이상’. -/
abbrev bound85p2i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제85조제2항제7호. 조합 등에 대한 행정처분 중 ‘1년 이상’. -/
abbrev bound85p2i7 (years : Nat) : Prop :=
  years ≥ 1

/-- 제85조제2항제8호. 조합 등에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound85p2i8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제86조제1항. 경영관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제88조. 파산신청 중 각 호의 결합(어느 하나). -/
abbrev anyItem88 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제88조제2호. 파산신청 중 ‘3년 이내’. -/
abbrev bound88i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제89조의2제1항. 조합원 또는 조합의 검사청구 중 ‘100분의 1 이상’. -/
abbrev ratio89s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제89조의2제1항. 조합원 또는 조합의 검사청구 중 ‘100분의 3 이상’. -/
abbrev ratio89s2p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제89조의2제2항. 조합원 또는 조합의 검사청구 중 ‘100분의 3 이상’. -/
abbrev ratio89s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제99조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound99p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제99조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount99p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제99조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제99조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound99p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제99조제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount99p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제99조제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound99p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제99조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount99p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제100조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare100 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제101조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item1s2 item1s3 item2 item3 item3s2 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제101조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount101p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제101조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount101p2 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CreditUnions
