import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공소청법 -/

namespace KoreanLaw.ProsecutionService

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1항. 설치 선언. -/
def «설치».«공소청» : Institution .prosecutionService :=
  ⟨"공소청", "제3조제1항", .required, "공소청은 대법원에, 광역공소청은 고등법원에, 지방공소청은 지방법원과 가정법원에 대응하여 각각 설치한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«광역공소청» : Institution .prosecutionService :=
  ⟨"광역공소청", "제3조제1항", .required, "공소청은 대법원에, 광역공소청은 고등법원에, 지방공소청은 지방법원과 가정법원에 대응하여 각각 설치한다."⟩

/-- 제3조제1항. 설치 선언. -/
def «설치».«지방공소청» : Institution .prosecutionService :=
  ⟨"지방공소청", "제3조제1항", .required, "공소청은 대법원에, 광역공소청은 고등법원에, 지방공소청은 지방법원과 가정법원에 대응하여 각각 설치한다."⟩

/-- 제3조제2항. 설치 선언. -/
def «설치».«지방공소청 지청» : Institution .prosecutionService :=
  ⟨"지방공소청 지청", "제3조제2항", .optional, "지방법원 지원(支院)의 설치지역에는 이에 대응하여 지방공소청 지청(支廳)(이하 \"지청\"이라 한다)을 둘 수 있다."⟩

/-- 제21조제1항. 설치 선언. -/
def «설치».«사건심의위원회» : Institution .prosecutionService :=
  ⟨"사건심의위원회", "제21조제1항", .required, "사회적 관심이 집중되거나 공정성이 우려되는 사건에 관한 다음 각 호의 사항을 심의하기 위하여 각 광역공소청에 사건심의위원회(이하 이 조에서 \"심의위원회\"라 한다)를 둔다.\n1. 구속영장 청구 및 재청구 여부\n2. 공소 제기 여부\n3. 상소 제기 여부\n4. 그 밖에 검사의 직무와 관련하여 대통령령으로 정하는 사항"⟩

/-- 제41조제1항. 설치 선언. -/
def «설치».«검찰총장후보추천위원회» : Institution .prosecutionService :=
  ⟨"검찰총장후보추천위원회", "제41조제1항", .required, "법무부장관이 제청할 검찰총장 후보자를 추천하기 위하여 법무부에 검찰총장후보추천위원회(이하 \"후보추천위원회\"라 한다)를 둔다."⟩

/-- 제42조제1항. 설치 선언. -/
def «설치».«검사인사위원회» : Institution .prosecutionService :=
  ⟨"검사인사위원회", "제42조제1항", .required, "검사의 임용, 전보 및 그 밖의 인사에 관한 중요 사항을 심의하기 위하여 법무부에 검사인사위원회(이하 \"인사위원회\"라 한다)를 둔다."⟩

/-- 제47조제2항. 설치 선언. -/
def «설치».«검사적격심사위원회» : Institution .prosecutionService :=
  ⟨"검사적격심사위원회", "제47조제2항", .required, "제1항의 적격심사를 위하여 법무부에 다음 각 호의 위원 6명으로 구성하는 검사적격심사위원회(이하 이 조에서 \"적격심사위원회\"라 한다)를 둔다.\n1. 대법원장이 추천하는 법률전문가 1명\n2. 대한변호사협회장이 추천하는 변호사 1명\n3. 교육부장관이 추천하는 법학교수 1명\n4. 사법제도에 관한 학식과 경험을 가지고 변호사 자격이 없는 사람으로서 법무부장관이 위촉하는 사람 1명\n5. 법무부장관이 지명하는 검사 2명"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제45조제1항. 검사 파면의 필요조건과 그 밖의 신분상 처분의 근거. -/
abbrev tenure (removed otherAction impeached imprisonment disciplined review statutory : Prop) :
    Prop :=
  (removed → impeached ∨ imprisonment ∨ disciplined) ∧
    (otherAction → disciplined ∨ review ∨ statutory)

