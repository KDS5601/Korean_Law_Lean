import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 새마을금고법 -/

namespace KoreanLaw.CommunityCredit

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항. 정의 선언. -/
def «정의».«금고» : LegalTerm .communityCredit :=
  ⟨"금고", "제2조제1항", "이 법에서 “금고”란 제1조의 목적을 달성하기 위하여 이 법에 따라 설립된 비영리법인인 새마을금고를 말한다."⟩

/-- 제2조제2항. 정의 선언. -/
def «정의».«지역금고» : LegalTerm .communityCredit :=
  ⟨"지역금고", "제2조제2항", "이 법에서 “지역금고”란 제1항의 금고 중 동일한 행정구역, 경제권 또는 생활권을 업무구역으로 하는 금고를 말한다."⟩

/-- 제2조제3항. 정의 선언. -/
def «정의».«중앙회» : LegalTerm .communityCredit :=
  ⟨"중앙회", "제2조제3항", "이 법에서 “중앙회”란 모든 금고의 공동이익 증진과 지속적인 발전을 도모하기 위하여 이 법에 따라 설립한 비영리법인인 새마을금고중앙회를 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«선거관리위원회» : Institution .communityCredit :=
  ⟨"선거관리위원회", "제23조제1항", .required, "금고는 임원 선거를 공정하게 관리하기 위하여 선거관리위원회를 구성ㆍ운영한다."⟩

/-- 제60조의2제1항. 설치 선언. -/
def «설치».«성과평가위원회» : Institution .communityCredit :=
  ⟨"성과평가위원회", "제60조의2제1항", .required, "이사회는 신용공제대표이사, 지도이사, 전무이사, 감사위원장 및 금고감독위원장에 대한 성과평가와 그 보수 결정을 위한 위원회(이하 “성과평가위원회”라 한다)를 설치하여야 한다."⟩

/-- 제61조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .communityCredit :=
  ⟨"감사위원회", "제61조제1항", .required, "중앙회의 업무 집행 및 회계 등을 감사하기 위하여 중앙회에 감사위원회(이하 “감사위원회”라 한다)를 둔다."⟩

/-- 제64조의3제1항. 설치 선언. -/
def «설치».«인사추천위원회» : Institution .communityCredit :=
  ⟨"인사추천위원회", "제64조의3제1항", .required, "중앙회에 다음 각 호의 사람을 추천하기 위하여 인사추천위원회를 둔다.\n1. 제61조제3항 및 제7항에 따라 선출되는 감사위원\n2. 제64조의2제2항에 따라 선출되는 상근이사\n3. 금고감독위원장 및 금고감독위원회 위원"⟩

/-- 제69조제1항. 설치 선언. -/
def «설치».«공제분쟁조정심의위원회» : Institution .communityCredit :=
  ⟨"공제분쟁조정심의위원회", "제69조제1항", .required, "공제사업 시행과 관련한 분쟁을 신속ㆍ공정하게 해결하기 위하여 중앙회에 공제분쟁조정심의위원회를 둔다."⟩

/-- 제71조제3항. 설치 선언. -/
def «설치».«준비금관리위원회» : Institution .communityCredit :=
  ⟨"준비금관리위원회", "제71조제3항", .required, "중앙회는 준비금의 운용에 관한 중요 사항을 심의ㆍ결정하기 위하여 준비금관리위원회를 두며, 준비금의 운용과 준비금관리위원회의 구성ㆍ운영 등 그 밖에 필요한 사항은 대통령령으로 정한다."⟩

/-- 제79조의2제1항. 설치 선언. -/
def «설치».«금고감독위원회» : Institution .communityCredit :=
  ⟨"금고감독위원회", "제79조의2제1항", .required, "금고의 감독ㆍ검사에 관한 업무를 독립적ㆍ전문적으로 처리하기 위하여 중앙회에 금고감독위원회를 둔다."⟩

/-- 제80조제2항. 정의 선언. -/
def «정의».«경영지도» : LegalTerm .communityCredit :=
  ⟨"경영지도", "제80조제2항", "제1항에서 “경영지도”란 다음 각 호의 사항에 대하여 지도하는 것을 말한다.\n1. 자금의 수급 및 여ㆍ수신에 관한 업무\n2. 불법ㆍ부실대출의 회수 및 채권 확보\n3. 그 밖에 금고의 경영에 관하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제64조의2제5항. 중앙회 이사의 임기와 회장 중임 금지. 회장ㆍ금고 이사장 외 이사의 2년 시점 심사. -/
abbrev directorTerm (years : Nat) (president localChair repeated twoYearsReached boardReview : Prop)
    : Prop :=
  years = 4 ∧ (president → ¬repeated) ∧
    (¬president ∧ ¬localChair ∧ twoYearsReached → boardReview)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 설립 중 ‘50명 이상’. -/
abbrev bound7p1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제7조제2항. 설립 중 ‘3분의 2 이상’. -/
abbrev ratio7p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제7조의2제1항. 설립인가의 요건 중 각 호의 결합(모두). -/
abbrev allItems7s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제9조제2항. 회원과 자본금 중 ‘100명 이상’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≥ 100

