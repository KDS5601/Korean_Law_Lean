import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 남극활동 및 환경보호에 관한 법률 -/

namespace KoreanLaw.Antarctic

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«남극지역» : LegalTerm .antarctic :=
  ⟨"남극지역", "제2조제1호", "“남극지역”이라 함은 남위 60도 이남의 육지ㆍ빙붕(氷棚: 육상의 얼음과 연결되어 바다에 떠 있는 규모가 큰 얼음덩어리) 및 수역과 그 상공을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«남극환경» : LegalTerm .antarctic :=
  ⟨"남극환경", "제2조제2호", "“남극환경”이라 함은 남극지역의 자연환경과 그에 종속되고 연관된 생태계(生態系)를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«남극활동» : LegalTerm .antarctic :=
  ⟨"남극활동", "제2조제3호", "“남극활동”이라 함은 남극지역에서 행하여지는 활동으로서 다음 각목의 행위를 제외한 과학조사, 시설물의 설치, 탐험, 관광 그 밖의 활동을 말한다.\n가. 항공기ㆍ선박 등으로 남극지역을 단순히 통과하는 행위\n나. 상업적 목적만을 위하여 행하여지는 어로행위"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«남극조약협의당사국» : LegalTerm .antarctic :=
  ⟨"남극조약협의당사국", "제2조제4호", "“남극조약협의당사국”이라 함은 남극지역에 과학기지를 설치하거나 과학조사단을 파견하는 등 남극지역에서 실질적인 과학조사를 수행함으로써 제5호의 남극조약협의당사국회의에서 남극조약협의당사국으로 인정된 남극조약 체약당사국을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«남극조약협의당사국회의» : LegalTerm .antarctic :=
  ⟨"남극조약협의당사국회의", "제2조제5호", "“남극조약협의당사국회의”라 함은 남극조약 및 환경보호에관한남극조약의정서(이하 “의정서”라 한다)에 의하여 남극지역 관련 정보를 교환하고, 남극지역에 관련된 사항을 입안ㆍ심의하여 체약당사국 등에 권고하기 위하여 개최되는 회의를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«환경보호위원회» : LegalTerm .antarctic :=
  ⟨"환경보호위원회", "제2조제6호", "“환경보호위원회”라 함은 의정서의 이행에 관한 자문 및 권고를 목적으로 의정서에 의하여 설립된 위원회를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«남극광물자원» : LegalTerm .antarctic :=
  ⟨"남극광물자원", "제2조제7호", "“남극광물자원”이라 함은 남극지역에 부존되어 있는 화석연료(化石燃料)와 금속ㆍ비금속광물을 포함한 무생물로서 재생되지 아니하는 자원을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«남극활동감시원» : LegalTerm .antarctic :=
  ⟨"남극활동감시원", "제2조제8호", "“남극활동감시원”이라 함은 남극조약 및 의정서에 의하여 남극조약협의당사국회의 또는 우리나라 등 남극조약협의당사국이 남극지역에서 필요한 조사ㆍ감시 등을 하도록 지명한 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«남극토착동식물» : LegalTerm .antarctic :=
  ⟨"남극토착동식물", "제2조제9호", "“남극토착동식물”이라 함은 남극지역에 고유(固有)하거나 자연이주(自然移住)를 통하여 계절적으로 출현하는 포유동물ㆍ조류ㆍ식물 및 무척추동물로서 대통령령으로 정하는 동ㆍ식물을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제2항. 남극활동 허가사항 변경 신고와 대통령령상 중요한 변경에 대한 외교부장관 허가. -/
abbrev change (intendChange important reported ministerPermit : Prop) : Prop :=
  (intendChange ∧ ¬important → reported) ∧ (intendChange ∧ important → ministerPermit)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 금지행위 중 각 호의 결합(어느 하나). -/
abbrev anyItem3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제7조제3항. 환경영향평가서 작성 등 중 ‘90일 이상’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≥ 90

/-- 제8조제2항. 허가에 관한 협의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조. 허가의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 허가를 받지 아니하는 남극활동 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 허가의 취소 및 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제1항. 허가의 취소 및 정지 등 중 ‘2년 이내’. -/
abbrev bound12p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조제1항제2호. 허가의 취소 및 정지 등 중 ‘3개월 이내’. -/
abbrev bound12p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제13조제1항. 남극토착동식물의 포획 등의 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조제1항제1호. 남극활동결과 등의 보고 중 ‘2개월 이내’. -/
abbrev bound19p1i1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제19조제1항제2호. 남극활동결과 등의 보고 중 ‘1년 이상’. -/
abbrev bound19p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제1항제2호. 남극활동결과 등의 보고 중 ‘매년’의 주기. -/
abbrev annual19p1i2 (years : Nat) : Prop :=
  years = 1

/-- 제20조제2항. 시정명령 중 ‘60일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조제2항. 시정명령 중 ‘10일 이내’. -/
abbrev bound20p2n2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조제1항. 남극연구활동진흥기본계획의 수립ㆍ시행 중 ‘5년마다’. -/
abbrev cycle21p1 (years : Nat) : Prop :=
  years = 5

/-- 제21조의2제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation21s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제23조. 벌칙 중 ‘5년 이하’. -/
abbrev bound23 (years : Nat) : Prop :=
  years ≤ 5

/-- 제23조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount23 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조. 벌칙 중 ‘3년 이하’. -/
abbrev bound24 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제25조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조제4호. 벌칙 중 ‘60일 이내’. -/
abbrev bound25i4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제26조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare26 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제27조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제27조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제27조제2항. 과태료 중 ‘700만원 이하’(원 단위). -/
abbrev amount27p2 (won : Nat) : Prop :=
  won ≤ 7000000

end KoreanLaw.Antarctic
