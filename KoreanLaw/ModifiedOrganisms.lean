import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 유전자변형생물체의 국가간 이동 등에 관한 법률 -/

namespace KoreanLaw.ModifiedOrganisms

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«생물체» : LegalTerm .modifiedOrganisms :=
  ⟨"생물체", "제2조제1호", "“생물체”란 유전물질을 전달 또는 복제할 수 있는 생물학적 존재(생식능력이 없는 생물체, 바이러스 및 바이로이드를 포함한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«유전자변형생물체» : LegalTerm .modifiedOrganisms :=
  ⟨"유전자변형생물체", "제2조제2호", "“유전자변형생물체”란 다음 각 목의 현대생명공학기술을 이용하여 새롭게 조합된 유전물질을 포함하고 있는 생물체를 말한다.\n가. 인위적으로 유전자를 재조합하거나 유전자를 구성하는 핵산을 세포 또는 세포 내 소기관으로 직접 주입하는 기술\n나. 분류학에 의한 과(科)의 범위를 넘는 세포융합기술"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«후대교배종» : LegalTerm .modifiedOrganisms :=
  ⟨"후대교배종", "제2조제3호", "“후대교배종”이란 제7조의2에 따라 위해성심사를 거친 유전자변형식물끼리 교배하여 얻은 유전자변형식물을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«환경 방출» : LegalTerm .modifiedOrganisms :=
  ⟨"환경 방출", "제2조제4호", "“환경 방출”이란 유전자변형생물체를 시설, 장치, 그 밖의 구조물을 이용하여 밀폐하지 아니하고 의도적으로 자연환경에 노출되게 하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«관계 중앙행정기관» : LegalTerm .modifiedOrganisms :=
  ⟨"관계 중앙행정기관", "제2조제5호", "“관계 중앙행정기관”이란 다음 각 목의 어느 하나에 해당하는 업무를 관장하는 중앙행정기관으로서 대통령령으로 정하는 중앙행정기관을 말한다.\n가. 유전자변형생물체의 개발ㆍ생산ㆍ수입(휴대품 또는 우편물로 수입하는 경우를 포함한다. 이하 같다)ㆍ수출ㆍ판매ㆍ운반ㆍ보관ㆍ이용 등(이하 “수출입등”이라 한다)에 관한 업무\n나. 바이오안전성에 기반한 유전자변형생물체의 연구개발과 관련 산업의 건전한 발전을 촉진하는 업무"⟩

/-- 제31조제1항. 설치 선언. -/
def «설치».«바이오안전성위원회» : Institution .modifiedOrganisms :=
  ⟨"바이오안전성위원회", "제31조제1항", .required, "유전자변형생물체의 수출입등에 관한 다음 각 호의 사항을 심의하기 위하여 산업통상부장관 소속으로 바이오안전성위원회를 둔다.\n1. 의정서의 이행에 관한 사항\n2. 안전관리계획의 수립ㆍ시행\n3. 삭제\n4. 제18조 및 제22조의4제3항에 따른 재심사\n5. 유전자변형생물체의 수출입등과 안전관리에 관련된 법령ㆍ고시 등에 관한 사항\n6. 유전자변형생물체로 인한 피해 예방 및 대책에 관한 사항\n7. 그 밖에 위원장 또는 국가책임기관의 장이 심의를 요청하는 사항"⟩

/-- 제31조제5항. 설치 선언. -/
def «설치».«실무위원회» : Institution .modifiedOrganisms :=
  ⟨"실무위원회", "제31조제5항", .optional, "바이오안전성위원회를 효율적으로 운영하기 위하여 바이오안전성위원회에 분과위원회 및 실무위원회를 둘 수 있다."⟩

/-- 제31조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .modifiedOrganisms :=
  ⟨"분과위원회", "제31조제5항", .optional, "바이오안전성위원회를 효율적으로 운영하기 위하여 바이오안전성위원회에 분과위원회 및 실무위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제31조제2항. 바이오안전성위원회. 위원장 포함 구성 인원에 한정한다. -/
abbrev board (members chairs : Nat) : Prop :=
  chairs = 1 ∧ chairs ≤ members ∧ 15 ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제2항. 유전자변형생물체 안전관리계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제7조의2제1항. 신규 유전자변형생물체에 대한 위해성심사 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 수입 또는 생산의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 승인취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제23조제1항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제1항. 허가취소 등 중 ‘1년 이내’. -/
abbrev bound23p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조제2항. 허가취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제23조제2항. 허가취소 등 중 ‘1년 이내’. -/
abbrev bound23p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제23조의2제1항. 폐기ㆍ반송 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제26조의2제2항. 유전자변형생물체로 인한 환경영향 등의 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제31조제2항. 바이오안전성위원회 중 ‘15명 이상 20명 이하’. -/
abbrev bound31p2 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제35조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제36조제1항. 보고 및 검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제37조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem37 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조. 벌칙 중 ‘5년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 5

/-- 제39조. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제40조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem40 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제40조. 벌칙 중 ‘3년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제41조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem41 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제41조. 벌칙 중 ‘2년 이하’. -/
abbrev bound41 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount41 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제42조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem42 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조. 벌칙 중 ‘1년 이하’. -/
abbrev bound42 (years : Nat) : Prop :=
  years ≤ 1

/-- 제42조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount42 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제43조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare43 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제44조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제44조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.ModifiedOrganisms