/-- 제9조제5항제2호. 회원과 자본금 중 ‘6개월 미만’. -/
abbrev bound9p5i2 (months : Nat) : Prop :=
  months < 6

/-- 제10조제2항. 탈퇴 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제10조의2제1항. 제명 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제2항. 총회 중 ‘매년’의 주기. -/
abbrev annual12p2 (years : Nat) : Prop :=
  years = 1

/-- 제13조제1항. 총회의 개의와 의결 중 ‘251명 이상’. -/
abbrev bound13p1 (people : Nat) : Prop :=
  people ≥ 251

/-- 제13조제2항. 총회의 개의와 의결 중 ‘251명 이상’. -/
abbrev bound13p2 (people : Nat) : Prop :=
  people ≥ 251

/-- 제13조제2항. 총회의 개의와 의결 중 ‘3분의 2 이상’. -/
abbrev ratio13p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제13조제3항. 총회의 개의와 의결 중 ‘251명 이상’. -/
abbrev bound13p3 (people : Nat) : Prop :=
  people ≥ 251

/-- 제13조제3항. 총회의 개의와 의결 중 ‘3분의 2 이상’. -/
abbrev ratio13p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제14조제1항. 총회의 소집 요구 중 ‘3분의 1 이상’. -/
abbrev ratio14p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제14조제4항. 총회의 소집 요구 중 ‘5일 이내’. -/
abbrev bound14p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제16조의2제2항제1호. 총회 등 의결의 특례 중 ‘251명 이상’. -/
abbrev bound16s2p2i1 (people : Nat) : Prop :=
  people ≥ 251

/-- 제16조의2제2항제1호. 총회 등 의결의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio16s2p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제17조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio17p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제18조제1항. 임원의 선임 등 중 ‘7명 이상 15명 이하’. -/
abbrev bound18p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 15

/-- 제18조제1항. 임원의 선임 등 중 ‘3명 이하’. -/
abbrev bound18p1n2 (people : Nat) : Prop :=
  people ≤ 3

/-- 제18조제2항. 임원의 선임 등 중 ‘1명 이상’. -/
abbrev bound18p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제18조제8항제1호. 임원의 선임 등 중 ‘2명 이상’. -/
abbrev bound18p8i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제18조제8항제2호. 임원의 선임 등 중 ‘2명 이상’. -/
abbrev bound18p8i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제19조제3항. 임원과 직원 중 ‘60일 이상’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≥ 60

/-- 제19조제4항. 임원과 직원 중 ‘1회 이상’. -/
abbrev bound19p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제20조제3항. 임원의 임기 중 ‘2년 이내’. -/
abbrev bound20p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제21조제1항. 임원의 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 item4 item5 item6 item8 item9 item10 item11 item11s2 item11s3 item12 item12s2 item13 item13s2 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item11s2 ∨ item11s3 ∨ item12 ∨ item12s2 ∨ item13 ∨ item13s2 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제21조제1항제8호. 임원의 결격 사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount21p1i8 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제21조제1항제11호의2. 임원의 결격 사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount21p1i11s2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제21조제1항제11호의3. 임원의 결격 사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount21p1i11s3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제21조제1항제16호. 임원의 결격 사유 중 ‘2년 이상’. -/
abbrev bound21p1i16 (years : Nat) : Prop :=
  years ≥ 2

/-- 제22조제2항. 임원 등의 선거운동 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조의2제2항. 기부행위의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제2항. 선거관리위원회의 설치ㆍ운영 등 중 ‘5명 이상’. -/
abbrev bound23p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제23조제2항. 선거관리위원회의 설치ㆍ운영 등 중 ‘2명 이상’. -/
abbrev bound23p2n2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제25조제6항. 임원의 성실 의무와 책임 중 ‘3분의 1 이상’. -/
abbrev ratio25p6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제26조제1항. 「민법」ㆍ「상법」의 준용 중 ‘100분의 3 이상’. -/
abbrev ratio26p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제26조제1항. 「민법」ㆍ「상법」의 준용 중 ‘100분의 3 이상’. -/
abbrev ratio26p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제26조제1항. 「민법」ㆍ「상법」의 준용 중 ‘100분의 1 이상’. -/
abbrev ratio26p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제26조제1항. 「민법」ㆍ「상법」의 준용 중 ‘100분의 1 이상’. -/
abbrev ratio26p1n4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제28조제5항. 사업의 종류 등 중 ‘100분의 10 이상’. -/
abbrev ratio28p5 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제28조제5항. 사업의 종류 등 중 ‘100분의 80 이상’. -/
abbrev ratio28p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제28조의2제1항. 불공정한 거래행위의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 적립금과 손익금의 처리 중 ‘100분의 15 이상’. -/
abbrev ratio35p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 15 * base

/-- 제35조제3항. 적립금과 손익금의 처리 중 ‘100분의 20 이상’. -/
abbrev ratio35p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제35조제6항. 적립금과 손익금의 처리 중 ‘251명 이상’. -/
abbrev bound35p6 (people : Nat) : Prop :=
  people ≥ 251

