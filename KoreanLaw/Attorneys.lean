import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 변호사법 -/

namespace KoreanLaw.Attorneys

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제9조제1항. 설치 선언. -/
def «설치».«등록심사위원회» : Institution .attorneys :=
  ⟨"등록심사위원회", "제9조제1항", .required, "다음 각 호의 사항을 심사하기 위하여 대한변호사협회에 등록심사위원회를 둔다.\n1. 제8조제1항에 따른 등록거부에 관한 사항\n2. 제18조제1항ㆍ제2항에 따른 등록취소에 관한 사항"⟩

/-- 제23조제3항. 설치 선언. -/
def «설치».«광고심사위원회» : Institution .attorneys :=
  ⟨"광고심사위원회", "제23조제3항", .required, "변호사등의 광고에 관한 심사를 위하여 대한변호사협회와 각 지방변호사회에 광고심사위원회를 둔다."⟩

/-- 제37조제2항. 정의 선언. -/
def «정의».«직무상 관련» : LegalTerm .attorneys :=
  ⟨"직무상 관련", "제37조제2항", "제1항에서 \"직무상 관련\"이란 다음 각 호의 어느 하나에 해당하는 경우를 말한다.\n1. 재판이나 공소ㆍ수사 업무에 종사하는 공무원이 직무상 취급하고 있거나 취급한 경우\n2. 제1호의 공무원이 취급하고 있거나 취급한 사건에 관하여 그 공무원을 지휘ㆍ감독하는 경우"⟩

/-- 제58조의23제2항. 설치 선언. -/
def «설치».«운영위원회» : Institution .attorneys :=
  ⟨"운영위원회", "제58조의23제2항", .optional, "법무조합은 규약으로 정하는 바에 따라 업무집행구성원 전원으로 구성된 운영위원회를 둘 수 있다."⟩

/-- 제78조제1항. 설치 선언. -/
def «설치».«대한변호사협회» : Institution .attorneys :=
  ⟨"대한변호사협회", "제78조제1항", .required, "변호사의 품위를 보전하고, 법률사무의 개선과 발전, 그 밖의 법률문화의 창달을 도모하며, 변호사 및 지방변호사회의 지도 및 감독에 관한 사무를 하도록 하기 위하여 대한변호사협회를 둔다."⟩

/-- 제88조. 설치 선언. -/
def «설치».«법조윤리협의회» : Institution .attorneys :=
  ⟨"법조윤리협의회", "제88조", .required, "법조윤리를 확립하고 건전한 법조풍토를 조성하기 위하여 법조윤리협의회(이하 \"윤리협의회\"라 한다)를 둔다."⟩

/-- 제92조제2항. 설치 선언. -/
def «설치».«변호사징계위원회» : Institution .attorneys :=
  ⟨"변호사징계위원회", "제92조제2항", .required, "대한변호사협회와 법무부에 각각 변호사징계위원회를 둔다."⟩

/-- 제92조의2제1항. 설치 선언. -/
def «설치».«조사위원회» : Institution .attorneys :=
  ⟨"조사위원회", "제92조의2제1항", .required, "변호사의 징계혐의사실에 대한 조사를 위하여 대한변호사협회에 조사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조제4항. 등록거부 통지 후 법무부장관에게 이의신청할 기간과 소명 요건. -/
abbrev objection (monthsFromNotice : Nat) (denied unfairnessExplained : Prop) : Prop :=
  denied ∧ monthsFromNotice ≤ 3 ∧ unfairnessExplained

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 변호사의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조. 변호사의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제8조제1항. 등록거부 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제1항. 등록거부 중 ‘1년 이상 2년 이하’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 2

/-- 제8조제4항. 등록거부 중 ‘3개월 이내’. -/
abbrev bound8p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제18조제1항. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제2항. 등록취소 중 ‘1년 이상 2년 이하’. -/
abbrev bound18p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 2

