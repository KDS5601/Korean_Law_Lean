import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 농업협동조합법 -/

namespace KoreanLaw.FarmCooperatives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«조합» : LegalTerm .farmCooperatives :=
  ⟨"조합", "제2조제1호", "“조합”이란 지역조합과 품목조합을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«지역조합» : LegalTerm .farmCooperatives :=
  ⟨"지역조합", "제2조제2호", "“지역조합”이란 이 법에 따라 설립된 지역농업협동조합과 지역축산업협동조합을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«품목조합» : LegalTerm .farmCooperatives :=
  ⟨"품목조합", "제2조제3호", "“품목조합”이란 이 법에 따라 설립된 품목별ㆍ업종별 협동조합을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«중앙회» : LegalTerm .farmCooperatives :=
  ⟨"중앙회", "제2조제4호", "“중앙회”란 이 법에 따라 설립된 농업협동조합중앙회를 말한다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«조합선거관리위원회» : Institution .farmCooperatives :=
  ⟨"조합선거관리위원회", "제51조제1항", .required, "지역농협은 임원 선거를 공정하게 관리하기 위하여 조합선거관리위원회를 구성ㆍ운영한다."⟩

/-- 제125조의5제1항. 설치 선언. -/
def «설치».«인사추천위원회» : Institution .farmCooperatives :=
  ⟨"인사추천위원회", "제125조의5제1항", .required, "다음 각 호의 사람을 추천하기 위하여 이사회에 인사추천위원회(이하 이 조에서 “위원회”라 한다)를 둔다.\n1. 제130조제2항에 따라 선출되는 사업전담대표이사등\n2. 제130조제4항에 따라 선출되는 이사\n3. 제129조제3항에 따라 선출되는 감사위원\n4. 제144조제1항에 따라 선출되는 조합감사위원장"⟩

/-- 제125조의6제1항. 설치 선언. -/
def «설치».«교육위원회» : Institution .farmCooperatives :=
  ⟨"교육위원회", "제125조의6제1항", .required, "제134조제1항제1호나목에 따른 교육업무의 계획을 수립하고 운영하기 위하여 이사회 소속으로 교육위원회를 둔다."⟩

/-- 제129조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .farmCooperatives :=
  ⟨"감사위원회", "제129조제1항", .required, "중앙회는 재산과 업무집행상황을 감사하기 위하여 감사위원회를 둔다."⟩

/-- 제136조의2제3항. 설치 선언. -/
def «설치».«자금지원심의회» : Institution .farmCooperatives :=
  ⟨"자금지원심의회", "제136조의2제3항", .required, "중앙회는 제1항에 따른 회원조합지원자금 조성ㆍ운용 계획, 회원조합지원자금의 지원대상 및 지원규모 등을 심의ㆍ의결하기 위하여 자금지원심의회를 둔다."⟩

/-- 제138조제1항. 설치 선언. -/
def «설치».«품목조합연합회» : Institution .farmCooperatives :=
  ⟨"품목조합연합회", "제138조제1항", .optional, "품목조합은 그 권익 증진을 도모하고 공동사업의 개발을 위하여 3개 이상의 품목조합을 회원으로 하는 품목조합연합회(이하 “연합회”라 한다)를 설립할 수 있다. 이 경우 연합회는 정관으로 정하는 바에 따라 지역조합을 회원으로 할 수 있으며, 전국을 구역으로 하는 경우에는 전국의 품목조합의 2분의 1 이상을 그 회원으로 하여야 한다."⟩

/-- 제143조제1항. 설치 선언. -/
def «설치».«조합감사위원회» : Institution .farmCooperatives :=
  ⟨"조합감사위원회", "제143조제1항", .required, "회원의 건전한 발전을 도모하기 위하여 중앙회에 회원의 업무를 지도ㆍ감사할 수 있는 조합감사위원회를 둔다."⟩

/-- 제161조의7제2항. 설치 선언. -/
def «설치».«평가협의회» : Institution .farmCooperatives :=
  ⟨"평가협의회", "제161조의7제2항", .required, "농림축산식품부장관은 다음 각 호의 사항에 대한 자문을 위하여 농협 경제사업 평가협의회(이하 “협의회”라 한다)를 둔다. 이 경우 농림축산식품부장관은 협의회의 자문 내용을 고려하여 농협경제지주회사의 임직원에게 경영지도, 자료 제출요구 등 필요한 조치를 할 수 있다.\n1. 농협경제지주회사가 수행하는 농산물등의 판매활성화 사업 평가 및 점검에 관한 사항\n2. 그 밖에 농림축산식품부장관이 필요하다고 인정하는 사항"⟩

