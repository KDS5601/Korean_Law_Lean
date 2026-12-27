import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 청소년활동 진흥법 -/

namespace KoreanLaw.YouthActivities

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«청소년활동» : LegalTerm .youthActivities :=
  ⟨"청소년활동", "제2조제1호", "“청소년활동”이란 「청소년기본법」 제3조제3호에 따른 청소년활동을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«청소년활동시설» : LegalTerm .youthActivities :=
  ⟨"청소년활동시설", "제2조제2호", "“청소년활동시설”이란 청소년수련활동, 청소년교류활동, 청소년문화활동 등 청소년활동에 제공되는 시설로서 제10조에 따른 시설을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«청소년수련활동» : LegalTerm .youthActivities :=
  ⟨"청소년수련활동", "제2조제3호", "“청소년수련활동”이란 청소년이 청소년활동에 자발적으로 참여하여 청소년 시기에 필요한 기량과 품성을 함양하는 교육적 활동으로서 「청소년기본법」 제3조제7호에 따른 청소년지도자(이하 “청소년지도자”라 한다)와 함께 청소년수련거리에 참여하여 배움을 실천하는 체험활동을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«청소년교류활동» : LegalTerm .youthActivities :=
  ⟨"청소년교류활동", "제2조제4호", "“청소년교류활동”이란 청소년이 지역 간, 남북 간, 국가 간의 다양한 교류를 통하여 공동체의식 등을 함양하는 체험활동을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«청소년문화활동» : LegalTerm .youthActivities :=
  ⟨"청소년문화활동", "제2조제5호", "“청소년문화활동”이란 청소년이 예술활동, 스포츠활동, 동아리활동, 봉사활동 등을 통하여 문화적 감성과 더불어 살아가는 능력을 함양하는 체험활동을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«청소년수련거리» : LegalTerm .youthActivities :=
  ⟨"청소년수련거리", "제2조제6호", "“청소년수련거리”란 청소년수련활동에 필요한 프로그램과 이와 관련되는 사업을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«숙박형 청소년수련활동» : LegalTerm .youthActivities :=
  ⟨"숙박형 청소년수련활동", "제2조제7호", "“숙박형 청소년수련활동”이란 19세 미만의 청소년(19세가 되는 해의 1월 1일을 맞이한 사람은 제외한다. 이하 같다)을 대상으로 청소년이 자신의 주거지에서 떠나 제10조제1호의 청소년수련시설 또는 그 외의 다른 장소에서 숙박ㆍ야영하거나 제10조제1호의 청소년수련시설 또는 그 외의 다른 장소로 이동하면서 숙박ㆍ야영하는 청소년수련활동을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«비숙박형 청소년수련활동» : LegalTerm .youthActivities :=
  ⟨"비숙박형 청소년수련활동", "제2조제8호", "“비숙박형 청소년수련활동”이란 19세 미만의 청소년을 대상으로 제10조제1호의 청소년수련시설 또는 그 외의 다른 장소에서 실시하는 청소년수련활동으로서 실시하는 날에 끝나거나 숙박 없이 2회 이상 정기적으로 실시하는 청소년수련활동을 말한다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«한국청소년활동진흥원» : Institution .youthActivities :=
  ⟨"한국청소년활동진흥원", "제6조제1항", .required, "「청소년기본법」 제3조제2호에 따른 청소년육성(이하 “청소년육성”이라 한다)을 위한 다음 각 호의 사업을 하기 위하여 한국청소년활동진흥원(이하 “활동진흥원”이라 한다)을 설치한다.\n1. 청소년활동, 「청소년기본법」 제3조제4호에 따른 청소년복지, 같은 법 제3조제5호에 따른 청소년보호에 관한 종합적 안내 및 서비스 제공\n2. 청소년육성에 필요한 정보 등의 종합적 관리 및 제공\n3. 청소년수련활동 인증위원회 등 청소년수련활동 인증제도의 운영\n4. 청소년 자원봉사활동의 활성화\n5. 청소년활동 프로그램의 개발과 보급\n6. 국가가 설치하는 수련시설의 유지ㆍ관리 및 운영업무의 수탁\n7. 국가 및 지방자치단체가 개발한 주요 청소년수련거리의 시범운영\n8. 청소년활동시설이 실시하는 국제교류 및 협력사업에 대한 지원\n9. 청소년지도자의 연수\n9의2. 제9조의2에 따른 숙박형등 청소년수련활동 계획의 신고 지원에 대한 컨설팅 및 교육\n10. 제18조의3에 따른 수련시설 종합 안전ㆍ위생점검에 대한 지원\n11. 수련시설의 안전에 관한 컨설팅 및 홍보\n11의2. 제18조의2에 따른 안전교육의 지원\n12. 그 밖에 성평등가족부장관이 지정하거나 활동진흥원의 목적을 수행하기 위하여 필요한 사업"⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«지방청소년활동진흥센터» : Institution .youthActivities :=
  ⟨"지방청소년활동진흥센터", "제7조제1항", .optional, "특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 “시ㆍ도”라 한다) 및 시ㆍ군ㆍ구(자치구를 말한다. 이하 같다)는 해당 지역의 청소년활동을 진흥하기 위하여 지방청소년활동진흥센터를 설치ㆍ운영할 수 있다."⟩

