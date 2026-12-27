import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 철도사업법 -/

namespace KoreanLaw.RailBusiness

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«철도» : LegalTerm .railBusiness :=
  ⟨"철도", "제2조제1호", "“철도”란 「철도산업발전 기본법」 제3조제1호에 따른 철도를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«철도시설» : LegalTerm .railBusiness :=
  ⟨"철도시설", "제2조제2호", "“철도시설”이란 「철도산업발전 기본법」 제3조제2호에 따른 철도시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«철도차량» : LegalTerm .railBusiness :=
  ⟨"철도차량", "제2조제3호", "“철도차량”이란 「철도산업발전 기본법」 제3조제4호에 따른 철도차량을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사업용철도» : LegalTerm .railBusiness :=
  ⟨"사업용철도", "제2조제4호", "“사업용철도”란 철도사업을 목적으로 설치하거나 운영하는 철도를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«전용철도» : LegalTerm .railBusiness :=
  ⟨"전용철도", "제2조제5호", "“전용철도”란 다른 사람의 수요에 따른 영업을 목적으로 하지 아니하고 자신의 수요에 따라 특수 목적을 수행하기 위하여 설치하거나 운영하는 철도를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«철도사업» : LegalTerm .railBusiness :=
  ⟨"철도사업", "제2조제6호", "“철도사업”이란 다른 사람의 수요에 응하여 철도차량을 사용하여 유상(有償)으로 여객이나 화물을 운송하는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«철도운수종사자» : LegalTerm .railBusiness :=
  ⟨"철도운수종사자", "제2조제7호", "“철도운수종사자”란 철도운송과 관련하여 승무(乘務, 동력차 운전과 열차 내 승무를 말한다. 이하 같다) 및 역무서비스를 제공하는 직원을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«철도사업자» : LegalTerm .railBusiness :=
  ⟨"철도사업자", "제2조제8호", "“철도사업자”란 「한국철도공사법」에 따라 설립된 한국철도공사(이하 “철도공사”라 한다) 및 제5조에 따라 철도사업 면허를 받은 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«전용철도운영자» : LegalTerm .railBusiness :=
  ⟨"전용철도운영자", "제2조제9호", "“전용철도운영자”란 제34조에 따라 전용철도 등록을 한 자를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제2항. 제1항 단서 외의 철도사업 휴업기간 상한. -/
abbrev suspension (exceptional : Prop) (months : Nat) : Prop :=
  ¬exceptional → months ≤ 6

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제4항. 여객 운임ㆍ요금의 신고 등 중 ‘3일 이내’. -/
abbrev bound9p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제10조제4항. 부가 운임의 징수 중 ‘3일 이내’. -/
abbrev bound10p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제11조제3항. 철도사업약관 중 ‘3일 이내’. -/
abbrev bound11p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제12조제2항. 사업계획의 변경 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제4항. 사업계획의 변경 중 ‘3일 이내’. -/
abbrev bound12p4 (days : Nat) : Prop :=
  days ≤ 3

/-- 제13조제3항. 공동운수협정 중 ‘3일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제15조제4항. 사업의 휴업ㆍ폐업 중 ‘60일 이내’. -/
abbrev bound15p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제16조제1항. 면허취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제16조제1항. 면허취소 등 중 ‘6개월 이내’. -/
abbrev bound16p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조제1항제6호. 면허취소 등 중 ‘3개월 이내’. -/
abbrev bound16p1i6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제16조제1항제7호. 면허취소 등 중 ‘3개월 이내’. -/
abbrev bound16p1i7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제16조제1항제10호. 면허취소 등 중 ‘1년 이내’. -/
abbrev bound16p1i10 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제1항제10호. 면허취소 등 중 ‘3회 이상’. -/
abbrev bound16p1i10n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제17조제1항. 과징금처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제22조. 철도운수종사자의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조제2항. 철도화물 운송에 관한 책임 중 ‘3개월 이내’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제25조제3항. 민자철도의 유지ㆍ관리 및 운영에 관한 기준 등 중 ‘매년’의 주기. -/
abbrev annual25p3 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제1항. 민자철도사업자에 대한 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의2제1항. 민자철도사업자에 대한 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount25s2p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제25조의3제1항. 사정변경 등에 따른 실시협약의 변경 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의3제2항. 사정변경 등에 따른 실시협약의 변경 요구 등 중 ‘30일 이내’. -/
abbrev bound25s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제25조의3제3항. 사정변경 등에 따른 실시협약의 변경 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조의5제1항. 민자철도 관리지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의5제4항. 민자철도 관리지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s5p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조의6제1항. 국회에 대한 보고 등 중 ‘매년’의 주기. -/
abbrev annual25s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제30조제2항. 자료 등의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation30p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제3항. 전용철도 운영의 양도ㆍ양수 등 중 ‘30일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제37조제1항. 전용철도 운영의 상속 중 ‘3개월 이내’. -/
abbrev bound37p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제37조제2항. 전용철도 운영의 상속 중 ‘10일 이내’. -/
abbrev bound37p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제37조제4항. 전용철도 운영의 상속 중 ‘3개월 이내’. -/
abbrev bound37p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제38조. 전용철도 운영의 휴업ㆍ폐업 중 ‘1개월 이내’. -/
abbrev bound38 (months : Nat) : Prop :=
  months ≤ 1

/-- 제40조. 등록의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조. 등록의 취소ㆍ정지 중 ‘1년 이내’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조제3호. 등록의 취소ㆍ정지 중 ‘3개월 이상’. -/
abbrev bound40i3 (months : Nat) : Prop :=
  months ≥ 3

/-- 제42조의2제1항. 점용허가의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem42s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조의2제1항제3호. 점용허가의 취소 중 ‘1년 이내’. -/
abbrev bound42s2p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제46조의2제1항. 국가귀속 시설물의 사용허가기간 등에 관한 특례 중 ‘10년 이내’. -/
abbrev bound46s2p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제47조의2제2항. 정보 제공 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation47s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제48조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle48s2 (years : Nat) : Prop :=
  years = 3

/-- 제49조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제49조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount49p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제49조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제49조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound49p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제49조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p3 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제49조제3항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount49p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제50조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare50 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제51조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제51조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount51p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제51조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount51p3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제51조제4항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount51p4 (won : Nat) : Prop :=
  won ≤ 500000

end KoreanLaw.RailBusiness