/-- 제166조제2항. 정의 선언. -/
def «정의».«경영지도» : LegalTerm .farmCooperatives :=
  ⟨"경영지도", "제166조제2항", "제1항에서 “경영지도”란 다음 각 호의 사항에 대하여 지도하는 것을 말한다.\n1. 불법ㆍ부실 대출의 회수 및 채권의 확보\n2. 자금의 수급(需給) 및 여신ㆍ수신(與信ㆍ受信)에 관한 업무\n3. 그 밖에 조합등의 경영에 관하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제125조의6제2항. 교육위원회의 구성 요건. -/
abbrev membership (chairIncluded farmerRepresentative academicRepresentative : Prop) (seats : Nat) :
    Prop :=
  0 < seats ∧ seats ≤ 7 ∧ chairIncluded ∧ farmerRepresentative ∧ academicRepresentative

/-- 제169조. 설립인가를 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제15조제1항. 설립인가 등 중 ‘20인 이상’. -/
abbrev bound15p1 (people : Nat) : Prop :=
  people ≥ 20

/-- 제15조제5항. 설립인가 등 중 ‘60일 이내’. -/
abbrev bound15p5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제16조. 정관기재사항 중 각 호의 결합(모두). -/
abbrev allItems16 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18 ∧ item19

/-- 제24조의2제3항. 조합원의 우대 중 ‘매년’의 주기. -/
abbrev annual24s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제29조제2항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제1항. 제명 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제33조제2항. 의결 취소의 청구 등 중 ‘1개월 이내’. -/
abbrev bound33p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제33조제2항. 의결 취소의 청구 등 중 ‘3개월 이내’. -/
abbrev bound33p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제2항. 의결 취소의 청구 등 중 ‘100분의 5 이상’. -/
abbrev ratio33p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제34조제3항. 총회 중 ‘매년’의 주기. -/
abbrev annual34p3 (years : Nat) : Prop :=
  years = 1

/-- 제36조제1항. 총회의 소집청구 중 ‘100분의 10 이상’. -/
abbrev ratio36p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제36조제3항. 총회의 소집청구 중 ‘5일 이내’. -/
abbrev bound36p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제38조제1항. 총회의 개의와 의결 중 ‘3분의 2 이상’. -/
abbrev ratio38p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제39조제1항. 의결권의 제한 등 중 ‘3분의 2 이상’. -/
abbrev ratio39p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제39조제3항. 의결권의 제한 등 중 ‘100분의 3 이상’. -/
abbrev ratio39p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제40조제2항. 총회의 의사록 중 ‘5인 이상’. -/
abbrev bound40p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제41조제2항제1호. 총회 의결의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio41p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제41조제2항제2호. 총회 의결의 특례 중 ‘2명 이상’. -/
abbrev bound41p2i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제41조제2항제3호. 총회 의결의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio41p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제43조제3항제13호. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio43p3i13 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제44조제1항. 운영평가자문회의의 구성ㆍ운영 중 ‘15명 이내’. -/
abbrev bound44p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제44조의2제1항. 내부통제기준 및 준법감시인 중 ‘1명 이상’. -/
abbrev bound44s2p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제45조제1항. 임원의 정수 및 선출 중 ‘7명 이상 25명 이하’. -/
abbrev bound45p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 25

/-- 제45조제1항. 임원의 정수 및 선출 중 ‘1명 이상’. -/
abbrev bound45p1n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제45조제1항. 임원의 정수 및 선출 중 ‘3분의 2 이상’. -/
abbrev ratio45p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제45조제2항. 임원의 정수 및 선출 중 ‘2명 이내’. -/
abbrev bound45p2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제45조제2항. 임원의 정수 및 선출 중 ‘1명 이상’. -/
abbrev bound45p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제45조제8항. 임원의 정수 및 선출 중 ‘1명 이상’. -/
abbrev bound45p8 (people : Nat) : Prop :=
  people ≥ 1

