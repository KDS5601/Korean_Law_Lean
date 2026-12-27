import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국회도서관법 -/

namespace KoreanLaw.AssemblyLibrary

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제10조제1항. 설치 선언. -/
def «설치».«국회도서관발전자문위원회» : Institution .assemblyLibrary :=
  ⟨"국회도서관발전자문위원회", "제10조제1항", .optional, "도서관의 발전과 제2조에 따른 직무의 효율적인 수행 및 주요 정책의 수립 등에 관한 관장의 자문에 응하기 위하여 관장 소속으로 국회도서관발전자문위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제7조제4항. 해당 교육기관 석사·박사 학위논문 간행일부터 국회도서관에 납본할 부수와 파일. -/
abbrev thesisDeposit (eligibleGraduate digitalFile : Prop) (copies daysFromPublication : Nat) : Prop
    :=
  eligibleGraduate → copies = 2 ∧ digitalFile ∧ daysFromPublication ≤ 30

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 도서관자료의 납본 등 중 ‘30일 이내’. -/
abbrev bound7p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제3항. 도서관자료의 납본 등 중 ‘30일 이내’. -/
abbrev bound7p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조제4항. 도서관자료의 납본 등 중 ‘30일 이내’. -/
abbrev bound7p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의2. 자료의 요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11s2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

end KoreanLaw.AssemblyLibrary
