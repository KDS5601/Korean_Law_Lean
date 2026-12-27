import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 중소기업협동조합법 -/

namespace KoreanLaw.SmeCooperatives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«중소기업자» : LegalTerm .smeCooperatives :=
  ⟨"중소기업자", "제2조제1호", "“중소기업자”란 다음 각 목의 자를 말한다.\n가. 「중소기업기본법」 제2조제1항에 따른 중소기업(같은 법 같은 조 제3항에 따른 중소기업을 포함한다)을 영위하는 자\n나. 중소기업협동조합"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중소기업관련단체» : LegalTerm .smeCooperatives :=
  ⟨"중소기업관련단체", "제2조제2호", "“중소기업관련단체”란 구성원의 과반수가 중소기업자로서 「민법」이나 그 밖의 법률에 따라 설립된 비영리법인을 말한다."⟩

/-- 제113조제2항. 설치 선언. -/
def «설치».«기금운영위원회» : Institution .smeCooperatives :=
  ⟨"기금운영위원회", "제113조제2항", .required, "중앙회의 이사회에 갈음하여 중소기업공제사업기금의 운용에 관한 사항을 심의ㆍ의결하기 위하여 중소기업공제사업단에 기금운영위원회를 둔다."⟩

/-- 제118조의2제1항. 설치 선언. -/
def «설치».«소기업ㆍ소상공인공제운영위원회» : Institution .smeCooperatives :=
  ⟨"소기업ㆍ소상공인공제운영위원회", "제118조의2제1항", .required, "중앙회의 이사회에 갈음하여 소기업ㆍ소상공인공제의 운용 및 관리에 관한 사항을 심의ㆍ의결하기 위하여 중소기업공제사업단에 소기업ㆍ소상공인공제운영위원회(이하 “공제운영위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제12조의2제1항. 중소기업협동조합에 관한 정책 수립. 3년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 3 ∧ drawnUp

/-- 제118조의4제2항. 자료 제공의 요청. 해당 자료요청을 받은 자의 이행 의무와 정당한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제12조의2제1항. 중소기업협동조합에 관한 정책 수립 중 ‘3년마다’. -/
abbrev cycle12s2p1 (years : Nat) : Prop :=
  years = 3

/-- 제12조의2제2항. 중소기업협동조합에 관한 정책 수립 중 각 호의 결합(모두). -/
abbrev allItems12s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제12조의2제4항. 중소기업협동조합에 관한 정책 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s2p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제3항. 가입의 절차 중 ‘2년 이내’. -/
abbrev bound15p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제2항. 법정 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제1항제1호. 발기인 중 ‘20명 이상’. -/
abbrev bound27p1i1 (people : Nat) : Prop :=
  people ≥ 20

/-- 제27조제1항제1호. 발기인 중 ‘30명 이상’. -/
abbrev bound27p1i1n2 (people : Nat) : Prop :=
  people ≥ 30

/-- 제27조제1항제2호. 발기인 중 ‘30명 이상’. -/
abbrev bound27p1i2 (people : Nat) : Prop :=
  people ≥ 30

/-- 제27조제1항제2호. 발기인 중 ‘50명 이상’. -/
abbrev bound27p1i2n2 (people : Nat) : Prop :=
  people ≥ 50

/-- 제28조제4항. 창립총회 중 ‘3분의 2 이상’. -/
abbrev ratio28p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제36조제1항. 사업계획 중 ‘2개월 이내’. -/
abbrev bound36p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제44조제2항. 대의원총회 중 ‘10분의 1 이상’. -/
abbrev ratio44p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제45조제2항. 총회의 소집 중 ‘4분의 1 이상’. -/
abbrev ratio45p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제45조제3항. 총회의 소집 중 ‘7일 이내’. -/
abbrev bound45p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제48조제4항. 총회의 의결 방법 중 ‘2명 이상’. -/
abbrev bound48p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제49조. 특별 의결사항 중 ‘3분의 2 이상’. -/
abbrev ratio49 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제50조제1항. 임원 중 ‘5명 이상’. -/
abbrev bound50p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제50조제1항. 임원 중 ‘2명 이하’. -/
abbrev bound50p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제51조제1항. 임원의 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제51조제1항제5호. 임원의 결격 사유 중 ‘100만 원 이상’(원 단위). -/
abbrev amount51p1i5 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제51조제1항제7호. 임원의 결격 사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount51p1i7 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제52조제4항. 임원의 임기 중 ‘2개월 이내’. -/
abbrev bound52p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제52조제4항. 임원의 임기 중 ‘6개월 미만’. -/
abbrev bound52p4n2 (months : Nat) : Prop :=
  months < 6

