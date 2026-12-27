import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국유재산법 -/

namespace KoreanLaw.StateProperty

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국유재산» : LegalTerm .stateProperty :=
  ⟨"국유재산", "제2조제1호", "\"국유재산\"이란 국가의 부담, 기부채납이나 법령 또는 조약에 따라 국가 소유로 된 제5조제1항 각 호의 재산을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기부채납» : LegalTerm .stateProperty :=
  ⟨"기부채납", "제2조제2호", "\"기부채납\"이란 국가 외의 자가 제5조제1항 각 호에 해당하는 재산의 소유권을 무상으로 국가에 이전하여 국가가 이를 취득하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«관리» : LegalTerm .stateProperty :=
  ⟨"관리", "제2조제3호", "\"관리\"란 국유재산의 취득ㆍ운용과 유지ㆍ보존을 위한 모든 행위를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«처분» : LegalTerm .stateProperty :=
  ⟨"처분", "제2조제4호", "\"처분\"이란 매각, 교환, 양여, 신탁, 현물출자 등의 방법으로 국유재산의 소유권이 국가 외의 자에게 이전되는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관리전환» : LegalTerm .stateProperty :=
  ⟨"관리전환", "제2조제5호", "\"관리전환\"이란 일반회계와 특별회계ㆍ기금 간 또는 서로 다른 특별회계ㆍ기금 간에 국유재산의 관리권을 넘기는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«정부출자기업체» : LegalTerm .stateProperty :=
  ⟨"정부출자기업체", "제2조제6호", "\"정부출자기업체\"란 정부가 출자하였거나 출자할 기업체로서 대통령령으로 정하는 기업체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«사용허가» : LegalTerm .stateProperty :=
  ⟨"사용허가", "제2조제7호", "\"사용허가\"란 행정재산을 국가 외의 자가 일정 기간 유상이나 무상으로 사용ㆍ수익할 수 있도록 허용하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«대부계약» : LegalTerm .stateProperty :=
  ⟨"대부계약", "제2조제8호", "\"대부계약\"이란 일반재산을 국가 외의 자가 일정 기간 유상이나 무상으로 사용ㆍ수익할 수 있도록 체결하는 계약을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«변상금» : LegalTerm .stateProperty :=
  ⟨"변상금", "제2조제9호", "\"변상금\"이란 사용허가나 대부계약 없이 국유재산을 사용ㆍ수익하거나 점유한 자(사용허가나 대부계약 기간이 끝난 후 다시 사용허가나 대부계약 없이 국유재산을 계속 사용ㆍ수익하거나 점유한 자를 포함한다. 이하 \"무단점유자\"라 한다)에게 부과하는 금액을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«총괄청» : LegalTerm .stateProperty :=
  ⟨"총괄청", "제2조제10호", "\"총괄청\"이란 재정경제부장관을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«중앙관서의 장등» : LegalTerm .stateProperty :=
  ⟨"중앙관서의 장등", "제2조제11호", "\"중앙관서의 장등\"이란 「국가재정법」 제6조에 따른 중앙관서의 장(이하 \"중앙관서의 장\"이라 한다)과 제42조제1항에 따라 일반재산의 관리ㆍ처분에 관한 사무를 위임ㆍ위탁받은 자를 말한다."⟩

/-- 제6조제3항. 정의 선언. -/
def «정의».«일반재산» : LegalTerm .stateProperty :=
  ⟨"일반재산", "제6조제3항", "\"일반재산\"이란 행정재산 외의 모든 국유재산을 말한다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«국유재산정책심의위원회» : Institution .stateProperty :=
  ⟨"국유재산정책심의위원회", "제26조제1항", .required, "국유재산의 관리ㆍ처분에 관한 다음 각 호의 사항을 심의하기 위하여 총괄청에 국유재산정책심의위원회(이하 \"위원회\"라 한다)를 둔다.\n1. 국유재산의 중요 정책방향에 관한 사항\n2. 국유재산과 관련한 법령 및 제도의 개정ㆍ폐지에 관한 중요 사항\n2의2. 제8조의2에 따른 행정재산의 사용 승인 철회에 관한 사항\n3. 제9조에 따른 국유재산종합계획의 수립 및 변경에 관한 중요 사항\n4. 제16조제2항에 따른 소관 중앙관서의 장의 지정 및 제22조제3항에 따른 직권 용도폐지에 관한 사항\n4의2. 제17조제2호다목에 따른 무상 관리전환에 관한 사항\n4의3. 제26조의2에 따른 국유재산관리기금의 관리ㆍ운용에 관한 사항\n5. 제57조에 따른 일반재산의 개발에 관한 사항\n6. 제60조에 따른 현물출자에 관한 중요 사항\n6의2. 「국유재산특례제한법」 제6조에 따른 국유재산특례의 신설등 및 같은 법 제7조에 따른 국유재산특례의 점검ㆍ평가에 관한 사항\n7. 그 밖에 국유재산의 관리ㆍ처분 업무와 관련하여 총괄청이 중요하다고 인정한 사항"⟩

