import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대중문화예술산업발전법 -/

namespace KoreanLaw.PopularCulture

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대중문화예술산업» : LegalTerm .popularCulture :=
  ⟨"대중문화예술산업", "제2조제1호", "\"대중문화예술산업\"이란 대중문화예술인이 제공하는 대중문화예술용역을 이용하여 방송영상물ㆍ영화ㆍ비디오물ㆍ공연물ㆍ음반ㆍ음악파일ㆍ음악영상물ㆍ음악영상파일 등(이하 \"대중문화예술제작물\"이라 한다)을 제작하거나 대중문화예술제작물의 제작을 위하여 대중문화예술인의 대중문화예술용역 제공을 알선ㆍ기획ㆍ관리 등을 하는 산업으로서 대통령령으로 정하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«대중문화예술용역» : LegalTerm .popularCulture :=
  ⟨"대중문화예술용역", "제2조제2호", "\"대중문화예술용역\"이란 대중문화예술산업에서 연기ㆍ무용ㆍ연주ㆍ가창ㆍ낭독, 그 밖의 예능과 관련한 용역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«대중문화예술인» : LegalTerm .popularCulture :=
  ⟨"대중문화예술인", "제2조제3호", "\"대중문화예술인\"이란 대중문화예술용역을 제공하는 사람 또는 대중문화예술용역을 제공할 의사를 가지고 대중문화예술사업자와 대중문화예술용역과 관련된 계약을 맺은 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«대중문화예술제작업» : LegalTerm .popularCulture :=
  ⟨"대중문화예술제작업", "제2조제4호", "\"대중문화예술제작업\"이란 대중문화예술용역을 이용하여 대중문화예술제작물을 제작하는 영업을 말한다. 이 경우 대중문화예술제작물이 1회 이상의 도급에 따라 제작되는 경우에는 상위 수급인(도급인을 포함한다)의 영업을 포함한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«대중문화예술제작업자» : LegalTerm .popularCulture :=
  ⟨"대중문화예술제작업자", "제2조제5호", "\"대중문화예술제작업자\"란 대중문화예술제작업을 하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«대중문화예술기획업» : LegalTerm .popularCulture :=
  ⟨"대중문화예술기획업", "제2조제6호", "\"대중문화예술기획업\"이란 대중문화예술인의 대중문화예술용역을 제공 또는 알선하거나 이를 위하여 대중문화예술인에 대한 훈련ㆍ지도ㆍ상담 등을 하는 영업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«대중문화예술기획업자» : LegalTerm .popularCulture :=
  ⟨"대중문화예술기획업자", "제2조제7호", "\"대중문화예술기획업자\"란 대중문화예술기획업을 하기 위하여 제26조제1항에 따라 등록을 한 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«대중문화예술사업자» : LegalTerm .popularCulture :=
  ⟨"대중문화예술사업자", "제2조제8호", "\"대중문화예술사업자\"란 대중문화예술제작업 또는 대중문화예술기획업을 하는 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«대중문화예술제작물스태프» : LegalTerm .popularCulture :=
  ⟨"대중문화예술제작물스태프", "제2조제9호", "\"대중문화예술제작물스태프\"란 대중문화예술산업에 종사하는 사람으로서 대중문화예술제작물 제작과 관련된 기획, 촬영, 음향, 미술 등 업무에 기술적 또는 보조적인 용역을 제공하는 사람을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«청소년» : LegalTerm .popularCulture :=
  ⟨"청소년", "제2조제10호", "\"청소년\"이란 만 19세 미만의 사람을 말한다. 다만, 만 19세가 되는 해의 1월 1일을 맞이한 사람은 제외한다."⟩

/-- 제17조제1항. 설치 선언. -/
def «설치».«지원센터» : Institution .popularCulture :=
  ⟨"지원센터", "제17조제1항", .optional, "문화체육관광부장관은 대중문화예술인, 대중문화예술제작물스태프 및 대중문화예술기획업 종사자의 권익보호를 위한 지원센터(이하 \"지원센터\"라 한다)를 설치할 수 있다."⟩

/-- 제17조제3항. 설치 선언. -/
def «설치».«자문위원회» : Institution .popularCulture :=
  ⟨"자문위원회", "제17조제3항", .optional, "문화체육관광부장관은 지원센터에 대중문화예술산업 정책 수립을 위한 자문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제4호. ‘대중문화예술제작업’의 정의 중 ‘1회 이상’. -/
abbrev bound2i4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제2조제10호. ‘청소년’의 정의 중 ‘19세 미만’. -/
abbrev bound2i10 (age : Nat) : Prop :=
  age < 19

/-- 제6조제4항. 공정한 영업질서의 조성 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제1항. 도급 계약 시 대중문화예술용역 보수에 대한 책임 중 ‘1회 이상’. -/
abbrev bound12p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제12조제2항. 도급 계약 시 대중문화예술용역 보수에 대한 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 회계처리 중 ‘2인 이상’. -/
abbrev bound14p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제14조제3항. 회계처리 중 ‘45일 이내’. -/
abbrev bound14p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제21조의3제1항. 청소년 인권보호를 위한 자료 제출 요구 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation21s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제1항. 15세 미만 청소년의 대중문화예술용역 제공 중 ‘15세 미만’. -/
abbrev bound22p1 (age : Nat) : Prop :=
  age < 15

/-- 제22조제2항. 15세 미만 청소년의 대중문화예술용역 제공 중 ‘15세 미만’. -/
abbrev bound22p2 (age : Nat) : Prop :=
  age < 15

/-- 제23조제1항. 15세 이상 청소년의 대중문화예술용역 제공 중 ‘15세 이상’. -/
abbrev bound23p1 (age : Nat) : Prop :=
  age ≥ 15

/-- 제23조제2항. 15세 이상 청소년의 대중문화예술용역 제공 중 ‘15세 이상’. -/
abbrev bound23p2 (age : Nat) : Prop :=
  age ≥ 15

/-- 제23조제2항. 15세 이상 청소년의 대중문화예술용역 제공 중 ‘15세 이상’. -/
abbrev bound23p2n2 (age : Nat) : Prop :=
  age ≥ 15

/-- 제26조제2항제1호. 대중문화예술기획업의 등록 중 ‘1명 이상’. -/
abbrev bound26p2i1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제26조제4항. 대중문화예술기획업의 등록 중 ‘1회 이상’. -/
abbrev bound26p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제26조제4항. 대중문화예술기획업의 등록 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem27 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제2항. 영업의 승계 중 ‘30일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제3항. 영업의 승계 중 ‘7일 이내’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제31조제4항. 휴업ㆍ폐업 및 재개의 신고 중 ‘7일 이내’. -/
abbrev bound31p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제33조제1항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제33조제1항제3호. 등록취소 등 중 ‘3개월 이내’. -/
abbrev bound33p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제2항. 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p2 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제33조제2항. 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound33p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제33조제3항. 등록취소 등 중 ‘7일 이내’. -/
abbrev bound33p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제34조제1항. 과징금 부과 중 ‘5천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제34조제2항. 과징금 부과 중 ‘매년’의 주기. -/
abbrev annual34p2 (years : Nat) : Prop :=
  years = 1

/-- 제39조제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제39조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound39p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제39조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제39조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound39p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39p3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제40조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제41조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조제2항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제41조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount41p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제42조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare42 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.PopularCulture
