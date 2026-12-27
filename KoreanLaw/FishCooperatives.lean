import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수산업협동조합법 -/

namespace KoreanLaw.FishCooperatives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수산업» : LegalTerm .fishCooperatives :=
  ⟨"수산업", "제2조제1호", "“수산업”이란 어업과 수산물가공업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«어업» : LegalTerm .fishCooperatives :=
  ⟨"어업", "제2조제2호", "“어업” 또는 “수산물가공업”이란 「수산업법」 제2조제2호에 따른 어업, 같은 법 제2조제5호에 따른 수산물가공업, 「내수면어업법」 제2조제5호에 따른 내수면어업 또는 「양식산업발전법」 제2조제2호에 따른 양식업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«수산물가공업» : LegalTerm .fishCooperatives :=
  ⟨"수산물가공업", "제2조제2호", "“어업” 또는 “수산물가공업”이란 「수산업법」 제2조제2호에 따른 어업, 같은 법 제2조제5호에 따른 수산물가공업, 「내수면어업법」 제2조제5호에 따른 내수면어업 또는 「양식산업발전법」 제2조제2호에 따른 양식업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«어업인» : LegalTerm .fishCooperatives :=
  ⟨"어업인", "제2조제3호", "“어업인” 또는 “수산물가공업자”란 「수산업법」 제2조제10호에 따른 어업인, 같은 조 제15호에 따른 수산물가공업자, 「내수면어업법」에 따른 어업인, 내수면어업 관련 어업인 또는 「양식산업발전법」 제2조제12호에 따른 양식업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«수산물가공업자» : LegalTerm .fishCooperatives :=
  ⟨"수산물가공업자", "제2조제3호", "“어업인” 또는 “수산물가공업자”란 「수산업법」 제2조제10호에 따른 어업인, 같은 조 제15호에 따른 수산물가공업자, 「내수면어업법」에 따른 어업인, 내수면어업 관련 어업인 또는 「양식산업발전법」 제2조제12호에 따른 양식업자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«조합» : LegalTerm .fishCooperatives :=
  ⟨"조합", "제2조제4호", "“조합”이란 이 법에 따라 설립된 지구별 수산업협동조합, 업종별 수산업협동조합 및 수산물가공 수산업협동조합을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«중앙회» : LegalTerm .fishCooperatives :=
  ⟨"중앙회", "제2조제5호", "“중앙회”란 이 법에 따라 설립된 수산업협동조합중앙회를 말한다."⟩

/-- 제54조제1항. 설치 선언. -/
def «설치».«선거관리위원회» : Institution .fishCooperatives :=
  ⟨"선거관리위원회", "제54조제1항", .required, "지구별수협은 임원 선거를 공정하게 관리하기 위하여 대통령령으로 정하는 바에 따라 선거관리위원회를 구성ㆍ운영한다."⟩

/-- 제114조제1항. 설치 선언. -/
def «설치».«수산업협동조합협의회» : Institution .fishCooperatives :=
  ⟨"수산업협동조합협의회", "제114조제1항", .optional, "조합은 같은 종류의 조합 간의 공동사업 개발과 그 권익 증진을 도모하기 위하여 각 조합을 회원으로 하는 수산업협동조합협의회(이하 “조합협의회”라 한다)를 각각 구성할 수 있다."⟩

/-- 제127조의2제1항. 설치 선언. -/
def «설치».«인사추천위원회» : Institution .fishCooperatives :=
  ⟨"인사추천위원회", "제127조의2제1항", .required, "중앙회에 다음 각 호의 사람을 추천하기 위하여 인사추천위원회를 둔다.\n1. 제133조제3항에 따라 선출되는 감사위원\n2. 제134조제2항에 따라 선출되는 지도경제사업대표이사\n2의2. 삭제\n3. 제134조제4항에 따라 선출되는 비상임이사\n4. 제144조제1항제1호에 따라 선출되는 조합감사위원회 위원 2명"⟩

/-- 제127조의3제1항. 설치 선언. -/
def «설치».«교육위원회» : Institution .fishCooperatives :=
  ⟨"교육위원회", "제127조의3제1항", .required, "제138조제1항제1호나목의 교육업무를 지원하기 위하여 이사회 소속으로 교육위원회를 둔다"⟩

