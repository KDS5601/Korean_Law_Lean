import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군인사법 -/

namespace KoreanLaw.MilitaryPersonnel

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제17조의2제2항. 설치 선언. -/
def «설치».«보직해임심의위원회_제17조의2제2항» : Institution .militaryPersonnel :=
  ⟨"보직해임심의위원회", "제17조의2제2항", .required, "장교, 준사관 및 부사관의 보직해임에 관한 사항을 심의하기 위하여 보직해임심의위원회를 둔다."⟩

/-- 제17조의2제4항. 설치 선언. -/
def «설치».«보직해임심의위원회_제17조의2제4항» : Institution .militaryPersonnel :=
  ⟨"보직해임심의위원회", "제17조의2제4항", .optional, "제3항에도 불구하고 보직해임심의위원회가 부득이한 사유로 구성될 수 없는 경우에는 국방부장관이 대장 계급의 장교 3명 이상으로 보직해임심의위원회를 구성할 수 있다."⟩

/-- 제29조제2항. 설치 선언. -/
def «설치».«해병대» : Institution .militaryPersonnel :=
  ⟨"해병대", "제29조제2항", .qualified, "장교진급 선발위원회는 각 계급별로 각군 본부에 설치한다. 다만, 해병대는 해병대사령부에 설치한다."⟩

/-- 제38조제1항. 설치 선언. -/
def «설치».«전역심사위원회» : Institution .militaryPersonnel :=
  ⟨"전역심사위원회", "제38조제1항", .required, "제37조 및 제39조에 해당하는 사람을 심사하게 하기 위하여 각군 본부, 해병대사령부나 임용권이 위임된 부대에 전역심사위원회를 설치한다."⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«군인사소청심사위원회» : Institution .militaryPersonnel :=
  ⟨"군인사소청심사위원회", "제51조제1항", .required, "제50조에 따른 소청을 심사하기 위하여 다음 각 호의 구분에 따라 중앙 군인사소청심사위원회와 군인사소청심사위원회를 둔다.\n1. 장교, 준사관의 소청 심사: 국방부에 두는 중앙 군인사소청심사위원회\n2. 부사관의 소청 심사: 각군 본부에 두는 군인사소청심사위원회\n3. 병의 소청 심사: 장성급 장교 지휘 부대에 두는 군인사소청심사위원회"⟩

/-- 제51조제1항. 설치 선언. -/
def «설치».«중앙 군인사소청심사위원회» : Institution .militaryPersonnel :=
  ⟨"중앙 군인사소청심사위원회", "제51조제1항", .required, "제50조에 따른 소청을 심사하기 위하여 다음 각 호의 구분에 따라 중앙 군인사소청심사위원회와 군인사소청심사위원회를 둔다.\n1. 장교, 준사관의 소청 심사: 국방부에 두는 중앙 군인사소청심사위원회\n2. 부사관의 소청 심사: 각군 본부에 두는 군인사소청심사위원회\n3. 병의 소청 심사: 장성급 장교 지휘 부대에 두는 군인사소청심사위원회"⟩

/-- 제54조의3제1항. 설치 선언. -/
def «설치».«보통전공사상심사위원회» : Institution .militaryPersonnel :=
  ⟨"보통전공사상심사위원회", "제54조의3제1항", .required, "전사자등의 사망 또는 상이에 관한 사항을 심사하기 위하여 각군 본부에 보통전공사상심사위원회를 둔다."⟩

/-- 제54조의4제2항. 설치 선언. -/
def «설치».«중앙전공사상심사위원회» : Institution .militaryPersonnel :=
  ⟨"중앙전공사상심사위원회", "제54조의4제2항", .required, "제1항에 따른 전사자등의 사망 또는 상이에 관한 재심사를 하기 위하여 국방부에 중앙전공사상심사위원회를 둔다."⟩