/-- 제21조의2제1항. 법률사무소 개설 요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제21조의2제1항. 법률사무소 개설 요건 등 중 ‘6개월 이상’. -/
abbrev bound21s2p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제21조의2제1항. 법률사무소 개설 요건 등 중 ‘5년 이상’. -/
abbrev bound21s2p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제21조의2제1항. 법률사무소 개설 요건 등 중 ‘1명 이상’. -/
abbrev bound21s2p1n3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제21조의2제7항. 법률사무소 개설 요건 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조의2제7항제2호. 법률사무소 개설 요건 등 중 ‘3개월 이내’. -/
abbrev bound21s2p7i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제21조의2제7항제4호. 법률사무소 개설 요건 등 중 ‘3회 이상’. -/
abbrev bound21s2p7i4 (times : Nat) : Prop :=
  times ≥ 3

/-- 제22조제2항. 사무직원 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제2항. 광고 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제26조의2제3항. 비밀유지권 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조의2. 수임사건의 건수 및 수임액의 보고 중 ‘매년’의 주기. -/
abbrev annual28s2 (years : Nat) : Prop :=
  years = 1

/-- 제31조제1항. 수임제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 수임제한 중 ‘2명 이상’. -/
abbrev bound31p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제31조의2제1항. 변호사시험합격자의 수임제한 중 ‘6개월 이상’. -/
abbrev bound31s2p1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제37조제2항. 직무취급자 등의 사건 소개 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 정관의 기재사항 중 각 호의 결합(모두). -/
abbrev allItems42 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제45조제1항. 구성원 중 ‘3명 이상’. -/
abbrev bound45p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제45조제1항. 구성원 중 ‘1명 이상’. -/
abbrev bound45p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제45조제1항. 구성원 중 ‘5년 이상’. -/
abbrev bound45p1n3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제45조제2항. 구성원 중 ‘3개월 이내’. -/
abbrev bound45p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제46조제2항. 구성원의 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조제1항. 인가취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항제1호. 인가취소 중 ‘3개월 이내’. -/
abbrev bound53p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제54조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조의4. 정관의 기재 사항 중 각 호의 결합(모두). -/
abbrev allItems58s4 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제58조의6제1항. 구성원 등 중 ‘7명 이상’. -/
abbrev bound58s6p1 (people : Nat) : Prop :=
  people ≥ 7

/-- 제58조의6제1항. 구성원 등 중 ‘2명 이상’. -/
abbrev bound58s6p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제58조의6제1항. 구성원 등 중 ‘10년 이상’. -/
abbrev bound58s6p1n3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제58조의6제3항. 구성원 등 중 ‘3개월 이내’. -/
abbrev bound58s6p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제58조의6제4항. 구성원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조의6제4항. 구성원 등 중 ‘3명 이상’. -/
abbrev bound58s6p4 (people : Nat) : Prop :=
  people ≥ 3

/-- 제58조의7제1항. 자본 총액 등 중 ‘5억원 이상’(원 단위). -/
abbrev amount58s7p1 (won : Nat) : Prop :=
  won ≥ 500000000

/-- 제58조의7제4항. 자본 총액 등 중 ‘6개월 이내’. -/
abbrev bound58s7p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제58조의9제2항. 회계처리 등 중 ‘3개월 이내’. -/
abbrev bound58s9p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제58조의13. 인가취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s13 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조의13제1호. 인가취소 중 ‘3개월 이내’. -/
abbrev bound58s13i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제58조의13제2호. 인가취소 중 ‘3개월 이내’. -/
abbrev bound58s13i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제58조의14제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s14p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조의14제1항제2호. 해산 중 ‘4분의 3 이상’. -/
abbrev ratio58s14p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제58조의20. 규약의 기재 사항 중 각 호의 결합(모두). -/
abbrev allItems58s20 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제58조의22제1항. 구성원 등 중 ‘7명 이상’. -/
abbrev bound58s22p1 (people : Nat) : Prop :=
  people ≥ 7

/-- 제58조의22제1항. 구성원 등 중 ‘2명 이상’. -/
abbrev bound58s22p1n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제58조의22제1항. 구성원 등 중 ‘10년 이상’. -/
abbrev bound58s22p1n3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제58조의22제3항. 구성원 등 중 ‘3개월 이내’. -/
abbrev bound58s22p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제58조의27. 인가취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s27 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조의27제1호. 인가취소 중 ‘3개월 이내’. -/
abbrev bound58s27i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제58조의28제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조. 회칙의 기재 사항 중 각 호의 결합(모두). -/
abbrev allItems66 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제70조제2항. 총회 중 ‘200명 이상’. -/
abbrev bound70p2 (people : Nat) : Prop :=
  people ≥ 200

