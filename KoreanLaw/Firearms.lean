import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 총포ㆍ도검ㆍ화약류 등의 안전관리에 관한 법률 -/

namespace KoreanLaw.Firearms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«총포» : LegalTerm .firearms :=
  ⟨"총포", "제2조제1항", "이 법에서 \"총포\"란 권총, 소총, 기관총, 포, 엽총, 금속성 탄알이나 가스 등을 쏠 수 있는 장약총포(裝藥銃砲), 공기총(가스를 이용하는 것을 포함한다. 이하 같다) 및 총포신ㆍ기관부 등 그 부품(이하 \"부품\"이라 한다)으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«도검» : LegalTerm .firearms :=
  ⟨"도검", "제2조제2항", "이 법에서 \"도검\"이란 칼날의 길이가 15센티미터 이상인 칼ㆍ검ㆍ창ㆍ치도(雉刀)ㆍ비수 등으로서 성질상 흉기로 쓰이는 것과 칼날의 길이가 15센티미터 미만이라 할지라도 흉기로 사용될 위험성이 뚜렷한 것 중에서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«화약류» : LegalTerm .firearms :=
  ⟨"화약류", "제2조제3항", "이 법에서 \"화약류\"란 다음 각 호의 화약, 폭약 및 화공품(火工品: 화약 및 폭약을 써서 만든 공작물을 말한다. 이하 같다)을 말한다.\n1. 화약\n가. 흑색화약 또는 질산염을 주성분으로 하는 화약\n나. 무연화약 또는 질산에스테르를 주성분으로 하는 화약\n다. 그 밖에 가목 및 나목의 화약과 비슷한 추진적 폭발에 사용될 수 있는 것으로서 대통령령으로 정하는 것\n2. 폭약\n가. 뇌홍(雷汞)ㆍ아지화연ㆍ로단염류ㆍ테트라센 등의 기폭제\n나. 초안폭약, 염소산칼리폭약, 카리트, 그 밖에 질산염ㆍ염소산염 또는 과염소산염을 주성분으로 하는 폭약\n다. 니트로글리세린, 니트로글리콜, 그 밖에 폭약으로 사용되는 질산에스테르\n라. 다이너마이트, 그 밖에 질산에스테르를 주성분으로 하는 폭약\n마. 폭발에 쓰이는 트리니트로벤젠, 트리니트로톨루엔, 피크린산, 트리니트로클로로벤젠, 테트릴, 트리니트로아니졸, 핵사니트로디페닐아민, 트리메틸렌트리니트라민, 펜트리트, 그 밖에 니트로기 3 이상이 들어 있는 니트로화합물과 이들을 주성분으로 하는 폭약\n바. 액체산소폭약, 그 밖의 액체폭약\n사. 그 밖에 가목부터 바목까지의 폭약과 비슷한 파괴적 폭발에 사용될 수 있는 것으로서 대통령령으로 정하는 것\n3. 화공품\n가. 공업용뇌관ㆍ전기뇌관ㆍ비전기뇌관ㆍ전자뇌관ㆍ총용뇌관ㆍ신호뇌관 및 그 밖에 대통령령으로 정하는 뇌관류(시그널튜브 등 부품류를 포함한다)\n나. 실탄(實彈)(산탄을 포함한다. 이하 같다) 및 공포탄(空砲彈)\n다. 신관 및 화관\n라. 도폭선, 미진동파쇄기, 도화선 및 전기도화선\n마. 신호염관, 신호화전 및 신호용 화공품\n바. 시동약(始動藥)\n사. 꽃불\n아. 장난감용 꽃불 등으로서 행정안전부령으로 정하는 것\n자. 자동차 긴급신호용 불꽃신호기\n차. 자동차에어백용 등 인체보호용 가스발생기\n카. 그 밖에 화약이나 폭약을 사용한 화공품으로 대통령령으로 정하는 것"⟩

/-- 제2조제4항. 정의 선언. -/
def «정의».«분사기» : LegalTerm .firearms :=
  ⟨"분사기", "제2조제4항", "이 법에서 \"분사기\"란 사람의 활동을 일시적으로 곤란하게 하는 최루(催淚) 또는 질식 등을 유발하는 작용제를 분사할 수 있는 기기로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제5항. 정의 선언. -/
def «정의».«전자충격기» : LegalTerm .firearms :=
  ⟨"전자충격기", "제2조제5항", "이 법에서 \"전자충격기\"란 사람의 활동을 일시적으로 곤란하게 하거나 인명(人命)에 위해(危害)를 주는 전류를 방류할 수 있는 기기로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제6항. 정의 선언. -/
def «정의».«석궁» : LegalTerm .firearms :=
  ⟨"석궁", "제2조제6항", "이 법에서 \"석궁\"이란 활과 총의 원리를 이용하여 화살 등의 물체를 발사하여 인명에 위해를 줄 수 있는 것으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제7항. 정의 선언. -/
def «정의».«식별표지» : LegalTerm .firearms :=
  ⟨"식별표지", "제2조제7항", "이 법에서 \"식별표지\"란 총포에 제조시기, 제조자명, 제조장소 또는 국가, 일련번호 등을 확인하기 쉽게 표시하는 기호, 숫자, 문자 등으로서 행정안전부령으로 정하는 것을 말한다."⟩