/-- 제133조제1항. 설치 선언. -/
def «설치».«감사위원회» : Institution .fishCooperatives :=
  ⟨"감사위원회", "제133조제1항", .required, "중앙회는 재산과 업무집행상황을 감사하기 위하여 감사위원회를 둔다."⟩

/-- 제139조의3제2항. 설치 선언. -/
def «설치».«평가협의회» : Institution .fishCooperatives :=
  ⟨"평가협의회", "제139조의3제2항", .required, "회장은 다음 각 호의 사항에 대한 자문을 위하여 수산업협동조합 경제사업 평가협의회(이하 이 조에서 “평가협의회”라 한다)를 둔다.\n1. 중앙회가 수행하는 수산물등의 판매활성화 사업 점검 및 평가에 관한 사항\n2. 그 밖에 회장이 필요하다고 인정하는 사항"⟩

/-- 제143조제1항. 설치 선언. -/
def «설치».«조합감사위원회» : Institution .fishCooperatives :=
  ⟨"조합감사위원회", "제143조제1항", .required, "회원의 건전한 발전을 도모하기 위하여 회장 소속으로 회원의 업무를 지도ㆍ감사할 수 있는 조합감사위원회(이하 이 절에서 “위원회”라 한다)를 둔다."⟩

/-- 제172조제2항. 정의 선언. -/
def «정의».«경영지도» : LegalTerm .fishCooperatives :=
  ⟨"경영지도", "제172조제2항", "제1항에서 “경영지도”란 다음 각 호의 사항에 대하여 지도하는 것을 말한다.\n1. 불법ㆍ부실 대출의 회수 및 채권의 확보\n2. 자금의 수급(需給) 및 여신ㆍ수신에 관한 업무\n3. 그 밖에 조합등의 경영에 관하여 대통령령으로 정하는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제134조제5항. 회장 연임 금지 및 사업전담대표이사ㆍ이사와의 임기 구별. -/
abbrev terms (presidentRenewable : Prop) (presidentYears executiveYears directorYears : Nat) : Prop
    :=
  presidentYears = 4 ∧ ¬presidentRenewable ∧ executiveYears = 2 ∧ directorYears = 2

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제16조제1항. 설립인가 등 중 ‘20인 이상’. -/
abbrev bound16p1 (people : Nat) : Prop :=
  people ≥ 20

/-- 제16조제4항. 설립인가 등 중 ‘60일 이내’. -/
abbrev bound16p4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제17조. 정관 기재사항 중 각 호의 결합(모두). -/
abbrev allItems17 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14 ∧ item15 ∧ item16 ∧ item17 ∧ item18

/-- 제21조제1항. 준조합원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 의결권의 대리 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 탈퇴 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 제명 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조제2항. 의결 취소의 청구 등 중 ‘1개월 이내’. -/
abbrev bound35p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제35조제2항. 의결 취소의 청구 등 중 ‘3개월 이내’. -/
abbrev bound35p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제35조제2항. 의결 취소의 청구 등 중 ‘10분의 1 이상’. -/
abbrev ratio35p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제36조제3항. 총회 중 ‘3개월 이내’. -/
abbrev bound36p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제36조제3항. 총회 중 ‘매년’의 주기. -/
abbrev annual36p3 (years : Nat) : Prop :=
  years = 1

/-- 제38조제1항. 총회의 소집 청구 중 ‘5분의 1 이상’. -/
abbrev ratio38p1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제38조제2항. 총회의 소집 청구 중 ‘2주 이내’. -/
abbrev bound38p2 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제38조제3항. 총회의 소집 청구 중 ‘5일 이내’. -/
abbrev bound38p3 (days : Nat) : Prop :=
  days ≤ 5

/-- 제40조. 총회의 개의와 의결 중 ‘3분의 2 이상’. -/
abbrev ratio40 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제41조제1항. 의결권의 제한 등 중 ‘3분의 2 이상’. -/
abbrev ratio41p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제41조제3항. 의결권의 제한 등 중 ‘10분의 1 이상’. -/
abbrev ratio41p3 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제42조제2항. 총회의 의사록 중 ‘3인 이상’. -/
abbrev bound42p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제43조제2항. 총회 의결의 특례 중 ‘3분의 2 이상’. -/
abbrev ratio43p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제45조제3항제11호. 이사회 중 ‘5분의 1 이상’. -/
abbrev ratio45p3i11 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제46조제1항. 임원의 정수 및 선출 중 ‘7명 이상 11명 이하’. -/
abbrev bound46p1 (people : Nat) : Prop :=
  people ≥ 7 ∧ people ≤ 11