/-- 제35조제2항. 설치 선언. -/
def «설치».«청소년수련활동 인증위원회» : Institution .youthActivities :=
  ⟨"청소년수련활동 인증위원회", "제35조제2항", .required, "국가는 청소년수련활동 인증제도를 운영하기 위하여 청소년수련활동 인증위원회(이하 “인증위원회”라 한다)를 활동진흥원에 설치ㆍ운영하여야 한다."⟩

/-- 제40조제1항. 설치 선언. -/
def «설치».«한국청소년수련시설협회» : Institution .youthActivities :=
  ⟨"한국청소년수련시설협회", "제40조제1항", .optional, "수련시설 설치ㆍ운영자 및 위탁운영단체는 수련시설의 운영ㆍ발전을 위하여 성평등가족부장관의 인가를 받아 다음 각 호의 사업을 하는 한국청소년수련시설협회(이하 “시설협회”라 한다)를 설립할 수 있다.\n1. 시설협회의 회원인 수련시설 설치ㆍ운영자 및 위탁운영단체가 실시하는 사업과 활동에 대한 협력 및 지원\n2. 청소년지도자의 연수ㆍ권익증진 및 교류사업\n3. 청소년수련활동의 활성화 및 수련시설의 안전에 관한 홍보 및 실천운동\n4. 청소년수련활동에 대한 조사ㆍ연구ㆍ지원사업\n5. 제41조에 따른 지방청소년수련시설협회에 대한 지원\n6. 그 밖에 수련시설의 운영ㆍ발전을 위하여 필요하다고 성평등가족부장관이 인정하는 사업"⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«지방청소년수련시설협회» : Institution .youthActivities :=
  ⟨"지방청소년수련시설협회", "제41조제1항", .optional, "특정 지역을 활동범위로 하는 수련시설은 시설의 효율적인 운영ㆍ발전을 위하여 그 지역을 관할하는 시ㆍ도의 조례로 정하는 바에 따라 시ㆍ도지사의 승인을 받아 지방청소년수련시설협회를 설치할 수 있다."⟩

/-- 제58조제1항. 설치 선언. -/
def «설치».«청소년교류센터» : Institution .youthActivities :=
  ⟨"청소년교류센터", "제58조제1항", .optional, "국가는 제53조부터 제57조까지의 업무를 효율적으로 지원하기 위하여 청소년교류센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제9조의2제2항. 신고 수령일부터 수리 여부 통지의 원칙적 기한. -/
