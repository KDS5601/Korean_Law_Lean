import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국어기본법 -/

namespace KoreanLaw.KoreanLanguage

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«국어» : LegalTerm .koreanLanguage :=
  ⟨"국어", "제3조제1호", "“국어”란 대한민국의 공용어로서 한국어를 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«한글» : LegalTerm .koreanLanguage :=
  ⟨"한글", "제3조제2호", "“한글”이란 국어를 표기하는 우리의 고유문자를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«어문규범» : LegalTerm .koreanLanguage :=
  ⟨"어문규범", "제3조제3호", "“어문규범”이란 제13조에 따른 국어심의회의 심의를 거쳐 제정한 한글 맞춤법, 표준어 규정, 표준 발음법, 외래어 표기법, 국어의 로마자 표기법 등 국어 사용에 필요한 규범을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«국어능력» : LegalTerm .koreanLanguage :=
  ⟨"국어능력", "제3조제4호", "“국어능력”이란 국어를 통하여 생각이나 느낌 등을 정확하게 표현하고 이해하는 데에 필요한 듣기ㆍ말하기ㆍ읽기ㆍ쓰기 등의 능력을 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«공문서등» : LegalTerm .koreanLanguage :=
  ⟨"공문서등", "제3조제5호", "“공문서등”이란 국가기관, 지방자치단체, 「공공기관의 운영에 관한 법률」에 따른 공공기관, 그 밖의 법률에 따라 설립된 특수법인(이하 “공공기관등”이라 한다)이 공무상 작성하거나 시행하는 문서[도면ㆍ사진ㆍ디스크ㆍ테이프ㆍ필름ㆍ슬라이드ㆍ전자문서{누리집(인터넷 홈페이지를 말한다)의 게시물을 포함한다}ㆍ현수막ㆍ안내판 등의 특수매체기록을 포함한다]를 말한다."⟩

/-- 제13조제1항. 설치 선언. -/
def «설치».«국어심의회» : Institution .koreanLanguage :=
  ⟨"국어심의회", "제13조제1항", .required, "국어의 발전과 보전을 위한 중요사항을 심의하기 위하여 문화체육관광부에 국어심의회(이하 “국어심의회”라 한다)를 둔다."⟩

/-- 제13조제5항. 설치 선언. -/
def «설치».«분과위원회» : Institution .koreanLanguage :=
  ⟨"분과위원회", "제13조제5항", .optional, "제2항 각 호의 사항을 심의하기 위하여 국어심의회에 분과위원회를 둘 수 있다."⟩

/-- 제19조의2제1항. 설치 선언. -/
def «설치».«세종학당재단» : Institution .koreanLanguage :=
  ⟨"세종학당재단", "제19조의2제1항", .required, "국가는 외국어 또는 제2언어로서의 국어 보급을 효율적으로 수행하기 위하여 세종학당재단(이하 “재단”이라 한다)을 설립한다."⟩

/-- 제24조제2항. 설치 선언. -/
def «설치».«국어문화원연합회» : Institution .koreanLanguage :=
  ⟨"국어문화원연합회", "제24조제2항", .optional, "국어문화원은 국어문화원 상호 간의 균형발전과 협력증진을 위하여 문화체육관광부장관의 인가를 받아 국어문화원연합회(이하 “연합회”라 한다)를 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제4조제1항. 언어 사용 환경의 변화에 대한 대응과 국어 발전ㆍ보전 노력. -/
abbrev publicDuties (state localGov activeResponse developmentEffort preservationEffort : Prop) : Prop :=
  (state ∨ localGov) → activeResponse ∧ developmentEffort ∧ preservationEffort

/-- 제6조제1항. 국어 발전 기본계획 수립ㆍ시행. -/
abbrev basicPlan (established implemented : Prop) (years : Nat) : Prop :=
  years = 5 ∧ established ∧ implemented