/-- 제46조제2항. 임원의 정수 및 선출 중 ‘2명 이내’. -/
abbrev bound46p2 (people : Nat) : Prop :=
  people ≤ 2

/-- 제46조제3항. 임원의 정수 및 선출 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제8항. 임원의 정수 및 선출 중 ‘1명 이상’. -/
abbrev bound46p8 (people : Nat) : Prop :=
  people ≥ 1

/-- 제46조제8항. 임원의 정수 및 선출 중 ‘5분의 1 이상’. -/
abbrev ratio46p8 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제46조제8항. 임원의 정수 및 선출 중 ‘100분의 20 이상’. -/
abbrev ratio46p8n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제47조제5항. 조합장 및 상임이사의 직무 중 ‘60일 이상’. -/
abbrev bound47p5 (days : Nat) : Prop :=
  days ≥ 60

/-- 제50조제4항. 임원의 임기 중 ‘2년 미만’. -/
abbrev bound50p4 (years : Nat) : Prop :=
  years < 2

/-- 제51조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 item5 item6 item7 item8s2 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제51조제1항제8호의2. 임원의 결격사유 중 ‘300만원 이상’(원 단위). -/
abbrev amount51p1i8s2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제51조제1항제9호. 임원의 결격사유 중 ‘100만원 이상’(원 단위). -/
abbrev amount51p1i9 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제51조제1항제11호. 임원의 결격사유 중 ‘2년 이상’. -/
abbrev bound51p1i11 (years : Nat) : Prop :=
  years ≥ 2

/-- 제51조제1항제11호. 임원의 결격사유 중 ‘2년 이상’. -/
abbrev bound51p1i11n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제51조의2. 형의 분리 선고 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조제2항. 임시이사 임명 중 ‘1개월 이내’. -/
abbrev bound52p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조제1항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제7항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p7 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제10항. 선거운동의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조의2제2항. 기부행위의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제57조제1항. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio57p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제57조제1항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio57p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제57조제2항제1호. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio57p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제57조제2항제1호. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio57p2i1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제57조제2항제3호. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio57p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제58조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 3 이상’. -/
abbrev ratio58 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제58조. 「민법」ㆍ「상법」의 준용 중 ‘100분의 1 이상’. -/
abbrev ratio58n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제58조. 「민법」ㆍ「상법」의 준용 중 ‘5분의 1 이상’. -/
abbrev ratio58n3 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제61조제2항. 비조합원의 사업 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제4항. 창고증권의 발행 중 ‘6개월 이내’. -/
abbrev bound63p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제66조제3항. 회계의 구분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조제4항. 회계의 구분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조제1항. 법정적립금 등 중 ‘10분의 1 이상’. -/
abbrev ratio70p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제70조제2항. 법정적립금 등 중 ‘100분의 20 이상’. -/
abbrev ratio70p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제74조제1항. 출자금액의 감소 의결 중 ‘2주 이내’. -/
abbrev bound74p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제74조제2항. 출자금액의 감소 의결 중 ‘1개월 이상’. -/
abbrev bound74p2 (months : Nat) : Prop :=
  months ≥ 1

/-- 제74조제3항. 출자금액의 감소 의결 중 ‘2주 이내’. -/
abbrev bound74p3 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제78조제2항. 설립위원 중 ‘20명 이상 30명 이하’. -/
abbrev bound78p2 (people : Nat) : Prop :=
  people ≥ 20 ∧ people ≤ 30

/-- 제84조. 해산 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem84 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제84조제4호. 해산 사유 중 ‘100인 미만’. -/
abbrev bound84i4 (people : Nat) : Prop :=
  people < 100

/-- 제87조제2항. 청산인의 직무 중 ‘2회 이상’. -/
abbrev bound87p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제92조제1항. 설립등기 중 ‘2주 이내’. -/
abbrev bound92p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제97조제1항. 합병등기 중 ‘2주 이내’. -/
abbrev bound97p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제99조제1항. 청산인등기 중 ‘2주 이내’. -/
abbrev bound99p1 (weeks : Nat) : Prop :=
  weeks ≤ 2

/-- 제108조. 준용규정 중 ‘20인 이상’. -/
abbrev bound108 (people : Nat) : Prop :=
  people ≥ 20