/-- 제26조제4항. 설치 선언. -/
def «설치».«분과위원회» : Institution .stateProperty :=
  ⟨"분과위원회", "제26조제4항", .optional, "위원회를 효율적으로 운영하기 위하여 위원회에 분야별 분과위원회를 둘 수 있다. 이 경우 분과위원회의 심의는 위원회의 심의로 본다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조. 국유재산 관리ㆍ처분에 특별 규정이 있어도 제2장에 저촉되면 이 법을 적용. -/
abbrev applies (specialRule conflictsWithChapterTwo : Prop) : Prop :=
  ¬specialRule ∨ conflictsWithChapterTwo

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조의2제1항. 사용 승인 철회 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제1항. 국유재산종합계획 중 ‘매년’의 주기. -/
abbrev annual9p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 국유재산종합계획 중 ‘매년’의 주기. -/
abbrev annual9p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제4항. 국유재산종합계획 중 각 호의 결합(모두). -/
abbrev allItems9p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제12조제2항. 소유자 없는 부동산의 처리 중 ‘6개월 이상’. -/
abbrev bound12p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제21조제2항. 총괄청의 감사 등 중 ‘매년’의 주기. -/
abbrev annual21p2 (years : Nat) : Prop :=
  years = 1

/-- 제26조제2항. 국유재산정책심의위원회 중 ‘20명 이내’. -/
abbrev bound26p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제26조의5제1항. 국유재산관리기금의 용도 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s5p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제32조제1항. 사용료 중 ‘매년’의 주기. -/
abbrev annual32p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조제1항. 사용료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제35조제1항. 사용허가기간 중 ‘5년 이내’. -/
abbrev bound35p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제36조제1항. 사용허가의 취소와 철회 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제1항. 용도폐지 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조의2제1항. 우선사용예약 중 ‘1개월 이내’. -/
abbrev bound40s2p1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제40조의2제3항. 우선사용예약 중 ‘3년 이내’. -/
abbrev bound40s2p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제41조제2항. 처분 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2제2항. 물납 증권의 처분 제한 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation44s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제46조제1항. 대부기간 중 ‘10년 이내’. -/
abbrev bound46p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제46조제4항. 대부기간 중 ‘30년 이내’. -/
abbrev bound46p4 (years : Nat) : Prop :=
  years ≤ 30

/-- 제48조제1항. 매각 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조제2항. 매각대금의 납부 중 ‘20년 이내’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제52조. 매각계약의 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 교환 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제55조제1항. 양여 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제59조의2제1항. 민간참여 개발 중 각 호의 결합(어느 하나). -/
abbrev anyItem59s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제59조의4제1항. 민간참여 개발사업의 평가 중 ‘매년’의 주기. -/
abbrev annual59s4p1 (years : Nat) : Prop :=
  years = 1

/-- 제60조. 현물출자 중 각 호의 결합(어느 하나). -/
abbrev anyItem60 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조의10. 지식재산 사용료 또는 대부료의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem65s10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제65조의11제1항. 지식재산의 사용허가등 기간 중 ‘5년 이내’. -/
abbrev bound65s11p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제66조제2항. 대장과 실태조사 중 ‘매년’의 주기. -/
abbrev annual66p2 (years : Nat) : Prop :=
  years = 1

/-- 제73조의3제3항. 소멸시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem73s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조의3제4항. 소멸시효 중 각 호의 결합(어느 하나). -/
abbrev anyItem73s3p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조. 은닉재산의 자진반환자 등에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조. 은닉재산의 자진반환자 등에 관한 특례 중 ‘12년 이하’. -/
abbrev bound78 (years : Nat) : Prop :=
  years ≤ 12

/-- 제80조. 청산절차의 특례 중 ‘2분의 1 이상’. -/
abbrev ratio80 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제82조. 벌칙 중 ‘2년 이하’. -/
abbrev bound82 (years : Nat) : Prop :=
  years ≤ 2

/-- 제82조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount82 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.StateProperty