/-- 제6조제3항. 국어 발전 기본계획의 수립 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems6p3
    (item1 : Prop) -- 국어 정책의 기본 방향과 추진 목표에 관한 사항
    (item2 : Prop) -- 어문규범의 제정과 개정 방향에 관한 사항
    (item3 : Prop) -- 국민의 국어능력 증진과 국어 사용 환경의 개선에 관한 사항
    (item4 : Prop) -- 국어 정책과 국어 교육의 연계에 관한 사항
    (item5 : Prop) -- 국어의 가치를 널리 알리고 국어문화유산을 보전하는 일에 관한 사항
    (item6 : Prop) -- 국어의 국외 보급에 관한 사항
    (item7 : Prop) -- 국어의 정보화에 관한 사항
    (item8 : Prop) -- 남북한 언어 통일 방안에 관한 사항
    (item9 : Prop) -- 정신상ㆍ신체상의 장애로 언어 사용에 어려움을 겪고 있는 국민과 국내 거주 외국인의 국어 사용상의 불편 해소에 관한 사항
    (item10 : Prop) -- 국어 순화와 전문용어의 표준화ㆍ체계화에 관한 사항
    (item11 : Prop) -- 국어 발전을 위한 민간 부문의 활동 촉진에 관한 사항
    (item12 : Prop) -- 그 밖에 국어의 사용과 발전 및 보전에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11
    ∧ item12

/-- 제7조제1항. 세부 시행계획 수립과 시행. -/
abbrev actionPlan (planned implemented : Prop) : Prop := planned ∧ implemented

/-- 제8조. 국어정책과 시행 결과의 국회 제출 시한. -/
abbrev report (annualSubmission policies results beforeRegularSession : Prop) : Prop :=
  annualSubmission ∧ policies ∧ results ∧ beforeRegularSession

/-- 제9조제1항. 국어 정책에 필요한 자료 수집 또는 실태 조사 권한. -/
abbrev research (neededForLanguagePolicy mayCollectOrSurvey : Prop) : Prop :=
  neededForLanguagePolicy → mayCollectOrSurvey

/-- 제10조제1항. 국어책임관 지정과 소속 요건. -/
abbrev languageOfficer (headOfInstitution appointed affiliatedOfficial affiliatedEmployee : Prop) : Prop :=
  headOfInstitution → appointed ∧ (affiliatedOfficial ∨ affiliatedEmployee)

/-- 제13조제3항. 국어심의회의 수치 요건 ‘60명 이내’. -/
abbrev bound13p3 (persons : Nat) : Prop := persons ≤ 60

/-- 제14조제1항. 공문서의 쉬운 표현과 어문규범에 맞는 한글 표기. -/
abbrev officialDocuments (coveredDocument plainTerms plainSentences followsNorms writtenInHangul : Prop) : Prop :=
  coveredDocument → plainTerms ∧ plainSentences ∧ followsNorms ∧ writtenInHangul

/-- 제14조제1항. 괄호 안의 한자 또는 다른 외국 글자 병기 허용. -/
abbrev supplementaryScript (prescribedCase parenthesized hanja otherScript mayUse : Prop) : Prop :=
  prescribedCase ∧ parenthesized ∧ (hanja ∨ otherScript) → mayUse

/-- 제17조제3항. 전문용어의 표준화 등의 수치 요건 ‘1회 이상’. -/
abbrev bound17p3 (times : Nat) : Prop := times ≥ 1

/-- 제19조의3. 자격취소 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem19a3
    (item1 : Prop) -- 거짓이나 그 밖의 부정한 방법으로 자격을 취득한 경우
    (item2 : Prop) -- 제19조제3항에 따라 발급받은 자격증을 다른 사람에게 대여한 경우
    : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 한글날의 월과 일. -/
def calendarDate20p1 : Nat × Nat := (10, 9)

/-- 제26조. 청문 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem26
    (item1 : Prop) -- 제19조의3에 따른 자격의 취소
    (item2 : Prop) -- 제24조제6항에 따른 국어문화원의 지정 취소
    : Prop :=
  item1 ∨ item2

end KoreanLaw.KoreanLanguage