/-- 제58조의2제1항. 설치 선언. -/
def «설치».«징계위원회_제58조의2제1항» : Institution .militaryPersonnel :=
  ⟨"징계위원회", "제58조의2제1항", .required, "군인의 징계처분 또는 징계부가금 부과처분(이하 “징계처분등”이라 한다)을 심의하기 위하여 해당 징계권자의 부대 또는 기관에 징계위원회(이하 “징계위원회”라 한다)를 둔다."⟩

/-- 제58조의2제2항. 설치 선언. -/
def «설치».«징계위원회_제58조의2제2항» : Institution .militaryPersonnel :=
  ⟨"징계위원회", "제58조의2제2항", .qualified, "징계위원회는 징계처분등의 심의 대상자보다 선임인 장교ㆍ준사관 또는 부사관 중에서 3명 이상으로 구성하되, 장교가 1명 이상 포함되어야 한다. 다만, 징계처분등의 심의 대상자가 병인 경우에는 부사관만으로도 징계위원회를 구성할 수 있다."⟩

/-- 제58조의2제3항. 설치 선언. -/
def «설치».«징계위원회_제58조의2제3항» : Institution .militaryPersonnel :=
  ⟨"징계위원회", "제58조의2제3항", .optional, "제2항에도 불구하고 징계처분등의 심의 대상자보다 선임인 사람이 3명이 되지 아니하여 징계위원회를 구성할 수 없는 경우에는 국방부장관이 대장 계급의 장교 3명 이상으로 징계위원회를 구성할 수 있다."⟩

/-- 제60조의2제1항. 설치 선언. -/
def «설치».«항고심사위원회_제60조의2제1항» : Institution .militaryPersonnel :=
  ⟨"항고심사위원회", "제60조의2제1항", .qualified, "징계처분등에 대한 항고를 심사하기 위하여 장성급 장교가 지휘하는 징계권자의 차상급 부대 또는 기관에 항고심사위원회를 둔다. 다만, 국방부장관이 징계권자인 경우와 제60조제2항에 따라 국방부장관에게 항고한 경우에 이를 심사하기 위한 항고심사위원회는 국방부에 둔다."⟩

/-- 제60조의2제4항. 설치 선언. -/
def «설치».«항고심사위원회_제60조의2제4항» : Institution .militaryPersonnel :=
  ⟨"항고심사위원회", "제60조의2제4항", .optional, "제2항에도 불구하고 항고인보다 선임인 장교의 수가 5명에 미달하여 항고심사위원회를 구성할 수 없는 경우에는 국방부장관이 대장 계급의 장교와 군법무관 1명으로 항고심사위원회를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제54조의3제2항. 위원장 포함 보통전공사상심사위원회 규모와 외부전문가 과반수. -/
abbrev panel (members chairs experts : Nat) : Prop :=
  (chairs = 1 ∧ 13 ≤ members ∧ members ≤ 50) ∧ (experts ≤ members ∧ majority experts members)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 복무의 구분 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제6조제3항. 복무의 구분 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item1s2 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제6조제7항. 복무의 구분 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p7 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제6조제7항제5호. 복무의 구분 중 ‘1년 이상’. -/
abbrev bound6p7i5 (years : Nat) : Prop :=
  years ≥ 1

/-- 제7조제2항제1호. 의무복무기간 중 ‘6개월 이상’. -/
abbrev bound7p2i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제7조제2항제2호. 의무복무기간 중 ‘6개월 이상’. -/
abbrev bound7p2i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제7조제2항제3호. 의무복무기간 중 ‘6개월 이상’. -/
abbrev bound7p2i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제7조제2항제4호. 의무복무기간 중 ‘6개월 이상’. -/
abbrev bound7p2i4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제7조제2항제4호. 의무복무기간 중 ‘6개월 이상’. -/
abbrev bound7p2i4n2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제7조제5항제1호. 의무복무기간 중 ‘3년 미만’. -/
abbrev bound7p5i1 (years : Nat) : Prop :=
  years < 3