/-- 제35조제6항. 적립금과 손익금의 처리 중 ‘3분의 2 이상’. -/
abbrev ratio35p6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제36조. 해산 사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제2항. 합병 중 ‘20명 이상’. -/
abbrev bound37p2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제38조제3항. 합병 권고 등 중 ‘6개월 이내’. -/
abbrev bound38p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제41조제2항. 청산인 중 ‘2회 이상’. -/
abbrev bound41p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제42조제2항. 청산인의 직무 중 ‘2회 이상’. -/
abbrev bound42p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제58조제2항. 총회 중 ‘매년’의 주기. -/
abbrev annual58p2 (years : Nat) : Prop :=
  years = 1

/-- 제58조제4항. 총회 중 ‘3분의 2 이상’. -/
abbrev ratio58p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제58조제4항. 총회 중 ‘3분의 2 이상’. -/
abbrev ratio58p4n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제58조제5항. 총회 중 ‘3분의 2 이상’. -/
abbrev ratio58p5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제58조제5항. 총회 중 ‘3분의 2 이상’. -/
abbrev ratio58p5n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제59조제1항제5호. 총회의 의결 사항 중 ‘5분의 1 이상’. -/
abbrev ratio59p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제62조제1항. 감사위원회의 임무 등 중 ‘1회 이상’. -/
abbrev bound62p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제63조제2항. 내부통제기준 등 중 ‘1명 이상’. -/
abbrev bound63p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제64조제1항. 임원의 정수 등 중 ‘11명 이상 26명 이하’. -/
abbrev bound64p1 (people : Nat) : Prop :=
  people ≥ 11 ∧ people ≤ 26

/-- 제64조제1항. 임원의 정수 등 중 ‘3명 이상’. -/
abbrev bound64p1n2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제64조제3항. 임원의 정수 등 중 ‘9명 이상’. -/
abbrev bound64p3 (people : Nat) : Prop :=
  people ≥ 9

/-- 제64조의2제1항. 임원의 선출과 임기 등 중 ‘2명 이상’. -/
abbrev bound64s2p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제64조의3제2항. 인사추천위원회 중 ‘7명 이상 9명 이하’. -/
abbrev bound64s3p2 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 9

/-- 제70조제3항. 사업 예산과 결산 중 ‘2개월 이내’. -/
abbrev bound70p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제70조제3항. 사업 예산과 결산 중 ‘2주 이내’. -/
abbrev bound70p3n2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제70조의6제2항. 우선출자자총회 중 ‘3분의 2 이상’. -/
abbrev ratio70s6p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제72조의3제1항. 준비금의 용도 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem72s3p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제74조의2제1항제1호. 임직원에 대한 제재처분 중 ‘6개월 이내’. -/
abbrev bound74s2p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제74조의3제1항. 금고 등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem74s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조의3제2항. 금고 등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem74s3p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제74조의3제2항제4호. 금고 등에 대한 행정처분 중 ‘1년 이상’. -/
abbrev bound74s3p2i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제74조의3제2항제4호. 금고 등에 대한 행정처분 중 ‘100명 미만’. -/
abbrev bound74s3p2i4n2 (people : Nat) : Prop :=
  people < 100

/-- 제74조의3제2항제5호. 금고 등에 대한 행정처분 중 ‘1년 이상’. -/
abbrev bound74s3p2i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제76조제1항. 외부 감사 중 ‘1회 이상’. -/
abbrev bound76p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제76조제2항. 외부 감사 중 ‘20일 이내’. -/
abbrev bound76p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제76조제4항. 외부 감사 중 ‘1회 이상’. -/
abbrev bound76p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제76조제6항. 외부 감사 중 ‘20일 이내’. -/
abbrev bound76p6 (days : Nat) : Prop :=
  days ≤ 20

/-- 제79조제3항. 중앙회의 금고에 대한 지도ㆍ감독 중 ‘1회 이상’. -/
abbrev bound79p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제79조제3항. 중앙회의 금고에 대한 지도ㆍ감독 중 ‘2년마다’. -/
abbrev cycle79p3 (years : Nat) : Prop :=
  years = 2

/-- 제79조제8항. 중앙회의 금고에 대한 지도ㆍ감독 중 ‘2개월 이내’. -/
abbrev bound79p8 (months : Nat) : Prop :=
  months ≤ 2

/-- 제79조의5제1항. 퇴임한 임원 등에 대한 명령내용의 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem79s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제80조제1항. 경영지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제80조의2제1항. 적기시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem80s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제80조의2제7항. 적기시정조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem80s2p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제81조제1항. 회원의 검사 청구 중 ‘10분의 1 이상’. -/
abbrev ratio81p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제81조제2항. 회원의 검사 청구 중 ‘10분의 1 이상’. -/
abbrev ratio81p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제85조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound85p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제85조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount85p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제85조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제85조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound85p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount85p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제85조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound85p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제85조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount85p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제85조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound85p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제85조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount85p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제85조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound85p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제85조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount85p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제86조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare86 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제88조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount88p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제88조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount88p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제88조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount88p3 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CommunityCredit