/-- 제80조. 회칙의 기재 사항 중 각 호의 결합(모두). -/
abbrev allItems80 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제89조의2제1항. 윤리협의회의 구성 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제89조의2제1항. 윤리협의회의 구성 중 ‘1명 이상’. -/
abbrev bound89s2p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제89조의2제1항제1호. 윤리협의회의 구성 중 ‘10년 이상’. -/
abbrev bound89s2p1i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제89조의2제1항제2호. 윤리협의회의 구성 중 ‘10년 이상’. -/
abbrev bound89s2p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제89조의2제1항제3호. 윤리협의회의 구성 중 ‘10년 이상’. -/
abbrev bound89s2p1i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제89조의5제2항. 특정변호사의 수임 자료 등 제출 중 ‘30일 이내’. -/
abbrev bound89s5p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제89조의6제1항. 법무법인 등에서의 퇴직공직자 활동내역 등 제출 중 ‘매년’의 주기. -/
abbrev annual89s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제89조의6제3항. 법무법인 등에서의 퇴직공직자 활동내역 등 제출 중 ‘2명 이상’. -/
abbrev bound89s6p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제89조의7제2항. 수임사건 처리 결과 등의 통지 중 ‘1개월 이내’. -/
abbrev bound89s7p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제89조의7제2항. 수임사건 처리 결과 등의 통지 중 ‘1개월 이내’. -/
abbrev bound89s7p2n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제89조의9제1항. 국회에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual89s9p1 (years : Nat) : Prop :=
  years = 1

/-- 제91조제1항제1호. 징계 사유 중 ‘2회 이상’. -/
abbrev bound91p1i1 (times : Nat) : Prop :=
  times ≥ 2

/-- 제91조제1항제2호. 징계 사유 중 ‘2회 이상’. -/
abbrev bound91p1i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제94조제6항. 법무부 변호사징계위원회의 구성 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제97조의3제3항. 징계개시의 청원 및 재청원 중 ‘14일 이내’. -/
abbrev bound97s3p3 (days : Nat) : Prop :=
  days ≤ 14

/-- 제97조의5제1항. 이의신청 중 ‘14일 이내’. -/
abbrev bound97s5p1 (days : Nat) : Prop :=
  days ≤ 14

/-- 제98조제1항. 징계 결정 기간 등 중 ‘6개월 이내’. -/
abbrev bound98p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제98조제2항. 징계 결정 기간 등 중 ‘3개월 이내’. -/
abbrev bound98p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제98조의5제3항. 징계의 집행 중 ‘3개월 이상’. -/
abbrev bound98s5p3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제100조제1항. 징계 결정에 대한 불복 중 ‘30일 이내’. -/
abbrev bound100p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제100조제4항. 징계 결정에 대한 불복 중 ‘90일 이내’. -/
abbrev bound100p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제103조제1항. 업무정지 결정기간 등 중 ‘1개월 이내’. -/
abbrev bound103p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제109조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem109 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제109조. 벌칙 중 ‘7년 이하’. -/
abbrev bound109 (years : Nat) : Prop :=
  years ≤ 7

/-- 제109조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount109 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제110조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem110 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제110조. 벌칙 중 ‘5년 이하’. -/
abbrev bound110 (years : Nat) : Prop :=
  years ≤ 5

/-- 제110조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount110 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제111조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound111p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제111조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount111p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제112조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem112 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제112조. 벌칙 중 ‘3년 이하’. -/
abbrev bound112 (years : Nat) : Prop :=
  years ≤ 3

/-- 제112조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount112 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제113조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem113 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제113조. 벌칙 중 ‘1년 이하’. -/
abbrev bound113 (years : Nat) : Prop :=
  years ≤ 1

/-- 제113조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount113 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제114조. 상습범 중 ‘10년 이하’. -/
abbrev bound114 (years : Nat) : Prop :=
  years ≤ 10

/-- 제115조제1항. 법무법인 등의 처벌 중 ‘500만원 이하’(원 단위). -/
abbrev amount115p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제117조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount117p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제117조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p2 (item1 item1s2 item2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제117조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount117p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제117조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제117조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount117p3 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Attorneys