/-- 제108조. 준용규정 중 ‘20인 이상’. -/
abbrev bound108n2 (people : Nat) : Prop :=
  people ≥ 20

/-- 제108조. 준용규정 중 ‘100인 미만’. -/
abbrev bound108n3 (people : Nat) : Prop :=
  people < 100

/-- 제108조. 준용규정 중 ‘7인 미만’. -/
abbrev bound108n4 (people : Nat) : Prop :=
  people < 7

/-- 제113조. 준용규정 중 ‘20인 이상’. -/
abbrev bound113 (people : Nat) : Prop :=
  people ≥ 20

/-- 제113조. 준용규정 중 ‘7인 이상’. -/
abbrev bound113n2 (people : Nat) : Prop :=
  people ≥ 7

/-- 제113조. 준용규정 중 ‘100인 미만’. -/
abbrev bound113n3 (people : Nat) : Prop :=
  people < 100

/-- 제113조. 준용규정 중 ‘7인 미만’. -/
abbrev bound113n4 (people : Nat) : Prop :=
  people < 7

/-- 제113조의6제1항. 정관기재사항 중 각 호의 결합(모두). -/
abbrev allItems113s6p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제113조의7. 임원 중 ‘2명 이상’. -/
abbrev bound113s7 (people : Nat) : Prop :=
  people ≥ 2

/-- 제113조의7. 임원 중 ‘1명 이상’. -/
abbrev bound113s7n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제113조의10제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio113s10p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제113조의10제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio113s10p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제113조의10제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio113s10p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제113조의10제1항. 준용규정 중 ‘3분의 2 이상’. -/
abbrev ratio113s10p1n4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제123조. 정관 기재사항 중 각 호의 결합(모두). -/
abbrev allItems123 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제125조제4항. 총회 중 ‘3개월 이내’. -/
abbrev bound125p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제125조제4항. 총회 중 ‘매년’의 주기. -/
abbrev annual125p4 (years : Nat) : Prop :=
  years = 1

/-- 제127조제2항. 이사회 중 ‘2분의 1 이상’. -/
abbrev ratio127p2 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제127조제3항제12호. 이사회 중 ‘5분의 1 이상’. -/
abbrev ratio127p3i12 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제127조제4항. 이사회 중 ‘3명 이상’. -/
abbrev bound127p4 (people : Nat) : Prop :=
  people ≥ 3

/-- 제127조의3제2항. 교육위원회 중 ‘5명 이내’. -/
abbrev bound127s3p2 (people : Nat) : Prop :=
  people ≤ 5

/-- 제127조의4제2항. 내부통제기준 등 중 ‘1명 이상’. -/
abbrev bound127s4p2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제129조제1항. 임원 중 ‘22명 이내’. -/
abbrev bound129p1 (people : Nat) : Prop :=
  people ≤ 22

/-- 제130조제3항. 회장의 직무 중 ‘30일 이상’. -/
abbrev bound130p3 (days : Nat) : Prop :=
  days ≥ 30

/-- 제131조제5항. 사업전담대표이사의 직무 중 ‘30일 이상’. -/
abbrev bound131p5 (days : Nat) : Prop :=
  days ≥ 30

/-- 제135조제1항. 임원의 해임 중 ‘3분의 1 이상’. -/
abbrev ratio135p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제135조제1항. 임원의 해임 중 ‘3분의 2 이상’. -/
abbrev ratio135p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제139조제2항. 비회원의 사업 이용 중 각 호의 결합(어느 하나). -/
abbrev anyItem139p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제139조의2제1항. 수산물등 판매활성화 중 ‘매년’의 주기. -/
abbrev annual139s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제139조의3제1항. 수산물등 판매활성화 사업 평가 중 ‘1회 이상’. -/
abbrev bound139s3p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제139조의3제1항. 수산물등 판매활성화 사업 평가 중 ‘매년’의 주기. -/
abbrev annual139s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제141조의2제1항. 국가 보조 또는 융자 사업에 대한 공시정보대상 등 중 ‘매년’의 주기. -/
abbrev annual141s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제141조의2제2항. 국가 보조 또는 융자 사업에 대한 공시정보대상 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation141s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제141조의3제1항. 다른 법인에 대한 출자의 제한 등 중 ‘100분의 20 이내’. -/
abbrev ratio141s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제141조의3제4항. 다른 법인에 대한 출자의 제한 등 중 ‘3개월 이내’. -/
abbrev bound141s3p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제141조의4제1항. 설립 중 ‘3분의 2이상’. -/
abbrev ratio141s4p1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제141조의4제1항. 설립 중 ‘3분의 1이상’. -/
abbrev ratio141s4p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제141조의4제1항. 설립 중 ‘3분의 2 이상’. -/
abbrev ratio141s4p1n3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제141조의5제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems141s5p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제141조의7제3항. 임원 중 ‘1명 이상’. -/
abbrev bound141s7p3 (people : Nat) : Prop :=
  people ≥ 1