/-- 제48조제1항. 설치 선언. -/
def «설치».«총포ㆍ화약안전기술협회» : Institution .firearms :=
  ⟨"총포ㆍ화약안전기술협회", "제48조제1항", .required, "총포ㆍ화약류ㆍ분사기ㆍ전자충격기ㆍ석궁으로 인한 위험과 재해를 예방하기 위한 안전기술의 연구ㆍ개발과 행정관청이 위탁하는 총포ㆍ화약류ㆍ분사기ㆍ전자충격기ㆍ석궁의 안전에 관한 교육, 그 밖의 업무를 수행하기 위하여 총포ㆍ화약안전기술협회(이하 \"협회\"라 한다)를 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제1항. 제12조 총포 소지허가를 받은 날부터의 갱신 주기. -/
abbrev firearmRenewal (licensed : Prop) (yearsFromPermit : Nat) : Prop :=
  licensed → yearsFromPermit = 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제2항. 총포 및 화약류 안전관리 계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제3조의2제3항. 총포 및 화약류 안전관리 계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems3s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제3조의2제4항. 총포 및 화약류 안전관리 계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation3s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제4조제4항. 제조업의 허가 중 ‘6개월 이내’. -/
abbrev bound4p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제4조의2제1항. 제조업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조의2제2항. 제조업자의 지위승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조의2제3항. 제조업자의 지위승계 중 ‘1개월 이내’. -/
abbrev bound4s2p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제5조. 제조업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제6조제3항. 판매업의 허가 중 ‘6개월 이내’. -/
abbrev bound6p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제6조의3제3항. 예술소품용 총포 등의 임대업 허가 등 중 ‘6개월 이내’. -/
abbrev bound6s3p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조. 소지의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 item3 item4 item5 item5s2 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제13조제1항. 총포ㆍ도검ㆍ화약류ㆍ분사기ㆍ전자충격기ㆍ석궁 소지자의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item3s2 item3s3 item4 item6 item6s2 item6s3 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7

/-- 제13조제1항제6호의3. 총포ㆍ도검ㆍ화약류ㆍ분사기ㆍ전자충격기ㆍ석궁 소지자의 결격사유 등 중 ‘5년 이내’. -/
abbrev bound13p1i6s3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조제1항. 총포ㆍ도검ㆍ분사기ㆍ전자충격기ㆍ석궁 소지허가의 갱신 중 ‘3년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 3

/-- 제16조제2항. 총포ㆍ도검ㆍ분사기ㆍ전자충격기ㆍ석궁 소지허가의 갱신 중 ‘3년마다’. -/
abbrev cycle16p2 (years : Nat) : Prop :=
  years = 3

/-- 제19조. 취급 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조. 발견ㆍ습득의 신고 등 중 ‘24시간 이내’. -/
abbrev bound23 (hours : Nat) : Prop :=
  hours ≤ 24

/-- 제25조제4항. 화약류저장소 설치허가 중 ‘6개월 이내’. -/
abbrev bound25p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제4항. 화약류제조보안책임자 및 화약류관리보안책임자의 면허 중 ‘5년마다’. -/
abbrev cycle28p4 (years : Nat) : Prop :=
  years = 5

/-- 제29조제1항. 화약류제조보안책임자 및 화약류관리보안책임자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조제1항. 면허의 취소ㆍ정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제32조제4항. 화약류의 안정도 시험 중 ‘30일 이내’. -/
abbrev bound32p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제41조. 정기안전검사 중 ‘매년’의 주기. -/
abbrev annual41 (years : Nat) : Prop :=
  years = 1

/-- 제43조. 완성검사 중 ‘1년 이내’. -/
abbrev bound43 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조제4항. 출입ㆍ검사 등 중 ‘7일 이내’. -/
abbrev bound44p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제45조제1항. 제조업자 등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제45조제1항제3호. 제조업자 등에 대한 행정처분 중 ‘3개월 이내’. -/
abbrev bound45p1i3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조제1항제5호. 제조업자 등에 대한 행정처분 중 ‘1년 이상’. -/
abbrev bound45p1i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조제1항. 총포 등의 소지허가를 받은 자 등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제2항. 총포 등의 소지허가를 받은 자 등에 대한 행정처분 중 ‘15일 이내’. -/
abbrev bound46p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제46조제3항. 총포 등의 소지허가를 받은 자 등에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound46p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조제5항. 총포 등의 소지허가를 받은 자 등에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound46p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제46조의3. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems51p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제53조제1항. 임원 중 ‘5명 이내’. -/
abbrev bound53p1 (people : Nat) : Prop :=
  people ≤ 5

/-- 제55조. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제66조. 폐업 및 휴업 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제1호. 폐업 및 휴업 신고 등 중 ‘1년 이내’. -/
abbrev bound66i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조제1항. 벌칙 중 ‘3년 이상 15년 이하’. -/
abbrev bound70p1 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 15

/-- 제70조제1항. 벌칙 중 ‘3천만원 이상’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제70조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount70p1n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제70조의2제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70s2p1 (item1 item2 item2s2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3

/-- 제70조의2제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound70s2p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제70조의2제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount70s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제71조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item1s2 item1s3 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제71조. 벌칙 중 ‘5년 이하’. -/
abbrev bound71 (years : Nat) : Prop :=
  years ≤ 5

/-- 제71조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount71 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제72조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제72조. 벌칙 중 ‘3년 이하’. -/
abbrev bound72 (years : Nat) : Prop :=
  years ≤ 3

/-- 제72조. 벌칙 중 ‘700만원 이하’(원 단위). -/
abbrev amount72 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제73조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제73조. 벌칙 중 ‘2년 이하’. -/
abbrev bound73 (years : Nat) : Prop :=
  years ≤ 2

/-- 제73조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount73 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제74조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제74조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount74p1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제76조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare76 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.Firearms