abbrev notification (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조의2제3항. 연장·재연장을 반영한 처리기간 내 수리 여부나 연장 통지가 없는 경우의 수리 간주일. -/
abbrev deemedAcceptance (decisionNotice extensionNotice : Prop) (lastDay deemedDay : Nat) : Prop :=
  ¬decisionNotice ∧ ¬extensionNotice → deemedDay = lastDay + 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제7호. ‘숙박형 청소년수련활동’의 정의 중 ‘19세 미만’. -/
abbrev bound2i7 (age : Nat) : Prop :=
  age < 19

/-- 제2조제8호. ‘비숙박형 청소년수련활동’의 정의 중 ‘19세 미만’. -/
abbrev bound2i8 (age : Nat) : Prop :=
  age < 19

/-- 제2조제8호. ‘비숙박형 청소년수련활동’의 정의 중 ‘2회 이상’. -/
abbrev bound2i8n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제3조제2항. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조의2. 정관 중 각 호의 결합(모두). -/
abbrev allItems6s2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제6조의3제1항. 임원 중 ‘15명 이내’. -/
abbrev bound6s3p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제6조의4제2항. 사업계획서 등의 제출 중 ‘2개월 이내’. -/
abbrev bound6s4p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제9조제3항. 학교와의 협력 등 중 ‘1회 이상’. -/
abbrev bound9p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제9조제3항. 학교와의 협력 등 중 ‘매년’의 주기. -/
abbrev annual9p3 (years : Nat) : Prop :=
  years = 1

/-- 제9조의2제2항. 숙박형등 청소년수련활동 계획의 신고 중 ‘14일 이내’. -/
abbrev bound9s2p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제9조의2제5항. 숙박형등 청소년수련활동 계획의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조제1항. 수련시설의 허가 요건 중 각 호의 결합(모두). -/
abbrev allItems12p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조의2제1항. 수련시설 운영 위탁계약의 해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제19조제1항. 수련시설의 운영기준 중 ‘1회 이상’. -/
abbrev bound19p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제20조. 시정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제20조의2제1항. 운영 중지 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조의2제1항. 운영 중지 명령 중 ‘3개월 이내’. -/
abbrev bound20s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제22조. 허가 또는 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조제2호. 허가 또는 등록의 취소 중 ‘2년 이내’. -/
abbrev bound22i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제22조제2호. 허가 또는 등록의 취소 중 ‘2회 이상’. -/
abbrev bound22i2n2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제22조제3호. 허가 또는 등록의 취소 중 ‘1년 이내’. -/
abbrev bound22i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제22조제5호. 허가 또는 등록의 취소 중 ‘3회 이상’. -/
abbrev bound22i5 (times : Nat) : Prop :=
  times ≥ 3

/-- 제26조제2항. 수련시설의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제3항. 수련시설운영의 휴지ㆍ폐지 등 중 ‘7일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제33조제5항. 다른 법률에 따른 인ㆍ허가 등의 의제 중 ‘15일 이내’. -/
abbrev bound33p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제35조제3항. 청소년수련활동 인증제도의 운영 중 ‘15명 이내’. -/
abbrev bound35p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제35조제4항. 청소년수련활동 인증제도의 운영 중 ‘1명 이상’. -/
abbrev bound35p4 (people : Nat) : Prop :=
  people ≥ 1

/-- 제36조제3항. 청소년수련활동의 인증 절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제36조제6항. 청소년수련활동의 인증 절차 중 ‘20일 이내’. -/
abbrev bound36p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제36조의3제1항. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조의3제1항. 인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound36s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조의3제1항제2호. 인증의 취소 등 중 ‘1년 이상’. -/
abbrev bound36s3p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제37조제3항. 인증수련활동의 결과 통보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제37조제3항. 인증수련활동의 결과 통보 등 중 ‘5년 이내’. -/
abbrev bound37p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제68조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제70조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound70p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제70조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제70조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound70p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제71조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare71 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제72조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제72조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p2 (item1 item2 item3 item4 item5 item6 item7 item7s2 item7s3 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제72조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount72p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.YouthActivities