/-- 제141조의7제4항. 임원 중 ‘3년 이내’. -/
abbrev bound141s7p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제141조의9제4항. 업무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem141s9p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제146조제1항. 회원에 대한 감사 등 중 ‘1회 이상’. -/
abbrev bound146p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제146조제1항. 회원에 대한 감사 등 중 ‘2년마다’. -/
abbrev cycle146p1 (years : Nat) : Prop :=
  years = 2

/-- 제146조제4항. 회원에 대한 감사 등 중 ‘2개월 이내’. -/
abbrev bound146p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제146조제5항. 회원에 대한 감사 등 중 ‘1개월 이내’. -/
abbrev bound146p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제151조제2항. 우선출자자총회 중 ‘3분의 2 이상’. -/
abbrev ratio151p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제153조제1항. 국가 등의 출자 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem153p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제156조제3항. 수산금융채권의 발행 중 ‘1개월 이내’. -/
abbrev bound156p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제163조제2항. 결산 등 중 ‘3개월 이내’. -/
abbrev bound163p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제165조제2항. 그 밖의 적립금 등 중 ‘100분의 20 이상’. -/
abbrev ratio165p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제168조. 준용규정 중 ‘20인 이상’. -/
abbrev bound168 (people : Nat) : Prop :=
  people ≥ 20

/-- 제169조제7항. 감독 중 ‘5년 이내’. -/
abbrev bound169p7 (years : Nat) : Prop :=
  years ≤ 5

/-- 제169조제7항. 감독 중 ‘매년’의 주기. -/
abbrev annual169p7 (years : Nat) : Prop :=
  years = 1

/-- 제170조제4항. 법령 위반에 대한 조치 중 ‘6개월 이내’. -/
abbrev bound170p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제172조제1항. 경영지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem172p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제172조제3항. 경영지도 중 ‘6개월 이내’. -/
abbrev bound172p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제172조제8항. 경영지도 중 ‘2년 이상’. -/
abbrev bound172p8 (years : Nat) : Prop :=
  years ≥ 2

/-- 제173조제1항. 설립인가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem173p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제173조제1항제2호. 설립인가의 취소 등 중 ‘1년 이상’. -/
abbrev bound173p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제174조제1항. 조합원 또는 회원의 검사 청구 중 ‘10분의 1 이상’. -/
abbrev ratio174p1 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제174조제2항. 조합원 또는 회원의 검사 청구 중 ‘10분의 1 이상’. -/
abbrev ratio174p2 (part base : Nat) : Prop :=
  0 < base ∧ 10 * part ≥ 1 * base

/-- 제175조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem175 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제176조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem176p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제176조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound176p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제176조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount176p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제177조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem177 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제177조. 벌칙 중 ‘3년 이하’. -/
abbrev bound177 (years : Nat) : Prop :=
  years ≤ 3

/-- 제177조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount177 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제177조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound177s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제177조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount177s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제178조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem178p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제178조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound178p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제178조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount178p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제178조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem178p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제178조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound178p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제178조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount178p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제178조제4항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount178p4 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제178조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount178p4n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제179조제1항. 선거범죄로 인한 당선무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제179조제1항제1호. 선거범죄로 인한 당선무효 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount179p1i1 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제179조제1항제2호. 선거범죄로 인한 당선무효 등 중 ‘300만원 이상’(원 단위). -/
abbrev amount179p1i2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제179조제2항. 선거범죄로 인한 당선무효 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem179p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제180조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount180p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제180조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount180p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제180조제3항. 과태료 중 ‘10배 이상 50배 이하’. -/
abbrev bound180p3 (multiple : Nat) : Prop :=
  multiple ≥ 10 ∧ multiple ≤ 50

end KoreanLaw.FishCooperatives
