import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소방재정지원 및 시ㆍ도 소방특별회계 설치법 -/

namespace KoreanLaw.FireAccount

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소방사무» : LegalTerm .fireAccount :=
  ⟨"소방사무", "제2조제1호", "\"소방사무\"란 다음 각 목의 업무를 말한다.\n가. 「지방자치법」 제13조제2항제6호에 따른 화재예방ㆍ경계ㆍ진압ㆍ조사 및 구조ㆍ구급, 의용소방대의 편성ㆍ운영 및 지도ㆍ감독\n나. 「소방기본법」 제16조에 따른 소방활동, 같은 법 제16조의2에 따른 소방지원활동 및 같은 법 제16조의3에 따른 생활안전활동\n다. 「119구조ㆍ구급에 관한 법률」 제2조제1호ㆍ제3호에 따른 구조ㆍ구급 및 같은 법 제3조의 국가 등의 책무에 따른 업무\n라. 그 밖에 소방 및 구조ㆍ구급 관련 법률에 따라 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 \"시ㆍ도지사\"라 한다), 소방본부장 또는 소방서장이 수행하는 업무"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«인건비» : LegalTerm .fireAccount :=
  ⟨"인건비", "제2조제2호", "\"인건비\"란 다음 각 목의 경비를 말한다.\n가. 공무원의 보수와 직무 수행에 필요한 실비 등 대통령령으로 정하는 경비\n나. 「공무원연금법」, 「국민건강보험법」 등 사회보험 관련 법률에 따라 소방공무원에 대하여 국가나 지방자치단체가 부담하는 경비"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제8조. 소방특별회계 예비비 용도 및 예산총액 대비 한도. -/
abbrev reserve (forUnforeseenOrExcessSpending : Prop) (total amount : Nat) : Prop :=
  forUnforeseenOrExcessSpending ∧ 100 * amount ≤ total

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제8조. 예비비 중 ‘100분의 1 이내’. -/
abbrev ratio8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 1 * base

end KoreanLaw.FireAccount
