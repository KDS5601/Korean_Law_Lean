import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 한의약 육성법 -/

namespace KoreanLaw.KoreanMedicine

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«한의약» : LegalTerm .koreanMedicine :=
  ⟨"한의약", "제2조제1호", "“한의약”이란 우리의 선조들로부터 전통적으로 내려오는 한의학(韓醫學)을 기초로 한 한방의료행위와 이를 기초로 하여 과학적으로 응용ㆍ개발한 한방의료행위(이하 “한방의료”라 한다) 및 한약사(韓藥事)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«한약사» : LegalTerm .koreanMedicine :=
  ⟨"한약사", "제2조제2호", "“한약사”란 한약의 생산[한약재(韓藥材) 재배를 포함한다]ㆍ가공ㆍ제조ㆍ조제ㆍ수입ㆍ판매ㆍ감정ㆍ보관 또는 그 밖에 한약학 기술에 관련된 사항을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«한의약기술» : LegalTerm .koreanMedicine :=
  ⟨"한의약기술", "제2조제3호", "“한의약기술”이란 한의약을 포함하여 한약제제(韓藥製劑, 한약을 한방 원리에 따라 제조한 것을 말한다. 이하 제5호에서 같다) 및 한약재 재배(우수 품종 개발을 포함한다)ㆍ제조ㆍ유통ㆍ보관 등 한의약과 관련한 모든 상품 및 서비스에 관련된 기술로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«한약» : LegalTerm .koreanMedicine :=
  ⟨"한약", "제2조제4호", "“한약”이란 동물ㆍ식물 또는 광물에서 채취된 것으로서 주로 원형대로 건조ㆍ절단 또는 정제된 생약(生藥)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«한약재» : LegalTerm .koreanMedicine :=
  ⟨"한약재", "제2조제5호", "“한약재”란 한약 또는 한약제제를 제조하기 위하여 사용되는 원료 약재를 말한다."⟩

/-- 제6조제3항. 설치 선언. -/
def «설치».«한의약육성발전심의위원회» : Institution .koreanMedicine :=
  ⟨"한의약육성발전심의위원회", "제6조제3항", .required, "종합계획을 심의하게 하기 위하여 보건복지부장관 소속으로 한의약육성발전심의위원회를 둔다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«한방임상센터» : Institution .koreanMedicine :=
  ⟨"한방임상센터", "제11조제1항", .optional, "보건복지부장관은 제10조제3항에 따른 한방의료 및 한의약 관련 제품에 관한 임상시험을 위하여 한방임상센터를 설치할 수 있다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«한국한의약진흥원» : Institution .koreanMedicine :=
  ⟨"한국한의약진흥원", "제13조제1항", .required, "보건복지부장관은 한의약기술의 진흥을 효율적으로 지원하기 위하여 한국한의약진흥원(이하 “진흥원”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제4항. 한의약육성발전심의위원회의 위원장·부위원장 포함 정원과 비공무원 과반수. -/
abbrev panel (chair deputy total nonOfficials : Nat) : Prop :=
  chair = 1 ∧ deputy = 1 ∧ chair + deputy ≤ total ∧ total ≤ 20 ∧
    nonOfficials ≤ total ∧ total < 2 * nonOfficials

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 한의약 육성 종합계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 한의약 육성 종합계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제4항. 한의약 육성 종합계획의 수립 중 ‘20명 이내’. -/
abbrev bound6p4 (people : Nat) : Prop :=
  people ≤ 20

/-- 제7조. 주요 시책 추진 방안의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual7 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 계획수립의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제3항. 한국한의약진흥원 중 각 호의 결합(모두). -/
abbrev allItems13p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

end KoreanLaw.KoreanMedicine