/-- 제8조제3항. 현역정년 중 ‘2년 이내’. -/
abbrev bound8p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제8조제4항. 현역정년 중 ‘1년 이내’. -/
abbrev bound8p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제10조제2항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item1s2 item2 item2s2 item3 item4 item5 item6 item6s2 item6s3 item6s4 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item7 ∨ item8

/-- 제10조제2항제6호의2. 결격사유 등 중 ‘300만원 이상’(원 단위). -/
abbrev amount10p2i6s2 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제10조제2항제6호의3. 결격사유 등 중 ‘100만원 이상’(원 단위). -/
abbrev amount10p2i6s3 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제11조제1항. 장교의 임용 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제11조제2항. 장교의 임용 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p2 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제12조제2항. 장교의 초임계급 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p2 (item1 item2 item3 item4 item4s2 item4s3 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item5

/-- 제12조제2항제4호. 장교의 초임계급 등 중 ‘5년 이상’. -/
abbrev bound12p2i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제16조의2제3항. 장성급 장교의 보직 등 중 ‘6개월 이상’. -/
abbrev bound16s2p3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제17조의2제3항. 보직해임 중 ‘3명 이상 7명 이하’. -/
abbrev bound17s2p3 (people : Nat) : Prop :=
  people ≥ 3 ∧ people ≤ 7

/-- 제17조의2제4항. 보직해임 중 ‘3명 이상’. -/
abbrev bound17s2p4 (people : Nat) : Prop :=
  people ≥ 3

/-- 제17조의2제5항. 보직해임 중 ‘7일 이내’. -/
abbrev bound17s2p5 (days : Nat) : Prop :=
  days ≤ 7

/-- 제18조제3항. 합동참모의장 임명 중 ‘1년 이내’. -/
abbrev bound18p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제1항. 중요 부서의 장의 임명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의3제1항. 근속진급 중 ‘5년 이상’. -/
abbrev bound24s3p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제24조의3제1항. 근속진급 중 ‘11년 이상’. -/
abbrev bound24s3p1n2 (years : Nat) : Prop :=
  years ≥ 11

/-- 제26조제2항. 진급 최저복무기간 중 ‘1년 이내’. -/
abbrev bound26p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제26조제2항. 진급 최저복무기간 중 ‘2년 이내’. -/
abbrev bound26p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제26조제4항. 진급 최저복무기간 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p4 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제29조제4항. 장교진급 선발위원회 중 ‘2회 이상’. -/
abbrev bound29p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제35조제2항. 본인의 의사에 따른 전역 중 ‘30년 이상’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≥ 30

/-- 제35조의2제1항. 지원 또는 본인의 의사에 따른 전역의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제35조의2제2항. 지원 또는 본인의 의사에 따른 전역의 제한 중 ‘10일 이내’. -/
abbrev bound35s2p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제37조제1항. 본인의 의사에 따르지 아니한 전역 및 제적 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 전역 보류 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제4항. 전역 보류 중 ‘2년 이내’. -/
abbrev bound39p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제40조제1항. 제적 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제41조. 퇴역 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조의2제3항. 전직지원교육 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation46s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조의5제1항. 군 특수기술 직무분야에 대한 국가자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조의5제1항. 군 특수기술 직무분야에 대한 국가자격의 취소 등 중 ‘3년 이내’. -/
abbrev bound46s5p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제1항. 휴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제1항제1호. 휴직 중 ‘6개월 이상’. -/
abbrev bound48p1i1 (months : Nat) : Prop :=
  months ≥ 6

/-- 제48조제2항. 휴직 중 ‘2년 이상’. -/
abbrev bound48p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제48조제3항. 휴직 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제48조제3항제4호. 휴직 중 ‘8세 이하’. -/
abbrev bound48p3i4 (age : Nat) : Prop :=
  age ≤ 8

/-- 제48조제7항. 휴직 중 ‘6개월 이상’. -/
abbrev bound48p7 (months : Nat) : Prop :=
  months ≥ 6

/-- 제48조제7항. 휴직 중 ‘3개월 이상’. -/
abbrev bound48p7n2 (months : Nat) : Prop :=
  months ≥ 3

/-- 제49조제3항제2호. 휴직기간 중 ‘2년 이내’. -/
abbrev bound49p3i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제49조제3항제3호. 휴직기간 중 ‘3년 이내’. -/
abbrev bound49p3i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제49조제3항제4호. 휴직기간 중 ‘1년 이내’. -/
abbrev bound49p3i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제49조제3항제5호. 휴직기간 중 ‘3년 이내’. -/
abbrev bound49p3i5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제50조. 위법ㆍ부당한 전역 및 제적 등에 대한 소청 중 ‘30일 이내’. -/
abbrev bound50 (days : Nat) : Prop :=
  days ≤ 30

/-- 제51조제2항. 인사소청심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조제2항. 인사소청심사위원회 중 ‘5명 이상 9명 이하’. -/
abbrev bound51p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제51조제2항. 인사소청심사위원회 중 ‘1명 이상’. -/
abbrev bound51p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제51조제2항제1호. 인사소청심사위원회 중 ‘5년 이상’. -/
abbrev bound51p2i1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제51조제2항제3호. 인사소청심사위원회 중 ‘5년 이상’. -/
abbrev bound51p2i3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제53조의2제1항. 명예전역 중 ‘20년 이상’. -/
abbrev bound53s2p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제53조의2제2항. 명예전역 중 ‘1년 이상’. -/
abbrev bound53s2p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제53조의2제4항. 명예전역 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p4 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제53조의2제4항제1호의3. 명예전역 중 ‘300만원 이상’(원 단위). -/
abbrev amount53s2p4i1s3 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제54조. 보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem54 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조의3제2항. 보통전공사상심사위원회 중 ‘13명 이상 50명 이내’. -/
abbrev bound54s3p2 (people : Nat) : Prop :=
  people ≥ 13 ∧ people ≤ 50

/-- 제54조의3제3항. 보통전공사상심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s3p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제54조의3제3항제2호. 보통전공사상심사위원회 중 ‘3년 이상’. -/
abbrev bound54s3p3i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제54조의3제3항제3호. 보통전공사상심사위원회 중 ‘6년 이상’. -/
abbrev bound54s3p3i3 (years : Nat) : Prop :=
  years ≥ 6

/-- 제54조의3제3항제4호. 보통전공사상심사위원회 중 ‘6년 이상’. -/
abbrev bound54s3p3i4 (years : Nat) : Prop :=
  years ≥ 6

/-- 제54조의3제6항. 보통전공사상심사위원회 중 ‘5명 이상’. -/
abbrev bound54s3p6 (people : Nat) : Prop :=
  people ≥ 5

/-- 제54조의3제7항. 보통전공사상심사위원회 중 ‘6명 이상’. -/
abbrev bound54s3p7 (people : Nat) : Prop :=
  people ≥ 6

/-- 제54조의4제1항. 전공사상 재심사 및 중앙전공사상심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조의4제3항. 전공사상 재심사 및 중앙전공사상심사위원회 중 ‘13명 이상 80명 이내’. -/
abbrev bound54s4p3 (people : Nat) : Prop :=
  people ≥ 13 ∧ people ≤ 80

/-- 제54조의4제3항. 전공사상 재심사 및 중앙전공사상심사위원회 중 ‘3분의 2 이상’. -/
abbrev ratio54s4p3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제54조의4제4항. 전공사상 재심사 및 중앙전공사상심사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s4p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제54조의4제4항제2호. 전공사상 재심사 및 중앙전공사상심사위원회 중 ‘3년 이상’. -/
abbrev bound54s4p4i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제54조의4제4항제3호. 전공사상 재심사 및 중앙전공사상심사위원회 중 ‘6년 이상’. -/
abbrev bound54s4p4i3 (years : Nat) : Prop :=
  years ≥ 6

/-- 제54조의4제4항제4호. 전공사상 재심사 및 중앙전공사상심사위원회 중 ‘6년 이상’. -/
abbrev bound54s4p4i4 (years : Nat) : Prop :=
  years ≥ 6

/-- 제54조의4제6항. 전공사상 재심사 및 중앙전공사상심사위원회 중 ‘120일 이내’. -/
abbrev bound54s4p6 (days : Nat) : Prop :=
  days ≤ 120

/-- 제54조의5제2항. 회의록의 작성 및 공개 중 ‘5명 이상’. -/
abbrev bound54s5p2 (people : Nat) : Prop :=
  people ≥ 5

/-- 제56조. 징계 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제56조의2제1항. 징계부가금 중 각 호의 결합(어느 하나). -/
abbrev anyItem56s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조의2제1항. 징계부가금 중 ‘5배 이내’. -/
abbrev bound56s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제57조제1항제3호. 징계의 종류 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound57p1i3 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제57조제1항제4호. 징계의 종류 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound57p1i4 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제57조제1항제5호. 징계의 종류 중 ‘10일 이내’. -/
abbrev bound57p1i5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제57조제2항제2호. 징계의 종류 중 ‘15일 이내’. -/
abbrev bound57p2i2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제57조제2항제3호. 징계의 종류 중 ‘1개월 이상 3개월 이하’. -/
abbrev bound57p2i3 (months : Nat) : Prop :=
  months ≥ 1 ∧ months ≤ 3

/-- 제57조제2항제4호. 징계의 종류 중 ‘5일 이내’. -/
abbrev bound57p2i4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제57조제2항제5호. 징계의 종류 중 ‘15일 이내’. -/
abbrev bound57p2i5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제58조의2제2항. 징계위원회 중 ‘3명 이상’. -/
abbrev bound58s2p2 (people : Nat) : Prop :=
  people ≥ 3

/-- 제58조의2제2항. 징계위원회 중 ‘1명 이상’. -/
abbrev bound58s2p2n2 (people : Nat) : Prop :=
  people ≥ 1

/-- 제58조의2제3항. 징계위원회 중 ‘3명 이상’. -/
abbrev bound58s2p3 (people : Nat) : Prop :=
  people ≥ 3

/-- 제58조의3제1항. 위원의 제척ㆍ기피ㆍ회피 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조제4항. 징계의 절차 등 중 ‘30일 이내’. -/
abbrev bound59p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제59조제6항. 징계의 절차 등 중 ‘15일 이내’. -/
abbrev bound59p6 (days : Nat) : Prop :=
  days ≤ 15

/-- 제59조제6항. 징계의 절차 등 중 ‘15일 이내’. -/
abbrev bound59p6n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제59조제8항. 징계의 절차 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem59p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제59조의3제1항. 감사원의 조사와의 관계 등 중 ‘10일 이내’. -/
abbrev bound59s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제59조의3제4항. 감사원의 조사와의 관계 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제60조제1항. 항고 중 ‘30일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제60조의2제2항. 항고심사위원회 중 ‘5명 이상 9명 이내’. -/
abbrev bound60s2p2 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제60조의3제2항. 징계 및 징계부가금 부과 사유의 시효 중 ‘3개월 미만’. -/
abbrev bound60s3p2 (months : Nat) : Prop :=
  months < 3

/-- 제60조의3제2항. 징계 및 징계부가금 부과 사유의 시효 중 ‘3개월 이내’. -/
abbrev bound60s3p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제60조의3제3항. 징계 및 징계부가금 부과 사유의 시효 중 ‘1개월 미만’. -/
abbrev bound60s3p3 (months : Nat) : Prop :=
  months < 1

/-- 제62조의2제1항. 장려금의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem66 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제67조. 벌칙 중 ‘1년 이하’. -/
abbrev bound67 (years : Nat) : Prop :=
  years ≤ 1

/-- 제67조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount67 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.MilitaryPersonnel