/-- 제45조제8항. 임원의 정수 및 선출 중 ‘5분의 1 이상’. -/
abbrev ratio45p8 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제45조제8항. 임원의 정수 및 선출 중 ‘100분의 30 이상’. -/
abbrev ratio45p8n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제46조제4항. 임원의 직무 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p4 (item1 item2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6

/-- 제46조제4항제4호. 임원의 직무 중 ‘60일 이상’. -/
abbrev bound46p4i4 (days : Nat) : Prop :=
  days ≥ 60

/-- 제49조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제49조제1항제8호. 임원의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount49p1i8 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제49조제1항제10호. 임원의 결격사유 중 ‘2년 이상’. -/
abbrev bound49p1i10 (years : Nat) : Prop :=
  years ≥ 2

/-- 제49조제1항제10호. 임원의 결격사유 중 ‘2년 이상’. -/
abbrev bound49p1i10n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제49조의2제2항. 형의 분리 선고 중 ‘300만원 이상’(원 단위). -/
abbrev amount49s2p2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제50조제1항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제6항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조제11항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의2제2항. 기부행위의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제2항. 조합선거관리위원회의 구성ㆍ운영 등 중 ‘7명 이상’. -/
abbrev bound51p2 (people : Nat) : Prop :=
  people ≥ 7

/-- 제51조제7항. 조합선거관리위원회의 구성ㆍ운영 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount51p7 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제54조제1항. 임원의 해임 중 ‘5분의 1 이상’. -/
abbrev ratio54p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제54조제1항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio54p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조제2항. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제54조제2항제1호. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio54p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제54조제2항제1호. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio54p2i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조제3항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio54p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제55조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 3 이상’. -/
abbrev ratio55 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제55조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 3 이상’. -/
abbrev ratio55n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제55조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 1 이상’. -/
abbrev ratio55n3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제55조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 1 이상’. -/
abbrev ratio55n4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제65조제4항. 운영의 공개 중 ‘100분의 3 이상’. -/
abbrev ratio65p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제65조제6항. 운영의 공개 중 ‘100분의 3 이상’. -/
abbrev ratio65p6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제65조의2제2항. 외부감사인에 의한 회계 감사 중 ‘3분의 1 이상’. -/
abbrev ratio65s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제67조제1항. 법정적립금, 이월금 및 임의적립금 중 ‘100분의 10 이상’. -/
abbrev ratio67p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제67조제3항. 법정적립금, 이월금 및 임의적립금 중 ‘100분의 20 이상’. -/
abbrev ratio67p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제70조. 법정적립금의 사용 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조제2항. 출자감소의 의결 중 ‘1개월 이상’. -/
abbrev bound72p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제75조제4항. 합병 중 ‘20명 이상’. -/
abbrev bound75p4 (people : Nat) : Prop :=
  people ≥ 20

/-- 제75조의2제2항. 합병에 따른 임원 임기에 관한 특례 중 ‘2년 미만’. -/
abbrev bound75s2p2 (years : Nat) : Prop :=
  years < 2

/-- 제82조. 해산 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem82 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제85조제2항. 청산인의 직무 중 ‘2회 이상’. -/
abbrev bound85p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제93조제2항. 변경등기 중 ‘1개월 이내’. -/
abbrev bound93p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제110조의2제1항. 임원의 해임 중 ‘5분의 1 이상’. -/
abbrev ratio110s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제110조의2제1항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio110s2p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제110조의2제2항. 임원의 해임 중 각 호의 결합(어느 하나). -/
abbrev anyItem110s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제110조의2제2항제1호. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio110s2p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제110조의2제2항제1호. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio110s2p2i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제110조의2제3항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio110s2p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제112조의6제1항. 정관기재사항 중 각 호의 결합(모두). -/
abbrev allItems112s6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제112조의7. 임원 중 ‘2명 이상’. -/
abbrev bound112s7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제112조의7. 임원 중 ‘1명 이상’. -/
abbrev bound112s7n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제112조의11제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio112s11p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제112조의11제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio112s11p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제112조의11제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio112s11p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제112조의11제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio112s11p1n4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제115조제2항. 회원 중 ‘60일 이내’. -/
abbrev bound115p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제120조제1항. 정관기재사항 중 각 호의 결합(모두). -/
abbrev allItems120p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제122조제4항. 총회 중 ‘매년’의 주기. -/
abbrev annual122p4 (years : Nat) : Prop :=
  years = 1

/-- 제123조의2제2항. 총회의 개의와 의결 중 ‘3분의 2 이상’. -/
abbrev ratio123s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제125조제2항. 이사회 중 ‘2분의 1 이상’. -/
abbrev ratio125p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제125조제3항. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio125p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제125조제4항제13호. 이사회 중 ‘3분의 1 이상’. -/
abbrev ratio125p4i13 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제125조의2제2항. 상호금융 소이사회 중 ‘4분의 1 이상’. -/
abbrev ratio125s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제125조의4제2항. 내부통제기준 등 중 ‘1명 이상’. -/
abbrev bound125s4p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제125조의4제4항. 내부통제기준 등 중 ‘1회 이상’. -/
abbrev bound125s4p4 (times : Nat) : Prop :=
  times ≥ 1

/-- 제125조의4제4항. 내부통제기준 등 중 ‘매년’의 주기. -/
abbrev annual125s4p4 (years : Nat) : Prop :=
  years = 1

/-- 제125조의6제2항. 교육위원회 중 ‘7명 이내’. -/
abbrev bound125s6p2 (people : Nat) : Prop :=
  people ≤ 7

/-- 제126조제1항. 임원 중 ‘28명 이내’. -/
abbrev bound126p1 (people : Nat) : Prop :=
  people ≤ 28

/-- 제129조제2항. 감사위원회 중 ‘3년 이내’. -/
abbrev bound129p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제130조제6항. 임원의 선출과 임기 등 중 ‘3년 이내’. -/
abbrev bound130p6 (years : Nat) : Prop :=
  years ≤ 3

/-- 제136조의2제1항. 회원조합지원자금의 조성ㆍ운용 중 ‘매년’의 주기. -/
abbrev annual136s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제136조의4제1항. 회원조합지원자금의 평가 및 환류 중 ‘매년’의 주기. -/
abbrev annual136s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제137조제2항. 다른 법인에 대한 출자의 제한 등 중 ‘100분의 20 이내’. -/
abbrev ratio137p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제137조제3항. 다른 법인에 대한 출자의 제한 등 중 ‘3개월 이내’. -/
abbrev bound137p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제138조제1항. 품목조합연합회 중 ‘2분의 1 이상’. -/
abbrev ratio138p1 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제139조제1항. 국가 보조 또는 융자금 사용 내용 등의 공시 중 ‘매년’의 주기. -/
abbrev annual139p1 (years : Nat) : Prop :=
  years = 1

/-- 제139조제2항. 국가 보조 또는 융자금 사용 내용 등의 공시 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation139p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제144조제1항. 위원의 선임 등 중 ‘3년 이내’. -/
abbrev bound144p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제146조제1항. 회원에 대한 감사 등 중 ‘1회 이상’. -/
abbrev bound146p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제146조제4항. 회원에 대한 감사 등 중 ‘2개월 이내’. -/
abbrev bound146p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제146조제5항. 회원에 대한 감사 등 중 ‘1개월 이내’. -/
abbrev bound146p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제153조제4항. 농업금융채권의 발행 중 ‘1개월 이내’. -/
abbrev bound153p4 (months : Nat) : Prop :=
  months ≤ 1

/-- 제160조제1항. 결산 중 ‘3개월 이내’. -/
abbrev bound160p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제160조제4항. 결산 중 ‘3개월 이내’. -/
abbrev bound160p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제161조. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio161 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio161n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조. 준용규정 중 ‘5분의 1 이상’. -/
abbrev ratio161n3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제161조. 준용규정 중 ‘5분의 1 이상’. -/
abbrev ratio161n4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제161조. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio161n5 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio161n6 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조의2제1항. 농협경제지주회사 중 ‘3분의 2 이상’. -/
abbrev ratio161s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조의2제1항. 농협경제지주회사 중 ‘3분의 1 이상’. -/
abbrev ratio161s2p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제161조의2제1항. 농협경제지주회사 중 ‘3분의 2 이상’. -/
abbrev ratio161s2p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조의3제1항. 농협경제지주회사의 임원 중 ‘3명 이상’. -/
abbrev bound161s3p1 (people : Nat) : Prop :=
  people ≥ 3

/-- 제161조의3제1항. 농협경제지주회사의 임원 중 ‘4분의 1 이상’. -/
abbrev ratio161s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제161조의3제2항. 농협경제지주회사의 임원 중 ‘5분의 1 이내’. -/
abbrev ratio161s3p2 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≤ 1 * base

/-- 제161조의3제3항. 농협경제지주회사의 임원 중 ‘2분의 1 이내’. -/
abbrev ratio161s3p3 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≤ 1 * base

/-- 제161조의6제1항. 농산물등 판매활성화 중 ‘매년’의 주기. -/
abbrev annual161s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제161조의7제1항. 농산물등 판매활성화 사업 평가 중 ‘1회 이상’. -/
abbrev bound161s7p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제161조의7제3항. 농산물등 판매활성화 사업 평가 중 ‘15명 이내’. -/
abbrev bound161s7p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제161조의7제4항. 농산물등 판매활성화 사업 평가 중 각 호의 결합(어느 하나). -/
abbrev anyItem161s7p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제161조의10제1항. 농협금융지주회사 중 ‘3분의 2 이상’. -/
abbrev ratio161s10p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조의10제1항. 농협금융지주회사 중 ‘3분의 1 이상’. -/
abbrev ratio161s10p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제161조의10제1항. 농협금융지주회사 중 ‘3분의 2 이상’. -/
abbrev ratio161s10p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조의11제1항. 농협은행 중 ‘3분의 2 이상’. -/
abbrev ratio161s11p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조의11제1항. 농협은행 중 ‘3분의 1 이상’. -/
abbrev ratio161s11p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제161조의11제1항. 농협은행 중 ‘3분의 2 이상’. -/
abbrev ratio161s11p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조의11제3항. 농협은행 중 각 호의 결합(어느 하나). -/
abbrev anyItem161s11p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제161조의12제1항. 농협생명보험 및 농협손해보험 중 ‘3분의 2 이상’. -/
abbrev ratio161s12p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제161조의12제1항. 농협생명보험 및 농협손해보험 중 ‘3분의 1 이상’. -/
abbrev ratio161s12p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제161조의12제1항. 농협생명보험 및 농협손해보험 중 ‘3분의 2 이상’. -/
abbrev ratio161s12p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제164조제2항. 위법행위에 대한 행정처분 중 ‘6개월 이내’. -/
abbrev bound164p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제166조제1항. 경영지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제166조제5항. 경영지도 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation166p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제167조제1항. 설립인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem167p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제167조제1항제2호. 설립인가의 취소 등 중 ‘1년 이상’. -/
abbrev bound167p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제168조제1항. 조합원이나 회원의 검사 청구 중 ‘300인 이상’. -/
abbrev bound168p1 (people : Nat) : Prop :=
  people ≥ 300

/-- 제168조제1항. 조합원이나 회원의 검사 청구 중 ‘100분의 10 이상’. -/
abbrev ratio168p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제168조제2항. 조합원이나 회원의 검사 청구 중 ‘100분의 10 이상’. -/
abbrev ratio168p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제169조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle169s2 (years : Nat) : Prop :=
  years = 3

/-- 제170조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem170p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제170조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound170p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제170조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount170p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제171조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem171 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17

/-- 제171조. 벌칙 중 ‘3년 이하’. -/
abbrev bound171 (years : Nat) : Prop :=
  years ≤ 3

/-- 제171조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount171 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제171조제6호. 벌칙 중 ‘100분의 10 이상’. -/
abbrev ratio171i6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제171조제7호. 벌칙 중 ‘100분의 20 이상’. -/
abbrev ratio171i7 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제172조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem172p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제172조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound172p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제172조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount172p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제172조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem172p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제172조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound172p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제172조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount172p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제172조제3항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount172p3 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제172조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount172p3n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제173조제1항. 선거 범죄로 인한 당선 무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem173p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제173조제1항제1호. 선거 범죄로 인한 당선 무효 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount173p1i1 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제173조제1항제2호. 선거 범죄로 인한 당선 무효 등 중 ‘300만원 이상’(원 단위). -/
abbrev amount173p1i2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제173조제2항. 선거 범죄로 인한 당선 무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem173p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제174조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount174p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제174조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount174p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제174조제4항. 과태료 중 ‘10배 이상 50배 이하’. -/
abbrev bound174p4 (multiple : Nat) : Prop :=
  multiple ≥ 10 ∧ multiple ≤ 50

end KoreanLaw.FarmCooperatives
