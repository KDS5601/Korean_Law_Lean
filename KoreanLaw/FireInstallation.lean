import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방시설공사업법 -/

namespace KoreanLaw.FireInstallation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«소방시설업» : LegalTerm .fireInstallation :=
  ⟨"소방시설업", "제2조제1항제1호", "“소방시설업”이란 다음 각 목의 영업을 말한다.\n가. 소방시설설계업: 소방시설공사에 기본이 되는 공사계획, 설계도면, 설계 설명서, 기술계산서 및 이와 관련된 서류(이하 “설계도서”라 한다)를 작성(이하 “설계”라 한다)하는 영업\n나. 소방시설공사업: 설계도서에 따라 소방시설을 신설, 증설, 개설, 이전 및 정비(이하 “시공”이라 한다)하는 영업\n다. 소방공사감리업: 소방시설공사에 관한 발주자의 권한을 대행하여 소방시설공사가 설계도서와 관계 법령에 따라 적법하게 시공되는지를 확인하고, 품질ㆍ시공 관리에 대한 기술지도를 하는(이하 “감리”라 한다) 영업\n라. 방염처리업: 「소방시설 설치 및 관리에 관한 법률」 제20조제1항에 따른 방염대상물품에 대하여 방염처리(이하 “방염”이라 한다)하는 영업"⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«소방시설업자» : LegalTerm .fireInstallation :=
  ⟨"소방시설업자", "제2조제1항제2호", "“소방시설업자”란 소방시설업을 경영하기 위하여 제4조에 따라 소방시설업을 등록한 자를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«감리원» : LegalTerm .fireInstallation :=
  ⟨"감리원", "제2조제1항제3호", "“감리원”이란 소방공사감리업자에 소속된 소방기술자로서 해당 소방시설공사를 감리하는 사람을 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«소방기술자» : LegalTerm .fireInstallation :=
  ⟨"소방기술자", "제2조제1항제4호", "“소방기술자”란 제28조에 따라 소방기술 경력 등을 인정받은 사람과 다음 각 목의 어느 하나에 해당하는 사람으로서 소방시설업과 「소방시설 설치 및 관리에 관한 법률」에 따른 소방시설관리업의 기술인력으로 등록된 사람을 말한다.\n가. 「소방시설 설치 및 관리에 관한 법률」에 따른 소방시설관리사\n나. 국가기술자격 법령에 따른 소방기술사, 소방설비기사, 소방설비산업기사, 위험물기능장, 위험물산업기사, 위험물기능사"⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«발주자» : LegalTerm .fireInstallation :=
  ⟨"발주자", "제2조제1항제5호", "“발주자”란 소방시설의 설계, 시공, 감리 및 방염(이하 “소방시설공사등”이라 한다)을 소방시설업자에게 도급하는 자를 말한다. 다만, 수급인으로서 도급받은 공사를 하도급하는 자는 제외한다."⟩

/-- 제22조의2제4항. 설치 선언. -/
def «설치».«하도급계약심사위원회» : Institution .fireInstallation :=
  ⟨"하도급계약심사위원회", "제22조의2제4항", .required, "제1항 후단에 따른 발주자는 하수급인의 시공 및 수행능력, 하도급계약 내용의 적정성 등을 심사하기 위하여 하도급계약심사위원회를 두어야 한다."⟩

/-- 제30조의2제1항. 설치 선언. -/
def «설치».«소방시설업자협회» : Institution .fireInstallation :=
  ⟨"소방시설업자협회", "제30조의2제1항", .optional, "소방시설업자는 소방시설업자의 권익보호와 소방기술의 개발 등 소방시설업의 건전한 발전을 위하여 소방시설업자협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제17조제4항. 소방본부장 또는 소방서장의 공사감리자 지정·변경 신고 수리 여부 통지. -/
abbrev report (appointment change notified : Prop) (daysFromReceipt : Nat) : Prop :=
  appointment ∨ change → notified ∧ daysFromReceipt ≤ 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제4항. 소방시설업의 등록 중 각 호의 결합(모두). -/
abbrev allItems4p4 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제5조. 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제6조의2제3항. 휴업ㆍ폐업 신고 등 중 ‘6개월 이내’. -/
abbrev bound6s2p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제7조제1항. 소방시설업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제7조제1항. 소방시설업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제2항. 소방시설업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 소방시설업자의 지위승계 중 ‘30일 이내’. -/
abbrev bound7p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제8조제3항. 소방시설업의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 등록취소와 영업정지 등 중 ‘6개월 이내’. -/
abbrev bound9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조제1항제3호. 등록취소와 영업정지 등 중 ‘3개월 이내’. -/
abbrev bound9p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제1항제4호. 등록취소와 영업정지 등 중 ‘1년 이상’. -/
abbrev bound9p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제1항. 과징금처분 중 ‘2억원 이하’(원 단위). -/
abbrev amount10p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제13조제2항. 착공신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제3항. 착공신고 중 ‘2일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 2

/-- 제15조제3항. 공사의 하자보수 등 중 ‘3일 이내’. -/
abbrev bound15p3 (days : Nat) : Prop :=
  days ≤ 3

/-- 제15조제4항. 공사의 하자보수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제4항. 공사감리자의 지정 등 중 ‘2일 이내’. -/
abbrev bound17p4 (days : Nat) : Prop :=
  days ≤ 2

/-- 제21조의4제1항. 공사대금의 지급보증 등 중 ‘30일 이내’. -/
abbrev bound21s4p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의4제3항. 공사대금의 지급보증 등 중 ‘10일 이내’. -/
abbrev bound21s4p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제21조의6. 위반사실의 통보 중 ‘6개월 이내’. -/
abbrev bound21s6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조의3제1항. 하도급대금의 지급 등 중 ‘15일 이내’. -/
abbrev bound22s3p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제22조의3제2항. 하도급대금의 지급 등 중 ‘15일 이내’. -/
abbrev bound22s3p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제23조. 도급계약의 해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제3호. 도급계약의 해지 중 ‘30일 이상’. -/
abbrev bound23i3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제24조. 공사업자의 감리 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제26조의3제2항. 소방시설업 종합정보시스템의 구축 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제28조제4항. 소방기술 경력 등의 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제4항. 소방기술 경력 등의 인정 등 중 ‘6개월 이상’. -/
abbrev bound28p4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제28조제4항. 소방기술 경력 등의 인정 등 중 ‘2년 이하’. -/
abbrev bound28p4n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제34조의2. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem35 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조. 벌칙 중 ‘3년 이하’. -/
abbrev bound35 (years : Nat) : Prop :=
  years ≤ 3

/-- 제35조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount35 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제36조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 item4s2 item4s3 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제36조. 벌칙 중 ‘1년 이하’. -/
abbrev bound36 (years : Nat) : Prop :=
  years ≤ 1

/-- 제36조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount36 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제37조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제37조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount37 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제38조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount38 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제39조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare39 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제40조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 item8 item8s2 item9 item10 item10s3 item11 item11s2 item13s2 item13s3 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item10s3 ∨ item11 ∨ item11s2 ∨ item13s2 ∨ item13s3 ∨ item14

/-- 제40조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount40p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제40조제1항제6호. 과태료 중 ‘3일 이내’. -/
abbrev bound40p1i6 (days : Nat) : Prop :=
  days ≤ 3

end KoreanLaw.FireInstallation
