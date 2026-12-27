import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 성폭력방지 및 피해자보호 등에 관한 법률 -/

namespace KoreanLaw.SexualViolencePrevention

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«성폭력» : LegalTerm .sexualViolencePrevention :=
  ⟨"성폭력", "제2조제1호", "\"성폭력\"이란 「성폭력범죄의 처벌 등에 관한 특례법」 제2조제1항에 규정된 죄에 해당하는 행위를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«성폭력행위자» : LegalTerm .sexualViolencePrevention :=
  ⟨"성폭력행위자", "제2조제2호", "\"성폭력행위자\"란 「성폭력범죄의 처벌 등에 관한 특례법」 제2조제1항에 해당하는 죄를 범한 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«성폭력피해자» : LegalTerm .sexualViolencePrevention :=
  ⟨"성폭력피해자", "제2조제3호", "\"성폭력피해자\"란 성폭력으로 인하여 직접적으로 피해를 입은 사람을 말한다."⟩

/-- 제7조의4제1항. 설치 선언. -/
def «설치».«중앙디지털성범죄피해자지원센터» : Institution .sexualViolencePrevention :=
  ⟨"중앙디지털성범죄피해자지원센터", "제7조의4제1항", .required, "국가는 불법촬영물등 및 신상정보 삭제지원과 해당 불법촬영물등이 정보통신망에 유포되어 피해를 입은 사람에 대한 보호ㆍ지원업무를 수행하기 위하여 「양성평등기본법」 제46조의2에 따라 설립된 한국여성인권진흥원에 중앙디지털성범죄피해자지원센터를 둔다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«성폭력피해자통합지원센터» : Institution .sexualViolencePrevention :=
  ⟨"성폭력피해자통합지원센터", "제18조제1항", .optional, "국가와 지방자치단체는 성폭력 피해상담, 치료, 제7조의2제2항에 따른 기관에 법률상담등 연계, 수사지원, 그 밖에 피해구제를 위한 지원업무를 종합적으로 수행하기 위하여 성폭력피해자통합지원센터(이하 \"통합지원센터\"라 한다)를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 성폭력 실태조사 중 ‘3년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 3

/-- 제5조제7항. 성폭력 예방교육 등 중 ‘매년’의 주기. -/
abbrev annual5p7 (years : Nat) : Prop :=
  years = 1

/-- 제5조제11항. 성폭력 예방교육 등 중 ‘매년’의 주기. -/
abbrev annual5p11 (years : Nat) : Prop :=
  years = 1

/-- 제5조의4제1항. 성폭력 사건 발생 시 조치 중 ‘3개월 이내’. -/
abbrev bound5s4p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제5조의4제1항. 성폭력 사건 발생 시 조치 중 ‘1개월 이내’. -/
abbrev bound5s4p1n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제7조의3제1항. 불법촬영물등으로 인한 피해자에 대한 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조의3제3항. 불법촬영물등으로 인한 피해자에 대한 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제7조의3제5항. 불법촬영물등으로 인한 피해자에 대한 지원 등 중 ‘매년’의 주기. -/
abbrev annual7s3p5 (years : Nat) : Prop :=
  years = 1

/-- 제7조의3제6항. 불법촬영물등으로 인한 피해자에 대한 지원 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation7s3p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조. 피해자 등에 대한 불이익조치의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem8 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제9조제2항. 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조제3항. 상담소의 설치ㆍ운영 중 ‘10일 이내’. -/
abbrev bound10p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제10조제3항. 상담소의 설치ㆍ운영 중 ‘5일 이내’. -/
abbrev bound10p3n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제12조제3항제3호. 보호시설의 설치ㆍ운영 및 종류 중 ‘19세 미만’. -/
abbrev bound12p3i3 (age : Nat) : Prop :=
  age < 19

/-- 제15조제1항. 보호시설의 입소 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항제1호. 보호시설의 입소기간 중 ‘1년 이내’. -/
abbrev bound16p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제1항제2호. 보호시설의 입소기간 중 ‘2년 이내’. -/
abbrev bound16p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항제4호. 보호시설의 입소기간 중 ‘1년 이내’. -/
abbrev bound16p1i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제16조제1항제5호. 보호시설의 입소기간 중 ‘2년 이내’. -/
abbrev bound16p1i5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항제6호. 보호시설의 입소기간 중 ‘2년 이내’. -/
abbrev bound16p1i6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제17조제2항. 보호시설의 퇴소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 상담원 등의 자격기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item3s2 ∨ item4

/-- 제19조의2제4항. 상담원 교육훈련시설 중 ‘10일 이내’. -/
abbrev bound19s2p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제19조의2제4항. 상담원 교육훈련시설 중 ‘5일 이내’. -/
abbrev bound19s2p4n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제19조의3제2항. 결격사유 확인을 위한 범죄경력조회 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation19s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제2항. 시정 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제1항. 인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조제1항. 인가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound23p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제1항. 상담소ㆍ보호시설ㆍ통합지원센터 및 중앙디지털성범죄피해자지원센터등의 평가 중 ‘3년마다’. -/
abbrev cycle25p1 (years : Nat) : Prop :=
  years = 3

/-- 제27조제3항. 성폭력 전담의료기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조. 경찰관서의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation31 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound36p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제36조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount36p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 벌칙 중 ‘2년 이하’. -/
abbrev bound36p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제36조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount36p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제37조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare37 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제38조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount38p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제38조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount38p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.SexualViolencePrevention
