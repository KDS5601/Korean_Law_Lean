import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 인터넷주소자원에 관한 법률 -/

namespace KoreanLaw.InternetAddresses

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«인터넷주소» : LegalTerm .internetAddresses :=
  ⟨"인터넷주소", "제2조제1호", "\"인터넷주소\"란 인터넷에서 국제표준방식 또는 국가표준방식에 의하여 일정한 통신규약에 따라 특정 정보시스템을 식별하여 접근할 수 있도록 하는 숫자ㆍ문자ㆍ부호 또는 이들의 조합으로 구성되는 정보체계로서 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 인터넷 프로토콜(protocol) 주소: 인터넷에서 컴퓨터 및 정보통신설비가 인식하도록 만들어진 것\n나. 도메인(domain)이름: 인터넷에서 인터넷 프로토콜 주소를 사람이 기억하기 쉽도록 하기 위하여 만들어진 것\n다. 그 밖에 대통령령으로 정하는 것"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인터넷주소자원» : LegalTerm .internetAddresses :=
  ⟨"인터넷주소자원", "제2조제2호", "\"인터넷주소자원\"이란 인터넷주소 및 인터넷주소의 사용에 필요한 정보ㆍ설비ㆍ기술 등의 자원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«인터넷주소관리기관» : LegalTerm .internetAddresses :=
  ⟨"인터넷주소관리기관", "제2조제3호", "\"인터넷주소관리기관\"이란 인터넷주소의 할당ㆍ등록 등과 관련된 업무를 수행하는 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제52조에 따른 한국인터넷진흥원(이하 \"인터넷진흥원\"이라 한다)과 인터넷진흥원으로부터 인터넷주소 관리업무를 위탁받은 법인 및 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«인터넷주소의 사용자» : LegalTerm .internetAddresses :=
  ⟨"인터넷주소의 사용자", "제2조제4호", "\"인터넷주소의 사용자\"란 인터넷에서 컴퓨터 등 정보시스템을 식별하기 위하여 인터넷주소관리기관으로부터 인터넷 프로토콜 주소를 할당받거나 인터넷주소관리기관ㆍ인터넷주소관리대행자 또는 최상위도메인등록업체(이하 \"인터넷주소관리기관등\"이라 한다)에 도메인이름 또는 제1호다목의 인터넷주소(이하 \"도메인이름등\"이라 한다)를 등록한 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«개인정보» : LegalTerm .internetAddresses :=
  ⟨"개인정보", "제2조제5호", "\"개인정보\"란 「정보통신망 이용촉진 및 정보보호 등에 관한 법률」 제2조제1항제6호에 따른 개인정보를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«인터넷주소관리대행자» : LegalTerm .internetAddresses :=
  ⟨"인터넷주소관리대행자", "제2조제6호", "\"인터넷주소관리대행자\"란 인터넷주소의 할당 또는 등록에 관한 업무의 일부를 대행하기 위하여 제14조제1항에 따라 인터넷주소관리기관이 선정한 자를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«최상위도메인등록업체» : LegalTerm .internetAddresses :=
  ⟨"최상위도메인등록업체", "제2조제7호", "\"최상위도메인등록업체\"란 일반최상위도메인 또는 국가코드최상위도메인(대한민국 국가코드 최상위도메인은 제외한다)의 등록업무를 대행하는 업체를 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«인터넷주소정책위원회» : Institution .internetAddresses :=
  ⟨"인터넷주소정책위원회", "제6조제1항", .required, "인터넷주소자원에 관한 정책 등을 심의ㆍ의결하기 위하여 과학기술정보통신부 소속으로 인터넷주소정책위원회(이하 \"주소정책위원회\"라 한다)를 둔다."⟩

/-- 제9조의2제1항. 설치 선언. -/
def «설치».«한국인터넷정보센터» : Institution .internetAddresses :=
  ⟨"한국인터넷정보센터", "제9조의2제1항", .required, "인터넷주소자원의 개발ㆍ이용 촉진 및 안정적인 관리체계 구축을 위하여 인터넷진흥원에 한국인터넷정보센터를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«인터넷주소분쟁조정위원회» : Institution .internetAddresses :=
  ⟨"인터넷주소분쟁조정위원회", "제16조제1항", .required, "인터넷주소의 등록과 사용에 관한 분쟁(이하 \"분쟁\"이라 한다)을 조정하기 위하여 인터넷주소분쟁조정위원회(이하 \"분쟁조정위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 기본계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조제3항. 인터넷주소정책위원회 중 ‘20명 이내’. -/
abbrev bound6p3 (people : Nat) : Prop :=
  people ≤ 20

/-- 제6조제4항. 인터넷주소정책위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p4 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제4항제3호. 인터넷주소정책위원회 중 ‘10년 이상’. -/
abbrev bound6p4i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제4항제4호. 인터넷주소정책위원회 중 ‘10년 이상’. -/
abbrev bound6p4i4 (years : Nat) : Prop :=
  years ≥ 10

/-- 제6조제4항제5호. 인터넷주소정책위원회 중 ‘10년 이상’. -/
abbrev bound6p4i5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제16조제2항. 인터넷주소분쟁조정위원회의 설치 및 구성 중 ‘30명 이내’. -/
abbrev bound16p2 (people : Nat) : Prop :=
  people ≤ 30

/-- 제17조제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제2항. 분쟁의 조정 중 ‘14일 이내’. -/
abbrev bound18p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제18조제4항. 분쟁의 조정 중 ‘7일 이내’. -/
abbrev bound18p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제4항. 분쟁의 조정 중 ‘14일 이내’. -/
abbrev bound18p4n2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제18조의2제1항. 판단기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 조정의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 조정의 효력 중 ‘15일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제25조. 벌칙 중 ‘1년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.InternetAddresses