/-- 제3조제1항. 대응 법원은 관할 사건이나 지휘ㆍ감독 기관과 구별한다. -/
inductive Court where
  | supreme | high | district | family
  deriving DecidableEq, Repr

/-- 제3조제1항. 지방법원과 가정법원에는 모두 지방공소청이 대응한다. -/
def correspondingOffice : Court → Institution .prosecutionService
  | .supreme => «설치».«공소청»
  | .high => «설치».«광역공소청»
  | .district | .family => «설치».«지방공소청»

/-- 제3조제2항. 지방법원 지원이 설치된 지역에서는 지청을 둘 수 있다. -/
def branchOption (districtBranch : Bool) : Option (Institution .prosecutionService) :=
  if districtBranch then some «설치».«지방공소청 지청» else none

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제21조제2항. 사건심의위원회 중 ‘50명 이상 200명 이하’. -/
abbrev bound21p2 (people : Nat) : Prop :=
  people ≥ 50 ∧ people ≤ 200

/-- 제21조제6항. 사건심의위원회 중 ‘10명 이상’. -/
abbrev bound21p6 (people : Nat) : Prop :=
  people ≥ 10

/-- 제28조. 검찰총장의 임명자격 중 ‘15년 이상’. -/
abbrev bound28 (years : Nat) : Prop :=
  years ≥ 15

/-- 제29조. 공소청검사등의 임용 중 ‘10년 이상’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≥ 10

/-- 제30조제2항. 감찰담당 검사의 임용에 관한 특례 중 ‘10년 이상’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제30조제3항. 감찰담당 검사의 임용에 관한 특례 중 ‘3명 이내’. -/
abbrev bound30p3 (people : Nat) : Prop :=
  people ≤ 3

/-- 제31조제1항. 감찰담당 검사의 전보 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조. 광역공소청 검사 등의 임용 중 ‘7년 이상’. -/
abbrev bound34 (years : Nat) : Prop :=
  years ≥ 7

/-- 제39조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제4항제7호. 검찰총장후보추천위원회 중 ‘1명 이상’. -/
abbrev bound41p4i7 (people : Nat) : Prop :=
  people ≥ 1

/-- 제41조제5항제2호. 검찰총장후보추천위원회 중 ‘3분의 1 이상’. -/
abbrev ratio41p5i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제41조제6항. 검찰총장후보추천위원회 중 ‘3명 이상’. -/
abbrev bound41p6 (people : Nat) : Prop :=
  people ≥ 3

/-- 제42조제3항. 검사인사위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제42조제3항제1호. 검사인사위원회 중 ‘1명 이상’. -/
abbrev bound42p3i1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제42조제4항제3호. 검사인사위원회 중 ‘3분의 1 이상’. -/
abbrev ratio42p4i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 1 * base

/-- 제46조제5항. 휴직 등 중 ‘6개월 이상’. -/
abbrev bound46p5 (months : Nat) : Prop :=
  months ≥ 6

/-- 제47조제1항. 검사 적격심사 중 ‘7년마다’. -/
abbrev cycle47p1 (years : Nat) : Prop :=
  years = 7

/-- 제47조제4항. 검사 적격심사 중 ‘3분의 2 이상’. -/
abbrev ratio47p4 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제49조제1항. 명예퇴직 중 ‘20년 이상’. -/
abbrev bound49p1 (years : Nat) : Prop :=
  years ≥ 20

/-- 제57조제1항. 항고 및 재항고 중 ‘30일 이내’. -/
abbrev bound57p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제57조제3항제1호. 항고 및 재항고 중 ‘30일 이내’. -/
abbrev bound57p3i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제57조제3항제2호. 항고 및 재항고 중 ‘30일 이내’. -/
abbrev bound57p3i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제59조. 정치 관여죄 중 ‘5년 이하’. -/
abbrev bound59 (years : Nat) : Prop :=
  years ≤ 5

/-- 제59조. 정치 관여죄 중 ‘5년 이하’. -/
abbrev bound59n2 (years : Nat) : Prop :=
  years ≤ 5

end KoreanLaw.ProsecutionService
