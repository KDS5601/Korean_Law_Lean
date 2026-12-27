import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공직자윤리법 -/

namespace KoreanLaw.PublicEthics

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제9조제1항. 설치 선언. -/
def «설치».«공직자윤리위원회» : Institution .publicEthics :=
  ⟨"공직자윤리위원회", "제9조제1항", .required, "다음 각 호의 사항을 심사ㆍ결정하기 위하여 국회ㆍ대법원ㆍ헌법재판소ㆍ중앙선거관리위원회ㆍ정부ㆍ지방자치단체 및 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도교육청에 각각 공직자윤리위원회를 둔다.\n1. 재산등록사항의 심사와 그 결과의 처리\n2. 제8조제12항 후단에 따른 승인\n3. 제18조에 따른 취업제한 여부의 확인 및 취업승인과 제18조의2제3항에 따른 업무취급의 승인\n4. 그 밖에 이 법 또는 다른 법령에 따라 공직자윤리위원회의 권한으로 정한 사항"⟩

/-- 제14조의5제1항. 설치 선언. -/
def «설치».«주식백지신탁 심사위원회» : Institution .publicEthics :=
  ⟨"주식백지신탁 심사위원회", "제14조의5제1항", .required, "공개대상자등 및 그 이해관계인이 보유하고 있는 주식의 직무관련성을 심사ㆍ결정하기 위하여 인사혁신처에 주식백지신탁 심사위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제2조의2제3항. 공직을 이용한 사익 추구ㆍ부정한 특혜 및 직무상 취득 정보의 부당 이용 금지. -/
abbrev integrity (privateGain improperFavor personalMisuse inducedMisuse : Prop) : Prop :=
  ¬privateGain ∧ ¬improperFavor ∧ ¬personalMisuse ∧ ¬inducedMisuse

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 등록의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem3p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item12s2 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13

/-- 제4조제1항. 등록대상재산 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제4조제6항. 등록대상재산 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제5조제2항. 재산의 등록기관과 등록시기 등 중 ‘1개월 이내’. -/
abbrev bound5p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제6조제1항. 변동사항 신고 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조의3제1항. 변동사항 신고의 유예 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조의3제2항. 변동사항 신고의 유예 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제6조의5제1항. 금융거래정보ㆍ부동산정보 등의 제공 및 활용 등 중 ‘20일 이내’. -/
abbrev bound6s5p1 (days : Nat) : Prop :=
  days ≤ 20

/-- 제6조의5제2항. 금융거래정보ㆍ부동산정보 등의 제공 및 활용 등 중 ‘20일 이내’. -/
abbrev bound6s5p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제8조제7항. 등록사항의 심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제10항. 등록사항의 심사 중 ‘3개월 이내’. -/
abbrev bound8p10 (months : Nat) : Prop :=
  months ≤ 3

/-- 제8조의2제1항. 심사결과의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의2제2항. 심사결과의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의2. 공직자윤리위원회 직권 재심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조의2. 공직자윤리위원회 직권 재심사 중 ‘3년 이내’. -/
abbrev bound9s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제9조의2. 공직자윤리위원회 직권 재심사 중 ‘6개월 이내’. -/
abbrev bound9s2n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제9조의2. 공직자윤리위원회 직권 재심사 중 ‘3분의 2 이상’. -/
abbrev ratio9s2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제10조제1항. 등록재산의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 item8s2 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제10조제1항. 등록재산의 공개 중 ‘1개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제10조제2항. 등록재산의 공개 중 ‘3년 이내’. -/
abbrev bound10p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제10조제4항. 등록재산의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제12조제4항. 성실등록의무 등 중 ‘3년마다’. -/
abbrev cycle12p4 (years : Nat) : Prop :=
  years = 3

/-- 제14조의4제1항. 주식의 매각 또는 신탁 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의4제1항. 주식의 매각 또는 신탁 중 ‘2개월 이내’. -/
abbrev bound14s4p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조의4제1항. 주식의 매각 또는 신탁 중 ‘1천만원 이상’(원 단위). -/
abbrev amount14s4p1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제14조의4제1항. 주식의 매각 또는 신탁 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14s4p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조의4제1항. 주식의 매각 또는 신탁 중 ‘1천만원 이상’(원 단위). -/
abbrev amount14s4p1n3 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제14조의4제1항. 주식의 매각 또는 신탁 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14s4p1n4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조의5제4항. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의5제4항제1호. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘5년 이상’. -/
abbrev bound14s5p4i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제14조의5제4항제2호. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘5년 이상’. -/
abbrev bound14s5p4i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제14조의5제4항제3호. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘5년 이상’. -/
abbrev bound14s5p4i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제14조의5제4항제4호. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘3년 이상’. -/
abbrev bound14s5p4i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제14조의5제6항. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘2개월 이내’. -/
abbrev bound14s5p6 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조의5제6항. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘1천만원 이상’(원 단위). -/
abbrev amount14s5p6 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제14조의5제6항. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14s5p6n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조의5제6항. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘1천만원 이상’(원 단위). -/
abbrev amount14s5p6n3 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제14조의5제6항. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14s5p6n4 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조의5제7항. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 ‘1개월 이내’. -/
abbrev bound14s5p7 (months : Nat) : Prop :=
  months ≤ 1

/-- 제14조의5제11항. 주식백지신탁 심사위원회의 직무관련성 심사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5p11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의6제2항. 주식취득의 제한 중 ‘2개월 이내’. -/
abbrev bound14s6p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조의8제1항. 신탁상황의 보고 등 중 ‘매년’의 주기. -/
abbrev annual14s8p1 (years : Nat) : Prop :=
  years = 1