/-- 제53조제2항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제55조제8항. 이사회 중 ‘2명 이상’. -/
abbrev bound55p8 (people : Nat) : Prop :=
  people ≥ 2

/-- 제62조제3항. 임원의 겸직 금지 중 ‘100분의 50 이상’. -/
abbrev ratio62p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제65조제1항. 회계장부 등의 열람 중 ‘5분의 1 이상’. -/
abbrev ratio65p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제66조제1항. 임원 개선의 청구 중 ‘4분의 1 이상’. -/
abbrev ratio66p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제66조제2항. 임원 개선의 청구 중 ‘3분의 2 이상’. -/
abbrev ratio66p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제68조제3항. 출자 1좌 금액의 감소 중 ‘30일 이상’. -/
abbrev bound68p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제70조제1항. 준비금과 이월금 중 ‘10분의 1 이상’. -/
abbrev ratio70p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제70조제2항. 준비금과 이월금 중 ‘2분의 1 이상’. -/
abbrev ratio70p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제70조제4항. 준비금과 이월금 중 ‘10분의 1 이상’. -/
abbrev ratio70p4 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제73조제1항. 해산 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제80조. 발기인 중 ‘5명 이상’. -/
abbrev bound80 (people : Nat) : Prop :=
  people ≥ 5

/-- 제81조. 준용 규정 중 ‘3분의 2 이상’. -/
abbrev ratio81 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제81조. 준용 규정 중 ‘3분의 2 이상’. -/
abbrev ratio81n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제84조제1항. 임원 중 ‘2명 이상’. -/
abbrev bound84p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제84조제1항. 임원 중 ‘2명 이하’. -/
abbrev bound84p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제95조제1항. 임원 중 ‘5명 이상’. -/
abbrev bound95p1 (people : Nat) : Prop :=
  people ≥ 5

/-- 제95조제1항. 임원 중 ‘2명 이하’. -/
abbrev bound95p1n2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제106조제6항. 업무 중 ‘2개월 이내’. -/
abbrev bound106p6 (months : Nat) : Prop :=
  months ≤ 2

/-- 제106조제7항. 업무 중 ‘1개월 이내’. -/
abbrev bound106p7 (months : Nat) : Prop :=
  months ≤ 1

/-- 제107조제1항. 사업계획의 승인 중 ‘2개월 이내’. -/
abbrev bound107p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제113조제3항. 중소기업공제사업기금의 운용 조직 중 ‘11명 이하’. -/
abbrev bound113p3 (people : Nat) : Prop :=
  people ≤ 11

/-- 제118조의2제2항. 소기업ㆍ소상공인공제운영위원회 중 ‘11인 이하’. -/
abbrev bound118s2p2 (people : Nat) : Prop :=
  people ≤ 11

/-- 제118조의4제2항. 자료 제공의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation118s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제118조의4제5항. 자료 제공의 요청 중 ‘30일 이내’. -/
abbrev bound118s4p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제122조제2호. 임원 중 ‘5명 이상’. -/
abbrev bound122i2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제122조제4호. 임원 중 ‘10명 이상’. -/
abbrev bound122i4 (people : Nat) : Prop :=
  people ≥ 10

/-- 제122조제5호. 임원 중 ‘5명 이하’. -/
abbrev bound122i5 (people : Nat) : Prop :=
  people ≤ 5

/-- 제131조제2항. 검사 중 ‘3분의 1 이상’. -/
abbrev ratio131p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제133조제1항. 행정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem133p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제133조제1항제2호. 행정명령 중 ‘1년 이상’. -/
abbrev bound133p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제133조제5항. 행정명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem133p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제136조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle136s2 (years : Nat) : Prop :=
  years = 3

/-- 제136조의3. 벌칙 중 ‘5년 이하’. -/
abbrev bound136s3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제136조의3. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount136s3 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제137조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem137p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제137조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound137p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제137조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount137p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제137조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound137p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제137조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount137p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제138조. 벌칙 중 ‘3년 이하’. -/
abbrev bound138 (years : Nat) : Prop :=
  years ≤ 3

/-- 제138조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount138 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제139조. 당선인의 선거범죄로 말미암은 당선무효 중 ‘100만원 이상’(원 단위). -/
abbrev amount139 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제140조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount140 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제141조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount141p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제141조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem141p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제141조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount141p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.SmeCooperatives