/-- 제14조의8제2항. 신탁상황의 보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의8제2항제2호. 신탁상황의 보고 등 중 ‘1천만원 이상’(원 단위). -/
abbrev amount14s8p2i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제14조의8제2항제2호. 신탁상황의 보고 등 중 ‘5천만원 이하’(원 단위). -/
abbrev amount14s8p2i2n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제14조의10제2항. 주식의 매각요구 및 신탁의 해지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s10p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제14조의10제3항. 주식의 매각요구 및 신탁의 해지 중 ‘1개월 이내’. -/
abbrev bound14s10p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제14조의11제4항. 이해충돌 직무에 대한 관여 금지 중 ‘10일 이내’. -/
abbrev bound14s11p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제14조의12. 주식백지신탁 심사위원회 직권 재심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의12. 주식백지신탁 심사위원회 직권 재심사 중 ‘3년 이내’. -/
abbrev bound14s12 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조의12. 주식백지신탁 심사위원회 직권 재심사 중 ‘6개월 이내’. -/
abbrev bound14s12n2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조의12. 주식백지신탁 심사위원회 직권 재심사 중 ‘3분의 2 이상’. -/
abbrev ratio14s12 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제14조의13제1항. 주식과 직무관련성 없는 직위로의 변경 신청 등 중 ‘2개월 이내’. -/
abbrev bound14s13p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조의13제1항. 주식과 직무관련성 없는 직위로의 변경 신청 등 중 ‘2개월 이내’. -/
abbrev bound14s13p1n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조의13제3항. 주식과 직무관련성 없는 직위로의 변경 신청 등 중 ‘2개월 이내’. -/
abbrev bound14s13p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제14조의13제4항. 주식과 직무관련성 없는 직위로의 변경 신청 등 중 ‘6개월 이상’. -/
abbrev bound14s13p4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제17조제1항. 퇴직공직자의 취업제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제17조제2항. 퇴직공직자의 취업제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제17조제3항. 퇴직공직자의 취업제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조제5항. 퇴직공직자의 취업제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조의3제1항. 업무취급 제한 퇴직공직자의 업무내역서 제출 중 ‘매년’의 주기. -/
abbrev annual18s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조제1항. 취업자의 해임 요구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조의2제1항. 취업 및 업무취급제한 위반 여부 확인방법 등 중 ‘1회 이상’. -/
abbrev bound19s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제19조의2제1항. 취업 및 업무취급제한 위반 여부 확인방법 등 중 ‘매년’의 주기. -/
abbrev annual19s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조의3제1항. 취업제한 여부의 확인, 취업승인, 업무취급승인 및 업무내역서 심사 기록의 작성ㆍ관리 및 결과의 공개 중 각 호의 결합(어느 하나). -/
abbrev anyItem19s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제19조의4제1항. 기관업무기준 취업심사대상자에 대한 취업이력공시 중 ‘매년’의 주기. -/
abbrev annual19s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제19조의4제2항. 기관업무기준 취업심사대상자에 대한 취업이력공시 중 ‘1개월 이내’. -/
abbrev bound19s4p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제20조의2제1항. 국회 등에 대한 보고 중 ‘매년’의 주기. -/
abbrev annual20s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제22조. 징계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 item19 item20 item21 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20 ∨ item21

/-- 제24조제1항. 재산등록 거부의 죄 중 ‘1년 이하’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제1항. 재산등록 거부의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조제2항. 재산등록 거부의 죄 중 ‘6개월 이하’. -/
abbrev bound24p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제2항. 재산등록 거부의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제24조의2. 주식백지신탁 거부의 죄 중 ‘1년 이하’. -/
abbrev bound24s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조의2. 주식백지신탁 거부의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제25조. 거짓 자료 제출 등의 죄 중 ‘1년 이하’. -/
abbrev bound25 (years : Nat) : Prop :=
  years ≤ 1

/-- 제25조. 거짓 자료 제출 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount25 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제26조. 출석거부의 죄 중 ‘6개월 이하’. -/
abbrev bound26 (months : Nat) : Prop :=
  months ≤ 6

/-- 제26조. 출석거부의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount26 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제27조. 무허가 열람ㆍ복사의 죄 중 ‘1년 이하’. -/
abbrev bound27 (years : Nat) : Prop :=
  years ≤ 1

/-- 제27조. 무허가 열람ㆍ복사의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount27 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제1항. 비밀누설의 죄 중 ‘1년 이하’. -/
abbrev bound28p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조제1항. 비밀누설의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조제2항. 비밀누설의 죄 중 ‘3년 이하’. -/
abbrev bound28p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제28조제2항. 비밀누설의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제28조의2제1항. 주식백지신탁 관여금지 위반의 죄 중 ‘1년 이하’. -/
abbrev bound28s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조의2제1항. 주식백지신탁 관여금지 위반의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제28조의2제2항. 주식백지신탁 관여금지 위반의 죄 중 ‘1년 이하’. -/
abbrev bound28s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제28조의2제2항. 주식백지신탁 관여금지 위반의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount28s2p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제29조. 취업제한, 업무취급 제한 및 행위제한 위반의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조. 취업제한, 업무취급 제한 및 행위제한 위반의 죄 중 ‘2년 이하’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조. 취업제한, 업무취급 제한 및 행위제한 위반의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount29 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제30조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 item4 item5 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제30조제3항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제30조제3항제11호. 과태료 중 ‘1개월 이내’. -/
abbrev bound30p3i11 (months : Nat) : Prop :=
  months ≤ 1

end KoreanLaw.PublicEthics
