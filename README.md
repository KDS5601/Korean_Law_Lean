# Korean Law in Lean

지방의회가 조례안을 만들거나, 행정부가 규정을 마련하거나, 개인과 기업이 계약 조건을 정할 때 **무슨 법이 어떤 조건에서 적용되는지** 확인하는 도구입니다. 대한민국 법령의 원문과 근거 조문, 적용 요건을 Lean 4로 연결합니다.

[초안 번역](https://kds5601.github.io/Korean_Law_Lean/#apply) · [조문 열람](https://kds5601.github.io/Korean_Law_Lean/) · [번역 상태](https://kds5601.github.io/Korean_Law_Lean/#review)

[법령을 Lean으로 옮기는 규칙](TRANSLATION_RULES.md)에 시행본 선택, 용어와 기관의 적용 범위, 예외ㆍ수치 처리, 갱신 및 검증 절차를 정리했습니다.

## 초안 번역

[초안 번역 열기](https://kds5601.github.io/Korean_Law_Lean/#apply)에서 조례·규칙·계약 문안을 입력하면 오른쪽에 Lean 4 코드가 나타납니다. **예시 넣기**로 시작하거나 초안을 붙여 넣으세요. **코드 복사**와 **.lean 저장**은 원문까지 포함한 전체 코드를 내보냅니다. 초안은 현재 탭의 메모리에서 처리하며 서버로 전송하거나 브라우저 저장소에 기록하지 않습니다. 다른 메뉴에 갔다가 돌아와도 내용이 유지되고, 지우거나 새로고침하면 사라집니다.

> 제3조 모든 주민은 매월 소득자료를 시장에게 제출하여야 한다.

이 문장에서는 주민이라는 대상과 매월 반복되는 제출 의무를 추출합니다. 다음은 생성된 코드 중 해당 명제입니다.

```lean
abbrev rule1 {α «적용월» : Type}
    («해당» : α → «적용월» → String → Prop)
    («의무» : α → «적용월» → String → Prop) : Prop :=
  ∀ x t, «해당» x t "주민" →
    «의무» x t "소득자료를 시장에게 제출"
```

- [번역기](web/draft.mjs)는 조·항과 문장 경계를 찾고, 지원하는 문형에서만 용어 정의, 기관 설치, 의무·금지·허용, 일부 조건·단서, 주기·기한, 연령과 과태료 등 수치 범위를 옮깁니다. 일반적인 지급·반환 문구에는 `명시`를 쓰고 효력 판단을 유보합니다.
- `rule1` 등의 명제는 초안의 해석에 필요한 술어를 인자로 받습니다. 예를 들어 위 식에서 실제로 누가 주민인지, 어떤 제출 행위가 의무 이행에 해당하는지는 입력으로 남습니다. 문장 구성 요소의 뜻을 모두 자동으로 형식화하지는 않습니다.
- 해석하지 못한 부분은 `pending1` 같은 문자열로 남깁니다. `source`에는 전체 초안이 들어 있습니다. 파일을 공유할 때 원문도 함께 전달됩니다.
- 브라우저에서 자동 번역만 수행합니다. 저장한 파일은 프로젝트를 가져오지 않고도 Lean 4에서 `lean Draft.lean`으로 검사할 수 있습니다. 컴파일이 성공해도 법률적 의미나 적법성이 보장되지는 않습니다.

## 법령별 약정의 효력

[효력 분류](KoreanLaw/Review.lean)에서 **임의·강행 여부는 일부 조항만 검토했습니다.** [민법 제379조](https://kds5601.github.io/Korean_Law_Lean/#read/284415/384)의 이율, 민법 제103조의 무효, [주택임대차보호법 제10조](https://kds5601.github.io/Korean_Law_Lean/#read/276291/19)·상가건물 임대차보호법 제15조·근로기준법 제15조제1항의 보호 범위를 구별합니다. 미분류는 약정의 유효·무효 어느 쪽의 근거도 되지 않습니다.

## 위계와 특별규정

- [법령 형식](KoreanLaw/Hierarchy.lean)은 헌법, 법률, 대통령령, 총리령·부령의 순서로 비교합니다. 같은 사안에서 양립할 수 없을 때만 하위 조문을 위반 검토 대상으로 표시합니다. 총리령과 부령은 같은 단계입니다. 현재 수록 범위는 헌법과 법률입니다.
- [특별규정](KoreanLaw/Priority.lean)은 같은 단계에서 **해당 사안에 한해** 우선합니다. [상법 제64조](https://kds5601.github.io/Korean_Law_Lean/#read/273629/65)의 상사시효와 민법 제162조제1항의 일반 채권 시효처럼 법률 이름에 ‘특별법’이 없어도 적용 관계가 생깁니다. 더 짧은 시효가 있는지도 확인해야 합니다.
- [공유재산 및 물품 관리법 제6조제2항](https://kds5601.github.io/Korean_Law_Lean/#read/291145/7/1)은 행정재산에 한해 민법 제245조의 취득시효를 배제합니다. 해당 조문과 인용된 조문에서 양쪽 근거를 찾을 수 있습니다.
- **적용 근거**에는 조·항에서 찾은 명시적 인용, 다른 법률과의 관계 문구와 별도로 검토한 사례를 표시합니다. 자동 대조는 적용 문맥이 같은 단일 효과에 상대 조·항을 직접 지목한 특례가 붙은 경우에 한정해 특례를 우선합니다. 서로를 지목하거나 인용 범위가 불분명하면 자동으로 우열을 정하지 않습니다. 전문·부칙, 복합 인용, 묵시적 특례, 위임의 범위와 판례는 추가 검토가 필요합니다.

## 열람 페이지

[법령 열람 페이지 열기](https://kds5601.github.io/Korean_Law_Lean/)

`main`에 변경이 반영되면 [GitHub Actions](https://github.com/KDS5601/Korean_Law_Lean/actions/workflows/pages.yml)가 Lean 테스트와 초안 번역 예제 컴파일, 선언·부분 조건 대조를 실행합니다. 검사를 통과하면 열람 페이지를 다시 만들어 `gh-pages` 브랜치에 배포합니다. 페이지에 쓰이는 데이터는 저장소에 수록된 시행본입니다.

직접 빌드하려면 저장소에서 [Lean 4](https://lean-lang.org/install/)와 Python 3.10 이상으로 다음 명령을 실행합니다.

```sh
python scripts/build_site.py
```

생성된 `dist/index.html`을 최신 브라우저에서 열면 오프라인에서도 원문, 부칙, Lean 코드와 검색 기능을 사용할 수 있습니다. 배포 파일은 16개 법령씩 묶어 gzip으로 압축하고, 브라우저의 `DecompressionStream`으로 읽습니다. 외부 출처 링크를 열 때는 인터넷이 필요합니다.

- **조문 열람**에서 법령을 선택하고 조 번호를 누르면 원하는 조로 이동합니다. `/` 키로 전체 검색을 열고 `민법 제119조`, `무죄로 추정`, `ageOfMajority`처럼 검색할 수 있습니다.
- **용어 선언**과 **설치 선언**에는 해당 조문에서 선언한 이름과 근거가 표시됩니다. 같은 조문에 조건식이나 자료형도 있으면 **추가 정의**를 눌러 이동할 수 있습니다.
- **개별 정의**에는 해당 조문에서 직접 옮긴 Lean 코드가 표시됩니다. 공통 정의와 자료형은 연결된 모듈에서 확인하세요. 개별 정의를 작성하지 않은 조문에는 **구조 조회** 예제가 표시됩니다.
- **문장별 구조**에서 원문 각 문장과 연결된 Lean 명제를 볼 수 있습니다. [헌법 제12조제1항](https://kds5601.github.io/Korean_Law_Lean/#read/61603/11/0)의 첫 문장은 신체의 자유를 보장합니다. 둘째 문장에는 체포 등에 필요한 법률상 근거와 처벌 등에 필요한 법률상 근거 및 적법절차가 별개의 명제로 표시됩니다. `liberty`를 누르면 정의가 열립니다.
- **문장별 구조**의 **소속**, **정의**, **약칭** 링크를 누르면 해당 용어의 근거로 찾은 원문이 강조됩니다. 예를 들어 [학교도서관진흥법 제8조제5항](https://kds5601.github.io/Korean_Law_Lean/#read/237399/7/8)의 위원은 제1항에서 설치한 학교도서관진흥위원회에 속합니다.
- **Lean 모순 검사**에서 조문 간·조문 내부 결과와 검사 범위를 볼 수 있습니다. 각 후보에는 Lean이 출력한 이유와 관련 조문으로 이동하는 링크가 있습니다.
- **번역 상태 → 번역 중 미분리 문장**에는 자동 분석 후 조건·단서나 여러 문장이 한 효과에 남은 경우를 모았습니다. [문장별 대응](KoreanLaw/SentenceMap.lean)을 확인한 곳은 각 문장 안에서 다시 검사합니다. 다른 항이나 일부 요건에 개별 정의가 있어도 미분리 표시가 남을 수 있습니다.
- **개별 정의 없는 조문**에는 삭제 표시나 이동 기록만 남은 경우를 제외하고 아직 별도 정의를 작성하지 않은 조문을 모았습니다.

[페이지 생성기](scripts/build_site.py)는 [Lean이 출력한 조문 자료](scripts/Export.lean)와 각 모듈의 조 번호 주석을 연결합니다. [Lean의 문장 구조 분리 규칙](KoreanLaw/Translation.lean)이 효과에 남은 연결 표현과 문장 경계를 찾아 미분리 유형을 표시합니다. 여러 유형이 겹쳐도 번호 없는 본문 또는 한 항을 한 번만 셉니다. 호와 목은 해당 본문이나 항에 속합니다.

## Lean 모순 검사

```sh
lake exe law 오류
lake exe law 적용 상법 64
lake exe law 적용 주택임대차보호법 10
```

명령줄과 열람 페이지는 [동일한 Lean 검사 결과](KoreanLaw/Checked.lean)를 사용합니다. 개별 정의는 Lean 빌드 때 검사하고, 문구 대조는 명령을 실행하거나 페이지를 생성할 때 수행합니다.

- [조문 대조](KoreanLaw/Consistency.lean)는 조건과 예외가 같고 번역에서 연결한 용어의 근거도 같은 규칙을 묶습니다. 같은 단어라도 법령과 시행본, 정의 또는 약칭을 정한 조·항·호·목이 다르면 별개로 취급합니다. 행위를 나타내는 문구가 대응하면 의무·허용과 금지의 충돌을 찾습니다. 수치 대상과 단위가 같으면 두 범위를 동시에 만족하는 자연수가 있는지 검사합니다. 한 조의 여러 항에서 생긴 충돌은 조문 내부로 분류합니다.
- 위원·위원장 등의 소속은 장·조 제목과 앞선 항의 위원회 명칭, 해당 법령에서 선언한 약칭을 바탕으로 구분합니다. 헌법 제114조제3항의 ‘위원’은 제2항의 중앙선거관리위원회, 학교도서관진흥법 제8조제5항의 ‘위원’은 제1항의 학교도서관진흥위원회에 속하므로 두 임기를 대조하지 않습니다. 다른 법률이라도 같은 위원회의 같은 직위에 관한 규칙은 비교합니다. 소속을 찾지 못한 경우에는 같은 조 안에서만 비교합니다.
- 임원 임기도 소속 법인을 확인합니다. 총포ㆍ화약안전기술협회 임원은 [해당 법률 제53조제3항](KoreanLaw/Source/Firearms.lean)에 따라 2년, 교정공제회 임원은 [교정공제회법 제12조제2항](KoreanLaw/Source/CorrectionsMutual.lean)에 따라 3년입니다. 각각 제48조제1항의 설립 근거와 제2조제1항의 법인격 규정으로 연결됩니다.
- 한 문장에서 적용 조건과 배제 조건이 같거나 연속된 수치 조건의 교집합이 비면 해당 조문을 표시합니다. `Range.conflict_iff`는 두 구간의 검사 결과와 공통값의 부재가 동치임을 증명합니다.
- [개별 정의 검사](KoreanLaw/DefinitionCheck.lean)는 조 번호 주석이 있는 법령별 `Prop` 정의에서 논리적 부정과 자연수·정수 산술의 모순을 찾습니다. 명제 자체, 함의의 전제, 또는 전제와 결론을 함께 가정해 `False`를 도출하고 Lean 커널이 증명을 확인한 경우에만 표시합니다. 정의마다 입력은 독립적입니다. 한 조에 명제가 여러 개 있을 수 있습니다.

문구 대조는 삭제 조문, 전문·부칙, 미분리 문장, 열거 항목이 붙은 문장을 제외합니다. 문장별 명제를 연결한 복수 문장도 하나의 규칙으로 대조하지 않습니다. 서로 다른 조문이 같은 대상을 정의해도 인용 관계나 의미의 동등성을 자동으로 증명하지 않으므로 비교에서 빠질 수 있습니다. 수치에는 자연수 단위를 가정합니다. 서로 다른 기관이 같은 이름을 쓰거나 법령마다 같은 대상을 다르게 표현하면 오탐과 누락이 생길 수 있습니다. 모순 후보가 0건이어도 전체 법령의 일관성이 증명되지는 않습니다.

## 조문 읽기

`KoreanLaw/Source`에는 국가법령정보센터의 시행본을 조·항·호·목 단위로 수록합니다.
각 법령의 **Lean 정의** 파일에는 조문에 명시된 조건, 예외, 수치 등을 논리식이나 자료형으로 옮깁니다.
예를 들어 민법 제4조의 성년 기준은 만 나이 `age`에 대해 다음과 같이 씁니다.

```lean
abbrev ageOfMajority (age : Nat) := 19 ≤ age
```

[문장 구조](KoreanLaw/Translation.lean)는 삭제되지 않은 조문에서 본문과 항을 읽고 조건, 예외 단서, 효과 및 종결 표현을 구별합니다. 예컨대 민법 제119조는 대리인이 여러 명이라는 조건과 법률 또는 수권행위로 달리 정한 경우의 예외를 포함합니다.

### 법정 용어와 기관 설치 선언

[선언의 자료형](KoreanLaw/Declaration.lean)은 법령을 타입의 인자로 받습니다. 수록된 1,536개 법령의 3,886개 조문에 용어 선언 9,650개와 기관 설치 선언 2,651개가 있습니다.

- `LegalTerm`은 정의한 용어, 근거 조·항·호·목과 정의 문언을 보존합니다. [행정심판법 제2조](https://kds5601.github.io/Korean_Law_Lean/#read/249041/1)의 ‘재결’은 제6조의 행정심판위원회가 심판청구에 대해 행하는 판단입니다. 이를 나타내는 Lean 자료형 `«재결»`에도 같은 위원회 타입을 씁니다.
- `Institution`은 설치 기관의 명칭과 근거, 설치 문언을 보존하고 의무·재량·조건이나 예외가 있는 경우·심판 관할을 구분합니다. 같은 법에서 같은 이름으로 여러 번 설치하면 선언 이름에 근거를 붙입니다.
- [지방자치법 제166조](https://kds5601.github.io/Korean_Law_Lean/#read/285291/169)는 제1항에서 중앙과 지방의 분쟁조정위원회를 각각 설치합니다. 제5항과 제6항의 임명·위촉 주체는 다릅니다. 제7항의 공무원이 아닌 위원장·위원 임기는 제4항에서 함께 부른 두 위원회에 적용됩니다.
- [등록부](KoreanLaw/Registry.lean)는 [법령별 모듈](KoreanLaw/Statutes.lean)에서 컴파일한 선언을 모읍니다. `Clause.declarations`로 해당 본문 또는 항에서 선언한 내용을 조회하고, `TermUse.refersTo`로 다른 조문에서 참조한 용어를 확인할 수 있습니다. 정의 문언을 선언해도 개별 사건이 그 요건을 충족한다고 가정하지 않습니다.

[행정심판법 제6조](https://kds5601.github.io/Korean_Law_Lean/#read/249041/5)는 자체 위원회를 두는 행정청, 국민권익위원회, 시·도지사, 직근 상급행정기관을 구분합니다. [행정심판법 모듈](KoreanLaw/AdministrativeAppeals.lean)의 `«관할»` 함수는 처분청의 분류를 받아 심리·재결할 위원회를 반환합니다. 대통령령 지정 여부와 공동설립 요건 충족 여부는 호출자가 입력합니다.

```lean
import KoreanLaw
open KoreanLaw.AdministrativeAppeals

#check «정의».«재결»
#eval («관할» (.«공동설립행정청» (some 3))).«소속»
#eval («관할» (.«그밖의국가기관장또는그소속» (some 4))).«설치근거».citation
```

첫 번째 계산은 제3항제3호에 해당하는 공동설립 행정청으로, 관할 시·도지사의 식별자를 3으로 입력했습니다. 두 번째 계산은 제4항에 해당하는 특별지방행정기관의 장으로, 직근 상급행정기관의 식별자를 4로 입력했습니다. 각각 시·도지사 3과 근거 조항 ‘제6조제4항’을 얻습니다. 제7조와 제8조의 위원 수 상한도 `«구성요건»`에서 일반 위원회 50명과 중앙위원회 70명으로 구별합니다.

[중대범죄수사청 조직 및 운영에 관한 법률 제3조](KoreanLaw/SeriousCrimeOffice.lean)는 중대범죄수사청을 행정안전부장관 소속으로 둡니다. 지방중대범죄수사청은 법이 열거한 지역에 중대범죄수사청장 소속으로 둘 수 있습니다. `regionalOption`은 설치할 수 있는 근거를 반환하며, 실제로 그 지역에 지방청이 설치되었는지는 별도로 확인해야 합니다.

### 정의와 소속을 반영한 번역

`Edition.translate`는 시행본 단위로 [정의와 약칭](KoreanLaw/Terms.lean)을 먼저 수집하고 각 문장의 `context`에 근거와 소속을 담습니다. 한 조만 조회하려면 `Edition.translate?`를 사용합니다. `Article.clauses`는 해당 조의 문장 구조만 분리합니다.

`Edition.translate?`의 결과에서 `Clause.sentenceMap`은 번역자가 원문과 대조한 문장별 명제를, `Clause.sentenceParts`는 조건과 효과를 분리한 문장들을 제공합니다. 대응을 등록하지 않은 본문이나 항은 한 단위로 유지합니다. `Clause.toProp`은 분리한 문장마다 해석 함수를 적용한 뒤 논리곱으로 결합합니다. 문장별 대응만으로 법적 의미 전체의 동등성이 증명되지는 않습니다.

```lean
import KoreanLaw
open KoreanLaw

#eval (edition .civil).translate? 119
#eval ((edition .schoolLibraries).translate? 8).map fun cs =>
  cs[4]!.context.committee.map fun x => (x.name, x.source.label)
#eval ((edition .youthProtection).translate? 1).map fun cs =>
  cs[0]!.context.terms.map fun t => (t.word, t.source.label, t.source.text)
#check Clause.toContextProp
```

- 정의규정은 해당 범위에서 앞 조문에도 연결합니다. 예를 들어 청소년 기본법의 ‘청소년’은 제3조제1호의 9세 이상 24세 이하를, 청소년 보호법의 ‘청소년’은 제2조제1호의 19세 미만과 19세가 되는 해의 1월 1일부터 제외하는 단서를 함께 확인해야 합니다.
- 약칭은 선언 뒤의 줄부터 찾습니다. ‘이 장에서’, ‘이 조에서’, ‘이 항에서’는 해당 범위에서만 적용합니다. 겹치는 용어는 어절과 조사를 확인해 긴 용어를 우선하고, 같은 용어는 더 좁은 범위를 우선합니다. 동순위 근거가 여러 개면 연결하지 않습니다.
- 따옴표를 쓴 일반적인 정의와 약칭, ‘본법에서 …이라 함은’ 등 일부 문형을 인식합니다. 복잡한 적용 범위, 다른 법령을 인용한 정의의 세부 요건, 열거된 목과 단서의 효과는 원문을 확인해야 합니다. 근거를 연결해도 그 의미 전체가 자동으로 논리식이 되지는 않습니다.

`Clause.toContextProp`은 조건·예외·효과를 해석하는 함수에 이 문맥도 전달합니다. `Clause.toProp`은 조건과 효과 문구의 의미를 입력받습니다. 조건과 단서가 함께 있으면 `조건 ∧ ¬ 예외 → 효과`로 옮깁니다. 단서가 성립하는 경우의 결과는 추론하지 않습니다. 문장을 분리하기 어려우면 원문을 유지합니다.

## 수록 범위

2026년 12월 27일에 [국가법령정보센터 현행 법률 목록](https://www.law.go.kr/LSW/lsSc.do?menuId=1&subMenuId=15&tabMenuId=81&lsCls=AA1&efCheck=N&outmax=2000&pg=1)과 시행본 번호 및 시행일을 대조했습니다. 현행 법률 1,736개 전부를 수록했습니다. 새로 수록한 690개 법률은 본문 31,417개 조문 중 11,283개에 개별 Lean 선언이나 조건식이 있습니다. 대한민국헌법은 별도로 셉니다. 법령명을 누르면 해당 시행본이 열립니다.

본문 수에는 가지번호와 삭제 표시가 포함됩니다. 원문에 조 번호가 없으면 ‘본문’ 하나로 셉니다. 정의 수는 조문의 일부라도 별도 정의로 옮긴 **조 번호의 수**입니다.
개별 정의에는 용어·기관 선언만 있거나 기한·인원 같은 수치 조건, 각 호의 결합 방식만 옮긴 경우도 있습니다. 한 조의 모든 항과 예외를 형식화했다는 뜻은 아닙니다.

### 육법과 행정기본법

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [대한민국헌법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=61603&efYd=19880225) | 1988-02-25 | [130](KoreanLaw/Source/Constitution.lean) | 0 | [130](KoreanLaw/Constitution.lean) |
| [민법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284415&efYd=20260317) | 2026-03-17 | [1,193](KoreanLaw/Source/Civil.lean) | 77 | [39](KoreanLaw/Civil.lean) |
| [형법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290185&efYd=20261002) | 2026-10-02 | [402](KoreanLaw/Source/Criminal.lean) | 7 | [19](KoreanLaw/Criminal.lean) |
| [상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273629&efYd=20260910) | 2026-09-10 | [1,186](KoreanLaw/Source/Commercial.lean) | 41 | [29](KoreanLaw/Commercial.lean) |
| [민사소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290113&efYd=20261002) | 2026-10-02 | [523](KoreanLaw/Source/CivilProcedure.lean) | 0 | [19](KoreanLaw/CivilProcedure.lean) |
| [형사소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290189&efYd=20261002) | 2026-10-02 | [617](KoreanLaw/Source/CriminalProcedure.lean) | 13 | [35](KoreanLaw/CriminalProcedure.lean) |
| [행정기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269955&efYd=20260319) | 2026-03-19 | [41](KoreanLaw/Source/Administrative.lean) | 0 | [41](KoreanLaw/Administrative.lean) |

### 분야별 일반법

국적과 국가기관, 지방자치, 공무원, 청원, 정보공개와 개인정보 보호, 행정절차와 행정쟁송, 민사집행과 비송사건, 법원 조직, 조세·재정, 노동·복지, 교육·문화, 경제·과학기술, 국토·물관리, 안전·보건, 청소년·청년·고령자 정책, 환경·기후, 건설·농업, 인공지능·데이터 등 각 분야에서 공통 기준이 되는 법률을 모았습니다. 이 분류는 열람을 위한 것이며 개별 사건에서의 우선순위를 정하지 않습니다.

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [행정절차법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=239291&efYd=20230324) | 2023-03-24 | [70](KoreanLaw/Source/AdministrativeProcedure.lean) | 0 | [13](KoreanLaw/AdministrativeProcedure.lean) |
| [행정심판법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249041&efYd=20230321) | 2023-03-21 | [65](KoreanLaw/Source/AdministrativeAppeals.lean) | 0 | [17](KoreanLaw/AdministrativeAppeals.lean) |
| [행정소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285913&efYd=20260512) | 2026-05-12 | [46](KoreanLaw/Source/AdministrativeLitigation.lean) | 1 | [13](KoreanLaw/AdministrativeLitigation.lean) |
| [행정조사기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285391&efYd=20261208) | 2026-12-08 | [29](KoreanLaw/Source/AdministrativeInvestigation.lean) | 0 | [11](KoreanLaw/AdministrativeInvestigation.lean) |
| [질서위반행위규제법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290635&efYd=20261002) | 2026-10-02 | [61](KoreanLaw/Source/PublicOrder.lean) | 0 | [11](KoreanLaw/PublicOrder.lean) |
| [민사집행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268837&efYd=20260201) | 2026-02-01 | [313](KoreanLaw/Source/CivilExecution.lean) | 1 | [11](KoreanLaw/CivilExecution.lean) |
| [비송사건절차법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290717&efYd=20261002) | 2026-10-02 | [288](KoreanLaw/Source/NonContentious.lean) | 131 | [12](KoreanLaw/NonContentious.lean) |
| [법원조직법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290233&efYd=20261002) | 2026-10-02 | [132](KoreanLaw/Source/CourtOrganization.lean) | 2 | [21](KoreanLaw/CourtOrganization.lean) |
| [국세기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289999&efYd=20261002) | 2026-10-02 | [142](KoreanLaw/Source/NationalTaxes.lean) | 11 | [23](KoreanLaw/NationalTaxes.lean) |
| [지방세기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290139&efYd=20261002) | 2026-10-02 | [165](KoreanLaw/Source/LocalTaxes.lean) | 0 | [21](KoreanLaw/LocalTaxes.lean) |
| [국적법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286415&efYd=20261203) | 2026-12-03 | [32](KoreanLaw/Source/Nationality.lean) | 0 | [15](KoreanLaw/Nationality.lean) |
| [헌법재판소법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284151&efYd=20260312) | 2026-03-12 | [86](KoreanLaw/Source/ConstitutionalCourt.lean) | 1 | [17](KoreanLaw/ConstitutionalCourt.lean) |
| [국회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289167&efYd=20261002) | 2026-10-02 | [218](KoreanLaw/Source/NationalAssembly.lean) | 3 | [27](KoreanLaw/NationalAssembly.lean) |
| [정부조직법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285135&efYd=20261002) | 2026-10-02 | [49](KoreanLaw/Source/GovernmentOrganization.lean) | 1 | [19](KoreanLaw/GovernmentOrganization.lean) |
| [지방자치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285291&efYd=20261015) | 2026-10-15 | [215](KoreanLaw/Source/LocalAutonomy.lean) | 0 | [26](KoreanLaw/LocalAutonomy.lean) |
| [국가공무원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286457&efYd=20261203) | 2026-12-03 | [138](KoreanLaw/Source/NationalOfficials.lean) | 9 | [26](KoreanLaw/NationalOfficials.lean) |
| [지방공무원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286499&efYd=20261203) | 2026-12-03 | [132](KoreanLaw/Source/LocalOfficials.lean) | 6 | [22](KoreanLaw/LocalOfficials.lean) |
| [청원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224695&efYd=20221223) | 2022-12-23 | [27](KoreanLaw/Source/Petition.lean) | 0 | [19](KoreanLaw/Petition.lean) |
| [공공기관의 정보공개에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251019&efYd=20231117) | 2023-11-17 | [33](KoreanLaw/Source/InformationDisclosure.lean) | 0 | [21](KoreanLaw/InformationDisclosure.lean) |
| [개인정보 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283839&efYd=20260911) | 2026-09-11 | [131](KoreanLaw/Source/PersonalInformation.lean) | 2 | [25](KoreanLaw/PersonalInformation.lean) |
| [법령 등 공포에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=204777&efYd=20181016) | 2018-10-16 | [15](KoreanLaw/Source/Promulgation.lean) | 1 | [13](KoreanLaw/Promulgation.lean) |
| [양성평등기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283895&efYd=20260911) | 2026-09-11 | [58](KoreanLaw/Source/GenderEquality.lean) | 0 | [16](KoreanLaw/GenderEquality.lean) |
| [행정규제기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285947&efYd=20261113) | 2026-11-13 | [50](KoreanLaw/Source/AdministrativeRegulation.lean) | 0 | [17](KoreanLaw/AdministrativeRegulation.lean) |
| [민원 처리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286421&efYd=20261203) | 2026-12-03 | [51](KoreanLaw/Source/CivilPetitions.lean) | 1 | [13](KoreanLaw/CivilPetitions.lean) |
| [전자정부법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286423&efYd=20261203) | 2026-12-03 | [100](KoreanLaw/Source/ElectronicGovernment.lean) | 4 | [19](KoreanLaw/ElectronicGovernment.lean) |
| [공공기록물 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277313&efYd=20251001) | 2025-10-01 | [63](KoreanLaw/Source/PublicRecords.lean) | 2 | [19](KoreanLaw/PublicRecords.lean) |
| [공공데이터의 제공 및 이용 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283737&efYd=20260828) | 2026-08-28 | [42](KoreanLaw/Source/PublicData.lean) | 0 | [14](KoreanLaw/PublicData.lean) |
| [정부업무평가 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277285&efYd=20260102) | 2026-01-02 | [34](KoreanLaw/Source/GovernmentEvaluation.lean) | 0 | [9](KoreanLaw/GovernmentEvaluation.lean) |
| [통계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285539&efYd=20260722) | 2026-07-22 | [58](KoreanLaw/Source/Statistics.lean) | 1 | [21](KoreanLaw/Statistics.lean) |
| [국가배상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268079&efYd=20250107) | 2025-01-07 | [19](KoreanLaw/Source/StateCompensation.lean) | 2 | [9](KoreanLaw/StateCompensation.lean) |
| [법률구조법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=239375&efYd=20230112) | 2023-01-12 | [45](KoreanLaw/Source/LegalAid.lean) | 4 | [14](KoreanLaw/LegalAid.lean) |
| [민사조정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=213779&efYd=20200305) | 2020-03-05 | [48](KoreanLaw/Source/CivilConciliation.lean) | 0 | [13](KoreanLaw/CivilConciliation.lean) |
| [중재법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276293&efYd=20251001) | 2025-10-01 | [50](KoreanLaw/Source/Arbitration.lean) | 0 | [16](KoreanLaw/Arbitration.lean) |
| [가사소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265309&efYd=20260101) | 2026-01-01 | [90](KoreanLaw/Source/FamilyLitigation.lean) | 2 | [18](KoreanLaw/FamilyLitigation.lean) |
| [국제사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238791&efYd=20220705) | 2022-07-05 | [96](KoreanLaw/Source/PrivateInternational.lean) | 0 | [32](KoreanLaw/PrivateInternational.lean) |
| [가족관계의 등록 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290741&efYd=20261002) | 2026-10-02 | [139](KoreanLaw/Source/FamilyRegistration.lean) | 1 | [49](KoreanLaw/FamilyRegistration.lean) |
| [부동산등기법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265377&efYd=20250131) | 2025-01-31 | [121](KoreanLaw/Source/RealEstateRegistration.lean) | 1 | [30](KoreanLaw/RealEstateRegistration.lean) |
| [상업등기법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265393&efYd=20250131) | 2025-01-31 | [91](KoreanLaw/Source/CommercialRegistration.lean) | 4 | [16](KoreanLaw/CommercialRegistration.lean) |
| [공탁법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290669&efYd=20261002) | 2026-10-02 | [44](KoreanLaw/Source/CourtDeposit.lean) | 6 | [14](KoreanLaw/CourtDeposit.lean) |
| [주민등록법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268555&efYd=20250722) | 2025-07-22 | [57](KoreanLaw/Source/ResidentRegistration.lean) | 2 | [25](KoreanLaw/ResidentRegistration.lean) |
| [국가재정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=292785&efYd=20261216) | 2026-12-16 | [128](KoreanLaw/Source/NationalFinance.lean) | 3 | [33](KoreanLaw/NationalFinance.lean) |
| [지방재정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291245&efYd=20261020) | 2026-10-20 | [148](KoreanLaw/Source/LocalFinance.lean) | 54 | [21](KoreanLaw/LocalFinance.lean) |
| [국가회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276077&efYd=20260102) | 2026-01-02 | [29](KoreanLaw/Source/NationalAccounting.lean) | 10 | [10](KoreanLaw/NationalAccounting.lean) |
| [지방회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291205&efYd=20261020) | 2026-10-20 | [55](KoreanLaw/Source/LocalAccounting.lean) | 0 | [16](KoreanLaw/LocalAccounting.lean) |
| [국가를 당사자로 하는 계약에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283877&efYd=20260611) | 2026-06-11 | [44](KoreanLaw/Source/NationalContracts.lean) | 1 | [15](KoreanLaw/NationalContracts.lean) |
| [지방자치단체를 당사자로 하는 계약에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291241&efYd=20261020) | 2026-10-20 | [54](KoreanLaw/Source/LocalContracts.lean) | 1 | [26](KoreanLaw/LocalContracts.lean) |
| [근로기준법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286771&efYd=20261210) | 2026-12-10 | [133](KoreanLaw/Source/LaborStandards.lean) | 5 | [54](KoreanLaw/LaborStandards.lean) |
| [고용정책 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276847&efYd=20260102) | 2026-01-02 | [51](KoreanLaw/Source/EmploymentPolicy.lean) | 0 | [10](KoreanLaw/EmploymentPolicy.lean) |
| [노동조합 및 노동관계조정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273667&efYd=20260310) | 2026-03-10 | [108](KoreanLaw/Source/LaborRelations.lean) | 3 | [37](KoreanLaw/LaborRelations.lean) |
| [최저임금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285389&efYd=20261208) | 2026-12-08 | [34](KoreanLaw/Source/MinimumWage.lean) | 2 | [17](KoreanLaw/MinimumWage.lean) |
| [사회보장기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289735&efYd=20260915) | 2026-09-15 | [48](KoreanLaw/Source/SocialSecurity.lean) | 0 | [14](KoreanLaw/SocialSecurity.lean) |
| [사회복지사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270405&efYd=20251002) | 2025-10-02 | [98](KoreanLaw/Source/SocialWelfare.lean) | 22 | [29](KoreanLaw/SocialWelfare.lean) |
| [보건의료기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279701&efYd=20260512) | 2026-05-12 | [65](KoreanLaw/Source/Healthcare.lean) | 0 | [15](KoreanLaw/Healthcare.lean) |
| [국민건강보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280447&efYd=20261224) | 2026-12-24 | [151](KoreanLaw/Source/HealthInsurance.lean) | 2 | [52](KoreanLaw/HealthInsurance.lean) |
| [교육기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285783&efYd=20260506) | 2026-05-06 | [44](KoreanLaw/Source/Education.lean) | 0 | [10](KoreanLaw/Education.lean) |
| [건강가정기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276869&efYd=20251023) | 2025-10-23 | [44](KoreanLaw/Source/HealthyFamily.lean) | 2 | [14](KoreanLaw/HealthyFamily.lean) |
| [고등교육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=292779&efYd=20261216) | 2026-12-16 | [113](KoreanLaw/Source/HigherEducation.lean) | 1 | [30](KoreanLaw/HigherEducation.lean) |
| [평생교육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286439&efYd=20261203) | 2026-12-03 | [72](KoreanLaw/Source/LifelongEducation.lean) | 4 | [29](KoreanLaw/LifelongEducation.lean) |
| [문화기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270161&efYd=20260326) | 2026-03-26 | [21](KoreanLaw/Source/Culture.lean) | 0 | [11](KoreanLaw/Culture.lean) |
| [국어기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285635&efYd=20261029) | 2026-10-29 | [29](KoreanLaw/Source/KoreanLanguage.lean) | 0 | [15](KoreanLaw/KoreanLanguage.lean) |
| [소비자기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283837&efYd=20260911) | 2026-09-11 | [99](KoreanLaw/Source/Consumers.lean) | 0 | [43](KoreanLaw/Consumers.lean) |
| [중소기업기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281989&efYd=20260701) | 2026-07-01 | [37](KoreanLaw/Source/SmallEnterprises.lean) | 0 | [15](KoreanLaw/SmallEnterprises.lean) |
| [협동조합 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280423&efYd=20260624) | 2026-06-24 | [152](KoreanLaw/Source/Cooperatives.lean) | 0 | [60](KoreanLaw/Cooperatives.lean) |
| [과학기술기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285191&efYd=20260701) | 2026-07-01 | [71](KoreanLaw/Source/ScienceTechnology.lean) | 17 | [15](KoreanLaw/ScienceTechnology.lean) |
| [지능정보화 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268535&efYd=20260122) | 2026-01-22 | [71](KoreanLaw/Source/IntelligentInformatization.lean) | 5 | [14](KoreanLaw/IntelligentInformatization.lean) |
| [전자문서 및 전자거래 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=236053&efYd=20221020) | 2022-10-20 | [81](KoreanLaw/Source/ElectronicDocuments.lean) | 7 | [33](KoreanLaw/ElectronicDocuments.lean) |
| [국토기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286527&efYd=20260602) | 2026-06-02 | [40](KoreanLaw/Source/NationalTerritory.lean) | 3 | [15](KoreanLaw/NationalTerritory.lean) |
| [물관리기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276731&efYd=20260102) | 2026-01-02 | [46](KoreanLaw/Source/WaterManagement.lean) | 0 | [20](KoreanLaw/WaterManagement.lean) |
| [국제개발협력기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283905&efYd=20260911) | 2026-09-11 | [26](KoreanLaw/Source/InternationalDevelopment.lean) | 0 | [13](KoreanLaw/InternationalDevelopment.lean) |
| [건축기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276923&efYd=20251001) | 2025-10-01 | [26](KoreanLaw/Source/Architecture.lean) | 0 | [13](KoreanLaw/Architecture.lean) |
| [건강검진기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279681&efYd=20260212) | 2026-02-12 | [29](KoreanLaw/Source/HealthScreening.lean) | 0 | [8](KoreanLaw/HealthScreening.lean) |
| [경제안보를 위한 공급망 안정화 지원 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280361&efYd=20260624) | 2026-06-24 | [52](KoreanLaw/Source/SupplyChains.lean) | 0 | [18](KoreanLaw/SupplyChains.lean) |
| [경찰공무원 보건안전 및 복지 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260447&efYd=20240220) | 2024-02-20 | [14](KoreanLaw/Source/PoliceWelfare.lean) | 0 | [5](KoreanLaw/PoliceWelfare.lean) |
| [관광기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285651&efYd=20261029) | 2026-10-29 | [17](KoreanLaw/Source/Tourism.lean) | 1 | [4](KoreanLaw/Tourism.lean) |
| [국가공간정보 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280073&efYd=20261203) | 2026-12-03 | [52](KoreanLaw/Source/SpatialData.lean) | 9 | [16](KoreanLaw/SpatialData.lean) |
| [국가보훈 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260195&efYd=20240213) | 2024-02-13 | [31](KoreanLaw/Source/VeteransPolicy.lean) | 0 | [8](KoreanLaw/VeteransPolicy.lean) |
| [국가유산기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285655&efYd=20260517) | 2026-05-17 | [38](KoreanLaw/Source/Heritage.lean) | 0 | [8](KoreanLaw/Heritage.lean) |
| [국가표준기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283385&efYd=20260219) | 2026-02-19 | [40](KoreanLaw/Source/Standards.lean) | 3 | [9](KoreanLaw/Standards.lean) |
| [국민 안전교육 진흥 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=213521&efYd=20200129) | 2020-01-29 | [20](KoreanLaw/Source/SafetyEducation.lean) | 0 | [7](KoreanLaw/SafetyEducation.lean) |
| [국민여가활성화기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=239563&efYd=20220719) | 2022-07-19 | [17](KoreanLaw/Source/Leisure.lean) | 0 | [4](KoreanLaw/Leisure.lean) |
| [군급식기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=272923&efYd=20260123) | 2026-01-23 | [18](KoreanLaw/Source/MilitaryMeals.lean) | 0 | [8](KoreanLaw/MilitaryMeals.lean) |
| [군인복지기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286699&efYd=20261210) | 2026-12-10 | [20](KoreanLaw/Source/MilitaryWelfare.lean) | 2 | [10](KoreanLaw/MilitaryWelfare.lean) |
| [군인의 지위 및 복무에 관한 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286751&efYd=20261210) | 2026-12-10 | [62](KoreanLaw/Source/MilitaryService.lean) | 0 | [15](KoreanLaw/MilitaryService.lean) |
| [근로복지기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243061&efYd=20230611) | 2023-06-11 | [120](KoreanLaw/Source/WorkerWelfare.lean) | 3 | [29](KoreanLaw/WorkerWelfare.lean) |
| [디지털 기반의 원격교육 활성화 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283889&efYd=20260911) | 2026-09-11 | [25](KoreanLaw/Source/RemoteEducation.lean) | 0 | [8](KoreanLaw/RemoteEducation.lean) |
| [문화산업진흥 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285643&efYd=20260729) | 2026-07-29 | [83](KoreanLaw/Source/CulturalIndustry.lean) | 13 | [21](KoreanLaw/CulturalIndustry.lean) |
| [민방위기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266645&efYd=20250604) | 2025-06-04 | [44](KoreanLaw/Source/CivilDefense.lean) | 0 | [13](KoreanLaw/CivilDefense.lean) |
| [방송통신발전 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283381&efYd=20260820) | 2026-08-20 | [57](KoreanLaw/Source/Communications.lean) | 0 | [21](KoreanLaw/Communications.lean) |
| [부담금관리 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276119&efYd=20260102) | 2026-01-02 | [14](KoreanLaw/Source/Charges.lean) | 0 | [8](KoreanLaw/Charges.lean) |
| [산림기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268867&efYd=20260201) | 2026-02-01 | [37](KoreanLaw/Source/Forestry.lean) | 0 | [6](KoreanLaw/Forestry.lean) |
| [생명안전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286349&efYd=20261203) | 2026-12-03 | [25](KoreanLaw/Source/LifeSafety.lean) | 0 | [8](KoreanLaw/LifeSafety.lean) |
| [소방공무원 보건안전 및 복지 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291075&efYd=20261013) | 2026-10-13 | [19](KoreanLaw/Source/FirefighterWelfare.lean) | 0 | [7](KoreanLaw/FirefighterWelfare.lean) |
| [수산업ㆍ어촌 발전 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273689&efYd=20260317) | 2026-03-17 | [54](KoreanLaw/Source/Fisheries.lean) | 0 | [8](KoreanLaw/Fisheries.lean) |
| [스포츠기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=234571&efYd=20220616) | 2022-06-16 | [27](KoreanLaw/Source/Sports.lean) | 0 | [5](KoreanLaw/Sports.lean) |
| [식품안전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269927&efYd=20260319) | 2026-03-19 | [36](KoreanLaw/Source/FoodSafety.lean) | 0 | [11](KoreanLaw/FoodSafety.lean) |
| [여성폭력방지기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286783&efYd=20261210) | 2026-12-10 | [23](KoreanLaw/Source/ViolencePrevention.lean) | 0 | [8](KoreanLaw/ViolencePrevention.lean) |
| [영상진흥기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=81895&efYd=20071221) | 2007-12-21 | [16](KoreanLaw/Source/Film.lean) | 1 | [3](KoreanLaw/Film.lean) |
| [인구전략기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286721&efYd=20260910) | 2026-09-10 | [48](KoreanLaw/Source/Population.lean) | 0 | [8](KoreanLaw/Population.lean) |
| [인적자원개발 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286589&efYd=20260602) | 2026-06-02 | [17](KoreanLaw/Source/HumanResources.lean) | 0 | [9](KoreanLaw/HumanResources.lean) |
| [자격기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246585&efYd=20230628) | 2023-06-28 | [47](KoreanLaw/Source/Qualifications.lean) | 0 | [17](KoreanLaw/Qualifications.lean) |
| [자원봉사활동 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253969&efYd=20240217) | 2024-02-17 | [21](KoreanLaw/Source/Volunteering.lean) | 0 | [8](KoreanLaw/Volunteering.lean) |
| [재외동포기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286087&efYd=20261001) | 2026-10-01 | [17](KoreanLaw/Source/OverseasKoreans.lean) | 1 | [7](KoreanLaw/OverseasKoreans.lean) |
| [재한외국인 처우 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268701&efYd=20250131) | 2025-01-31 | [25](KoreanLaw/Source/ForeignResidents.lean) | 0 | [7](KoreanLaw/ForeignResidents.lean) |
| [전기산업발전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284409&efYd=20260317) | 2026-03-17 | [18](KoreanLaw/Source/ElectricityIndustry.lean) | 0 | [5](KoreanLaw/ElectricityIndustry.lean) |
| [전기통신기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=206003&efYd=20190625) | 2019-06-25 | [71](KoreanLaw/Source/Telecommunications.lean) | 63 | [4](KoreanLaw/Telecommunications.lean) |
| [제품안전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280055&efYd=20260603) | 2026-06-03 | [42](KoreanLaw/Source/ProductSafety.lean) | 1 | [19](KoreanLaw/ProductSafety.lean) |
| [주거기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280141&efYd=20260603) | 2026-06-03 | [26](KoreanLaw/Source/Housing.lean) | 0 | [9](KoreanLaw/Housing.lean) |
| [지속가능한 기반시설 관리 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=237427&efYd=20221208) | 2022-12-08 | [30](KoreanLaw/Source/Infrastructure.lean) | 0 | [10](KoreanLaw/Infrastructure.lean) |
| [지식재산 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289725&efYd=20260915) | 2026-09-15 | [41](KoreanLaw/Source/IntellectualProperty.lean) | 0 | [8](KoreanLaw/IntellectualProperty.lean) |
| [진실ㆍ화해를 위한 과거사정리 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290637&efYd=20261002) | 2026-10-02 | [66](KoreanLaw/Source/TruthCommission.lean) | 0 | [20](KoreanLaw/TruthCommission.lean) |
| [철도산업발전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286949&efYd=20260917) | 2026-09-17 | [43](KoreanLaw/Source/Railways.lean) | 0 | [13](KoreanLaw/Railways.lean) |
| [청년기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277289&efYd=20251001) | 2025-10-01 | [34](KoreanLaw/Source/YoungAdults.lean) | 0 | [8](KoreanLaw/YoungAdults.lean) |
| [한류산업진흥 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286113&efYd=20261120) | 2026-11-20 | [25](KoreanLaw/Source/KoreanWave.lean) | 0 | [9](KoreanLaw/KoreanWave.lean) |
| [해사안전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252901&efYd=20250726) | 2025-07-26 | [33](KoreanLaw/Source/MaritimeSafety.lean) | 0 | [10](KoreanLaw/MaritimeSafety.lean) |
| [해양수산발전 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277095&efYd=20251001) | 2025-10-01 | [40](KoreanLaw/Source/OceanPolicy.lean) | 3 | [8](KoreanLaw/OceanPolicy.lean) |
| [박물관 및 미술관 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284079&efYd=20260701) | 2026-07-01 | [48](KoreanLaw/Source/Museums.lean) | 1 | [15](KoreanLaw/Museums.lean) |
| [장애인복지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290211&efYd=20261002) | 2026-10-02 | [147](KoreanLaw/Source/Disability.lean) | 7 | [37](KoreanLaw/Disability.lean) |
| [노인복지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290133&efYd=20261002) | 2026-10-02 | [107](KoreanLaw/Source/OlderPersons.lean) | 23 | [28](KoreanLaw/OlderPersons.lean) |
| [국민건강증진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285763&efYd=20260430) | 2026-04-30 | [64](KoreanLaw/Source/PublicHealth.lean) | 2 | [17](KoreanLaw/PublicHealth.lean) |
| [청소년 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285397&efYd=20261008) | 2026-10-08 | [67](KoreanLaw/Source/YouthProtection.lean) | 1 | [34](KoreanLaw/YouthProtection.lean) |
| [환경정책기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276839&efYd=20260102) | 2026-01-02 | [71](KoreanLaw/Source/EnvironmentalPolicy.lean) | 1 | [19](KoreanLaw/EnvironmentalPolicy.lean) |
| [소방기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286459&efYd=20260903) | 2026-09-03 | [90](KoreanLaw/Source/FireServices.lean) | 19 | [25](KoreanLaw/FireServices.lean) |
| [건설산업기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273435&efYd=20251127) | 2025-11-27 | [148](KoreanLaw/Source/ConstructionIndustry.lean) | 7 | [35](KoreanLaw/ConstructionIndustry.lean) |
| [지속가능발전 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238845&efYd=20220705) | 2022-07-05 | [32](KoreanLaw/Source/SustainableDevelopment.lean) | 0 | [16](KoreanLaw/SustainableDevelopment.lean) |
| [청소년 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285387&efYd=20261208) | 2026-12-08 | [91](KoreanLaw/Source/Youth.lean) | 27 | [21](KoreanLaw/Youth.lean) |
| [농업ㆍ농촌 및 식품산업 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281879&efYd=20260701) | 2026-07-01 | [81](KoreanLaw/Source/Agriculture.lean) | 0 | [20](KoreanLaw/Agriculture.lean) |
| [기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279771&efYd=20261112) | 2026-11-12 | [89](KoreanLaw/Source/CarbonNeutrality.lean) | 0 | [28](KoreanLaw/CarbonNeutrality.lean) |
| [소상공인기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280155&efYd=20260603) | 2026-06-03 | [37](KoreanLaw/Source/MicroEnterprises.lean) | 0 | [15](KoreanLaw/MicroEnterprises.lean) |
| [인공지능 발전과 신뢰 기반 조성 등에 관한 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282791&efYd=20260721) | 2026-07-21 | [46](KoreanLaw/Source/ArtificialIntelligence.lean) | 0 | [20](KoreanLaw/ArtificialIntelligence.lean) |
| [데이터 산업진흥 및 이용촉진에 관한 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283739&efYd=20260828) | 2026-08-28 | [48](KoreanLaw/Source/DataIndustry.lean) | 0 | [19](KoreanLaw/DataIndustry.lean) |

### 분야별 추가 법률

15개 분야를 펼치면 개별 법률의 시행일과 조문별 정의 수를 볼 수 있습니다. 분야와 아래의 ‘일반법’ 분류는 탐색을 위한 구분입니다. 법률 사이의 우선순위는 사안과 조문에 따라 달라집니다.

<details>
<summary>국가기관·행정</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [감사원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=222549&efYd=20201020) | 2020-10-20 | [69](KoreanLaw/Source/BoardOfAudit.lean) | 0 | [26](KoreanLaw/BoardOfAudit.lean) |
| [공공감사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277291&efYd=20260102) | 2026-01-02 | [42](KoreanLaw/Source/PublicAudit.lean) | 0 | [13](KoreanLaw/PublicAudit.lean) |
| [공공기관의 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288587&efYd=20261002) | 2026-10-02 | [74](KoreanLaw/Source/PublicInstitutions.lean) | 0 | [31](KoreanLaw/PublicInstitutions.lean) |
| [공공재정 부정청구 금지 및 부정이익 환수 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290651&efYd=20261002) | 2026-10-02 | [33](KoreanLaw/Source/PublicFundsRecovery.lean) | 0 | [18](KoreanLaw/PublicFundsRecovery.lean) |
| [국정감사 및 조사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252535&efYd=20230711) | 2023-07-11 | [22](KoreanLaw/Source/ParliamentaryInspection.lean) | 0 | [5](KoreanLaw/ParliamentaryInspection.lean) |
| [선거관리위원회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=287997&efYd=20260707) | 2026-07-07 | [26](KoreanLaw/Source/ElectionCommission.lean) | 0 | [7](KoreanLaw/ElectionCommission.lean) |
| [정당법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285683&efYd=20260729) | 2026-07-29 | [66](KoreanLaw/Source/PoliticalParties.lean) | 0 | [33](KoreanLaw/PoliticalParties.lean) |
| [주민투표법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=241921&efYd=20230427) | 2023-04-27 | [32](KoreanLaw/Source/LocalReferendum.lean) | 0 | [20](KoreanLaw/LocalReferendum.lean) |
| [주민소환에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228577&efYd=20220113) | 2022-01-13 | [39](KoreanLaw/Source/ResidentRecall.lean) | 0 | [22](KoreanLaw/ResidentRecall.lean) |
| [부패방지 및 국민권익위원회의 설치와 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288607&efYd=20261002) | 2026-10-02 | [112](KoreanLaw/Source/AntiCorruption.lean) | 3 | [41](KoreanLaw/AntiCorruption.lean) |
| [보조금 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286449&efYd=20260602) | 2026-06-02 | [62](KoreanLaw/Source/Subsidies.lean) | 1 | [24](KoreanLaw/Subsidies.lean) |
| [지방자치단체 보조금 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291237&efYd=20261020) | 2026-10-20 | [52](KoreanLaw/Source/LocalSubsidies.lean) | 2 | [23](KoreanLaw/LocalSubsidies.lean) |
| [조달사업에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283847&efYd=20260911) | 2026-09-11 | [41](KoreanLaw/Source/Procurement.lean) | 0 | [17](KoreanLaw/Procurement.lean) |
| [전자조달의 이용 및 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277153&efYd=20260102) | 2026-01-02 | [32](KoreanLaw/Source/ElectronicProcurement.lean) | 1 | [9](KoreanLaw/ElectronicProcurement.lean) |
| [행정대집행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=170996&efYd=20151119) | 2015-11-19 | [9](KoreanLaw/Source/AdministrativeExecution.lean) | 0 | [5](KoreanLaw/AdministrativeExecution.lean) |
| [행정사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=245299&efYd=20221115) | 2022-11-15 | [55](KoreanLaw/Source/AdministrativeAgents.lean) | 0 | [17](KoreanLaw/AdministrativeAgents.lean) |
| [행정기관 소속 위원회의 설치ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=250953&efYd=20231117) | 2023-11-17 | [16](KoreanLaw/Source/GovernmentCommittees.lean) | 0 | [5](KoreanLaw/GovernmentCommittees.lean) |
| [법령정보의 관리 및 제공에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285949&efYd=20261113) | 2026-11-13 | [13](KoreanLaw/Source/LegalInformation.lean) | 0 | [4](KoreanLaw/LegalInformation.lean) |
| [여권법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283681&efYd=20260828) | 2026-08-28 | [33](KoreanLaw/Source/Passports.lean) | 0 | [17](KoreanLaw/Passports.lean) |
| [난민법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=188376&efYd=20161220) | 2016-12-20 | [48](KoreanLaw/Source/Refugees.lean) | 0 | [11](KoreanLaw/Refugees.lean) |
| [공직자윤리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290747&efYd=20261002) | 2026-10-02 | [66](KoreanLaw/Source/PublicEthics.lean) | 0 | [38](KoreanLaw/PublicEthics.lean) |
| [공직자의 이해충돌 방지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290665&efYd=20261002) | 2026-10-02 | [28](KoreanLaw/Source/ConflictOfInterest.lean) | 0 | [16](KoreanLaw/ConflictOfInterest.lean) |
| [주민조례발안에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253963&efYd=20240217) | 2024-02-17 | [15](KoreanLaw/Source/LocalInitiatives.lean) | 0 | [8](KoreanLaw/LocalInitiatives.lean) |
| [국회에서의 증언ㆍ감정 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288597&efYd=20261002) | 2026-10-02 | [21](KoreanLaw/Source/AssemblyTestimony.lean) | 0 | [8](KoreanLaw/AssemblyTestimony.lean) |
| [국회사무처법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279755&efYd=20260112) | 2026-01-12 | [15](KoreanLaw/Source/AssemblySecretariat.lean) | 1 | [1](KoreanLaw/AssemblySecretariat.lean) |
| [고향사랑 기부금에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260449&efYd=20250101) | 2025-01-01 | [20](KoreanLaw/Source/HometownDonations.lean) | 0 | [10](KoreanLaw/HometownDonations.lean) |
| [공직자 등의 병역사항 신고 및 공개에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290121&efYd=20261002) | 2026-10-02 | [18](KoreanLaw/Source/MilitaryDisclosure.lean) | 0 | [9](KoreanLaw/MilitaryDisclosure.lean) |
| [재외동포의 출입국과 법적 지위에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268553&efYd=20250722) | 2025-07-22 | [18](KoreanLaw/Source/OverseasStatus.lean) | 1 | [7](KoreanLaw/OverseasStatus.lean) |
| [출입국관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290729&efYd=20261002) | 2026-10-02 | [188](KoreanLaw/Source/Immigration.lean) | 9 | [86](KoreanLaw/Immigration.lean) |
| [특별감찰관법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288623&efYd=20261002) | 2026-10-02 | [25](KoreanLaw/Source/SpecialInspector.lean) | 0 | [9](KoreanLaw/SpecialInspector.lean) |
| [공공단체등 위탁선거에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290649&efYd=20261002) | 2026-10-02 | [90](KoreanLaw/Source/EntrustedElections.lean) | 0 | [31](KoreanLaw/EntrustedElections.lean) |
| [공무원 인재개발법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=245371&efYd=20221115) | 2022-11-15 | [17](KoreanLaw/Source/OfficialTraining.lean) | 2 | [1](KoreanLaw/OfficialTraining.lean) |
| [공무직위원회 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284453&efYd=20260918) | 2026-09-18 | [14](KoreanLaw/Source/PublicWorkforce.lean) | 0 | [6](KoreanLaw/PublicWorkforce.lean) |
| [공익법인의 설립ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289905&efYd=20260922) | 2026-09-22 | [21](KoreanLaw/Source/PublicInterestCorporations.lean) | 1 | [6](KoreanLaw/PublicInterestCorporations.lean) |
| [국가안전보장회의법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=149822&efYd=20140110) | 2014-01-10 | [11](KoreanLaw/Source/NationalSecurityCouncil.lean) | 2 | [2](KoreanLaw/NationalSecurityCouncil.lean) |
| [지방교부세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=292781&efYd=20261216) | 2026-12-16 | [21](KoreanLaw/Source/LocalAllocationTax.lean) | 2 | [6](KoreanLaw/LocalAllocationTax.lean) |
| [국회예산정책처법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228667&efYd=20210112) | 2021-01-12 | [13](KoreanLaw/Source/AssemblyBudget.lean) | 0 | [3](KoreanLaw/AssemblyBudget.lean) |
| [국회입법조사처법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228669&efYd=20210112) | 2021-01-12 | [13](KoreanLaw/Source/LegislativeResearch.lean) | 0 | [3](KoreanLaw/LegislativeResearch.lean) |
| [중앙지방협력회의의 구성 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276343&efYd=20260102) | 2026-01-02 | [6](KoreanLaw/Source/CentralLocalCooperation.lean) | 0 | [1](KoreanLaw/CentralLocalCooperation.lean) |
| [지방공기업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291233&efYd=20261020) | 2026-10-20 | [132](KoreanLaw/Source/LocalEnterprises.lean) | 8 | [36](KoreanLaw/LocalEnterprises.lean) |
| [공휴일에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283311&efYd=20260511) | 2026-05-11 | [4](KoreanLaw/Source/PublicHolidays.lean) | 0 | [2](KoreanLaw/PublicHolidays.lean) |
| [인사청문회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289295&efYd=20260908) | 2026-09-08 | [21](KoreanLaw/Source/Hearings.lean) | 0 | [5](KoreanLaw/Hearings.lean) |
| [국가정보원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290761&efYd=20261002) | 2026-10-02 | [24](KoreanLaw/Source/IntelligenceService.lean) | 0 | [10](KoreanLaw/IntelligenceService.lean) |
| [대통령직 인수에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195072&efYd=20170726) | 2017-07-26 | [16](KoreanLaw/Source/PresidentialTransition.lean) | 0 | [4](KoreanLaw/PresidentialTransition.lean) |
| [대통령기록물 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285887&efYd=20261120) | 2026-11-20 | [33](KoreanLaw/Source/PresidentialRecords.lean) | 1 | [8](KoreanLaw/PresidentialRecords.lean) |
| [대통령 등의 경호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290151&efYd=20261002) | 2026-10-02 | [22](KoreanLaw/Source/PresidentialSecurity.lean) | 0 | [10](KoreanLaw/PresidentialSecurity.lean) |
| [국회의원의 보좌직원과 수당 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238915&efYd=20220405) | 2022-04-05 | [15](KoreanLaw/Source/AssemblyAssistants.lean) | 0 | [4](KoreanLaw/AssemblyAssistants.lean) |
| [국회기록원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279751&efYd=20260112) | 2026-01-12 | [12](KoreanLaw/Source/AssemblyArchives.lean) | 0 | [3](KoreanLaw/AssemblyArchives.lean) |
| [국회미래연구원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=199561&efYd=20180313) | 2018-03-13 | [31](KoreanLaw/Source/AssemblyFuture.lean) | 0 | [10](KoreanLaw/AssemblyFuture.lean) |
| [국민경제자문회의법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276081&efYd=20260102) | 2026-01-02 | [9](KoreanLaw/Source/EconomicAdvisory.lean) | 1 | [2](KoreanLaw/EconomicAdvisory.lean) |
| [국가과학기술자문회의법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265809&efYd=20250423) | 2025-04-23 | [11](KoreanLaw/Source/ScienceAdvisory.lean) | 0 | [4](KoreanLaw/ScienceAdvisory.lean) |
| [국가장법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195068&efYd=20170726) | 2017-07-26 | [6](KoreanLaw/Source/StateFunerals.lean) | 0 | [3](KoreanLaw/StateFunerals.lean) |
| [국군조직법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=114744&efYd=20111015) | 2011-10-15 | [17](KoreanLaw/Source/ArmedForces.lean) | 1 | [6](KoreanLaw/ArmedForces.lean) |
| [국립외교원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=213519&efYd=20200730) | 2020-07-30 | [11](KoreanLaw/Source/DiplomaticAcademy.lean) | 0 | [3](KoreanLaw/DiplomaticAcademy.lean) |
| [군무원인사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290765&efYd=20261002) | 2026-10-02 | [51](KoreanLaw/Source/MilitaryCivilService.lean) | 1 | [18](KoreanLaw/MilitaryCivilService.lean) |
| [대한민국 재외공관 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286105&efYd=20261120) | 2026-11-20 | [9](KoreanLaw/Source/DiplomaticMissions.lean) | 0 | [2](KoreanLaw/DiplomaticMissions.lean) |
| [상훈법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279617&efYd=20260512) | 2026-05-12 | [50](KoreanLaw/Source/Honors.lean) | 4 | [5](KoreanLaw/Honors.lean) |
| [우주항공청의 설치 및 운영에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285141&efYd=20260701) | 2026-07-01 | [24](KoreanLaw/Source/AerospaceAgency.lean) | 0 | [11](KoreanLaw/AerospaceAgency.lean) |
| [전직대통령 예우에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=192458&efYd=20170922) | 2017-09-22 | [12](KoreanLaw/Source/FormerPresidents.lean) | 1 | [4](KoreanLaw/FormerPresidents.lean) |
| [지방공무원 교육훈련법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=236001&efYd=20220113) | 2022-01-13 | [23](KoreanLaw/Source/LocalOfficialTraining.lean) | 0 | [4](KoreanLaw/LocalOfficialTraining.lean) |
| [국경일에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=165523&efYd=20141230) | 2014-12-30 | [3](KoreanLaw/Source/NationalDays.lean) | 1 | [1](KoreanLaw/NationalDays.lean) |
| [정치자금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285595&efYd=20260701) | 2026-07-01 | [68](KoreanLaw/Source/PoliticalFunds.lean) | 0 | [35](KoreanLaw/PoliticalFunds.lean) |
| [국회도서관법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279757&efYd=20260112) | 2026-01-12 | [15](KoreanLaw/Source/AssemblyLibrary.lean) | 0 | [3](KoreanLaw/AssemblyLibrary.lean) |
| [서울특별시 행정특례에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228553&efYd=20220113) | 2022-01-13 | [5](KoreanLaw/Source/SeoulAdministration.lean) | 1 | [1](KoreanLaw/SeoulAdministration.lean) |
| [우편법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285143&efYd=20260331) | 2026-03-31 | [76](KoreanLaw/Source/PostalServices.lean) | 6 | [22](KoreanLaw/PostalServices.lean) |
| [공공외교법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249267&efYd=20230629) | 2023-06-29 | [14](KoreanLaw/Source/PublicDiplomacy.lean) | 0 | [6](KoreanLaw/PublicDiplomacy.lean) |
| [국가채권 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276075&efYd=20260102) | 2026-01-02 | [44](KoreanLaw/Source/GovernmentClaims.lean) | 4 | [8](KoreanLaw/GovernmentClaims.lean) |
| [국제기구 분담금 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276261&efYd=20260102) | 2026-01-02 | [6](KoreanLaw/Source/OrganizationDues.lean) | 0 | [3](KoreanLaw/OrganizationDues.lean) |
| [국제연합 평화유지활동 참여에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=237883&efYd=20220622) | 2022-06-22 | [18](KoreanLaw/Source/Peacekeeping.lean) | 0 | [6](KoreanLaw/Peacekeeping.lean) |
| [기부금품의 모집ㆍ사용 및 기부문화 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260853&efYd=20240731) | 2024-07-31 | [21](KoreanLaw/Source/Donations.lean) | 0 | [12](KoreanLaw/Donations.lean) |
| [남북관계 발전에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258011&efYd=20240710) | 2024-07-10 | [27](KoreanLaw/Source/InterKoreanRelations.lean) | 0 | [7](KoreanLaw/InterKoreanRelations.lean) |
| [남북교류협력에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276269&efYd=20260102) | 2026-01-02 | [38](KoreanLaw/Source/InterKoreanExchange.lean) | 1 | [16](KoreanLaw/InterKoreanExchange.lean) |
| [농어업ㆍ농어촌특별위원회 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277059&efYd=20260102) | 2026-01-02 | [13](KoreanLaw/Source/RuralCommission.lean) | 0 | [6](KoreanLaw/RuralCommission.lean) |
| [물품관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276107&efYd=20260102) | 2026-01-02 | [51](KoreanLaw/Source/GovernmentSupplies.lean) | 2 | [3](KoreanLaw/GovernmentSupplies.lean) |
| [물품목록정보의 관리 및 이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276109&efYd=20260102) | 2026-01-02 | [22](KoreanLaw/Source/SupplyCatalog.lean) | 3 | [2](KoreanLaw/SupplyCatalog.lean) |
| [배타적 경제수역 및 대륙붕에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=192412&efYd=20170321) | 2017-03-21 | [5](KoreanLaw/Source/EconomicWaters.lean) | 0 | [2](KoreanLaw/EconomicWaters.lean) |
| [본인서명사실 확인 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257213&efYd=20241227) | 2024-12-27 | [16](KoreanLaw/Source/SignatureConfirmation.lean) | 0 | [7](KoreanLaw/SignatureConfirmation.lean) |
| [비영리민간단체 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=241935&efYd=20230427) | 2023-04-27 | [15](KoreanLaw/Source/NonprofitGroups.lean) | 0 | [3](KoreanLaw/NonprofitGroups.lean) |
| [영해 및 접속수역법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=202628&efYd=20180614) | 2018-06-14 | [11](KoreanLaw/Source/TerritorialSea.lean) | 0 | [2](KoreanLaw/TerritorialSea.lean) |
| [재외국민등록법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248495&efYd=20230605) | 2023-06-05 | [14](KoreanLaw/Source/OverseasRegistration.lean) | 0 | [5](KoreanLaw/OverseasRegistration.lean) |
| [정부기관 및 공공법인 등의 광고시행에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=232185&efYd=20211119) | 2021-11-19 | [16](KoreanLaw/Source/GovernmentAds.lean) | 0 | [3](KoreanLaw/GovernmentAds.lean) |
| [정부기업예산법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276143&efYd=20260102) | 2026-01-02 | [22](KoreanLaw/Source/GovernmentEnterpriseBudget.lean) | 0 | [2](KoreanLaw/GovernmentEnterpriseBudget.lean) |
| [정부대표 및 특별사절의 임명과 권한에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276265&efYd=20251001) | 2025-10-01 | [12](KoreanLaw/Source/SpecialEnvoys.lean) | 0 | [1](KoreanLaw/SpecialEnvoys.lean) |
| [정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277287&efYd=20260102) | 2026-01-02 | [39](KoreanLaw/Source/SponsoredInstitutes.lean) | 0 | [14](KoreanLaw/SponsoredInstitutes.lean) |
| [책임운영기관의 설치ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276367&efYd=20260102) | 2026-01-02 | [57](KoreanLaw/Source/ExecutiveAgencies.lean) | 3 | [9](KoreanLaw/ExecutiveAgencies.lean) |
| [회계관계직원 등의 책임에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276163&efYd=20260102) | 2026-01-02 | [9](KoreanLaw/Source/AccountingLiability.lean) | 0 | [4](KoreanLaw/AccountingLiability.lean) |
| [지방자치단체출연 연구원의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291243&efYd=20261020) | 2026-10-20 | [27](KoreanLaw/Source/LocalResearch.lean) | 0 | [8](KoreanLaw/LocalResearch.lean) |
| [재외공관 공증법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248493&efYd=20230605) | 2023-06-05 | [37](KoreanLaw/Source/ConsularNotarization.lean) | 2 | [8](KoreanLaw/ConsularNotarization.lean) |
| [국방ㆍ군사시설이전 특별회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=199083&efYd=20180301) | 2018-03-01 | [10](KoreanLaw/Source/DefenseAccount.lean) | 0 | [2](KoreanLaw/DefenseAccount.lean) |
| [군 책임운영기관의 지정ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276299&efYd=20260102) | 2026-01-02 | [33](KoreanLaw/Source/MilitaryAgencies.lean) | 0 | [5](KoreanLaw/MilitaryAgencies.lean) |
| [개성공업지구 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285373&efYd=20261208) | 2026-12-08 | [29](KoreanLaw/Source/Kaesong.lean) | 1 | [3](KoreanLaw/Kaesong.lean) |
| [공직선거법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285629&efYd=20261023) | 2026-10-23 | [375](KoreanLaw/Source/PublicElections.lean) | 25 | [164](KoreanLaw/PublicElections.lean) |
| [국가정보원직원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285365&efYd=20261008) | 2026-10-08 | [35](KoreanLaw/Source/IntelligenceStaff.lean) | 1 | [8](KoreanLaw/IntelligenceStaff.lean) |
| [국민투표법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288595&efYd=20261002) | 2026-10-02 | [119](KoreanLaw/Source/Referendum.lean) | 0 | [52](KoreanLaw/Referendum.lean) |
| [남북협력기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276271&efYd=20260102) | 2026-01-02 | [16](KoreanLaw/Source/InterKoreanFund.lean) | 1 | [3](KoreanLaw/InterKoreanFund.lean) |
| [대한민국국기법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=150692&efYd=20140128) | 2014-01-28 | [12](KoreanLaw/Source/NationalFlag.lean) | 0 | [2](KoreanLaw/NationalFlag.lean) |
| [대한민국재향경찰회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286095&efYd=20261120) | 2026-11-20 | [19](KoreanLaw/Source/RetiredPolice.lean) | 2 | [6](KoreanLaw/RetiredPolice.lean) |
| [대한민국재향교정동우회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=142443&efYd=20130730) | 2013-07-30 | [16](KoreanLaw/Source/RetiredCorrections.lean) | 0 | [6](KoreanLaw/RetiredCorrections.lean) |
| [대한민국재향소방동우회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195268&efYd=20170726) | 2017-07-26 | [16](KoreanLaw/Source/RetiredFirefighters.lean) | 0 | [5](KoreanLaw/RetiredFirefighters.lean) |
| [대한민국헌정회 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=203812&efYd=20180612) | 2018-06-12 | [9](KoreanLaw/Source/FormerLawmakers.lean) | 0 | [4](KoreanLaw/FormerLawmakers.lean) |
| [민주평화통일자문회의법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249365&efYd=20230328) | 2023-03-28 | [35](KoreanLaw/Source/PeaceCouncil.lean) | 2 | [10](KoreanLaw/PeaceCouncil.lean) |
| [바르게살기운동조직 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195078&efYd=20170726) | 2017-07-26 | [9](KoreanLaw/Source/RightLiving.lean) | 1 | [2](KoreanLaw/RightLiving.lean) |
| [별정우체국법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285479&efYd=20261022) | 2026-10-22 | [84](KoreanLaw/Source/SpecialPostOffices.lean) | 2 | [31](KoreanLaw/SpecialPostOffices.lean) |
| [새마을운동조직 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=212141&efYd=20191210) | 2019-12-10 | [12](KoreanLaw/Source/Saemaul.lean) | 1 | [4](KoreanLaw/Saemaul.lean) |
| [세계선거기관협의회 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=150464&efYd=20140121) | 2014-01-21 | [10](KoreanLaw/Source/ElectionBodies.lean) | 0 | [1](KoreanLaw/ElectionBodies.lean) |
| [연호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=149585&efYd=20140107) | 2014-01-07 | [1](KoreanLaw/Source/CalendarEra.lean) | 0 | [1](KoreanLaw/CalendarEra.lean) |
| [외무공무원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288687&efYd=20260811) | 2026-08-11 | [40](KoreanLaw/Source/Diplomats.lean) | 0 | [8](KoreanLaw/Diplomats.lean) |
| [우정사업 운영에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285885&efYd=20261120) | 2026-11-20 | [45](KoreanLaw/Source/PostalManagement.lean) | 1 | [8](KoreanLaw/PostalManagement.lean) |
| [우체국창구업무의 위탁에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195378&efYd=20170726) | 2017-07-26 | [17](KoreanLaw/Source/PostalAgencies.lean) | 0 | [3](KoreanLaw/PostalAgencies.lean) |
| [원자력안전위원회의 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265971&efYd=20251023) | 2025-10-23 | [21](KoreanLaw/Source/NuclearCommission.lean) | 0 | [9](KoreanLaw/NuclearCommission.lean) |
| [의무경찰대 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230431&efYd=20210323) | 2021-03-23 | [16](KoreanLaw/Source/AuxiliaryPolice.lean) | 1 | [4](KoreanLaw/AuxiliaryPolice.lean) |
| [의무소방대설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=193447&efYd=20171019) | 2017-10-19 | [13](KoreanLaw/Source/AuxiliaryFirefighters.lean) | 0 | [5](KoreanLaw/AuxiliaryFirefighters.lean) |
| [의용소방대 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291143&efYd=20261013) | 2026-10-13 | [24](KoreanLaw/Source/VolunteerFirefighters.lean) | 0 | [7](KoreanLaw/VolunteerFirefighters.lean) |
| [이북5도 등에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251461&efYd=20230611) | 2023-06-11 | [8](KoreanLaw/Source/NorthernProvinces.lean) | 0 | [3](KoreanLaw/NorthernProvinces.lean) |
| [재외공관 수입금 등 직접사용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=136666&efYd=20130323) | 2013-03-23 | [3](KoreanLaw/Source/MissionRevenue.lean) | 0 | [1](KoreanLaw/MissionRevenue.lean) |
| [재외공관용 재산의 취득ㆍ관리 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=150369&efYd=20140422) | 2014-04-22 | [8](KoreanLaw/Source/MissionProperty.lean) | 0 | [1](KoreanLaw/MissionProperty.lean) |
| [지방자치단체 출자ㆍ출연 기관의 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291239&efYd=20261020) | 2026-10-20 | [45](KoreanLaw/Source/LocalInvestedBodies.lean) | 0 | [18](KoreanLaw/LocalInvestedBodies.lean) |
| [지방자치단체에 두는 국가공무원의 정원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284103&efYd=20260701) | 2026-07-01 | [3](KoreanLaw/Source/LocalStaffQuota.lean) | 0 | [2](KoreanLaw/LocalStaffQuota.lean) |
| [지방행정동우회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=216201&efYd=20200331) | 2020-03-31 | [15](KoreanLaw/Source/LocalOfficers.lean) | 0 | [5](KoreanLaw/LocalOfficers.lean) |
| [표준시에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=113175&efYd=20110519) | 2011-05-19 | [1](KoreanLaw/Source/StandardTime.lean) | 0 | [1](KoreanLaw/StandardTime.lean) |
| [한ㆍ아프리카재단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268563&efYd=20250121) | 2025-01-21 | [26](KoreanLaw/Source/AfricaFoundation.lean) | 0 | [8](KoreanLaw/AfricaFoundation.lean) |
| [한국국제교류재단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268531&efYd=20250121) | 2025-01-21 | [28](KoreanLaw/Source/KoreaFoundation.lean) | 1 | [8](KoreanLaw/KoreaFoundation.lean) |
| [한국국제협력단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=216179&efYd=20201001) | 2020-10-01 | [35](KoreanLaw/Source/Koica.lean) | 8 | [8](KoreanLaw/Koica.lean) |
| [한국자유총연맹 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195118&efYd=20170726) | 2017-07-26 | [6](KoreanLaw/Source/FreedomFederation.lean) | 0 | [2](KoreanLaw/FreedomFederation.lean) |
| [한국지방행정연구원 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195120&efYd=20170726) | 2017-07-26 | [11](KoreanLaw/Source/LocalAdministrationInstitute.lean) | 1 | [2](KoreanLaw/LocalAdministrationInstitute.lean) |
| [해외긴급구호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258031&efYd=20240710) | 2024-07-10 | [19](KoreanLaw/Source/OverseasRelief.lean) | 0 | [6](KoreanLaw/OverseasRelief.lean) |

</details>

<details>
<summary>사법·치안</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [경찰관 직무집행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282479&efYd=20260707) | 2026-07-07 | [27](KoreanLaw/Source/PoliceDuties.lean) | 1 | [10](KoreanLaw/PoliceDuties.lean) |
| [국가경찰과 자치경찰의 조직 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290137&efYd=20261002) | 2026-10-02 | [36](KoreanLaw/Source/PoliceOrganization.lean) | 1 | [11](KoreanLaw/PoliceOrganization.lean) |
| [경범죄 처벌법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290135&efYd=20261002) | 2026-10-02 | [10](KoreanLaw/Source/MinorOffenses.lean) | 0 | [5](KoreanLaw/MinorOffenses.lean) |
| [계엄법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=272873&efYd=20250722) | 2025-07-22 | [22](KoreanLaw/Source/MartialLaw.lean) | 0 | [5](KoreanLaw/MartialLaw.lean) |
| [집회 및 시위에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290129&efYd=20261002) | 2026-10-02 | [26](KoreanLaw/Source/Assembly.lean) | 0 | [14](KoreanLaw/Assembly.lean) |
| [통신비밀보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290003&efYd=20261002) | 2026-10-02 | [32](KoreanLaw/Source/CommunicationsPrivacy.lean) | 0 | [13](KoreanLaw/CommunicationsPrivacy.lean) |
| [인신보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=198482&efYd=20171031) | 2017-10-31 | [21](KoreanLaw/Source/HabeasCorpus.lean) | 0 | [6](KoreanLaw/HabeasCorpus.lean) |
| [국민의 형사재판 참여에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290679&efYd=20261002) | 2026-10-02 | [60](KoreanLaw/Source/JuryTrial.lean) | 0 | [22](KoreanLaw/JuryTrial.lean) |
| [즉결심판에 관한 절차법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290641&efYd=20261002) | 2026-10-02 | [21](KoreanLaw/Source/SummaryTrials.lean) | 0 | [3](KoreanLaw/SummaryTrials.lean) |
| [소년법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288611&efYd=20261002) | 2026-10-02 | [79](KoreanLaw/Source/Juveniles.lean) | 0 | [18](KoreanLaw/Juveniles.lean) |
| [범죄피해자 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290793&efYd=20261002) | 2026-10-02 | [55](KoreanLaw/Source/CrimeVictims.lean) | 0 | [21](KoreanLaw/CrimeVictims.lean) |
| [특정범죄신고자 등 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290723&efYd=20261002) | 2026-10-02 | [18](KoreanLaw/Source/CrimeReporters.lean) | 0 | [5](KoreanLaw/CrimeReporters.lean) |
| [사면법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290715&efYd=20261002) | 2026-10-02 | [28](KoreanLaw/Source/Pardons.lean) | 0 | [5](KoreanLaw/Pardons.lean) |
| [범죄인 인도법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290701&efYd=20261002) | 2026-10-02 | [58](KoreanLaw/Source/Extradition.lean) | 0 | [11](KoreanLaw/Extradition.lean) |
| [국제형사사법 공조법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290687&efYd=20261002) | 2026-10-02 | [40](KoreanLaw/Source/CriminalAssistance.lean) | 0 | [4](KoreanLaw/CriminalAssistance.lean) |
| [국제민사사법공조법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=136693&efYd=20130323) | 2013-03-23 | [17](KoreanLaw/Source/CivilAssistance.lean) | 0 | [7](KoreanLaw/CivilAssistance.lean) |
| [국가를 당사자로 하는 소송에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290675&efYd=20261002) | 2026-10-02 | [15](KoreanLaw/Source/StateLitigation.lean) | 1 | [3](KoreanLaw/StateLitigation.lean) |
| [민사소송 등에서의 전자문서 이용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253321&efYd=20250203) | 2025-02-03 | [17](KoreanLaw/Source/ElectronicCivilProcedure.lean) | 0 | [5](KoreanLaw/ElectronicCivilProcedure.lean) |
| [형사사법절차에서의 전자문서 이용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288629&efYd=20261002) | 2026-10-02 | [22](KoreanLaw/Source/ElectronicCriminalProcedure.lean) | 0 | [5](KoreanLaw/ElectronicCriminalProcedure.lean) |
| [변호사시험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246573&efYd=20221227) | 2022-12-27 | [22](KoreanLaw/Source/BarExam.lean) | 0 | [8](KoreanLaw/BarExam.lean) |
| [변호사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290789&efYd=20261002) | 2026-10-02 | [177](KoreanLaw/Source/Attorneys.lean) | 6 | [57](KoreanLaw/Attorneys.lean) |
| [법무사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290115&efYd=20261002) | 2026-10-02 | [99](KoreanLaw/Source/JudicialScriveners.lean) | 1 | [30](KoreanLaw/JudicialScriveners.lean) |
| [공증인법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290661&efYd=20261002) | 2026-10-02 | [141](KoreanLaw/Source/Notaries.lean) | 1 | [30](KoreanLaw/Notaries.lean) |
| [고위공직자범죄수사처 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290231&efYd=20261002) | 2026-10-02 | [52](KoreanLaw/Source/CorruptionInvestigation.lean) | 1 | [15](KoreanLaw/CorruptionInvestigation.lean) |
| [보호관찰 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290705&efYd=20261002) | 2026-10-02 | [114](KoreanLaw/Source/Probation.lean) | 1 | [27](KoreanLaw/Probation.lean) |
| [범죄수익은닉의 규제 및 처벌 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238751&efYd=20220104) | 2022-01-04 | [17](KoreanLaw/Source/CriminalProceeds.lean) | 0 | [6](KoreanLaw/CriminalProceeds.lean) |
| [특정경제범죄 가중처벌 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=199773&efYd=20180320) | 2018-03-20 | [14](KoreanLaw/Source/EconomicCrimes.lean) | 1 | [11](KoreanLaw/EconomicCrimes.lean) |
| [특정범죄 가중처벌 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270397&efYd=20250702) | 2025-07-02 | [31](KoreanLaw/Source/AggravatedCrimes.lean) | 4 | [23](KoreanLaw/AggravatedCrimes.lean) |
| [폭력행위 등 처벌에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290181&efYd=20261002) | 2026-10-02 | [10](KoreanLaw/Source/ViolentActs.lean) | 0 | [6](KoreanLaw/ViolentActs.lean) |
| [소송촉진 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286417&efYd=20260602) | 2026-06-02 | [43](KoreanLaw/Source/LitigationExpedition.lean) | 18 | [7](KoreanLaw/LitigationExpedition.lean) |
| [검사징계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290005&efYd=20261002) | 2026-10-02 | [31](KoreanLaw/Source/ProsecutorDiscipline.lean) | 1 | [7](KoreanLaw/ProsecutorDiscipline.lean) |
| [공소청법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290007&efYd=20261002) | 2026-10-02 | [60](KoreanLaw/Source/ProsecutionService.lean) | 0 | [16](KoreanLaw/ProsecutionService.lean) |
| [민사소송 등 인지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258671&efYd=20250301) | 2025-03-01 | [16](KoreanLaw/Source/CivilFilingFees.lean) | 0 | [4](KoreanLaw/CivilFilingFees.lean) |
| [민사소송비용법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=130808&efYd=20131219) | 2013-12-19 | [14](KoreanLaw/Source/CivilCosts.lean) | 0 | [1](KoreanLaw/CivilCosts.lean) |
| [소액사건심판법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249281&efYd=20230328) | 2023-03-28 | [25](KoreanLaw/Source/SmallClaims.lean) | 4 | [4](KoreanLaw/SmallClaims.lean) |
| [증권관련 집단소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=140592&efYd=20130829) | 2013-08-29 | [63](KoreanLaw/Source/SecuritiesClassActions.lean) | 0 | [12](KoreanLaw/SecuritiesClassActions.lean) |
| [집행관법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290633&efYd=20261002) | 2026-10-02 | [27](KoreanLaw/Source/EnforcementOfficers.lean) | 0 | [5](KoreanLaw/EnforcementOfficers.lean) |
| [형사보상 및 명예회복에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290625&efYd=20261002) | 2026-10-02 | [36](KoreanLaw/Source/CriminalCompensation.lean) | 0 | [16](KoreanLaw/CriminalCompensation.lean) |
| [형사소송비용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=122990&efYd=20120210) | 2012-02-10 | [14](KoreanLaw/Source/CriminalCosts.lean) | 0 | [2](KoreanLaw/CriminalCosts.lean) |
| [형의 실효 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290623&efYd=20261002) | 2026-10-02 | [14](KoreanLaw/Source/CriminalRecords.lean) | 1 | [7](KoreanLaw/CriminalRecords.lean) |
| [도로교통법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286419&efYd=20261203) | 2026-12-03 | [215](KoreanLaw/Source/RoadTraffic.lean) | 22 | [79](KoreanLaw/RoadTraffic.lean) |
| [경비업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268091&efYd=20260108) | 2026-01-08 | [45](KoreanLaw/Source/PrivateSecurity.lean) | 0 | [19](KoreanLaw/PrivateSecurity.lean) |
| [경찰공무원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268093&efYd=20250107) | 2025-01-07 | [39](KoreanLaw/Source/PoliceOfficials.lean) | 0 | [15](KoreanLaw/PoliceOfficials.lean) |
| [중대범죄수사청 조직 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290127&efYd=20261002) | 2026-10-02 | [51](KoreanLaw/Source/SeriousCrimeOffice.lean) | 0 | [18](KoreanLaw/SeriousCrimeOffice.lean) |
| [특별검사의 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290177&efYd=20261002) | 2026-10-02 | [26](KoreanLaw/Source/SpecialCounsel.lean) | 0 | [14](KoreanLaw/SpecialCounsel.lean) |
| [특정강력범죄의 처벌에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290179&efYd=20261002) | 2026-10-02 | [14](KoreanLaw/Source/ViolentOffenses.lean) | 0 | [5](KoreanLaw/ViolentOffenses.lean) |
| [특정중대범죄 피의자 등 신상정보 공개에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290141&efYd=20261002) | 2026-10-02 | [9](KoreanLaw/Source/SuspectDisclosure.lean) | 0 | [6](KoreanLaw/SuspectDisclosure.lean) |
| [벌금 미납자의 사회봉사 집행에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290699&efYd=20261002) | 2026-10-02 | [17](KoreanLaw/Source/UnpaidFines.lean) | 0 | [10](KoreanLaw/UnpaidFines.lean) |
| [보호소년 등의 처우에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290709&efYd=20261002) | 2026-10-02 | [70](KoreanLaw/Source/JuvenileTreatment.lean) | 1 | [11](KoreanLaw/JuvenileTreatment.lean) |
| [치료감호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290727&efYd=20261002) | 2026-10-02 | [72](KoreanLaw/Source/MedicalTreatmentCustody.lean) | 0 | [20](KoreanLaw/MedicalTreatmentCustody.lean) |
| [상고심절차에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=97050&efYd=20091102) | 2009-11-02 | [7](KoreanLaw/Source/AppealsToSupremeCourt.lean) | 0 | [2](KoreanLaw/AppealsToSupremeCourt.lean) |
| [형사사법절차 전자화 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290187&efYd=20261002) | 2026-10-02 | [17](KoreanLaw/Source/CriminalJusticeIT.lean) | 0 | [5](KoreanLaw/CriminalJusticeIT.lean) |
| [원격영상재판에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=103861&efYd=20100324) | 2010-03-24 | [8](KoreanLaw/Source/VideoTrials.lean) | 0 | [3](KoreanLaw/VideoTrials.lean) |
| [자율방범대 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273319&efYd=20260215) | 2026-02-15 | [20](KoreanLaw/Source/VolunteerPatrol.lean) | 0 | [6](KoreanLaw/VolunteerPatrol.lean) |
| [청원경찰법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=245297&efYd=20221115) | 2022-11-15 | [23](KoreanLaw/Source/PetitionPolice.lean) | 2 | [9](KoreanLaw/PetitionPolice.lean) |
| [해양경찰법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290627&efYd=20261002) | 2026-10-02 | [22](KoreanLaw/Source/CoastGuard.lean) | 0 | [9](KoreanLaw/CoastGuard.lean) |
| [해양경비법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270845&efYd=20251023) | 2025-10-23 | [27](KoreanLaw/Source/MaritimePolicing.lean) | 2 | [13](KoreanLaw/MaritimePolicing.lean) |
| [경찰직무 응원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224457&efYd=20210101) | 2021-01-01 | [9](KoreanLaw/Source/PoliceAssistance.lean) | 0 | [1](KoreanLaw/PoliceAssistance.lean) |
| [경찰제복 및 경찰장비의 규제에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224455&efYd=20210101) | 2021-01-01 | [14](KoreanLaw/Source/PoliceUniforms.lean) | 0 | [7](KoreanLaw/PoliceUniforms.lean) |
| [공무원범죄에 관한 몰수 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290743&efYd=20261002) | 2026-10-02 | [55](KoreanLaw/Source/OfficialConfiscation.lean) | 0 | [6](KoreanLaw/OfficialConfiscation.lean) |
| [국가보안법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288591&efYd=20261002) | 2026-10-02 | [25](KoreanLaw/Source/NationalSecurity.lean) | 0 | [15](KoreanLaw/NationalSecurity.lean) |
| [국민보호와 공공안전을 위한 테러방지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253319&efYd=20240209) | 2024-02-09 | [19](KoreanLaw/Source/Counterterrorism.lean) | 0 | [6](KoreanLaw/Counterterrorism.lean) |
| [군형법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=235555&efYd=20220701) | 2022-07-01 | [117](KoreanLaw/Source/MilitaryCrimes.lean) | 2 | [85](KoreanLaw/MilitaryCrimes.lean) |
| [군사기밀 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290123&efYd=20261002) | 2026-10-02 | [25](KoreanLaw/Source/MilitarySecrets.lean) | 0 | [12](KoreanLaw/MilitarySecrets.lean) |
| [군사경찰의 직무수행에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290767&efYd=20261002) | 2026-10-02 | [21](KoreanLaw/Source/MilitaryPolice.lean) | 1 | [6](KoreanLaw/MilitaryPolice.lean) |
| [전자장치 부착 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290643&efYd=20261002) | 2026-10-02 | [62](KoreanLaw/Source/ElectronicMonitoring.lean) | 0 | [27](KoreanLaw/ElectronicMonitoring.lean) |
| [화염병 사용 등의 처벌에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=211799&efYd=20191203) | 2019-12-03 | [4](KoreanLaw/Source/IncendiaryBottles.lean) | 0 | [3](KoreanLaw/IncendiaryBottles.lean) |
| [보안관찰법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=213847&efYd=20200805) | 2020-08-05 | [27](KoreanLaw/Source/SecuritySurveillance.lean) | 0 | [9](KoreanLaw/SecuritySurveillance.lean) |
| [성매매알선 등 행위의 처벌에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290119&efYd=20261002) | 2026-10-02 | [28](KoreanLaw/Source/SexTrade.lean) | 0 | [11](KoreanLaw/SexTrade.lean) |
| [성폭력범죄자의 성충동 약물치료에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290711&efYd=20261002) | 2026-10-02 | [38](KoreanLaw/Source/MedicalTreatmentForOffenders.lean) | 0 | [15](KoreanLaw/MedicalTreatmentForOffenders.lean) |
| [총포ㆍ도검ㆍ화약류 등의 안전관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268135&efYd=20260108) | 2026-01-08 | [89](KoreanLaw/Source/Firearms.lean) | 0 | [35](KoreanLaw/Firearms.lean) |
| [부정청탁 및 금품등 수수의 금지에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268655&efYd=20250121) | 2025-01-21 | [26](KoreanLaw/Source/ImproperSolicitation.lean) | 0 | [15](KoreanLaw/ImproperSolicitation.lean) |
| [국제형사재판소 관할 범죄의 처벌 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=112303&efYd=20110412) | 2011-04-12 | [20](KoreanLaw/Source/InternationalCrimes.lean) | 0 | [11](KoreanLaw/InternationalCrimes.lean) |
| [국제수형자이송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290685&efYd=20261002) | 2026-10-02 | [34](KoreanLaw/Source/PrisonerTransfer.lean) | 6 | [4](KoreanLaw/PrisonerTransfer.lean) |
| [국제상거래에 있어서 외국공무원에 대한 뇌물방지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=235999&efYd=20220109) | 2022-01-09 | [6](KoreanLaw/Source/ForeignBribery.lean) | 0 | [4](KoreanLaw/ForeignBribery.lean) |
| [디엔에이신원확인정보의 이용 및 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290697&efYd=20261002) | 2026-10-02 | [18](KoreanLaw/Source/ForensicDNA.lean) | 0 | [8](KoreanLaw/ForensicDNA.lean) |
| [마약류 불법거래 방지에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290791&efYd=20261002) | 2026-10-02 | [78](KoreanLaw/Source/NarcoticsTrafficking.lean) | 0 | [15](KoreanLaw/NarcoticsTrafficking.lean) |
| [부패재산의 몰수 및 회복에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285909&efYd=20261113) | 2026-11-13 | [22](KoreanLaw/Source/CorruptionAssets.lean) | 0 | [4](KoreanLaw/CorruptionAssets.lean) |
| [불법정치자금 등의 몰수에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290779&efYd=20261002) | 2026-10-02 | [51](KoreanLaw/Source/IllegalPoliticalFunds.lean) | 0 | [4](KoreanLaw/IllegalPoliticalFunds.lean) |
| [사행행위 등 규제 및 처벌 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257335&efYd=20241227) | 2024-12-27 | [33](KoreanLaw/Source/SpeculativeActs.lean) | 3 | [12](KoreanLaw/SpeculativeActs.lean) |
| [사행산업통합감독위원회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286445&efYd=20260602) | 2026-06-02 | [31](KoreanLaw/Source/GamblingCommission.lean) | 0 | [15](KoreanLaw/GamblingCommission.lean) |
| [민영교도소 등의 설치ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276277&efYd=20260102) | 2026-01-02 | [44](KoreanLaw/Source/PrivatePrisons.lean) | 0 | [15](KoreanLaw/PrivatePrisons.lean) |
| [법인의 등기사항 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265341&efYd=20250131) | 2025-01-31 | [5](KoreanLaw/Source/CorporateRegistration.lean) | 0 | [1](KoreanLaw/CorporateRegistration.lean) |
| [밀항단속법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=214319&efYd=20200519) | 2020-05-19 | [10](KoreanLaw/Source/Stowaways.lean) | 2 | [4](KoreanLaw/Stowaways.lean) |
| [법관의 보수에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=121952&efYd=20120418) | 2012-04-18 | [6](KoreanLaw/Source/JudgePay.lean) | 1 | [1](KoreanLaw/JudgePay.lean) |
| [군복 및 군용장구의 단속에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=272903&efYd=20250722) | 2025-07-22 | [15](KoreanLaw/Source/MilitaryUniforms.lean) | 1 | [6](KoreanLaw/MilitaryUniforms.lean) |
| [공익법무관에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290653&efYd=20261002) | 2026-10-02 | [21](KoreanLaw/Source/PublicAdvocates.lean) | 0 | [6](KoreanLaw/PublicAdvocates.lean) |
| [교도작업의 운영 및 특별회계에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=138747&efYd=20130405) | 2013-04-05 | [13](KoreanLaw/Source/PrisonWork.lean) | 0 | [2](KoreanLaw/PrisonWork.lean) |
| [군법무관 임용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=121956&efYd=20120117) | 2012-01-17 | [7](KoreanLaw/Source/MilitaryLawyers.lean) | 0 | [4](KoreanLaw/MilitaryLawyers.lean) |
| [풍속영업의 규제에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224541&efYd=20210101) | 2021-01-01 | [14](KoreanLaw/Source/PublicMorals.lean) | 6 | [4](KoreanLaw/PublicMorals.lean) |
| [각급 법원 판사 정원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268137&efYd=20250107) | 2025-01-07 | [2](KoreanLaw/Source/JudicialQuota.lean) | 1 | [1](KoreanLaw/JudicialQuota.lean) |
| [각급 법원의 설치와 관할구역에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284429&efYd=20260317) | 2026-03-17 | [5](KoreanLaw/Source/CourtDistricts.lean) | 0 | [1](KoreanLaw/CourtDistricts.lean) |
| [검사의 보수에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290605&efYd=20261002) | 2026-10-02 | [4](KoreanLaw/Source/ProsecutorPay.lean) | 0 | [1](KoreanLaw/ProsecutorPay.lean) |
| [검사정원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290607&efYd=20261002) | 2026-10-02 | [2](KoreanLaw/Source/ProsecutorQuota.lean) | 0 | [1](KoreanLaw/ProsecutorQuota.lean) |
| [공군 20전투비행단 이예람 중사 사망 사건 관련 군 내 성폭력 및 2차 피해 등의 진상규명을 위한 특별검사 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=242099&efYd=20220910) | 2022-09-10 | [22](KoreanLaw/Source/AirForceInquiry.lean) | 0 | [13](KoreanLaw/AirForceInquiry.lean) |
| [공중 등 협박목적 및 대량살상무기확산을 위한 자금조달행위의 금지에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268619&efYd=20260122) | 2026-01-22 | [9](KoreanLaw/Source/TerrorFinancing.lean) | 0 | [6](KoreanLaw/TerrorFinancing.lean) |
| [김건희와 명태균ㆍ건진법사 관련 국정농단 및 불법 선거 개입 사건 등 진상규명을 위한 특별검사 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290689&efYd=20261002) | 2026-10-02 | [24](KoreanLaw/Source/KimInquiry.lean) | 0 | [15](KoreanLaw/KimInquiry.lean) |
| [내란ㆍ외환ㆍ반란 범죄 등의 형사절차에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288599&efYd=20261002) | 2026-10-02 | [13](KoreanLaw/Source/InsurrectionProcedure.lean) | 0 | [3](KoreanLaw/InsurrectionProcedure.lean) |
| [드루킹의 인터넷상 불법 댓글 조작 사건과 관련된 진상규명을 위한 특별검사의 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=203628&efYd=20180529) | 2018-05-29 | [22](KoreanLaw/Source/CommentInquiry.lean) | 0 | [13](KoreanLaw/CommentInquiry.lean) |
| [몰수금품 등 처리에 관한 임시특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=205811&efYd=20181218) | 2018-12-18 | [4](KoreanLaw/Source/ConfiscatedGoods.lean) | 0 | [2](KoreanLaw/ConfiscatedGoods.lean) |
| [박근혜 정부의 최순실 등 민간인에 의한 국정농단 의혹 사건 규명을 위한 특별검사의 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246571&efYd=20221227) | 2022-12-27 | [22](KoreanLaw/Source/ChoiInquiry.lean) | 0 | [13](KoreanLaw/ChoiInquiry.lean) |
| [벌금 등 임시조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=103863&efYd=20100324) | 2010-03-24 | [5](KoreanLaw/Source/TemporaryFines.lean) | 1 | [1](KoreanLaw/TemporaryFines.lean) |
| [범죄피해자보호기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276279&efYd=20260102) | 2026-01-02 | [17](KoreanLaw/Source/VictimFund.lean) | 0 | [6](KoreanLaw/VictimFund.lean) |
| [법관징계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238919&efYd=20220705) | 2022-07-05 | [31](KoreanLaw/Source/JudgeDiscipline.lean) | 0 | [7](KoreanLaw/JudgeDiscipline.lean) |
| [법원재난에 기인한 민형사사건 임시조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=103864&efYd=20100324) | 2010-03-24 | [4](KoreanLaw/Source/CourtDisasters.lean) | 0 | [2](KoreanLaw/CourtDisasters.lean) |
| [비영리법인의 임원 처벌에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=149553&efYd=20140107) | 2014-01-07 | [1](KoreanLaw/Source/NonprofitOfficers.lean) | 0 | [1](KoreanLaw/NonprofitOfficers.lean) |
| [사법경찰관리의 직무를 수행할 자와 그 직무범위에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285377&efYd=20261208) | 2026-12-08 | [15](KoreanLaw/Source/JudicialPolice.lean) | 2 | [2](KoreanLaw/JudicialPolice.lean) |
| [상법시행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=106831&efYd=20100723) | 2010-07-23 | [61](KoreanLaw/Source/CommercialEnactment.lean) | 0 | [5](KoreanLaw/CommercialEnactment.lean) |
| [선박 및 해상구조물에 대한 위해행위의 처벌 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230155&efYd=20210316) | 2021-03-16 | [13](KoreanLaw/Source/MaritimeCrimes.lean) | 0 | [10](KoreanLaw/MaritimeCrimes.lean) |
| [순직 해병 수사 방해 및 사건 은폐 등의 진상규명을 위한 특별검사의 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290681&efYd=20261002) | 2026-10-02 | [23](KoreanLaw/Source/MarineInquiry.lean) | 0 | [15](KoreanLaw/MarineInquiry.lean) |
| [실화책임에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=93181&efYd=20090508) | 2009-05-08 | [3](KoreanLaw/Source/AccidentalFire.lean) | 0 | [1](KoreanLaw/AccidentalFire.lean) |
| [외국법자문사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289997&efYd=20261002) | 2026-10-02 | [90](KoreanLaw/Source/ForeignCounsel.lean) | 0 | [38](KoreanLaw/ForeignCounsel.lean) |
| [외국인의 서명날인에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=105295&efYd=20100520) | 2010-05-20 | [1](KoreanLaw/Source/ForeignSignatures.lean) | 0 | [1](KoreanLaw/ForeignSignatures.lean) |
| [우주손해배상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259391&efYd=20240527) | 2024-05-27 | [9](KoreanLaw/Source/SpaceDamages.lean) | 0 | [3](KoreanLaw/SpaceDamages.lean) |
| [윤석열 전 대통령 등에 의한 내란ㆍ외환 행위의 진상규명을 위한 특별검사 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290671&efYd=20261002) | 2026-10-02 | [25](KoreanLaw/Source/InsurrectionInquiry.lean) | 0 | [15](KoreanLaw/InsurrectionInquiry.lean) |
| [윤석열 정권 검찰청, 국가정보원, 감사원 등 국가기관의 조작수사ㆍ조작기소 등 의혹의 진상규명을 위한 특별검사 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291969&efYd=20261119) | 2026-11-19 | [26](KoreanLaw/Source/InvestigationInquiry.lean) | 0 | [17](KoreanLaw/InvestigationInquiry.lean) |
| [윤석열ㆍ김건희에 의한 내란ㆍ외환 및 국정농단 행위의 진상규명을 위한 특별검사 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290677&efYd=20261002) | 2026-10-02 | [28](KoreanLaw/Source/CombinedInquiry.lean) | 0 | [16](KoreanLaw/CombinedInquiry.lean) |
| [인지 첩부·첨부 및 공탁 제공에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=130810&efYd=20131219) | 2013-12-19 | [3](KoreanLaw/Source/CourtStampExceptions.lean) | 0 | [1](KoreanLaw/CourtStampExceptions.lean) |
| [정부법무공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276289&efYd=20260102) | 2026-01-02 | [36](KoreanLaw/Source/GovernmentCounsel.lean) | 0 | [8](KoreanLaw/GovernmentCounsel.lean) |
| [제9회 전국동시지방선거 투표용지 부족 사태 등 국민참정권 침해 의혹 진상규명을 위한 특별검사의 임명 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290175&efYd=20261002) | 2026-10-02 | [26](KoreanLaw/Source/BallotInquiry.lean) | 0 | [16](KoreanLaw/BallotInquiry.lean) |
| [중재산업 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=188534&efYd=20170628) | 2017-06-28 | [10](KoreanLaw/Source/ArbitrationIndustry.lean) | 0 | [3](KoreanLaw/ArbitrationIndustry.lean) |
| [채무자 회생 및 파산에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290631&efYd=20261002) | 2026-10-02 | [699](KoreanLaw/Source/Insolvency.lean) | 2 | [71](KoreanLaw/Insolvency.lean) |
| [한국법학원 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=199508&efYd=20171212) | 2017-12-12 | [7](KoreanLaw/Source/LawInstitute.lean) | 0 | [2](KoreanLaw/LawInstitute.lean) |
| [헌정질서 파괴범죄의 공소시효 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=235565&efYd=20220701) | 2022-07-01 | [4](KoreanLaw/Source/ConstitutionalCrimes.lean) | 0 | [2](KoreanLaw/ConstitutionalCrimes.lean) |
| [형의 집행 및 수용자의 처우에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280443&efYd=20261224) | 2026-12-24 | [145](KoreanLaw/Source/Corrections.lean) | 0 | [47](KoreanLaw/Corrections.lean) |

</details>

<details>
<summary>주거·재산</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [주택임대차보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276291&efYd=20260102) | 2026-01-02 | [42](KoreanLaw/Source/HousingLease.lean) | 1 | [17](KoreanLaw/HousingLease.lean) |
| [상가건물 임대차보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279651&efYd=20260512) | 2026-05-12 | [33](KoreanLaw/Source/CommercialLease.lean) | 0 | [11](KoreanLaw/CommercialLease.lean) |
| [전세사기피해자 지원 및 주거안정에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285963&efYd=20261113) | 2026-11-13 | [53](KoreanLaw/Source/RentalFraud.lean) | 0 | [31](KoreanLaw/RentalFraud.lean) |
| [장애인ㆍ고령자 등 주거약자 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=250085&efYd=20231019) | 2023-10-19 | [21](KoreanLaw/Source/HousingSupport.lean) | 0 | [8](KoreanLaw/HousingSupport.lean) |
| [공인중개사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283713&efYd=20260828) | 2026-08-28 | [73](KoreanLaw/Source/Realtors.lean) | 4 | [27](KoreanLaw/Realtors.lean) |
| [감정평가 및 감정평가사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=250715&efYd=20230810) | 2023-08-10 | [56](KoreanLaw/Source/Appraisal.lean) | 0 | [26](KoreanLaw/Appraisal.lean) |
| [부동산 가격공시에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=219361&efYd=20201210) | 2020-12-10 | [32](KoreanLaw/Source/RealEstatePrices.lean) | 0 | [16](KoreanLaw/RealEstatePrices.lean) |
| [부동산 실권리자명의 등기에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=215759&efYd=20200324) | 2020-03-24 | [17](KoreanLaw/Source/RealEstateNames.lean) | 1 | [11](KoreanLaw/RealEstateNames.lean) |
| [부동산등기 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238263&efYd=20220101) | 2022-01-01 | [12](KoreanLaw/Source/SpecialRegistration.lean) | 1 | [5](KoreanLaw/SpecialRegistration.lean) |
| [부동산개발업의 관리 및 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=250219&efYd=20231019) | 2023-10-19 | [42](KoreanLaw/Source/RealEstateDevelopment.lean) | 1 | [24](KoreanLaw/RealEstateDevelopment.lean) |
| [건축물의 분양에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280065&efYd=20260403) | 2026-04-03 | [19](KoreanLaw/Source/BuildingSales.lean) | 0 | [11](KoreanLaw/BuildingSales.lean) |
| [개발이익 환수에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286507&efYd=20260602) | 2026-06-02 | [32](KoreanLaw/Source/DevelopmentGains.lean) | 1 | [15](KoreanLaw/DevelopmentGains.lean) |
| [공익사업을 위한 토지 등의 취득 및 보상에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286797&efYd=20261217) | 2026-12-17 | [109](KoreanLaw/Source/LandCompensation.lean) | 2 | [37](KoreanLaw/LandCompensation.lean) |
| [가등기담보 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=188538&efYd=20170328) | 2017-03-28 | [18](KoreanLaw/Source/ProvisionalRegistration.lean) | 0 | [4](KoreanLaw/ProvisionalRegistration.lean) |
| [동산ㆍ채권 등의 담보에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=222425&efYd=20220421) | 2022-04-21 | [64](KoreanLaw/Source/MovableCollateral.lean) | 0 | [7](KoreanLaw/MovableCollateral.lean) |
| [후견등기에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=198486&efYd=20190101) | 2019-01-01 | [46](KoreanLaw/Source/GuardianshipRegistry.lean) | 0 | [10](KoreanLaw/GuardianshipRegistry.lean) |
| [유실물법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=149564&efYd=20140107) | 2014-01-07 | [18](KoreanLaw/Source/LostProperty.lean) | 1 | [4](KoreanLaw/LostProperty.lean) |
| [도로명주소법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260613&efYd=20250221) | 2025-02-21 | [35](KoreanLaw/Source/RoadAddresses.lean) | 0 | [15](KoreanLaw/RoadAddresses.lean) |
| [인감증명법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=188047&efYd=20171203) | 2017-12-03 | [20](KoreanLaw/Source/SealCertificates.lean) | 0 | [4](KoreanLaw/SealCertificates.lean) |
| [공익신탁법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=198547&efYd=20181101) | 2018-11-01 | [34](KoreanLaw/Source/CharitableTrusts.lean) | 0 | [14](KoreanLaw/CharitableTrusts.lean) |
| [공동주택관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284009&efYd=20260701) | 2026-07-01 | [113](KoreanLaw/Source/ApartmentManagement.lean) | 9 | [55](KoreanLaw/ApartmentManagement.lean) |
| [도시개발법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284059&efYd=20260701) | 2026-07-01 | [99](KoreanLaw/Source/UrbanDevelopment.lean) | 0 | [36](KoreanLaw/UrbanDevelopment.lean) |
| [집합건물의 소유 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249285&efYd=20230929) | 2023-09-29 | [88](KoreanLaw/Source/UnitOwnership.lean) | 4 | [34](KoreanLaw/UnitOwnership.lean) |
| [민간임대주택에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276995&efYd=20260102) | 2026-01-02 | [89](KoreanLaw/Source/PrivateRental.lean) | 0 | [41](KoreanLaw/PrivateRental.lean) |
| [국유재산법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283349&efYd=20260820) | 2026-08-20 | [113](KoreanLaw/Source/StateProperty.lean) | 1 | [33](KoreanLaw/StateProperty.lean) |
| [보증인 보호를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251943&efYd=20231221) | 2023-12-21 | [11](KoreanLaw/Source/GuarantorProtection.lean) | 3 | [3](KoreanLaw/GuarantorProtection.lean) |
| [신원보증법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=91383&efYd=20090130) | 2009-01-30 | [8](KoreanLaw/Source/FidelityGuarantee.lean) | 0 | [5](KoreanLaw/FidelityGuarantee.lean) |
| [신탁법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=198564&efYd=20181101) | 2018-11-01 | [147](KoreanLaw/Source/Trusts.lean) | 8 | [24](KoreanLaw/Trusts.lean) |
| [건축물관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266691&efYd=20250604) | 2025-06-04 | [61](KoreanLaw/Source/BuildingManagement.lean) | 1 | [35](KoreanLaw/BuildingManagement.lean) |
| [주거급여법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=250087&efYd=20231019) | 2023-10-19 | [26](KoreanLaw/Source/HousingBenefit.lean) | 0 | [11](KoreanLaw/HousingBenefit.lean) |
| [건축법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288701&efYd=20261112) | 2026-11-12 | [168](KoreanLaw/Source/BuildingAct.lean) | 13 | [52](KoreanLaw/BuildingAct.lean) |
| [공유재산 및 물품 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291145&efYd=20261013) | 2026-10-13 | [121](KoreanLaw/Source/PublicProperty.lean) | 3 | [43](KoreanLaw/PublicProperty.lean) |
| [농지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286901&efYd=20261217) | 2026-12-17 | [88](KoreanLaw/Source/Farmland.lean) | 1 | [46](KoreanLaw/Farmland.lean) |
| [도시 및 주거환경정비법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284065&efYd=20260701) | 2026-07-01 | [167](KoreanLaw/Source/HousingRedevelopment.lean) | 2 | [99](KoreanLaw/HousingRedevelopment.lean) |
| [부동산개발사업 관리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285961&efYd=20261113) | 2026-11-13 | [28](KoreanLaw/Source/DevelopmentProjects.lean) | 0 | [16](KoreanLaw/DevelopmentProjects.lean) |
| [부동산 거래신고 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286987&efYd=20261217) | 2026-12-17 | [40](KoreanLaw/Source/PropertyReports.lean) | 0 | [22](KoreanLaw/PropertyReports.lean) |
| [부동산투자회사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=271275&efYd=20251128) | 2025-11-28 | [88](KoreanLaw/Source/RealEstateInvestment.lean) | 2 | [50](KoreanLaw/RealEstateInvestment.lean) |
| [수도권정비계획법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286575&efYd=20260602) | 2026-06-02 | [31](KoreanLaw/Source/CapitalRegion.lean) | 0 | [7](KoreanLaw/CapitalRegion.lean) |
| [주택법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289171&efYd=20260908) | 2026-09-08 | [127](KoreanLaw/Source/HousingAct.lean) | 0 | [63](KoreanLaw/HousingAct.lean) |
| [지적재조사에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277027&efYd=20260102) | 2026-01-02 | [49](KoreanLaw/Source/CadastralResurvey.lean) | 0 | [22](KoreanLaw/CadastralResurvey.lean) |
| [도로법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284465&efYd=20260918) | 2026-09-18 | [126](KoreanLaw/Source/Roads.lean) | 0 | [39](KoreanLaw/Roads.lean) |
| [건축사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284461&efYd=20260918) | 2026-09-18 | [72](KoreanLaw/Source/Architects.lean) | 14 | [30](KoreanLaw/Architects.lean) |
| [택지개발촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277037&efYd=20260102) | 2026-01-02 | [44](KoreanLaw/Source/HousingSites.lean) | 5 | [14](KoreanLaw/HousingSites.lean) |
| [장기공공임대주택 입주자 삶의 질 향상 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273421&efYd=20260227) | 2026-02-27 | [17](KoreanLaw/Source/RentalHousingWelfare.lean) | 0 | [7](KoreanLaw/RentalHousingWelfare.lean) |
| [부도공공건설임대주택 임차인 보호를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=174491&efYd=20151229) | 2015-12-29 | [17](KoreanLaw/Source/InsolventRentals.lean) | 0 | [2](KoreanLaw/InsolventRentals.lean) |
| [부동산서비스산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280103&efYd=20260603) | 2026-06-03 | [31](KoreanLaw/Source/RealtyServices.lean) | 0 | [13](KoreanLaw/RealtyServices.lean) |
| [한국부동산원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277047&efYd=20260102) | 2026-01-02 | [21](KoreanLaw/Source/RealtyBoard.lean) | 0 | [8](KoreanLaw/RealtyBoard.lean) |
| [자동차 등 특정동산 저당법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243145&efYd=20230611) | 2023-06-11 | [12](KoreanLaw/Source/MovableMortgage.lean) | 0 | [2](KoreanLaw/MovableMortgage.lean) |
| [공장 및 광업재단 저당법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276273&efYd=20251001) | 2025-10-01 | [62](KoreanLaw/Source/FactoryMortgages.lean) | 6 | [6](KoreanLaw/FactoryMortgages.lean) |
| [입목에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265385&efYd=20250131) | 2025-01-31 | [23](KoreanLaw/Source/StandingTimber.lean) | 1 | [3](KoreanLaw/StandingTimber.lean) |
| [토지이용 인ㆍ허가 절차 간소화를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277039&efYd=20251001) | 2025-10-01 | [19](KoreanLaw/Source/LandUsePermits.lean) | 1 | [9](KoreanLaw/LandUsePermits.lean) |
| [경관법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276931&efYd=20251001) | 2025-10-01 | [34](KoreanLaw/Source/Landscapes.lean) | 0 | [10](KoreanLaw/Landscapes.lean) |
| [역세권의 개발 및 이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280135&efYd=20251202) | 2025-12-02 | [42](KoreanLaw/Source/StationAreas.lean) | 0 | [17](KoreanLaw/StationAreas.lean) |
| [건설기술 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276921&efYd=20251001) | 2025-10-01 | [114](KoreanLaw/Source/ConstructionTechnology.lean) | 1 | [48](KoreanLaw/ConstructionTechnology.lean) |
| [건축서비스산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276929&efYd=20260102) | 2026-01-02 | [40](KoreanLaw/Source/ArchitectureServices.lean) | 0 | [15](KoreanLaw/ArchitectureServices.lean) |
| [지역상권 상생 및 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281997&efYd=20260701) | 2026-07-01 | [39](KoreanLaw/Source/LocalCommercialAreas.lean) | 0 | [22](KoreanLaw/LocalCommercialAreas.lean) |
| [유료도로법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253999&efYd=20240217) | 2024-02-17 | [41](KoreanLaw/Source/TollRoads.lean) | 0 | [16](KoreanLaw/TollRoads.lean) |
| [도시철도법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258315&efYd=20240109) | 2024-01-09 | [54](KoreanLaw/Source/UrbanRailways.lean) | 0 | [11](KoreanLaw/UrbanRailways.lean) |
| [혁신도시 조성 및 발전에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286619&efYd=20260602) | 2026-06-02 | [79](KoreanLaw/Source/InnovationCities.lean) | 0 | [25](KoreanLaw/InnovationCities.lean) |
| [농어촌도로 정비법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246687&efYd=20230628) | 2023-06-28 | [38](KoreanLaw/Source/RuralRoads.lean) | 3 | [15](KoreanLaw/RuralRoads.lean) |
| [녹색건축물 조성 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284351&efYd=20260918) | 2026-09-18 | [46](KoreanLaw/Source/GreenBuildings.lean) | 0 | [21](KoreanLaw/GreenBuildings.lean) |
| [도시공원 및 녹지 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273419&efYd=20260827) | 2026-08-27 | [68](KoreanLaw/Source/CityParks.lean) | 0 | [32](KoreanLaw/CityParks.lean) |
| [도시교통정비 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286985&efYd=20261217) | 2026-12-17 | [71](KoreanLaw/Source/UrbanTransport.lean) | 0 | [29](KoreanLaw/UrbanTransport.lean) |
| [도시재정비 촉진을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284067&efYd=20260701) | 2026-07-01 | [43](KoreanLaw/Source/UrbanRenewal.lean) | 1 | [14](KoreanLaw/UrbanRenewal.lean) |
| [산업입지 및 개발에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284367&efYd=20260918) | 2026-09-18 | [114](KoreanLaw/Source/IndustrialSites.lean) | 7 | [34](KoreanLaw/IndustrialSites.lean) |
| [자전거 이용 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=247235&efYd=20230704) | 2023-07-04 | [41](KoreanLaw/Source/Bicycles.lean) | 9 | [11](KoreanLaw/Bicycles.lean) |
| [재건축초과이익 환수에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277019&efYd=20251001) | 2025-10-01 | [27](KoreanLaw/Source/ReconstructionGains.lean) | 0 | [12](KoreanLaw/ReconstructionGains.lean) |
| [주택도시기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286599&efYd=20260602) | 2026-06-02 | [43](KoreanLaw/Source/HousingFund.lean) | 0 | [13](KoreanLaw/HousingFund.lean) |
| [한국토지주택공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288627&efYd=20261002) | 2026-10-02 | [35](KoreanLaw/Source/HousingCorporation.lean) | 1 | [11](KoreanLaw/HousingCorporation.lean) |
| [여객자동차 운수사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284089&efYd=20261203) | 2026-12-03 | [141](KoreanLaw/Source/PassengerTransport.lean) | 8 | [51](KoreanLaw/PassengerTransport.lean) |
| [자동차관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286989&efYd=20261217) | 2026-12-17 | [199](KoreanLaw/Source/MotorVehicles.lean) | 8 | [75](KoreanLaw/MotorVehicles.lean) |
| [한국국토정보공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277043&efYd=20260102) | 2026-01-02 | [22](KoreanLaw/Source/LandInformationCorp.lean) | 0 | [6](KoreanLaw/LandInformationCorp.lean) |
| [국방ㆍ군사시설 사업에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286091&efYd=20261120) | 2026-11-20 | [18](KoreanLaw/Source/DefenseFacilities.lean) | 0 | [8](KoreanLaw/DefenseFacilities.lean) |
| [달빛철도 건설을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284125&efYd=20260701) | 2026-07-01 | [21](KoreanLaw/Source/MoonlightRail.lean) | 0 | [7](KoreanLaw/MoonlightRail.lean) |
| [물류시설의 개발 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284077&efYd=20261203) | 2026-12-03 | [95](KoreanLaw/Source/LogisticsFacilities.lean) | 3 | [43](KoreanLaw/LogisticsFacilities.lean) |
| [산업단지 인ㆍ허가 절차 간소화를 위한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276999&efYd=20251001) | 2025-10-01 | [30](KoreanLaw/Source/IndustrialComplexPermits.lean) | 0 | [8](KoreanLaw/IndustrialComplexPermits.lean) |
| [섬 발전 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286351&efYd=20261203) | 2026-12-03 | [20](KoreanLaw/Source/Islands.lean) | 0 | [6](KoreanLaw/Islands.lean) |
| [소하천정비법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286463&efYd=20261203) | 2026-12-03 | [45](KoreanLaw/Source/SmallStreams.lean) | 0 | [24](KoreanLaw/SmallStreams.lean) |
| [신항만건설 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277077&efYd=20260102) | 2026-01-02 | [36](KoreanLaw/Source/NewPorts.lean) | 3 | [14](KoreanLaw/NewPorts.lean) |
| [신행정수도 후속대책을 위한 연기ㆍ공주지역 행정중심복합도시 건설을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285883&efYd=20260512) | 2026-05-12 | [90](KoreanLaw/Source/AdministrativeCity.lean) | 2 | [27](KoreanLaw/AdministrativeCity.lean) |
| [지방소도읍 육성 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253491&efYd=20240517) | 2024-05-17 | [22](KoreanLaw/Source/SmallTowns.lean) | 0 | [7](KoreanLaw/SmallTowns.lean) |
| [지속가능 교통물류 발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=237425&efYd=20211207) | 2021-12-07 | [54](KoreanLaw/Source/SustainableTransport.lean) | 1 | [13](KoreanLaw/SustainableTransport.lean) |
| [지하안전관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=271251&efYd=20250527) | 2025-05-27 | [58](KoreanLaw/Source/UndergroundSafety.lean) | 0 | [23](KoreanLaw/UndergroundSafety.lean) |
| [철도사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277031&efYd=20260102) | 2026-01-02 | [66](KoreanLaw/Source/RailBusiness.lean) | 1 | [30](KoreanLaw/RailBusiness.lean) |
| [철도의 건설 및 철도시설 유지관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286613&efYd=20260602) | 2026-06-02 | [59](KoreanLaw/Source/RailConstruction.lean) | 2 | [29](KoreanLaw/RailConstruction.lean) |
| [하천편입토지 보상 등에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279799&efYd=20251111) | 2025-11-11 | [9](KoreanLaw/Source/RiverLandCompensation.lean) | 0 | [4](KoreanLaw/RiverLandCompensation.lean) |
| [항만 재개발 및 주변지역 발전에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290219&efYd=20260929) | 2026-09-29 | [49](KoreanLaw/Source/PortRedevelopment.lean) | 0 | [23](KoreanLaw/PortRedevelopment.lean) |
| [가덕도신공항 건설을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280063&efYd=20260303) | 2026-03-03 | [33](KoreanLaw/Source/GadeokAirport.lean) | 0 | [12](KoreanLaw/GadeokAirport.lean) |
| [가덕도신공항건설공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255405&efYd=20240425) | 2024-04-25 | [38](KoreanLaw/Source/GadeokAuthority.lean) | 0 | [7](KoreanLaw/GadeokAuthority.lean) |
| [간선급행버스체계의 건설 및 운영에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276919&efYd=20260102) | 2026-01-02 | [43](KoreanLaw/Source/RapidTransit.lean) | 2 | [19](KoreanLaw/RapidTransit.lean) |
| [개발제한구역의 지정 및 관리에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286509&efYd=20260602) | 2026-06-02 | [45](KoreanLaw/Source/Greenbelts.lean) | 2 | [21](KoreanLaw/Greenbelts.lean) |
| [골재채취법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276933&efYd=20251001) | 2025-10-01 | [68](KoreanLaw/Source/Aggregates.lean) | 12 | [24](KoreanLaw/Aggregates.lean) |
| [공간정보의 구축 및 관리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284007&efYd=20260701) | 2026-07-01 | [123](KoreanLaw/Source/SpatialSurvey.lean) | 19 | [49](KoreanLaw/SpatialSurvey.lean) |
| [공공주택 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289289&efYd=20260908) | 2026-09-08 | [126](KoreanLaw/Source/PublicHousing.lean) | 2 | [55](KoreanLaw/PublicHousing.lean) |
| [공공토지의 비축에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276939&efYd=20260102) | 2026-01-02 | [31](KoreanLaw/Source/LandBank.lean) | 0 | [10](KoreanLaw/LandBank.lean) |
| [공사중단 장기방치 건축물의 정비 등에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230205&efYd=20220317) | 2022-03-17 | [23](KoreanLaw/Source/AbandonedBuildings.lean) | 0 | [10](KoreanLaw/AbandonedBuildings.lean) |
| [국ㆍ공유 부동산의 등기 촉탁에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=112289&efYd=20111013) | 2011-10-13 | [3](KoreanLaw/Source/PublicRegistration.lean) | 1 | [1](KoreanLaw/PublicRegistration.lean) |
| [국가보위에 관한 특별조치법 제5조제4항에 의한 동원대상지역 내의 토지의 수용ㆍ사용에 관한 특별조치령에 의하여 수용ㆍ사용된 토지의 정리에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=91389&efYd=20090731) | 2009-07-31 | [5](KoreanLaw/Source/MobilizedLand.lean) | 0 | [4](KoreanLaw/MobilizedLand.lean) |
| [국가에 귀속하는 상속재산 이전에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=96889&efYd=20091021) | 2009-10-21 | [2](KoreanLaw/Source/Escheat.lean) | 0 | [1](KoreanLaw/Escheat.lean) |
| [국토의 계획 및 이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286981&efYd=20261217) | 2026-12-17 | [183](KoreanLaw/Source/LandPlanning.lean) | 24 | [60](KoreanLaw/LandPlanning.lean) |
| [귀속재산처리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276095&efYd=20260102) | 2026-01-02 | [46](KoreanLaw/Source/VestedProperty.lean) | 2 | [6](KoreanLaw/VestedProperty.lean) |
| [기계설비법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286983&efYd=20261217) | 2026-12-17 | [34](KoreanLaw/Source/MechanicalSystems.lean) | 0 | [13](KoreanLaw/MechanicalSystems.lean) |
| [노후계획도시 정비 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283189&efYd=20260804) | 2026-08-04 | [48](KoreanLaw/Source/PlannedCityRenewal.lean) | 0 | [25](KoreanLaw/PlannedCityRenewal.lean) |
| [도시 공업지역의 관리 및 활성화에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266695&efYd=20250604) | 2025-06-04 | [82](KoreanLaw/Source/UrbanIndustry.lean) | 0 | [31](KoreanLaw/UrbanIndustry.lean) |
| [도시재생 활성화 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273377&efYd=20260815) | 2026-08-15 | [72](KoreanLaw/Source/UrbanRegeneration.lean) | 0 | [31](KoreanLaw/UrbanRegeneration.lean) |
| [도심 복합개발 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284071&efYd=20260701) | 2026-07-01 | [50](KoreanLaw/Source/UrbanComplexes.lean) | 0 | [28](KoreanLaw/UrbanComplexes.lean) |
| [빈집 및 소규모주택 정비에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284083&efYd=20260701) | 2026-07-01 | [81](KoreanLaw/Source/VacantHomes.lean) | 1 | [52](KoreanLaw/VacantHomes.lean) |
| [수복지역내소유자미복구토지의복구등록과보존등기등에관한특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290703&efYd=20261002) | 2026-10-02 | [22](KoreanLaw/Source/RecoveredLand.lean) | 0 | [9](KoreanLaw/RecoveredLand.lean) |
| [스마트도시 조성 및 산업진흥 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284377&efYd=20260918) | 2026-09-18 | [75](KoreanLaw/Source/SmartCities.lean) | 4 | [22](KoreanLaw/SmartCities.lean) |
| [용산공원 조성 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277013&efYd=20260102) | 2026-01-02 | [67](KoreanLaw/Source/YongsanPark.lean) | 0 | [24](KoreanLaw/YongsanPark.lean) |
| [원호재산특별처리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=2841&efYd=19751231) | 1975-12-31 | [10](KoreanLaw/Source/ReliefAssets.lean) | 0 | [2](KoreanLaw/ReliefAssets.lean) |
| [조경진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280139&efYd=20260603) | 2026-06-03 | [22](KoreanLaw/Source/Landscaping.lean) | 0 | [7](KoreanLaw/Landscaping.lean) |
| [축사의 부동산등기에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=210145&efYd=20191121) | 2019-11-21 | [5](KoreanLaw/Source/LivestockRegistration.lean) | 0 | [3](KoreanLaw/LivestockRegistration.lean) |
| [친수구역 활용에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276793&efYd=20260102) | 2026-01-02 | [44](KoreanLaw/Source/Waterfronts.lean) | 0 | [14](KoreanLaw/Waterfronts.lean) |
| [친일반민족행위자 재산의 국가귀속 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286343&efYd=20261203) | 2026-12-03 | [31](KoreanLaw/Source/CollaborationAssets.lean) | 0 | [14](KoreanLaw/CollaborationAssets.lean) |
| [토지이용규제 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289517&efYd=20261209) | 2026-12-09 | [29](KoreanLaw/Source/LandRegulation.lean) | 0 | [10](KoreanLaw/LandRegulation.lean) |
| [특정건축물 정리에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286993&efYd=20261217) | 2026-12-17 | [9](KoreanLaw/Source/CertainBuildings.lean) | 0 | [5](KoreanLaw/CertainBuildings.lean) |
| [한옥 등 건축자산의 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254827&efYd=20240915) | 2024-09-15 | [42](KoreanLaw/Source/Hanok.lean) | 0 | [12](KoreanLaw/Hanok.lean) |
| [해외건설 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277053&efYd=20260102) | 2026-01-02 | [80](KoreanLaw/Source/OverseasConstruction.lean) | 17 | [26](KoreanLaw/OverseasConstruction.lean) |

</details>

<details>
<summary>금융·소비자</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [금융소비자 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277247&efYd=20260102) | 2026-01-02 | [73](KoreanLaw/Source/FinancialConsumers.lean) | 0 | [32](KoreanLaw/FinancialConsumers.lean) |
| [금융실명거래 및 비밀보장에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270423&efYd=20250401) | 2025-04-01 | [14](KoreanLaw/Source/FinancialNames.lean) | 0 | [9](KoreanLaw/FinancialNames.lean) |
| [예금자보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277269&efYd=20260102) | 2026-01-02 | [86](KoreanLaw/Source/DepositProtection.lean) | 2 | [31](KoreanLaw/DepositProtection.lean) |
| [전자금융거래법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280277&efYd=20261217) | 2026-12-17 | [71](KoreanLaw/Source/ElectronicFinance.lean) | 0 | [28](KoreanLaw/ElectronicFinance.lean) |
| [가상자산 이용자 보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290735&efYd=20261002) | 2026-10-02 | [22](KoreanLaw/Source/VirtualAssets.lean) | 0 | [9](KoreanLaw/VirtualAssets.lean) |
| [온라인투자연계금융업 및 이용자 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254791&efYd=20230914) | 2023-09-14 | [57](KoreanLaw/Source/OnlineInvestment.lean) | 0 | [20](KoreanLaw/OnlineInvestment.lean) |
| [전기통신금융사기 피해 방지 및 피해자산 환급에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290245&efYd=20261002) | 2026-10-02 | [32](KoreanLaw/Source/VoicePhishing.lean) | 0 | [20](KoreanLaw/VoicePhishing.lean) |
| [신용정보의 이용 및 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283841&efYd=20260911) | 2026-09-11 | [95](KoreanLaw/Source/CreditInformation.lean) | 4 | [43](KoreanLaw/CreditInformation.lean) |
| [개인금융채권의 관리 및 개인금융채무자의 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277235&efYd=20260102) | 2026-01-02 | [52](KoreanLaw/Source/PersonalDebtors.lean) | 0 | [27](KoreanLaw/PersonalDebtors.lean) |
| [대부업 등의 등록 및 금융이용자 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277259&efYd=20260102) | 2026-01-02 | [61](KoreanLaw/Source/Lending.lean) | 1 | [24](KoreanLaw/Lending.lean) |
| [보험사기방지 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277341&efYd=20251001) | 2025-10-01 | [19](KoreanLaw/Source/InsuranceFraud.lean) | 0 | [6](KoreanLaw/InsuranceFraud.lean) |
| [특정 금융거래정보의 보고 및 이용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290725&efYd=20261002) | 2026-10-02 | [28](KoreanLaw/Source/FinancialTransactions.lean) | 0 | [17](KoreanLaw/FinancialTransactions.lean) |
| [약관의 규제에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260021&efYd=20240807) | 2024-08-07 | [43](KoreanLaw/Source/StandardTerms.lean) | 1 | [21](KoreanLaw/StandardTerms.lean) |
| [전자상거래 등에서의 소비자보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282793&efYd=20260721) | 2026-07-21 | [58](KoreanLaw/Source/ElectronicCommerce.lean) | 2 | [22](KoreanLaw/ElectronicCommerce.lean) |
| [방문판매 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290239&efYd=20261002) | 2026-10-02 | [74](KoreanLaw/Source/DoorToDoorSales.lean) | 0 | [36](KoreanLaw/DoorToDoorSales.lean) |
| [독점규제 및 공정거래에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290153&efYd=20261002) | 2026-10-02 | [138](KoreanLaw/Source/FairTrade.lean) | 0 | [56](KoreanLaw/FairTrade.lean) |
| [가맹사업거래의 공정화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288583&efYd=20261002) | 2026-10-02 | [71](KoreanLaw/Source/FranchiseTransactions.lean) | 2 | [38](KoreanLaw/FranchiseTransactions.lean) |
| [대리점거래의 공정화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288603&efYd=20261002) | 2026-10-02 | [43](KoreanLaw/Source/AgencyTransactions.lean) | 0 | [17](KoreanLaw/AgencyTransactions.lean) |
| [소비자생활협동조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285953&efYd=20261113) | 2026-11-13 | [93](KoreanLaw/Source/ConsumerCooperatives.lean) | 0 | [38](KoreanLaw/ConsumerCooperatives.lean) |
| [외국환거래법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286353&efYd=20261203) | 2026-12-03 | [39](KoreanLaw/Source/ForeignExchange.lean) | 1 | [19](KoreanLaw/ForeignExchange.lean) |
| [이자제한법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268667&efYd=20250722) | 2025-07-22 | [8](KoreanLaw/Source/InterestLimit.lean) | 0 | [3](KoreanLaw/InterestLimit.lean) |
| [채권의 공정한 추심에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290797&efYd=20261002) | 2026-10-02 | [22](KoreanLaw/Source/DebtCollection.lean) | 0 | [10](KoreanLaw/DebtCollection.lean) |
| [서민의 금융생활 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290243&efYd=20260929) | 2026-09-29 | [91](KoreanLaw/Source/InclusiveFinance.lean) | 1 | [29](KoreanLaw/InclusiveFinance.lean) |
| [제조물 책임법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=193381&efYd=20180419) | 2018-04-19 | [9](KoreanLaw/Source/ProductLiability.lean) | 0 | [5](KoreanLaw/ProductLiability.lean) |
| [표시ㆍ광고의 공정화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268659&efYd=20250121) | 2025-01-21 | [27](KoreanLaw/Source/FairAdvertising.lean) | 3 | [12](KoreanLaw/FairAdvertising.lean) |
| [하도급거래 공정화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288625&efYd=20261002) | 2026-10-02 | [69](KoreanLaw/Source/Subcontracting.lean) | 0 | [39](KoreanLaw/Subcontracting.lean) |
| [대규모유통업에서의 거래 공정화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288601&efYd=20261002) | 2026-10-02 | [53](KoreanLaw/Source/LargeRetail.lean) | 0 | [21](KoreanLaw/LargeRetail.lean) |
| [은행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282001&efYd=20260701) | 2026-07-01 | [117](KoreanLaw/Source/Banking.lean) | 21 | [42](KoreanLaw/Banking.lean) |
| [한국은행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276153&efYd=20260102) | 2026-01-02 | [114](KoreanLaw/Source/BankOfKorea.lean) | 0 | [30](KoreanLaw/BankOfKorea.lean) |
| [여신전문금융업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277267&efYd=20251001) | 2025-10-01 | [117](KoreanLaw/Source/CreditFinance.lean) | 10 | [39](KoreanLaw/CreditFinance.lean) |
| [금융거래지표의 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277243&efYd=20260102) | 2026-01-02 | [19](KoreanLaw/Source/FinancialBenchmarks.lean) | 0 | [12](KoreanLaw/FinancialBenchmarks.lean) |
| [금융위원회의 설치 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290241&efYd=20261002) | 2026-10-02 | [76](KoreanLaw/Source/FinancialServicesCommission.lean) | 11 | [20](KoreanLaw/FinancialServicesCommission.lean) |
| [금융혁신지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283389&efYd=20260219) | 2026-02-19 | [36](KoreanLaw/Source/FinancialInnovation.lean) | 0 | [16](KoreanLaw/FinancialInnovation.lean) |
| [금융회사의 지배구조에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277253&efYd=20260102) | 2026-01-02 | [48](KoreanLaw/Source/FinancialGovernance.lean) | 0 | [23](KoreanLaw/FinancialGovernance.lean) |
| [보험업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265389&efYd=20250131) | 2025-01-31 | [253](KoreanLaw/Source/InsuranceBusiness.lean) | 13 | [82](KoreanLaw/InsuranceBusiness.lean) |
| [새마을금고법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291153&efYd=20261013) | 2026-10-13 | [130](KoreanLaw/Source/CommunityCredit.lean) | 1 | [54](KoreanLaw/CommunityCredit.lean) |
| [신용협동조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285537&efYd=20261022) | 2026-10-22 | [138](KoreanLaw/Source/CreditUnions.lean) | 6 | [53](KoreanLaw/CreditUnions.lean) |
| [자산유동화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252411&efYd=20240112) | 2024-01-12 | [49](KoreanLaw/Source/Securitization.lean) | 1 | [15](KoreanLaw/Securitization.lean) |
| [주식회사 등의 외부감사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270309&efYd=20250401) | 2025-04-01 | [52](KoreanLaw/Source/ExternalAudit.lean) | 0 | [28](KoreanLaw/ExternalAudit.lean) |
| [할부거래에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289407&efYd=20260908) | 2026-09-08 | [68](KoreanLaw/Source/InstallmentSales.lean) | 0 | [38](KoreanLaw/InstallmentSales.lean) |
| [소득세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280405&efYd=20260701) | 2026-07-01 | [326](KoreanLaw/Source/IncomeTax.lean) | 67 | [110](KoreanLaw/IncomeTax.lean) |
| [부가가치세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276117&efYd=20260102) | 2026-01-02 | [85](KoreanLaw/Source/ValueAddedTax.lean) | 1 | [38](KoreanLaw/ValueAddedTax.lean) |
| [상속세 및 증여세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276123&efYd=20260102) | 2026-01-02 | [111](KoreanLaw/Source/InheritanceTax.lean) | 3 | [67](KoreanLaw/InheritanceTax.lean) |
| [물가안정에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276105&efYd=20260102) | 2026-01-02 | [35](KoreanLaw/Source/PriceStability.lean) | 14 | [7](KoreanLaw/PriceStability.lean) |
| [유사수신행위의 규제에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260861&efYd=20240528) | 2024-05-28 | [8](KoreanLaw/Source/DepositTaking.lean) | 0 | [5](KoreanLaw/DepositTaking.lean) |
| [인터넷전문은행 설립 및 운영에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249027&efYd=20230922) | 2023-09-22 | [23](KoreanLaw/Source/OnlineBanks.lean) | 0 | [12](KoreanLaw/OnlineBanks.lean) |
| [상호저축은행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284129&efYd=20260701) | 2026-07-01 | [116](KoreanLaw/Source/SavingsBanks.lean) | 34 | [35](KoreanLaw/SavingsBanks.lean) |
| [중소기업은행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=215965&efYd=20210325) | 2021-03-25 | [71](KoreanLaw/Source/IndustrialBank.lean) | 23 | [9](KoreanLaw/IndustrialBank.lean) |
| [우체국예금ㆍ보험에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265787&efYd=20241025) | 2024-10-25 | [64](KoreanLaw/Source/PostalSavings.lean) | 1 | [15](KoreanLaw/PostalSavings.lean) |
| [지역신용보증재단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280151&efYd=20251202) | 2025-12-02 | [56](KoreanLaw/Source/RegionalGuarantees.lean) | 1 | [14](KoreanLaw/RegionalGuarantees.lean) |
| [한국주택금융공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277275&efYd=20260102) | 2026-01-02 | [90](KoreanLaw/Source/HousingFinance.lean) | 4 | [27](KoreanLaw/HousingFinance.lean) |
| [한국자산관리공사 설립 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277273&efYd=20260102) | 2026-01-02 | [56](KoreanLaw/Source/AssetManagement.lean) | 0 | [14](KoreanLaw/AssetManagement.lean) |
| [한국투자공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276159&efYd=20260102) | 2026-01-02 | [42](KoreanLaw/Source/InvestmentCorporation.lean) | 0 | [13](KoreanLaw/InvestmentCorporation.lean) |
| [공인회계사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258791&efYd=20240116) | 2024-01-16 | [83](KoreanLaw/Source/PublicAccountants.lean) | 5 | [28](KoreanLaw/PublicAccountants.lean) |
| [금융복합기업집단의 감독에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=225139&efYd=20210630) | 2021-06-30 | [34](KoreanLaw/Source/FinancialGroups.lean) | 0 | [12](KoreanLaw/FinancialGroups.lean) |
| [금융산업의 구조개선에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277245&efYd=20251001) | 2025-10-01 | [60](KoreanLaw/Source/FinancialRestructuring.lean) | 1 | [23](KoreanLaw/FinancialRestructuring.lean) |
| [국채법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276093&efYd=20260102) | 2026-01-02 | [17](KoreanLaw/Source/TreasuryBonds.lean) | 0 | [4](KoreanLaw/TreasuryBonds.lean) |
| [지역사랑상품권 이용 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286621&efYd=20261203) | 2026-12-03 | [24](KoreanLaw/Source/LocalVouchers.lean) | 0 | [11](KoreanLaw/LocalVouchers.lean) |
| [이중상환청구권부 채권 발행에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231795&efYd=20210721) | 2021-07-21 | [26](KoreanLaw/Source/CoveredBonds.lean) | 0 | [11](KoreanLaw/CoveredBonds.lean) |
| [조세범 처벌법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224875&efYd=20210101) | 2021-01-01 | [23](KoreanLaw/Source/TaxOffenses.lean) | 2 | [18](KoreanLaw/TaxOffenses.lean) |
| [관세사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285903&efYd=20260813) | 2026-08-13 | [64](KoreanLaw/Source/CustomsBrokers.lean) | 3 | [28](KoreanLaw/CustomsBrokers.lean) |
| [국세징수법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290683&efYd=20261002) | 2026-10-02 | [121](KoreanLaw/Source/TaxCollection.lean) | 0 | [51](KoreanLaw/TaxCollection.lean) |
| [기술보증기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285277&efYd=20261008) | 2026-10-08 | [60](KoreanLaw/Source/TechnologyGuarantee.lean) | 9 | [13](KoreanLaw/TechnologyGuarantee.lean) |
| [세무사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280355&efYd=20260624) | 2026-06-24 | [76](KoreanLaw/Source/TaxAgents.lean) | 1 | [30](KoreanLaw/TaxAgents.lean) |
| [신용보증기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277263&efYd=20260102) | 2026-01-02 | [61](KoreanLaw/Source/CreditGuarantee.lean) | 4 | [14](KoreanLaw/CreditGuarantee.lean) |
| [주세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267559&efYd=20250101) | 2025-01-01 | [27](KoreanLaw/Source/LiquorTax.lean) | 0 | [7](KoreanLaw/LiquorTax.lean) |
| [증권거래세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=239245&efYd=20220701) | 2022-07-01 | [21](KoreanLaw/Source/SecuritiesTax.lean) | 2 | [6](KoreanLaw/SecuritiesTax.lean) |
| [한국산업은행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277271&efYd=20251210) | 2025-12-10 | [52](KoreanLaw/Source/DevelopmentBank.lean) | 0 | [14](KoreanLaw/DevelopmentBank.lean) |
| [한국수출입은행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283351&efYd=20261130) | 2026-11-30 | [52](KoreanLaw/Source/ExportImportBank.lean) | 8 | [9](KoreanLaw/ExportImportBank.lean) |
| [금융지주회사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254783&efYd=20230914) | 2023-09-14 | [107](KoreanLaw/Source/FinancialHoldings.lean) | 23 | [38](KoreanLaw/FinancialHoldings.lean) |
| [과세자료의 제출 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276065&efYd=20260102) | 2026-01-02 | [15](KoreanLaw/Source/TaxData.lean) | 1 | [5](KoreanLaw/TaxData.lean) |
| [국세와 지방세의 조정 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=149922&efYd=20140114) | 2014-01-14 | [5](KoreanLaw/Source/TaxAllocation.lean) | 0 | [1](KoreanLaw/TaxAllocation.lean) |
| [농림수산업자 신용보증법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277257&efYd=20260102) | 2026-01-02 | [25](KoreanLaw/Source/RuralGuarantee.lean) | 1 | [6](KoreanLaw/RuralGuarantee.lean) |
| [농어가목돈마련저축에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248925&efYd=20230922) | 2023-09-22 | [21](KoreanLaw/Source/RuralSavings.lean) | 2 | [6](KoreanLaw/RuralSavings.lean) |
| [담보부사채신탁법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231757&efYd=20210721) | 2021-07-21 | [107](KoreanLaw/Source/SecuredDebentures.lean) | 6 | [10](KoreanLaw/SecuredDebentures.lean) |
| [대외경제협력기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276101&efYd=20260102) | 2026-01-02 | [15](KoreanLaw/Source/CooperationFund.lean) | 1 | [4](KoreanLaw/CooperationFund.lean) |
| [독립공채상환에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276103&efYd=20260102) | 2026-01-02 | [7](KoreanLaw/Source/IndependenceBonds.lean) | 2 | [3](KoreanLaw/IndependenceBonds.lean) |
| [부정수표 단속법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=103869&efYd=20100324) | 2010-03-24 | [7](KoreanLaw/Source/BadChecks.lean) | 0 | [4](KoreanLaw/BadChecks.lean) |
| [선주상호보험조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265391&efYd=20250131) | 2025-01-31 | [70](KoreanLaw/Source/ShipMutual.lean) | 2 | [26](KoreanLaw/ShipMutual.lean) |
| [수입인지에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276129&efYd=20260102) | 2026-01-02 | [13](KoreanLaw/Source/RevenueStamps.lean) | 1 | [2](KoreanLaw/RevenueStamps.lean) |
| [수출용 원재료에 대한 관세 등 환급에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276131&efYd=20260102) | 2026-01-02 | [29](KoreanLaw/Source/CustomsRefund.lean) | 0 | [13](KoreanLaw/CustomsRefund.lean) |
| [수표법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=103946&efYd=20100331) | 2010-03-31 | [62](KoreanLaw/Source/Checks.lean) | 0 | [7](KoreanLaw/Checks.lean) |
| [어음법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=103947&efYd=20100331) | 2010-03-31 | [78](KoreanLaw/Source/BillsOfExchange.lean) | 0 | [10](KoreanLaw/BillsOfExchange.lean) |
| [원자력 손해배상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231863&efYd=20211021) | 2021-10-21 | [27](KoreanLaw/Source/NuclearLiability.lean) | 1 | [10](KoreanLaw/NuclearLiability.lean) |
| [유류오염손해배상 보장법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277081&efYd=20251001) | 2025-10-01 | [65](KoreanLaw/Source/OilDamage.lean) | 0 | [14](KoreanLaw/OilDamage.lean) |
| [지방세징수법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290639&efYd=20261002) | 2026-10-02 | [122](KoreanLaw/Source/LocalTaxCollection.lean) | 5 | [39](KoreanLaw/LocalTaxCollection.lean) |
| [한국은행 통화안정증권법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=181386&efYd=20160603) | 2016-06-03 | [8](KoreanLaw/Source/StabilizationBonds.lean) | 2 | [1](KoreanLaw/StabilizationBonds.lean) |
| [화재로 인한 재해보상과 보험가입에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248933&efYd=20230922) | 2023-09-22 | [25](KoreanLaw/Source/FireInsurance.lean) | 2 | [8](KoreanLaw/FireInsurance.lean) |
| [국제금융기구에의 가입조치에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276089&efYd=20260102) | 2026-01-02 | [7](KoreanLaw/Source/FinancialInstitutions.lean) | 1 | [2](KoreanLaw/FinancialInstitutions.lean) |
| [공적자금상환기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277239&efYd=20260102) | 2026-01-02 | [16](KoreanLaw/Source/PublicFundsRedemption.lean) | 0 | [7](KoreanLaw/PublicFundsRedemption.lean) |
| [공적자금관리 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277237&efYd=20260102) | 2026-01-02 | [25](KoreanLaw/Source/PublicFunds.lean) | 0 | [9](KoreanLaw/PublicFunds.lean) |
| [국내재산 도피 방지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=103962&efYd=20100331) | 2010-03-31 | [5](KoreanLaw/Source/CapitalFlight.lean) | 1 | [4](KoreanLaw/CapitalFlight.lean) |
| [금융중심지의 조성과 발전에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=117424&efYd=20120401) | 2012-04-01 | [14](KoreanLaw/Source/FinancialHubs.lean) | 0 | [7](KoreanLaw/FinancialHubs.lean) |
| [기업구조조정투자회사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224999&efYd=20211230) | 2021-12-30 | [66](KoreanLaw/Source/RestructuringFunds.lean) | 0 | [22](KoreanLaw/RestructuringFunds.lean) |
| [대한민국과 미합중국 간 전략적투자의 운영 및 관리를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284615&efYd=20260618) | 2026-06-18 | [55](KoreanLaw/Source/StrategicInvestment.lean) | 0 | [24](KoreanLaw/StrategicInvestment.lean) |
| [사회기반시설에 대한 민간투자법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284361&efYd=20260918) | 2026-09-18 | [98](KoreanLaw/Source/PrivateInfrastructure.lean) | 0 | [35](KoreanLaw/PrivateInfrastructure.lean) |
| [우편대체법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=218907&efYd=20201210) | 2020-12-10 | [33](KoreanLaw/Source/PostalGiro.lean) | 6 | [7](KoreanLaw/PostalGiro.lean) |
| [우편환법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=212091&efYd=20191210) | 2019-12-10 | [21](KoreanLaw/Source/PostalMoneyOrders.lean) | 0 | [6](KoreanLaw/PostalMoneyOrders.lean) |
| [원자력손해배상 보상계약에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=218845&efYd=20200609) | 2020-06-09 | [19](KoreanLaw/Source/NuclearIndemnity.lean) | 1 | [7](KoreanLaw/NuclearIndemnity.lean) |
| [자본시장과 금융투자업에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289411&efYd=20261209) | 2026-12-09 | [599](KoreanLaw/Source/CapitalMarkets.lean) | 35 | [244](KoreanLaw/CapitalMarkets.lean) |
| [자산재평가법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=210340&efYd=20200828) | 2020-08-28 | [41](KoreanLaw/Source/AssetRevaluation.lean) | 7 | [4](KoreanLaw/AssetRevaluation.lean) |
| [전자어음의 발행 및 유통에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=218913&efYd=20201210) | 2020-12-10 | [26](KoreanLaw/Source/ElectronicNotes.lean) | 0 | [8](KoreanLaw/ElectronicNotes.lean) |
| [주식ㆍ사채 등의 전자등록에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267561&efYd=20241231) | 2024-12-31 | [75](KoreanLaw/Source/ElectronicSecurities.lean) | 0 | [26](KoreanLaw/ElectronicSecurities.lean) |
| [한국조폐공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276157&efYd=20260102) | 2026-01-02 | [24](KoreanLaw/Source/Mint.lean) | 1 | [11](KoreanLaw/Mint.lean) |

</details>

<details>
<summary>근로·사회보장</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [고용보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286253&efYd=20261127) | 2026-11-27 | [147](KoreanLaw/Source/EmploymentInsurance.lean) | 5 | [42](KoreanLaw/EmploymentInsurance.lean) |
| [국민연금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291347&efYd=20261020) | 2026-10-20 | [164](KoreanLaw/Source/NationalPension.lean) | 5 | [78](KoreanLaw/NationalPension.lean) |
| [국민연금과 직역연금의 연계에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286215&efYd=20260526) | 2026-05-26 | [34](KoreanLaw/Source/PensionLinkage.lean) | 1 | [11](KoreanLaw/PensionLinkage.lean) |
| [근로자퇴직급여 보장법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284455&efYd=20260918) | 2026-09-18 | [68](KoreanLaw/Source/RetirementBenefits.lean) | 0 | [30](KoreanLaw/RetirementBenefits.lean) |
| [기간제 및 단시간근로자 보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285375&efYd=20261208) | 2026-12-08 | [26](KoreanLaw/Source/FixedTermWork.lean) | 0 | [11](KoreanLaw/FixedTermWork.lean) |
| [파견근로자 보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286257&efYd=20260526) | 2026-05-26 | [50](KoreanLaw/Source/DispatchedWorkers.lean) | 0 | [16](KoreanLaw/DispatchedWorkers.lean) |
| [외국인근로자의 고용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286817&efYd=20261210) | 2026-12-10 | [45](KoreanLaw/Source/ForeignWorkers.lean) | 0 | [20](KoreanLaw/ForeignWorkers.lean) |
| [남녀고용평등과 일ㆍ가정 양립 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286255&efYd=20261127) | 2026-11-27 | [72](KoreanLaw/Source/EqualEmployment.lean) | 0 | [26](KoreanLaw/EqualEmployment.lean) |
| [고용상 연령차별금지 및 고령자고용촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243057&efYd=20220610) | 2022-06-10 | [41](KoreanLaw/Source/AgeDiscrimination.lean) | 1 | [13](KoreanLaw/AgeDiscrimination.lean) |
| [청년고용촉진 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284459&efYd=20260918) | 2026-09-18 | [24](KoreanLaw/Source/YouthEmployment.lean) | 1 | [5](KoreanLaw/YouthEmployment.lean) |
| [구직자 취업촉진 및 생활안정지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253641&efYd=20240209) | 2024-02-09 | [40](KoreanLaw/Source/JobSeekers.lean) | 0 | [18](KoreanLaw/JobSeekers.lean) |
| [국민 평생 직업능력 개발법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=247245&efYd=20230704) | 2023-07-04 | [86](KoreanLaw/Source/VocationalSkills.lean) | 2 | [35](KoreanLaw/VocationalSkills.lean) |
| [국가기술자격법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243041&efYd=20220610) | 2022-06-10 | [42](KoreanLaw/Source/TechnicalQualifications.lean) | 0 | [16](KoreanLaw/TechnicalQualifications.lean) |
| [공인노무사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243059&efYd=20221211) | 2022-12-11 | [56](KoreanLaw/Source/LaborAttorneys.lean) | 7 | [19](KoreanLaw/LaborAttorneys.lean) |
| [공무원의 노동조합 설립 및 운영 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243037&efYd=20231211) | 2023-12-11 | [20](KoreanLaw/Source/OfficialsUnions.lean) | 0 | [9](KoreanLaw/OfficialsUnions.lean) |
| [교원의 노동조합 설립 및 운영 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243039&efYd=20231211) | 2023-12-11 | [18](KoreanLaw/Source/TeachersUnions.lean) | 1 | [7](KoreanLaw/TeachersUnions.lean) |
| [경제사회노동위원회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276841&efYd=20260102) | 2026-01-02 | [20](KoreanLaw/Source/LaborCouncil.lean) | 0 | [6](KoreanLaw/LaborCouncil.lean) |
| [사회적기업 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286815&efYd=20261210) | 2026-12-10 | [29](KoreanLaw/Source/SocialEnterprises.lean) | 1 | [12](KoreanLaw/SocialEnterprises.lean) |
| [긴급복지지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270789&efYd=20251023) | 2025-10-23 | [23](KoreanLaw/Source/EmergencyWelfare.lean) | 0 | [6](KoreanLaw/EmergencyWelfare.lean) |
| [노인장기요양보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286217&efYd=20261127) | 2026-11-27 | [94](KoreanLaw/Source/LongTermCare.lean) | 2 | [37](KoreanLaw/LongTermCare.lean) |
| [사회서비스 이용 및 이용권 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257855&efYd=20250103) | 2025-01-03 | [47](KoreanLaw/Source/SocialVouchers.lean) | 0 | [23](KoreanLaw/SocialVouchers.lean) |
| [기초연금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276657&efYd=20251001) | 2025-10-01 | [33](KoreanLaw/Source/BasicPension.lean) | 0 | [18](KoreanLaw/BasicPension.lean) |
| [산업재해보상보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283459&efYd=20260701) | 2026-07-01 | [161](KoreanLaw/Source/WorkersCompensation.lean) | 2 | [49](KoreanLaw/WorkersCompensation.lean) |
| [채용절차의 공정화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=218301&efYd=20200526) | 2020-05-26 | [19](KoreanLaw/Source/HiringProcedures.lean) | 0 | [5](KoreanLaw/HiringProcedures.lean) |
| [노동감독관 직무집행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285371&efYd=20261208) | 2026-12-08 | [43](KoreanLaw/Source/LaborInspection.lean) | 0 | [10](KoreanLaw/LaborInspection.lean) |
| [노동위원회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=232203&efYd=20220519) | 2022-05-19 | [45](KoreanLaw/Source/LaborCommission.lean) | 0 | [17](KoreanLaw/LaborCommission.lean) |
| [사회복지사 등의 처우 및 지위 향상을 위한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281927&efYd=20260701) | 2026-07-01 | [16](KoreanLaw/Source/SocialWorkers.lean) | 0 | [10](KoreanLaw/SocialWorkers.lean) |
| [가사근로자의 고용개선 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=232959&efYd=20220616) | 2022-06-16 | [28](KoreanLaw/Source/DomesticWorkers.lean) | 0 | [10](KoreanLaw/DomesticWorkers.lean) |
| [건설근로자의 고용개선 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=234693&efYd=20220218) | 2022-02-18 | [42](KoreanLaw/Source/ConstructionWorkers.lean) | 3 | [17](KoreanLaw/ConstructionWorkers.lean) |
| [산업전환에 따른 고용안정 지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286567&efYd=20260602) | 2026-06-02 | [17](KoreanLaw/Source/IndustrialTransition.lean) | 0 | [6](KoreanLaw/IndustrialTransition.lean) |
| [고용보험 및 산업재해보상보험의 보험료징수 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285369&efYd=20261008) | 2026-10-08 | [95](KoreanLaw/Source/InsurancePremiums.lean) | 2 | [41](KoreanLaw/InsurancePremiums.lean) |
| [공무원직장협의회의 설립ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=241913&efYd=20221027) | 2022-10-27 | [9](KoreanLaw/Source/OfficialCouncils.lean) | 0 | [4](KoreanLaw/OfficialCouncils.lean) |
| [국민기초생활 보장법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276653&efYd=20251001) | 2025-10-01 | [85](KoreanLaw/Source/BasicLivelihood.lean) | 2 | [34](KoreanLaw/BasicLivelihood.lean) |
| [근로자참여 및 협력증진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243063&efYd=20221211) | 2022-12-11 | [34](KoreanLaw/Source/LaborParticipation.lean) | 0 | [16](KoreanLaw/LaborParticipation.lean) |
| [노사관계 발전 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=180465&efYd=20160127) | 2016-01-27 | [10](KoreanLaw/Source/LaborRelationsSupport.lean) | 0 | [3](KoreanLaw/LaborRelationsSupport.lean) |
| [노인 일자리 및 사회활동 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267415&efYd=20260101) | 2026-01-01 | [32](KoreanLaw/Source/SeniorJobs.lean) | 0 | [10](KoreanLaw/SeniorJobs.lean) |
| [사회복지공동모금회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281925&efYd=20260331) | 2026-03-31 | [44](KoreanLaw/Source/CommunityChest.lean) | 0 | [15](KoreanLaw/CommunityChest.lean) |
| [장애인고용촉진 및 직업재활법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279737&efYd=20260512) | 2026-05-12 | [107](KoreanLaw/Source/DisabilityEmployment.lean) | 1 | [32](KoreanLaw/DisabilityEmployment.lean) |
| [장애인연금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276683&efYd=20251001) | 2025-10-01 | [31](KoreanLaw/Source/DisabilityPension.lean) | 0 | [15](KoreanLaw/DisabilityPension.lean) |
| [직업안정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286819&efYd=20261210) | 2026-12-10 | [67](KoreanLaw/Source/EmploymentServices.lean) | 6 | [19](KoreanLaw/EmploymentServices.lean) |
| [산업안전보건법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285379&efYd=20261208) | 2026-12-08 | [184](KoreanLaw/Source/OccupationalSafety.lean) | 0 | [62](KoreanLaw/OccupationalSafety.lean) |
| [임금채권보장법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285383&efYd=20261208) | 2026-12-08 | [41](KoreanLaw/Source/WageGuarantee.lean) | 0 | [13](KoreanLaw/WageGuarantee.lean) |
| [필수업무 지정 및 종사자 보호ㆍ지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276859&efYd=20260102) | 2026-01-02 | [16](KoreanLaw/Source/EssentialWorkers.lean) | 0 | [6](KoreanLaw/EssentialWorkers.lean) |
| [진폐의 예방과 진폐근로자의 보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253647&efYd=20230808) | 2023-08-08 | [45](KoreanLaw/Source/Pneumoconiosis.lean) | 3 | [12](KoreanLaw/Pneumoconiosis.lean) |
| [산업현장 일학습병행 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=234773&efYd=20220218) | 2022-02-18 | [42](KoreanLaw/Source/DualTraining.lean) | 0 | [17](KoreanLaw/DualTraining.lean) |
| [직업교육훈련 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276195&efYd=20251001) | 2025-10-01 | [37](KoreanLaw/Source/VocationalTraining.lean) | 2 | [11](KoreanLaw/VocationalTraining.lean) |
| [숙련기술장려법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252725&efYd=20230718) | 2023-07-18 | [29](KoreanLaw/Source/SkilledWorkers.lean) | 0 | [7](KoreanLaw/SkilledWorkers.lean) |
| [농어업고용인력 지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273321&efYd=20260215) | 2026-02-15 | [28](KoreanLaw/Source/FarmLabor.lean) | 0 | [11](KoreanLaw/FarmLabor.lean) |
| [농어업인의 안전보험 및 안전재해예방에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255855&efYd=20240501) | 2024-05-01 | [27](KoreanLaw/Source/FarmersInsurance.lean) | 0 | [10](KoreanLaw/FarmersInsurance.lean) |
| [어선원 및 어선 재해보상보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283875&efYd=20260911) | 2026-09-11 | [99](KoreanLaw/Source/SeafarerAccidents.lean) | 0 | [29](KoreanLaw/SeafarerAccidents.lean) |
| [사회서비스 지원 및 사회서비스원 설립ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270407&efYd=20251002) | 2025-10-02 | [46](KoreanLaw/Source/SocialServices.lean) | 0 | [15](KoreanLaw/SocialServices.lean) |
| [의사상자 등 예우 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276679&efYd=20251001) | 2025-10-01 | [23](KoreanLaw/Source/PublicRescuers.lean) | 0 | [7](KoreanLaw/PublicRescuers.lean) |
| [체육인 복지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286111&efYd=20261120) | 2026-11-20 | [31](KoreanLaw/Source/AthleteWelfare.lean) | 0 | [11](KoreanLaw/AthleteWelfare.lean) |
| [제대군인지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285541&efYd=20261022) | 2026-10-22 | [44](KoreanLaw/Source/VeteransSupport.lean) | 8 | [15](KoreanLaw/VeteransSupport.lean) |
| [농어촌주민의 보건복지 증진을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270393&efYd=20251002) | 2025-10-02 | [33](KoreanLaw/Source/RuralWelfare.lean) | 0 | [8](KoreanLaw/RuralWelfare.lean) |
| [국가유공자 등 예우 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289309&efYd=20260908) | 2026-09-08 | [149](KoreanLaw/Source/MeritoriousPersons.lean) | 19 | [45](KoreanLaw/MeritoriousPersons.lean) |
| [보훈보상대상자 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289311&efYd=20260908) | 2026-09-08 | [88](KoreanLaw/Source/VeteransCompensation.lean) | 0 | [29](KoreanLaw/VeteransCompensation.lean) |
| [독립유공자예우에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286347&efYd=20261203) | 2026-12-03 | [61](KoreanLaw/Source/IndependencePatriots.lean) | 6 | [17](KoreanLaw/IndependencePatriots.lean) |
| [참전유공자 예우 및 단체설립에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289313&efYd=20260908) | 2026-09-08 | [75](KoreanLaw/Source/WarVeterans.lean) | 7 | [28](KoreanLaw/WarVeterans.lean) |
| [한국산업인력공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279745&efYd=20260212) | 2026-02-12 | [33](KoreanLaw/Source/WorkforceDevelopment.lean) | 3 | [6](KoreanLaw/WorkforceDevelopment.lean) |
| [중소기업 인력지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268811&efYd=20260201) | 2026-02-01 | [53](KoreanLaw/Source/SmeWorkforce.lean) | 2 | [13](KoreanLaw/SmeWorkforce.lean) |
| [소상공인 보호 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286259&efYd=20261127) | 2026-11-27 | [58](KoreanLaw/Source/MicrobusinessSupport.lean) | 4 | [18](KoreanLaw/MicrobusinessSupport.lean) |
| [선원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291275&efYd=20261027) | 2026-10-27 | [204](KoreanLaw/Source/Seafarers.lean) | 2 | [77](KoreanLaw/Seafarers.lean) |
| [선박직원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273685&efYd=20251217) | 2025-12-17 | [40](KoreanLaw/Source/ShipOfficers.lean) | 2 | [19](KoreanLaw/ShipOfficers.lean) |
| [택시운송사업의 발전에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285965&efYd=20261113) | 2026-11-13 | [25](KoreanLaw/Source/TaxiDevelopment.lean) | 0 | [12](KoreanLaw/TaxiDevelopment.lean) |
| [퇴직교원 평생교육활동 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=122406&efYd=20190801) | 2019-08-01 | [17](KoreanLaw/Source/RetiredEducators.lean) | 0 | [4](KoreanLaw/RetiredEducators.lean) |
| [생활물류서비스산업발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280107&efYd=20261203) | 2026-12-03 | [58](KoreanLaw/Source/ParcelDelivery.lean) | 1 | [27](KoreanLaw/ParcelDelivery.lean) |
| [군인보수법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269911&efYd=20260319) | 2026-03-19 | [25](KoreanLaw/Source/ServicePay.lean) | 3 | [4](KoreanLaw/ServicePay.lean) |
| [군인공제회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258059&efYd=20240710) | 2024-07-10 | [30](KoreanLaw/Source/MilitaryMutual.lean) | 1 | [8](KoreanLaw/MilitaryMutual.lean) |
| [대체역의 편입 및 복무 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285515&efYd=20260421) | 2026-04-21 | [29](KoreanLaw/Source/AlternativeService.lean) | 0 | [12](KoreanLaw/AlternativeService.lean) |
| [병역법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286867&efYd=20261210) | 2026-12-10 | [174](KoreanLaw/Source/Conscription.lean) | 7 | [92](KoreanLaw/Conscription.lean) |
| [소방공무원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=261437&efYd=20240814) | 2024-08-14 | [36](KoreanLaw/Source/FireOfficials.lean) | 0 | [12](KoreanLaw/FireOfficials.lean) |
| [공무원 노동조합 관련 해직공무원등의 복직 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228479&efYd=20210413) | 2021-04-13 | [15](KoreanLaw/Source/DismissedCivilServants.lean) | 0 | [11](KoreanLaw/DismissedCivilServants.lean) |
| [고령친화산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286723&efYd=20260910) | 2026-09-10 | [16](KoreanLaw/Source/SeniorIndustry.lean) | 0 | [4](KoreanLaw/SeniorIndustry.lean) |
| [경찰공제회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260237&efYd=20240514) | 2024-05-14 | [26](KoreanLaw/Source/PoliceMutual.lean) | 0 | [6](KoreanLaw/PoliceMutual.lean) |
| [과학기술인공제회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268723&efYd=20260201) | 2026-02-01 | [36](KoreanLaw/Source/ScientistsMutual.lean) | 0 | [14](KoreanLaw/ScientistsMutual.lean) |
| [교정공제회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=222423&efYd=20201020) | 2020-10-20 | [27](KoreanLaw/Source/CorrectionsMutual.lean) | 0 | [5](KoreanLaw/CorrectionsMutual.lean) |
| [국방전직교육원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248501&efYd=20230605) | 2023-06-05 | [29](KoreanLaw/Source/VeteransEmployment.lean) | 0 | [4](KoreanLaw/VeteransEmployment.lean) |
| [군인복지기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=206020&efYd=20190625) | 2019-06-25 | [14](KoreanLaw/Source/MilitaryWelfareFund.lean) | 1 | [2](KoreanLaw/MilitaryWelfareFund.lean) |
| [대한소방공제회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=202889&efYd=20180928) | 2018-09-28 | [28](KoreanLaw/Source/FireMutual.lean) | 0 | [6](KoreanLaw/FireMutual.lean) |
| [대한지방행정공제회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257199&efYd=20231226) | 2023-12-26 | [27](KoreanLaw/Source/LocalOfficialsMutual.lean) | 0 | [6](KoreanLaw/LocalOfficialsMutual.lean) |
| [도시형소공인 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277115&efYd=20251001) | 2025-10-01 | [24](KoreanLaw/Source/UrbanMakers.lean) | 0 | [8](KoreanLaw/UrbanMakers.lean) |
| [마을기업 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273375&efYd=20260815) | 2026-08-15 | [22](KoreanLaw/Source/VillageEnterprises.lean) | 0 | [10](KoreanLaw/VillageEnterprises.lean) |
| [산림복지 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285921&efYd=20261113) | 2026-11-13 | [70](KoreanLaw/Source/ForestWelfare.lean) | 2 | [28](KoreanLaw/ForestWelfare.lean) |
| [여성농어업인 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255843&efYd=20240501) | 2024-05-01 | [18](KoreanLaw/Source/RuralWomen.lean) | 0 | [4](KoreanLaw/RuralWomen.lean) |
| [임용결격공무원 등에 대한 퇴직보상금지급 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=212127&efYd=20200611) | 2020-06-11 | [9](KoreanLaw/Source/DisqualifiedBenefits.lean) | 1 | [2](KoreanLaw/DisqualifiedBenefits.lean) |
| [주한미군 소속 한국인 근로자의 지원을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=217981&efYd=20200820) | 2020-08-20 | [9](KoreanLaw/Source/UsForcesWorkers.lean) | 0 | [5](KoreanLaw/UsForcesWorkers.lean) |
| [직능인 경제활동 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195116&efYd=20170726) | 2017-07-26 | [9](KoreanLaw/Source/ProfessionalGroups.lean) | 0 | [3](KoreanLaw/ProfessionalGroups.lean) |
| [한국고용노동교육원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243067&efYd=20220610) | 2022-06-10 | [25](KoreanLaw/Source/LaborEducation.lean) | 0 | [6](KoreanLaw/LaborEducation.lean) |
| [한국교직원공제회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286297&efYd=20261127) | 2026-11-27 | [32](KoreanLaw/Source/TeachersMutual.lean) | 0 | [7](KoreanLaw/TeachersMutual.lean) |
| [경비교도대 폐지에 따른 보상 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=183520&efYd=20161130) | 2016-11-30 | [4](KoreanLaw/Source/PrisonGuardCompensation.lean) | 0 | [2](KoreanLaw/PrisonGuardCompensation.lean) |
| [고용보험ㆍ산업재해보상보험의 보험관계 성립신고 등의 촉진을 위한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=91137&efYd=20090107) | 2009-01-07 | [9](KoreanLaw/Source/InsuranceNotification.lean) | 0 | [3](KoreanLaw/InsuranceNotification.lean) |
| [공무원 재해보상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290225&efYd=20261002) | 2026-10-02 | [69](KoreanLaw/Source/OfficialCompensation.lean) | 0 | [26](KoreanLaw/OfficialCompensation.lean) |
| [공무원연금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290745&efYd=20261002) | 2026-10-02 | [95](KoreanLaw/Source/OfficialPension.lean) | 0 | [38](KoreanLaw/OfficialPension.lean) |
| [국제협력요원 제도 폐지에 따른 순직 심사 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248487&efYd=20230605) | 2023-06-05 | [8](KoreanLaw/Source/CooperationPersonnel.lean) | 0 | [4](KoreanLaw/CooperationPersonnel.lean) |
| [노동절 제정에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279809&efYd=20251111) | 2025-11-11 | [1](KoreanLaw/Source/LaborDay.lean) | 0 | [1](KoreanLaw/LaborDay.lean) |
| [노후준비 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286725&efYd=20260910) | 2026-09-10 | [25](KoreanLaw/Source/RetirementPlanning.lean) | 0 | [12](KoreanLaw/RetirementPlanning.lean) |
| [사립학교교직원 연금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290719&efYd=20261002) | 2026-10-02 | [81](KoreanLaw/Source/PrivateSchoolPension.lean) | 3 | [21](KoreanLaw/PrivateSchoolPension.lean) |
| [사회보장급여의 이용ㆍ제공 및 수급권자 발굴에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285335&efYd=20261008) | 2026-10-08 | [65](KoreanLaw/Source/SocialBenefits.lean) | 1 | [19](KoreanLaw/SocialBenefits.lean) |
| [장애인ㆍ노인 등을 위한 보조기기 지원 및 활용촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265917&efYd=20241022) | 2024-10-22 | [24](KoreanLaw/Source/AssistiveDevices.lean) | 0 | [8](KoreanLaw/AssistiveDevices.lean) |
| [장애인ㆍ노인ㆍ임산부 등의 편의증진 보장에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279759&efYd=20261112) | 2026-11-12 | [45](KoreanLaw/Source/Accessibility.lean) | 4 | [16](KoreanLaw/Accessibility.lean) |
| [중증장애인생산품 우선구매 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279741&efYd=20251111) | 2025-11-11 | [28](KoreanLaw/Source/DisabilityPurchasing.lean) | 1 | [12](KoreanLaw/DisabilityPurchasing.lean) |
| [파독 광부ㆍ간호사ㆍ간호조무사에 대한 지원 및 기념사업에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=219131&efYd=20210610) | 2021-06-10 | [6](KoreanLaw/Source/GermanWorkers.lean) | 0 | [1](KoreanLaw/GermanWorkers.lean) |
| [한국산업안전보건공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279743&efYd=20260212) | 2026-02-12 | [30](KoreanLaw/Source/SafetyAgency.lean) | 2 | [9](KoreanLaw/SafetyAgency.lean) |

</details>

<details>
<summary>가족·인권</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [가정폭력방지 및 피해자보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285393&efYd=20260708) | 2026-07-08 | [42](KoreanLaw/Source/DomesticViolencePrevention.lean) | 1 | [16](KoreanLaw/DomesticViolencePrevention.lean) |
| [가정폭력범죄의 처벌 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290603&efYd=20261002) | 2026-10-02 | [80](KoreanLaw/Source/DomesticViolence.lean) | 0 | [20](KoreanLaw/DomesticViolence.lean) |
| [스토킹방지 및 피해자보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285901&efYd=20260813) | 2026-08-13 | [18](KoreanLaw/Source/StalkingPrevention.lean) | 1 | [7](KoreanLaw/StalkingPrevention.lean) |
| [스토킹범죄의 처벌 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289995&efYd=20261002) | 2026-10-02 | [35](KoreanLaw/Source/Stalking.lean) | 1 | [12](KoreanLaw/Stalking.lean) |
| [성폭력방지 및 피해자보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290759&efYd=20261002) | 2026-10-02 | [47](KoreanLaw/Source/SexualViolencePrevention.lean) | 0 | [25](KoreanLaw/SexualViolencePrevention.lean) |
| [성폭력범죄의 처벌 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289993&efYd=20261002) | 2026-10-02 | [77](KoreanLaw/Source/SexualViolence.lean) | 2 | [45](KoreanLaw/SexualViolence.lean) |
| [인신매매등방지 및 피해자보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285381&efYd=20261208) | 2026-12-08 | [50](KoreanLaw/Source/TraffickingPrevention.lean) | 0 | [13](KoreanLaw/TraffickingPrevention.lean) |
| [장애인차별금지 및 권리구제 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279699&efYd=20251111) | 2025-11-11 | [53](KoreanLaw/Source/DisabilityDiscrimination.lean) | 0 | [8](KoreanLaw/DisabilityDiscrimination.lean) |
| [다문화가족지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286765&efYd=20261210) | 2026-12-10 | [26](KoreanLaw/Source/MulticulturalFamilies.lean) | 0 | [10](KoreanLaw/MulticulturalFamilies.lean) |
| [국내입양에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279709&efYd=20260512) | 2026-05-12 | [42](KoreanLaw/Source/DomesticAdoption.lean) | 0 | [14](KoreanLaw/DomesticAdoption.lean) |
| [국제입양에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279711&efYd=20260512) | 2026-05-12 | [35](KoreanLaw/Source/InternationalAdoption.lean) | 0 | [8](KoreanLaw/InternationalAdoption.lean) |
| [아이돌봄 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285395&efYd=20260423) | 2026-04-23 | [50](KoreanLaw/Source/ChildCare.lean) | 0 | [19](KoreanLaw/ChildCare.lean) |
| [아동학대범죄의 처벌 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289809&efYd=20261002) | 2026-10-02 | [72](KoreanLaw/Source/ChildAbuse.lean) | 0 | [20](KoreanLaw/ChildAbuse.lean) |
| [실종아동등의 보호 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279713&efYd=20260512) | 2026-05-12 | [29](KoreanLaw/Source/MissingChildren.lean) | 0 | [14](KoreanLaw/MissingChildren.lean) |
| [가족돌봄 등 위기아동ㆍ청년 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270215&efYd=20260326) | 2026-03-26 | [32](KoreanLaw/Source/YouthCarers.lean) | 0 | [11](KoreanLaw/YouthCarers.lean) |
| [가족친화 사회환경의 조성 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281949&efYd=20260701) | 2026-07-01 | [26](KoreanLaw/Source/FamilyFriendly.lean) | 0 | [12](KoreanLaw/FamilyFriendly.lean) |
| [청소년복지 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285871&efYd=20261113) | 2026-11-13 | [58](KoreanLaw/Source/YouthWelfare.lean) | 1 | [19](KoreanLaw/YouthWelfare.lean) |
| [학교 밖 청소년 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276911&efYd=20251001) | 2025-10-01 | [23](KoreanLaw/Source/OutOfSchoolYouth.lean) | 0 | [10](KoreanLaw/OutOfSchoolYouth.lean) |
| [노숙인 등의 복지 및 자립지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268883&efYd=20260201) | 2026-02-01 | [35](KoreanLaw/Source/Homelessness.lean) | 0 | [14](KoreanLaw/Homelessness.lean) |
| [고독사 예방 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254853&efYd=20240315) | 2024-03-15 | [22](KoreanLaw/Source/LonelyDeaths.lean) | 0 | [10](KoreanLaw/LonelyDeaths.lean) |
| [아동복지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290207&efYd=20261002) | 2026-10-02 | [111](KoreanLaw/Source/ChildWelfare.lean) | 3 | [48](KoreanLaw/ChildWelfare.lean) |
| [아동수당법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286729&efYd=20260910) | 2026-09-10 | [27](KoreanLaw/Source/ChildAllowance.lean) | 2 | [14](KoreanLaw/ChildAllowance.lean) |
| [아동ㆍ청소년의 성보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286829&efYd=20261210) | 2026-12-10 | [88](KoreanLaw/Source/ChildSexProtection.lean) | 5 | [42](KoreanLaw/ChildSexProtection.lean) |
| [양육비 이행확보 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285711&efYd=20261029) | 2026-10-29 | [48](KoreanLaw/Source/ChildSupport.lean) | 5 | [18](KoreanLaw/ChildSupport.lean) |
| [보호시설에 있는 미성년자의 후견 직무에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249869&efYd=20231012) | 2023-10-12 | [7](KoreanLaw/Source/MinorGuardians.lean) | 0 | [3](KoreanLaw/MinorGuardians.lean) |
| [헤이그 국제아동탈취협약 이행에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=130656&efYd=20130301) | 2013-03-01 | [17](KoreanLaw/Source/ChildAbduction.lean) | 0 | [7](KoreanLaw/ChildAbduction.lean) |
| [성별영향평가법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276879&efYd=20251001) | 2025-10-01 | [20](KoreanLaw/Source/GenderAssessment.lean) | 0 | [11](KoreanLaw/GenderAssessment.lean) |
| [발달장애인 권리보장 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290147&efYd=20261002) | 2026-10-02 | [50](KoreanLaw/Source/DevelopmentalDisabilities.lean) | 0 | [13](KoreanLaw/DevelopmentalDisabilities.lean) |
| [장애인활동 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267431&efYd=20241220) | 2024-12-20 | [57](KoreanLaw/Source/IndependentLiving.lean) | 0 | [27](KoreanLaw/IndependentLiving.lean) |
| [장애아동 복지지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267353&efYd=20251221) | 2025-12-21 | [48](KoreanLaw/Source/DisabledChildren.lean) | 0 | [18](KoreanLaw/DisabledChildren.lean) |
| [결혼중개업의 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281951&efYd=20260701) | 2026-07-01 | [40](KoreanLaw/Source/MarriageBrokers.lean) | 1 | [18](KoreanLaw/MarriageBrokers.lean) |
| [남북 이산가족 생사확인 및 교류 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259607&efYd=20240807) | 2024-08-07 | [20](KoreanLaw/Source/SeparatedFamilies.lean) | 0 | [7](KoreanLaw/SeparatedFamilies.lean) |
| [남북 주민 사이의 가족관계와 상속 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=179505&efYd=20160119) | 2016-01-19 | [23](KoreanLaw/Source/InterKoreanFamilies.lean) | 0 | [9](KoreanLaw/InterKoreanFamilies.lean) |
| [북한이탈주민의 보호 및 정착지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283937&efYd=20260911) | 2026-09-11 | [57](KoreanLaw/Source/DefectorSettlement.lean) | 1 | [22](KoreanLaw/DefectorSettlement.lean) |
| [북한인권법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258645&efYd=20240417) | 2024-04-17 | [17](KoreanLaw/Source/NorthKoreanRights.lean) | 0 | [9](KoreanLaw/NorthKoreanRights.lean) |
| [성매매방지 및 피해자보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290213&efYd=20261002) | 2026-10-02 | [39](KoreanLaw/Source/ProstitutionPrevention.lean) | 0 | [17](KoreanLaw/ProstitutionPrevention.lean) |
| [아동의 빈곤예방 및 지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270369&efYd=20251002) | 2025-10-02 | [12](KoreanLaw/Source/ChildPoverty.lean) | 0 | [6](KoreanLaw/ChildPoverty.lean) |
| [여성의 경제활동 촉진과 경력단절 예방법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281947&efYd=20260701) | 2026-07-01 | [23](KoreanLaw/Source/WomenCareers.lean) | 0 | [6](KoreanLaw/WomenCareers.lean) |
| [영유아보육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286057&efYd=20261120) | 2026-11-20 | [109](KoreanLaw/Source/ChildCareAct.lean) | 4 | [47](KoreanLaw/ChildCareAct.lean) |
| [한부모가족지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286821&efYd=20261210) | 2026-12-10 | [53](KoreanLaw/Source/SingleParentFamilies.lean) | 2 | [17](KoreanLaw/SingleParentFamilies.lean) |
| [국가인권위원회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288593&efYd=20261002) | 2026-10-02 | [77](KoreanLaw/Source/NationalHumanRights.lean) | 1 | [32](KoreanLaw/NationalHumanRights.lean) |
| [공익신고자 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285175&efYd=20261001) | 2026-10-01 | [43](KoreanLaw/Source/PublicReporting.lean) | 0 | [26](KoreanLaw/PublicReporting.lean) |
| [청소년활동 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276909&efYd=20260102) | 2026-01-02 | [95](KoreanLaw/Source/YouthActivities.lean) | 6 | [30](KoreanLaw/YouthActivities.lean) |
| [혼인신고특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=91380&efYd=20090130) | 2009-01-30 | [5](KoreanLaw/Source/MarriageReports.lean) | 0 | [2](KoreanLaw/MarriageReports.lean) |
| [재외국민의 가족관계등록 창설, 가족관계등록부 정정 및 가족관계등록부 정리에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=167953&efYd=20150701) | 2015-07-01 | [8](KoreanLaw/Source/OverseasFamilyRegister.lean) | 1 | [3](KoreanLaw/OverseasFamilyRegister.lean) |
| [부재선고에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=97990&efYd=20091229) | 2009-12-29 | [16](KoreanLaw/Source/AbsenceDeclaration.lean) | 4 | [4](KoreanLaw/AbsenceDeclaration.lean) |
| [효행 장려 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286739&efYd=20260910) | 2026-09-10 | [15](KoreanLaw/Source/FilialPiety.lean) | 0 | [5](KoreanLaw/FilialPiety.lean) |
| [건전가정의례의 정착 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276871&efYd=20251001) | 2025-10-01 | [8](KoreanLaw/Source/FamilyRites.lean) | 1 | [2](KoreanLaw/FamilyRites.lean) |
| [점자법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273359&efYd=20250814) | 2025-08-14 | [22](KoreanLaw/Source/Braille.lean) | 0 | [6](KoreanLaw/Braille.lean) |
| [한국수화언어법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279679&efYd=20260512) | 2026-05-12 | [20](KoreanLaw/Source/KoreanSign.lean) | 0 | [6](KoreanLaw/KoreanSign.lean) |
| [장애예술인 문화예술 활동 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=244739&efYd=20230328) | 2023-03-28 | [16](KoreanLaw/Source/DisabledArtists.lean) | 0 | [5](KoreanLaw/DisabledArtists.lean) |
| [재외국민보호를 위한 영사조력법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231661&efYd=20210420) | 2021-04-20 | [23](KoreanLaw/Source/ConsularAssistance.lean) | 0 | [8](KoreanLaw/ConsularAssistance.lean) |
| [사할린동포 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283853&efYd=20260911) | 2026-09-11 | [9](KoreanLaw/Source/SakhalinKoreans.lean) | 0 | [2](KoreanLaw/SakhalinKoreans.lean) |
| [고려인동포 합법적 체류자격 취득 및 정착 지원을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248485&efYd=20230605) | 2023-06-05 | [8](KoreanLaw/Source/Koryoin.lean) | 1 | [2](KoreanLaw/Koryoin.lean) |
| [해외이주법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249271&efYd=20230929) | 2023-09-29 | [22](KoreanLaw/Source/Emigration.lean) | 5 | [9](KoreanLaw/Emigration.lean) |
| [민주화운동 관련자 명예회복 및 보상 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=170988&efYd=20150518) | 2015-05-18 | [33](KoreanLaw/Source/Democratization.lean) | 0 | [12](KoreanLaw/Democratization.lean) |
| [제주4ㆍ3사건 진상규명 및 희생자 명예회복에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276337&efYd=20260102) | 2026-01-02 | [44](KoreanLaw/Source/JejuApril.lean) | 0 | [14](KoreanLaw/JejuApril.lean) |
| [4ㆍ16세월호참사 피해구제 및 지원 등을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284115&efYd=20260701) | 2026-07-01 | [49](KoreanLaw/Source/FerryVictims.lean) | 0 | [22](KoreanLaw/FerryVictims.lean) |
| [일제하 일본군위안부 피해자에 대한 보호ㆍ지원 및 기념사업 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283959&efYd=20260611) | 2026-06-11 | [22](KoreanLaw/Source/WartimeVictims.lean) | 0 | [7](KoreanLaw/WartimeVictims.lean) |
| [지뢰피해자 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=208452&efYd=20190601) | 2019-06-01 | [20](KoreanLaw/Source/MineVictims.lean) | 0 | [8](KoreanLaw/MineVictims.lean) |
| [영유아특별회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280393&efYd=20260101) | 2026-01-01 | [10](KoreanLaw/Source/EarlyEducationAccount.lean) | 0 | [1](KoreanLaw/EarlyEducationAccount.lean) |
| [5ㆍ18민주화운동 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=235549&efYd=20220701) | 2022-07-01 | [9](KoreanLaw/Source/May18Special.lean) | 0 | [3](KoreanLaw/May18Special.lean) |
| [3ㆍ15의거 참여자의 명예회복 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=233957&efYd=20220121) | 2022-01-21 | [11](KoreanLaw/Source/March15Restoration.lean) | 0 | [3](KoreanLaw/March15Restoration.lean) |
| [4ㆍ16세월호참사 진상규명 및 안전사회 건설 등을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284117&efYd=20260701) | 2026-07-01 | [53](KoreanLaw/Source/SewolTruth.lean) | 0 | [20](KoreanLaw/SewolTruth.lean) |
| [5ㆍ18민주유공자예우 및 단체설립에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289305&efYd=20260908) | 2026-09-08 | [119](KoreanLaw/Source/May18Merit.lean) | 6 | [39](KoreanLaw/May18Merit.lean) |
| [5ㆍ18민주화운동 관련자 보상 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289575&efYd=20260915) | 2026-09-15 | [32](KoreanLaw/Source/May18Compensation.lean) | 0 | [10](KoreanLaw/May18Compensation.lean) |
| [5ㆍ18민주화운동 진상규명을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260411&efYd=20240517) | 2024-05-17 | [74](KoreanLaw/Source/May18Inquiry.lean) | 0 | [27](KoreanLaw/May18Inquiry.lean) |
| [6ㆍ25전쟁 납북피해 진상규명 및 납북피해자 명예회복에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283683&efYd=20260828) | 2026-08-28 | [19](KoreanLaw/Source/WartimeAbduction.lean) | 0 | [8](KoreanLaw/WartimeAbduction.lean) |
| [6ㆍ25전쟁 전후 적 지역에서 활동한 비정규군 공로자 보상에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266675&efYd=20250401) | 2025-04-01 | [21](KoreanLaw/Source/IrregularWarfare.lean) | 0 | [10](KoreanLaw/IrregularWarfare.lean) |
| [거창사건등 관련자의 명예회복에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=149559&efYd=20140107) | 2014-01-07 | [8](KoreanLaw/Source/GeochangRestoration.lean) | 0 | [4](KoreanLaw/GeochangRestoration.lean) |
| [국군포로의 송환 및 대우 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258651&efYd=20240116) | 2024-01-16 | [28](KoreanLaw/Source/PrisonersOfWar.lean) | 1 | [9](KoreanLaw/PrisonersOfWar.lean) |
| [군사정전에 관한 협정 체결 이후 납북피해자의 보상 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231711&efYd=20211021) | 2021-10-21 | [31](KoreanLaw/Source/PostArmisticeAbduction.lean) | 0 | [14](KoreanLaw/PostArmisticeAbduction.lean) |
| [긴급조치 피해자 민사재심 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289301&efYd=20260908) | 2026-09-08 | [6](KoreanLaw/Source/EmergencyRetrial.lean) | 0 | [2](KoreanLaw/EmergencyRetrial.lean) |
| [노근리사건 희생자심사 및 명예회복에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=236229&efYd=20220420) | 2022-04-20 | [19](KoreanLaw/Source/Nogeunri.lean) | 0 | [9](KoreanLaw/Nogeunri.lean) |
| [대일항쟁기 강제동원 피해조사 및 국외강제동원 희생자 등 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=204775&efYd=20190117) | 2019-01-17 | [43](KoreanLaw/Source/ForcedMobilization.lean) | 0 | [20](KoreanLaw/ForcedMobilization.lean) |
| [대한노인회 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=180744&efYd=20160804) | 2016-08-04 | [11](KoreanLaw/Source/SeniorAssociation.lean) | 0 | [2](KoreanLaw/SeniorAssociation.lean) |
| [독도의용수비대 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248545&efYd=20230605) | 2023-06-05 | [23](KoreanLaw/Source/DokdoVolunteers.lean) | 0 | [7](KoreanLaw/DokdoVolunteers.lean) |
| [동의대 사건 희생자의 명예회복 및 보상에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277165&efYd=20260102) | 2026-01-02 | [16](KoreanLaw/Source/DongEuiVictims.lean) | 0 | [9](KoreanLaw/DongEuiVictims.lean) |
| [동학농민혁명 참여자 등의 명예회복에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=199779&efYd=20180320) | 2018-03-20 | [11](KoreanLaw/Source/DonghakRestoration.lean) | 0 | [4](KoreanLaw/DonghakRestoration.lean) |
| [민주화운동기념사업회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253951&efYd=20230816) | 2023-08-16 | [22](KoreanLaw/Source/DemocracyMemorial.lean) | 0 | [7](KoreanLaw/DemocracyMemorial.lean) |
| [부마민주항쟁 관련자의 명예회복 및 보상 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=241915&efYd=20220727) | 2022-07-27 | [39](KoreanLaw/Source/BumaRestoration.lean) | 0 | [17](KoreanLaw/BumaRestoration.lean) |
| [사회적 참사의 진상규명 및 안전사회 건설 등을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285357&efYd=20261008) | 2026-10-08 | [59](KoreanLaw/Source/SocialDisasters.lean) | 0 | [20](KoreanLaw/SocialDisasters.lean) |
| [삼청교육피해자의 명예회복 및 보상에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231327&efYd=20210413) | 2021-04-13 | [22](KoreanLaw/Source/Samcheong.lean) | 0 | [6](KoreanLaw/Samcheong.lean) |
| [서해 5도 지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246595&efYd=20221227) | 2022-12-27 | [20](KoreanLaw/Source/WestSeaIslands.lean) | 0 | [4](KoreanLaw/WestSeaIslands.lean) |
| [세월호 선체조사위원회의 설치 및 운영에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284131&efYd=20260701) | 2026-07-01 | [46](KoreanLaw/Source/SewolHull.lean) | 0 | [21](KoreanLaw/SewolHull.lean) |
| [시국사건관련 임용제외 교원의 피해회복을 위한 조치에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283253&efYd=20260226) | 2026-02-26 | [6](KoreanLaw/Source/ExcludedTeachers.lean) | 0 | [2](KoreanLaw/ExcludedTeachers.lean) |
| [여수ㆍ순천 10ㆍ19사건 진상규명 및 희생자 명예회복에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284135&efYd=20260701) | 2026-07-01 | [23](KoreanLaw/Source/YeosuSuncheon.lean) | 0 | [15](KoreanLaw/YeosuSuncheon.lean) |
| [유엔참전용사의 명예선양 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248555&efYd=20230605) | 2023-06-05 | [14](KoreanLaw/Source/UnVeterans.lean) | 0 | [5](KoreanLaw/UnVeterans.lean) |
| [인구감소지역 지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286735&efYd=20260910) | 2026-09-10 | [36](KoreanLaw/Source/ShrinkingAreas.lean) | 0 | [6](KoreanLaw/ShrinkingAreas.lean) |
| [일제강점하 반민족행위 진상규명에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=129307&efYd=20121022) | 2012-10-22 | [35](KoreanLaw/Source/CollaborationInquiry.lean) | 0 | [11](KoreanLaw/CollaborationInquiry.lean) |
| [한국인 원자폭탄 피해자 지원을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258101&efYd=20240710) | 2024-07-10 | [20](KoreanLaw/Source/AtomicBombSurvivors.lean) | 5 | [5](KoreanLaw/AtomicBombSurvivors.lean) |
| [한센인피해사건의 진상규명 및 피해자 지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284141&efYd=20260701) | 2026-07-01 | [14](KoreanLaw/Source/HansenVictims.lean) | 0 | [8](KoreanLaw/HansenVictims.lean) |

</details>

<details>
<summary>보건·의료</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [암관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281931&efYd=20260331) | 2026-03-31 | [61](KoreanLaw/Source/Cancer.lean) | 8 | [17](KoreanLaw/Cancer.lean) |
| [치매관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257869&efYd=20240703) | 2024-07-03 | [30](KoreanLaw/Source/Dementia.lean) | 0 | [15](KoreanLaw/Dementia.lean) |
| [희귀질환관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266647&efYd=20250604) | 2025-06-04 | [26](KoreanLaw/Source/RareDiseases.lean) | 0 | [9](KoreanLaw/RareDiseases.lean) |
| [후천성면역결핍증 예방법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=220905&efYd=20200912) | 2020-09-12 | [31](KoreanLaw/Source/AidsPrevention.lean) | 5 | [10](KoreanLaw/AidsPrevention.lean) |
| [구강보건법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251785&efYd=20250614) | 2025-06-14 | [27](KoreanLaw/Source/OralHealth.lean) | 1 | [8](KoreanLaw/OralHealth.lean) |
| [국민영양관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257757&efYd=20240703) | 2024-07-03 | [32](KoreanLaw/Source/Nutrition.lean) | 1 | [11](KoreanLaw/Nutrition.lean) |
| [건강기능식품에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285331&efYd=20261008) | 2026-10-08 | [63](KoreanLaw/Source/HealthFoods.lean) | 8 | [31](KoreanLaw/HealthFoods.lean) |
| [어린이 식생활안전관리 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253663&efYd=20240209) | 2024-02-09 | [35](KoreanLaw/Source/ChildNutrition.lean) | 2 | [14](KoreanLaw/ChildNutrition.lean) |
| [식생활교육지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269949&efYd=20250919) | 2025-09-19 | [33](KoreanLaw/Source/DietaryEducation.lean) | 0 | [11](KoreanLaw/DietaryEducation.lean) |
| [먹는물관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276727&efYd=20251001) | 2025-10-01 | [75](KoreanLaw/Source/DrinkingWater.lean) | 6 | [29](KoreanLaw/DrinkingWater.lean) |
| [혈액관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238113&efYd=20230622) | 2023-06-22 | [42](KoreanLaw/Source/BloodManagement.lean) | 0 | [19](KoreanLaw/BloodManagement.lean) |
| [호스피스ㆍ완화의료 및 임종과정에 있는 환자의 연명의료결정에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279765&efYd=20261112) | 2026-11-12 | [45](KoreanLaw/Source/LifeSustainingTreatment.lean) | 0 | [23](KoreanLaw/LifeSustainingTreatment.lean) |
| [생명윤리 및 안전에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276665&efYd=20251001) | 2025-10-01 | [75](KoreanLaw/Source/Bioethics.lean) | 0 | [24](KoreanLaw/Bioethics.lean) |
| [의료기사 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283897&efYd=20260911) | 2026-09-11 | [38](KoreanLaw/Source/MedicalTechnicians.lean) | 0 | [20](KoreanLaw/MedicalTechnicians.lean) |
| [보건의료인력지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281923&efYd=20260701) | 2026-07-01 | [21](KoreanLaw/Source/HealthWorkforce.lean) | 0 | [8](KoreanLaw/HealthWorkforce.lean) |
| [지방의료원의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228601&efYd=20220113) | 2022-01-13 | [35](KoreanLaw/Source/LocalHospitals.lean) | 0 | [10](KoreanLaw/LocalHospitals.lean) |
| [보건의료기술 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279703&efYd=20260212) | 2026-02-12 | [54](KoreanLaw/Source/HealthTechnology.lean) | 0 | [17](KoreanLaw/HealthTechnology.lean) |
| [체외진단의료기기법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285349&efYd=20261008) | 2026-10-08 | [36](KoreanLaw/Source/InVitroDiagnostics.lean) | 0 | [15](KoreanLaw/InVitroDiagnostics.lean) |
| [화장품법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286275&efYd=20261127) | 2026-11-27 | [64](KoreanLaw/Source/Cosmetics.lean) | 8 | [24](KoreanLaw/Cosmetics.lean) |
| [위기 임신 및 보호출산 지원과 아동 보호에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279721&efYd=20260512) | 2026-05-12 | [26](KoreanLaw/Source/CrisisPregnancy.lean) | 0 | [8](KoreanLaw/CrisisPregnancy.lean) |
| [간호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283885&efYd=20260911) | 2026-09-11 | [47](KoreanLaw/Source/Nursing.lean) | 0 | [19](KoreanLaw/Nursing.lean) |
| [감염병의 예방 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286759&efYd=20261210) | 2026-12-10 | [141](KoreanLaw/Source/InfectiousDiseases.lean) | 0 | [57](KoreanLaw/InfectiousDiseases.lean) |
| [응급의료에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286763&efYd=20261210) | 2026-12-10 | [103](KoreanLaw/Source/EmergencyMedicine.lean) | 0 | [41](KoreanLaw/EmergencyMedicine.lean) |
| [의료ㆍ요양 등 지역 돌봄의 통합지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286733&efYd=20260910) | 2026-09-10 | [30](KoreanLaw/Source/IntegratedCare.lean) | 0 | [11](KoreanLaw/IntegratedCare.lean) |
| [의료사고 피해구제 및 의료분쟁 조정 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265473&efYd=20250621) | 2025-06-21 | [59](KoreanLaw/Source/MedicalDisputes.lean) | 0 | [23](KoreanLaw/MedicalDisputes.lean) |
| [재난적의료비 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286717&efYd=20261210) | 2026-12-10 | [30](KoreanLaw/Source/CatastrophicExpenses.lean) | 1 | [10](KoreanLaw/CatastrophicExpenses.lean) |
| [정신건강증진 및 정신질환자 복지서비스 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285345&efYd=20261008) | 2026-10-08 | [102](KoreanLaw/Source/MentalHealth.lean) | 0 | [47](KoreanLaw/MentalHealth.lean) |
| [의료급여법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252715&efYd=20250719) | 2025-07-19 | [50](KoreanLaw/Source/MedicalAid.lean) | 0 | [20](KoreanLaw/MedicalAid.lean) |
| [장기등 이식에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290657&efYd=20261002) | 2026-10-02 | [60](KoreanLaw/Source/OrganTransplant.lean) | 0 | [32](KoreanLaw/OrganTransplant.lean) |
| [환자안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265481&efYd=20250621) | 2025-06-21 | [24](KoreanLaw/Source/PatientSafety.lean) | 0 | [13](KoreanLaw/PatientSafety.lean) |
| [결핵예방법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277213&efYd=20251001) | 2025-10-01 | [41](KoreanLaw/Source/Tuberculosis.lean) | 0 | [18](KoreanLaw/Tuberculosis.lean) |
| [공공보건의료에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=242991&efYd=20230611) | 2023-06-11 | [27](KoreanLaw/Source/PublicHealthCare.lean) | 0 | [11](KoreanLaw/PublicHealthCare.lean) |
| [공중위생관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279683&efYd=20261112) | 2026-11-12 | [38](KoreanLaw/Source/PublicHygiene.lean) | 1 | [14](KoreanLaw/PublicHygiene.lean) |
| [국립대학병원 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283359&efYd=20260820) | 2026-08-20 | [26](KoreanLaw/Source/UniversityHospitals.lean) | 0 | [5](KoreanLaw/UniversityHospitals.lean) |
| [모자보건법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286727&efYd=20260910) | 2026-09-10 | [65](KoreanLaw/Source/MaternalHealth.lean) | 6 | [24](KoreanLaw/MaternalHealth.lean) |
| [식품등 기부 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=208466&efYd=20190423) | 2019-04-23 | [16](KoreanLaw/Source/FoodDonations.lean) | 0 | [9](KoreanLaw/FoodDonations.lean) |
| [식품 등의 표시ㆍ광고에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286269&efYd=20261127) | 2026-11-27 | [37](KoreanLaw/Source/FoodLabeling.lean) | 0 | [18](KoreanLaw/FoodLabeling.lean) |
| [식품위생법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285339&efYd=20261008) | 2026-10-08 | [146](KoreanLaw/Source/FoodSanitation.lean) | 27 | [54](KoreanLaw/FoodSanitation.lean) |
| [의료기기법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286715&efYd=20261210) | 2026-12-10 | [96](KoreanLaw/Source/MedicalDevices.lean) | 3 | [44](KoreanLaw/MedicalDevices.lean) |
| [의료법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280431&efYd=20261224) | 2026-12-24 | [156](KoreanLaw/Source/MedicalService.lean) | 17 | [55](KoreanLaw/MedicalService.lean) |
| [약사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289921&efYd=20261223) | 2026-12-23 | [221](KoreanLaw/Source/Pharmaceuticals.lean) | 7 | [101](KoreanLaw/Pharmaceuticals.lean) |
| [지역보건법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265479&efYd=20250621) | 2025-06-21 | [36](KoreanLaw/Source/RegionalHealth.lean) | 0 | [14](KoreanLaw/RegionalHealth.lean) |
| [디지털의료제품법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285333&efYd=20261008) | 2026-10-08 | [61](KoreanLaw/Source/DigitalMedical.lean) | 0 | [22](KoreanLaw/DigitalMedical.lean) |
| [손상 예방 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259319&efYd=20250124) | 2025-01-24 | [18](KoreanLaw/Source/InjuryPrevention.lean) | 0 | [8](KoreanLaw/InjuryPrevention.lean) |
| [인체적용제품의 위해성평가에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269959&efYd=20260319) | 2026-03-19 | [25](KoreanLaw/Source/ProductRisk.lean) | 0 | [9](KoreanLaw/ProductRisk.lean) |
| [제대혈 관리 및 연구에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258097&efYd=20240710) | 2024-07-10 | [43](KoreanLaw/Source/CordBlood.lean) | 1 | [16](KoreanLaw/CordBlood.lean) |
| [인체조직안전 및 관리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290663&efYd=20261002) | 2026-10-02 | [56](KoreanLaw/Source/HumanTissue.lean) | 1 | [16](KoreanLaw/HumanTissue.lean) |
| [담배의 유해성 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277143&efYd=20260102) | 2026-01-02 | [26](KoreanLaw/Source/TobaccoHarms.lean) | 0 | [11](KoreanLaw/TobaccoHarms.lean) |
| [지역의사의 양성 및 지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280435&efYd=20260224) | 2026-02-24 | [19](KoreanLaw/Source/RegionalDoctors.lean) | 0 | [11](KoreanLaw/RegionalDoctors.lean) |
| [한의약 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259851&efYd=20240807) | 2024-08-07 | [18](KoreanLaw/Source/KoreanMedicine.lean) | 0 | [6](KoreanLaw/KoreanMedicine.lean) |
| [제약산업 육성 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276685&efYd=20251001) | 2025-10-01 | [31](KoreanLaw/Source/PharmaIndustry.lean) | 2 | [10](KoreanLaw/PharmaIndustry.lean) |
| [의료기기산업 육성 및 혁신의료기기 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281935&efYd=20260701) | 2026-07-01 | [47](KoreanLaw/Source/DeviceIndustry.lean) | 0 | [21](KoreanLaw/DeviceIndustry.lean) |
| [공중보건 위기대응 의료제품의 개발 촉진 및 긴급 공급을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279727&efYd=20261112) | 2026-11-12 | [39](KoreanLaw/Source/CrisisMedicalProducts.lean) | 0 | [19](KoreanLaw/CrisisMedicalProducts.lean) |
| [노인ㆍ장애인 등 사회복지시설의 급식안전 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253665&efYd=20240209) | 2024-02-09 | [10](KoreanLaw/Source/MealSupport.lean) | 0 | [5](KoreanLaw/MealSupport.lean) |
| [국립국가폭력트라우마치유센터의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273361&efYd=20260101) | 2026-01-01 | [30](KoreanLaw/Source/TraumaCenter.lean) | 0 | [11](KoreanLaw/TraumaCenter.lean) |
| [대한적십자사 조직법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276659&efYd=20260102) | 2026-01-02 | [30](KoreanLaw/Source/RedCross.lean) | 0 | [9](KoreanLaw/RedCross.lean) |
| [국립소방병원의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283693&efYd=20260227) | 2026-02-27 | [27](KoreanLaw/Source/FireHospital.lean) | 0 | [9](KoreanLaw/FireHospital.lean) |
| [국립대학치과병원 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283417&efYd=20260820) | 2026-08-20 | [24](KoreanLaw/Source/DentalHospitals.lean) | 0 | [4](KoreanLaw/DentalHospitals.lean) |
| [서울대학교치과병원 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276179&efYd=20251001) | 2025-10-01 | [22](KoreanLaw/Source/SeoulDentalHospital.lean) | 0 | [4](KoreanLaw/SeoulDentalHospital.lean) |
| [보건범죄 단속에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276281&efYd=20251001) | 2025-10-01 | [11](KoreanLaw/Source/HealthOffenses.lean) | 0 | [7](KoreanLaw/HealthOffenses.lean) |
| [검역법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286293&efYd=20261127) | 2026-11-27 | [60](KoreanLaw/Source/Quarantine.lean) | 5 | [14](KoreanLaw/Quarantine.lean) |
| [공중화장실 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=234021&efYd=20230721) | 2023-07-21 | [27](KoreanLaw/Source/PublicRestrooms.lean) | 2 | [7](KoreanLaw/PublicRestrooms.lean) |
| [마약류 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279691&efYd=20261112) | 2026-11-12 | [100](KoreanLaw/Source/ControlledSubstances.lean) | 9 | [43](KoreanLaw/ControlledSubstances.lean) |
| [장사 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259173&efYd=20250124) | 2025-01-24 | [54](KoreanLaw/Source/FuneralServices.lean) | 0 | [30](KoreanLaw/FuneralServices.lean) |
| [한국보건의료인국가시험원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=198574&efYd=20181101) | 2018-11-01 | [26](KoreanLaw/Source/HealthExams.lean) | 0 | [5](KoreanLaw/HealthExams.lean) |
| [첨단의료복합단지 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276687&efYd=20251001) | 2025-10-01 | [36](KoreanLaw/Source/MedicalCluster.lean) | 1 | [13](KoreanLaw/MedicalCluster.lean) |
| [공중보건장학을 위한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259905&efYd=20250807) | 2025-08-07 | [14](KoreanLaw/Source/PublicHealthScholarship.lean) | 1 | [6](KoreanLaw/PublicHealthScholarship.lean) |
| [석면피해구제법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276751&efYd=20251001) | 2025-10-01 | [58](KoreanLaw/Source/AsbestosRelief.lean) | 6 | [17](KoreanLaw/AsbestosRelief.lean) |
| [가습기살균제 피해구제 및 지원을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285355&efYd=20261008) | 2026-10-08 | [52](KoreanLaw/Source/HumidifierRelief.lean) | 0 | [28](KoreanLaw/HumidifierRelief.lean) |
| [개의 식용 목적의 사육ㆍ도살 및 유통 등 종식에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259651&efYd=20240807) | 2024-08-07 | [18](KoreanLaw/Source/DogMeatPhaseout.lean) | 0 | [8](KoreanLaw/DogMeatPhaseout.lean) |
| [고엽제후유의증 등 환자지원 및 단체설립에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289307&efYd=20260908) | 2026-09-08 | [72](KoreanLaw/Source/AgentOrange.lean) | 2 | [34](KoreanLaw/AgentOrange.lean) |
| [공중방역수의사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286897&efYd=20261217) | 2026-12-17 | [20](KoreanLaw/Source/PublicVeterinarians.lean) | 0 | [8](KoreanLaw/PublicVeterinarians.lean) |
| [국군간호사관학교 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231369&efYd=20211014) | 2021-10-14 | [12](KoreanLaw/Source/NursingAcademy.lean) | 2 | [3](KoreanLaw/NursingAcademy.lean) |
| [국립의학전문대학원 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286295&efYd=20261127) | 2026-11-27 | [50](KoreanLaw/Source/MedicalGraduateSchool.lean) | 0 | [15](KoreanLaw/MedicalGraduateSchool.lean) |
| [농수산물의 원산지 표시 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285491&efYd=20261022) | 2026-10-22 | [24](KoreanLaw/Source/OriginLabelling.lean) | 1 | [12](KoreanLaw/OriginLabelling.lean) |
| [담배사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280343&efYd=20260424) | 2026-04-24 | [46](KoreanLaw/Source/Tobacco.lean) | 11 | [17](KoreanLaw/Tobacco.lean) |
| [동물위생시험소법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254839&efYd=20231215) | 2023-12-15 | [11](KoreanLaw/Source/AnimalHealthInstitutes.lean) | 0 | [4](KoreanLaw/AnimalHealthInstitutes.lean) |
| [보건환경연구원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277215&efYd=20251001) | 2025-10-01 | [12](KoreanLaw/Source/PublicHealthInstitutes.lean) | 0 | [4](KoreanLaw/PublicHealthInstitutes.lean) |
| [수산생물질병 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290753&efYd=20261002) | 2026-10-02 | [87](KoreanLaw/Source/AquaticAnimalHealth.lean) | 0 | [35](KoreanLaw/AquaticAnimalHealth.lean) |
| [수의사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285929&efYd=20261113) | 2026-11-13 | [67](KoreanLaw/Source/Veterinarians.lean) | 5 | [26](KoreanLaw/Veterinarians.lean) |
| [시체 해부 및 보존 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279705&efYd=20260512) | 2026-05-12 | [35](KoreanLaw/Source/CadaverDonation.lean) | 8 | [10](KoreanLaw/CadaverDonation.lean) |
| [식품ㆍ의약품 등의 안전 및 제품화 지원에 관한 규제과학혁신법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254137&efYd=20240217) | 2024-02-17 | [21](KoreanLaw/Source/FoodDrugSafety.lean) | 0 | [6](KoreanLaw/FoodDrugSafety.lean) |
| [실험동물에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257731&efYd=20240703) | 2024-07-03 | [33](KoreanLaw/Source/LaboratoryAnimals.lean) | 0 | [14](KoreanLaw/LaboratoryAnimals.lean) |
| [천연물신약 연구개발 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=206699&efYd=20190115) | 2019-01-15 | [14](KoreanLaw/Source/NaturalMedicines.lean) | 2 | [3](KoreanLaw/NaturalMedicines.lean) |
| [첨단재생의료 및 첨단바이오의약품 안전 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286171&efYd=20261127) | 2026-11-27 | [66](KoreanLaw/Source/RegenerativeMedicine.lean) | 0 | [23](KoreanLaw/RegenerativeMedicine.lean) |
| [축산물 위생관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285351&efYd=20261008) | 2026-10-08 | [74](KoreanLaw/Source/LivestockHygiene.lean) | 6 | [34](KoreanLaw/LivestockHygiene.lean) |
| [한국국제보건의료재단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254857&efYd=20230914) | 2023-09-14 | [32](KoreanLaw/Source/GlobalHealth.lean) | 0 | [7](KoreanLaw/GlobalHealth.lean) |
| [한국보건복지인재원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=234267&efYd=20220128) | 2022-01-28 | [23](KoreanLaw/Source/HealthTraining.lean) | 0 | [4](KoreanLaw/HealthTraining.lean) |
| [한국보건산업진흥원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276689&efYd=20260102) | 2026-01-02 | [18](KoreanLaw/Source/HealthIndustry.lean) | 0 | [2](KoreanLaw/HealthIndustry.lean) |
| [한국보훈복지의료공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283495&efYd=20260820) | 2026-08-20 | [38](KoreanLaw/Source/VeteransCare.lean) | 5 | [11](KoreanLaw/VeteransCare.lean) |
| [국립중앙의료원의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=202640&efYd=20180914) | 2018-09-14 | [27](KoreanLaw/Source/NationalMedicalCenter.lean) | 0 | [10](KoreanLaw/NationalMedicalCenter.lean) |
| [농어촌 등 보건의료를 위한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265327&efYd=20250321) | 2025-03-21 | [34](KoreanLaw/Source/RuralMedicine.lean) | 2 | [12](KoreanLaw/RuralMedicine.lean) |
| [병원체자원의 수집ㆍ관리 및 활용 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238061&efYd=20220322) | 2022-03-22 | [34](KoreanLaw/Source/PathogenResources.lean) | 0 | [18](KoreanLaw/PathogenResources.lean) |
| [서울대학교병원 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276177&efYd=20251001) | 2025-10-01 | [24](KoreanLaw/Source/SeoulUniversityHospital.lean) | 0 | [5](KoreanLaw/SeoulUniversityHospital.lean) |
| [수입식품안전관리 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285337&efYd=20261008) | 2026-10-08 | [59](KoreanLaw/Source/ImportedFood.lean) | 1 | [32](KoreanLaw/ImportedFood.lean) |
| [식품ㆍ의약품분야 시험ㆍ검사 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279747&efYd=20260101) | 2026-01-01 | [34](KoreanLaw/Source/FoodTesting.lean) | 0 | [19](KoreanLaw/FoodTesting.lean) |
| [심뇌혈관질환의 예방 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259525&efYd=20250731) | 2025-07-31 | [21](KoreanLaw/Source/Cardiovascular.lean) | 0 | [9](KoreanLaw/Cardiovascular.lean) |
| [위생용품 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279749&efYd=20260512) | 2026-05-12 | [39](KoreanLaw/Source/HygieneProducts.lean) | 0 | [20](KoreanLaw/HygieneProducts.lean) |
| [의료 해외진출 및 외국인환자 유치 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279693&efYd=20260512) | 2026-05-12 | [36](KoreanLaw/Source/ForeignPatients.lean) | 0 | [19](KoreanLaw/ForeignPatients.lean) |
| [자살예방 및 생명존중문화 조성을 위한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279695&efYd=20261112) | 2026-11-12 | [37](KoreanLaw/Source/SuicidePrevention.lean) | 0 | [15](KoreanLaw/SuicidePrevention.lean) |
| [장애인 건강권 및 의료접근성 보장에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270413&efYd=20251002) | 2025-10-02 | [32](KoreanLaw/Source/DisabilityHealth.lean) | 0 | [14](KoreanLaw/DisabilityHealth.lean) |
| [전공의의 수련환경 개선 및 지위 향상을 위한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281943&efYd=20260331) | 2026-03-31 | [29](KoreanLaw/Source/MedicalResidents.lean) | 0 | [11](KoreanLaw/MedicalResidents.lean) |
| [코로나바이러스감염증-19 예방접종 피해보상 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270743&efYd=20251023) | 2025-10-23 | [19](KoreanLaw/Source/CovidVaccination.lean) | 0 | [8](KoreanLaw/CovidVaccination.lean) |
| [한국식품안전관리인증원의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=225163&efYd=20210701) | 2021-07-01 | [20](KoreanLaw/Source/FoodCertification.lean) | 0 | [6](KoreanLaw/FoodCertification.lean) |

</details>

<details>
<summary>학교·문화</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [유아교육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286431&efYd=20261203) | 2026-12-03 | [66](KoreanLaw/Source/EarlyEducation.lean) | 4 | [18](KoreanLaw/EarlyEducation.lean) |
| [교육공무원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286055&efYd=20261120) | 2026-11-20 | [85](KoreanLaw/Source/EducationOfficials.lean) | 0 | [34](KoreanLaw/EducationOfficials.lean) |
| [교원의 지위 향상 및 교육활동 보호를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286357&efYd=20261203) | 2026-12-03 | [43](KoreanLaw/Source/TeachersStatus.lean) | 0 | [19](KoreanLaw/TeachersStatus.lean) |
| [학교폭력예방 및 대책에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286361&efYd=20260602) | 2026-06-02 | [44](KoreanLaw/Source/SchoolViolence.lean) | 1 | [21](KoreanLaw/SchoolViolence.lean) |
| [학교안전사고 예방 및 보상에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280025&efYd=20251202) | 2025-12-02 | [82](KoreanLaw/Source/SchoolAccidents.lean) | 3 | [26](KoreanLaw/SchoolAccidents.lean) |
| [학교급식법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283421&efYd=20260820) | 2026-08-20 | [27](KoreanLaw/Source/SchoolMeals.lean) | 0 | [11](KoreanLaw/SchoolMeals.lean) |
| [학교도서관진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=237399&efYd=20221208) | 2022-12-08 | [18](KoreanLaw/Source/SchoolLibraries.lean) | 0 | [9](KoreanLaw/SchoolLibraries.lean) |
| [교육환경 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289573&efYd=20261216) | 2026-12-16 | [19](KoreanLaw/Source/SchoolEnvironment.lean) | 0 | [9](KoreanLaw/SchoolEnvironment.lean) |
| [기초학력 보장법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285645&efYd=20261029) | 2026-10-29 | [11](KoreanLaw/Source/BasicEducation.lean) | 0 | [4](KoreanLaw/BasicEducation.lean) |
| [대안교육기관에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268517&efYd=20250722) | 2025-07-22 | [27](KoreanLaw/Source/AlternativeEducation.lean) | 0 | [9](KoreanLaw/AlternativeEducation.lean) |
| [학생맞춤통합지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286069&efYd=20260820) | 2026-08-20 | [19](KoreanLaw/Source/StudentSupport.lean) | 0 | [10](KoreanLaw/StudentSupport.lean) |
| [진로교육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286435&efYd=20261203) | 2026-12-03 | [24](KoreanLaw/Source/CareerEducation.lean) | 0 | [7](KoreanLaw/CareerEducation.lean) |
| [영재교육 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276181&efYd=20251001) | 2025-10-01 | [27](KoreanLaw/Source/GiftedEducation.lean) | 2 | [9](KoreanLaw/GiftedEducation.lean) |
| [학술진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286363&efYd=20261203) | 2026-12-03 | [26](KoreanLaw/Source/AcademicResearch.lean) | 0 | [9](KoreanLaw/AcademicResearch.lean) |
| [문화예술진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279667&efYd=20251111) | 2025-11-11 | [51](KoreanLaw/Source/ArtsPromotion.lean) | 5 | [13](KoreanLaw/ArtsPromotion.lean) |
| [공연법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285649&efYd=20261029) | 2026-10-29 | [67](KoreanLaw/Source/Performances.lean) | 14 | [23](KoreanLaw/Performances.lean) |
| [대중문화예술산업발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286109&efYd=20261120) | 2026-11-20 | [44](KoreanLaw/Source/PopularCulture.lean) | 0 | [18](KoreanLaw/PopularCulture.lean) |
| [예술인 복지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285689&efYd=20261029) | 2026-10-29 | [37](KoreanLaw/Source/ArtistWelfare.lean) | 2 | [12](KoreanLaw/ArtistWelfare.lean) |
| [독서문화진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284075&efYd=20260701) | 2026-07-01 | [17](KoreanLaw/Source/ReadingCulture.lean) | 1 | [5](KoreanLaw/ReadingCulture.lean) |
| [언론중재 및 피해구제 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253581&efYd=20230808) | 2023-08-08 | [37](KoreanLaw/Source/PressArbitration.lean) | 1 | [19](KoreanLaw/PressArbitration.lean) |
| [국가교육위원회 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286117&efYd=20261120) | 2026-11-20 | [24](KoreanLaw/Source/EducationCommission.lean) | 0 | [11](KoreanLaw/EducationCommission.lean) |
| [사립학교법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290777&efYd=20261002) | 2026-10-02 | [130](KoreanLaw/Source/PrivateSchools.lean) | 7 | [56](KoreanLaw/PrivateSchools.lean) |
| [학원의 설립ㆍ운영 및 과외교습에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285147&efYd=20261001) | 2026-10-01 | [33](KoreanLaw/Source/PrivateAcademies.lean) | 1 | [13](KoreanLaw/PrivateAcademies.lean) |
| [장애인 등에 대한 특수교육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276191&efYd=20251001) | 2025-10-01 | [41](KoreanLaw/Source/SpecialEducation.lean) | 1 | [20](KoreanLaw/SpecialEducation.lean) |
| [공교육 정상화 촉진 및 선행교육 규제에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268711&efYd=20250131) | 2025-01-31 | [20](KoreanLaw/Source/PriorLearning.lean) | 0 | [6](KoreanLaw/PriorLearning.lean) |
| [교육관련기관의 정보공개에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=233995&efYd=20220721) | 2022-07-21 | [15](KoreanLaw/Source/EducationDisclosure.lean) | 0 | [7](KoreanLaw/EducationDisclosure.lean) |
| [도서관법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286441&efYd=20261203) | 2026-12-03 | [58](KoreanLaw/Source/Libraries.lean) | 0 | [25](KoreanLaw/Libraries.lean) |
| [게임산업진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265811&efYd=20251023) | 2025-10-23 | [70](KoreanLaw/Source/Games.lean) | 1 | [34](KoreanLaw/Games.lean) |
| [출판문화산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276403&efYd=20251001) | 2025-10-01 | [41](KoreanLaw/Source/Publishing.lean) | 7 | [16](KoreanLaw/Publishing.lean) |
| [음악산업진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270191&efYd=20250626) | 2025-06-26 | [36](KoreanLaw/Source/MusicIndustry.lean) | 0 | [13](KoreanLaw/MusicIndustry.lean) |
| [교육시설 등의 안전 및 유지관리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259603&efYd=20250207) | 2025-02-07 | [59](KoreanLaw/Source/EducationFacilities.lean) | 0 | [25](KoreanLaw/EducationFacilities.lean) |
| [대학도서관진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=237375&efYd=20221208) | 2022-12-08 | [16](KoreanLaw/Source/UniversityLibraries.lean) | 0 | [4](KoreanLaw/UniversityLibraries.lean) |
| [문화다양성의 보호와 증진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=219067&efYd=20201210) | 2020-12-10 | [15](KoreanLaw/Source/CulturalDiversity.lean) | 0 | [5](KoreanLaw/CulturalDiversity.lean) |
| [문화예술교육 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265895&efYd=20241022) | 2024-10-22 | [39](KoreanLaw/Source/ArtsEducation.lean) | 0 | [10](KoreanLaw/ArtsEducation.lean) |
| [법학전문대학원 설치ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230373&efYd=20210323) | 2021-03-23 | [46](KoreanLaw/Source/LawSchools.lean) | 0 | [13](KoreanLaw/LawSchools.lean) |
| [생활체육진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=272859&efYd=20260123) | 2026-01-23 | [16](KoreanLaw/Source/SportsForAll.lean) | 0 | [4](KoreanLaw/SportsForAll.lean) |
| [예술인의 지위와 권리의 보장에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=235567&efYd=20220925) | 2022-09-25 | [41](KoreanLaw/Source/ArtistsRights.lean) | 0 | [18](KoreanLaw/ArtistsRights.lean) |
| [작은도서관 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268855&efYd=20250801) | 2025-08-01 | [15](KoreanLaw/Source/SmallLibraries.lean) | 0 | [4](KoreanLaw/SmallLibraries.lean) |
| [학교보건법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276197&efYd=20251001) | 2025-10-01 | [37](KoreanLaw/Source/SchoolHealth.lean) | 4 | [15](KoreanLaw/SchoolHealth.lean) |
| [학교체육 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267307&efYd=20241220) | 2024-12-20 | [22](KoreanLaw/Source/SchoolSports.lean) | 0 | [7](KoreanLaw/SchoolSports.lean) |
| [초ㆍ중등교육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286065&efYd=20261120) | 2026-11-20 | [119](KoreanLaw/Source/SchoolEducation.lean) | 2 | [28](KoreanLaw/SchoolEducation.lean) |
| [국민체육진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286627&efYd=20261203) | 2026-12-03 | [106](KoreanLaw/Source/NationalSports.lean) | 6 | [47](KoreanLaw/NationalSports.lean) |
| [관광진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286465&efYd=20261203) | 2026-12-03 | [129](KoreanLaw/Source/TourismBusiness.lean) | 6 | [44](KoreanLaw/TourismBusiness.lean) |
| [문학진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268747&efYd=20250801) | 2025-08-01 | [35](KoreanLaw/Source/Literature.lean) | 0 | [14](KoreanLaw/Literature.lean) |
| [학점인정 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253403&efYd=20240517) | 2024-05-17 | [17](KoreanLaw/Source/AcademicCredits.lean) | 0 | [7](KoreanLaw/AcademicCredits.lean) |
| [인성교육진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276187&efYd=20251001) | 2025-10-01 | [22](KoreanLaw/Source/CharacterEducation.lean) | 0 | [9](KoreanLaw/CharacterEducation.lean) |
| [학교복합시설 설치 및 운영ㆍ관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268507&efYd=20250722) | 2025-07-22 | [14](KoreanLaw/Source/SchoolComplexes.lean) | 0 | [3](KoreanLaw/SchoolComplexes.lean) |
| [도서ㆍ벽지 교육진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=137358&efYd=20130323) | 2013-03-23 | [6](KoreanLaw/Source/IsolatedSchools.lean) | 1 | [2](KoreanLaw/IsolatedSchools.lean) |
| [과학ㆍ수학ㆍ정보 교육 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=198221&efYd=20180425) | 2018-04-25 | [12](KoreanLaw/Source/ScienceEducation.lean) | 0 | [4](KoreanLaw/ScienceEducation.lean) |
| [재외국민의 교육지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273357&efYd=20250814) | 2025-08-14 | [45](KoreanLaw/Source/OverseasEducation.lean) | 0 | [14](KoreanLaw/OverseasEducation.lean) |
| [사립대학의 구조개선 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283301&efYd=20260815) | 2026-08-15 | [26](KoreanLaw/Source/PrivateUniversityReform.lean) | 0 | [13](KoreanLaw/PrivateUniversityReform.lean) |
| [국립대학의 회계 설치 및 재정 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276173&efYd=20260102) | 2026-01-02 | [29](KoreanLaw/Source/UniversityAccounts.lean) | 0 | [9](KoreanLaw/UniversityAccounts.lean) |
| [한국방송통신대학교 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=244959&efYd=20230419) | 2023-04-19 | [16](KoreanLaw/Source/OpenUniversity.lean) | 0 | [3](KoreanLaw/OpenUniversity.lean) |
| [한국장학재단 설립 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276203&efYd=20260102) | 2026-01-02 | [84](KoreanLaw/Source/ScholarshipFoundation.lean) | 17 | [16](KoreanLaw/ScholarshipFoundation.lean) |
| [취업 후 학자금 상환 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286071&efYd=20261120) | 2026-11-20 | [48](KoreanLaw/Source/StudentLoanRepayment.lean) | 0 | [16](KoreanLaw/StudentLoanRepayment.lean) |
| [만화진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248893&efYd=20230922) | 2023-09-22 | [20](KoreanLaw/Source/Comics.lean) | 0 | [6](KoreanLaw/Comics.lean) |
| [애니메이션산업 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277353&efYd=20251001) | 2025-10-01 | [24](KoreanLaw/Source/Animation.lean) | 0 | [10](KoreanLaw/Animation.lean) |
| [스포츠클럽법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259035&efYd=20240724) | 2024-07-24 | [23](KoreanLaw/Source/SportsClubs.lean) | 0 | [9](KoreanLaw/SportsClubs.lean) |
| [이스포츠(전자스포츠) 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285691&efYd=20261029) | 2026-10-29 | [19](KoreanLaw/Source/Esports.lean) | 0 | [8](KoreanLaw/Esports.lean) |
| [체육시설의 설치ㆍ이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286369&efYd=20261203) | 2026-12-03 | [53](KoreanLaw/Source/SportsFacilities.lean) | 3 | [15](KoreanLaw/SportsFacilities.lean) |
| [지방교육자치에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279639&efYd=20260512) | 2026-05-12 | [66](KoreanLaw/Source/LocalEducationAutonomy.lean) | 24 | [11](KoreanLaw/LocalEducationAutonomy.lean) |
| [지방교육재정교부금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=292839&efYd=20261222) | 2026-12-22 | [17](KoreanLaw/Source/EducationGrants.lean) | 1 | [7](KoreanLaw/EducationGrants.lean) |
| [한국과학기술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276251&efYd=20251001) | 2025-10-01 | [42](KoreanLaw/Source/Kaist.lean) | 1 | [8](KoreanLaw/Kaist.lean) |
| [한국교육방송공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277229&efYd=20260102) | 2026-01-02 | [31](KoreanLaw/Source/EducationBroadcast.lean) | 0 | [9](KoreanLaw/EducationBroadcast.lean) |
| [미술진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252829&efYd=20260726) | 2026-07-26 | [33](KoreanLaw/Source/FineArts.lean) | 0 | [12](KoreanLaw/FineArts.lean) |
| [한국사학진흥재단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=235545&efYd=20220325) | 2022-03-25 | [36](KoreanLaw/Source/PrivateSchoolFoundation.lean) | 1 | [7](KoreanLaw/PrivateSchoolFoundation.lean) |
| [경제교육지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276053&efYd=20260102) | 2026-01-02 | [16](KoreanLaw/Source/EconomicEducation.lean) | 0 | [4](KoreanLaw/EconomicEducation.lean) |
| [경찰대학 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224453&efYd=20210101) | 2021-01-01 | [13](KoreanLaw/Source/PoliceUniversity.lean) | 1 | [3](KoreanLaw/PoliceUniversity.lean) |
| [공공디자인의 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276381&efYd=20251001) | 2025-10-01 | [23](KoreanLaw/Source/PublicDesign.lean) | 0 | [8](KoreanLaw/PublicDesign.lean) |
| [공예문화산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=171102&efYd=20151119) | 2015-11-19 | [22](KoreanLaw/Source/Crafts.lean) | 0 | [7](KoreanLaw/Crafts.lean) |
| [관광진흥개발기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270601&efYd=20251009) | 2025-10-09 | [13](KoreanLaw/Source/TourismFund.lean) | 0 | [6](KoreanLaw/TourismFund.lean) |
| [국립대학법인 인천대학교 설립ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276169&efYd=20260102) | 2026-01-02 | [36](KoreanLaw/Source/IncheonUniversity.lean) | 0 | [14](KoreanLaw/IncheonUniversity.lean) |
| [국제문화교류 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285889&efYd=20261120) | 2026-11-20 | [17](KoreanLaw/Source/CulturalExchange.lean) | 0 | [7](KoreanLaw/CulturalExchange.lean) |
| [대한민국예술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253553&efYd=20230808) | 2023-08-08 | [18](KoreanLaw/Source/ArtsAcademy.lean) | 0 | [2](KoreanLaw/ArtsAcademy.lean) |
| [대한민국학술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=215653&efYd=20200925) | 2020-09-25 | [23](KoreanLaw/Source/SciencesAcademy.lean) | 0 | [3](KoreanLaw/SciencesAcademy.lean) |
| [도시형캠퍼스 설립ㆍ운영에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284069&efYd=20260701) | 2026-07-01 | [12](KoreanLaw/Source/UrbanCampus.lean) | 0 | [3](KoreanLaw/UrbanCampus.lean) |
| [독립기념관법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276373&efYd=20260102) | 2026-01-02 | [24](KoreanLaw/Source/IndependenceHall.lean) | 0 | [9](KoreanLaw/IndependenceHall.lean) |
| [동북아역사재단 설립ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230371&efYd=20210323) | 2021-03-23 | [26](KoreanLaw/Source/HistoryFoundation.lean) | 0 | [4](KoreanLaw/HistoryFoundation.lean) |
| [매장유산 보호 및 조사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285641&efYd=20261029) | 2026-10-29 | [50](KoreanLaw/Source/BuriedHeritage.lean) | 3 | [20](KoreanLaw/BuriedHeritage.lean) |
| [무형유산의 보전 및 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285663&efYd=20260517) | 2026-05-17 | [63](KoreanLaw/Source/IntangibleHeritage.lean) | 4 | [22](KoreanLaw/IntangibleHeritage.lean) |
| [바둑 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231391&efYd=20210714) | 2021-07-14 | [13](KoreanLaw/Source/Baduk.lean) | 0 | [5](KoreanLaw/Baduk.lean) |
| [발명교육의 활성화 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277195&efYd=20251001) | 2025-10-01 | [20](KoreanLaw/Source/InventionEducation.lean) | 0 | [5](KoreanLaw/InventionEducation.lean) |
| [법교육지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=86411&efYd=20080629) | 2008-06-29 | [11](KoreanLaw/Source/LegalEducation.lean) | 0 | [3](KoreanLaw/LegalEducation.lean) |
| [산업교육진흥 및 산학연협력촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267351&efYd=20250621) | 2025-06-21 | [67](KoreanLaw/Source/CampusIndustry.lean) | 3 | [13](KoreanLaw/CampusIndustry.lean) |
| [스포츠산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285685&efYd=20261029) | 2026-10-29 | [26](KoreanLaw/Source/SportsIndustry.lean) | 0 | [7](KoreanLaw/SportsIndustry.lean) |
| [잡지 등 정기간행물의 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276401&efYd=20251001) | 2025-10-01 | [34](KoreanLaw/Source/Periodicals.lean) | 1 | [17](KoreanLaw/Periodicals.lean) |
| [지역문화진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284107&efYd=20260701) | 2026-07-01 | [31](KoreanLaw/Source/LocalCulture.lean) | 0 | [11](KoreanLaw/LocalCulture.lean) |
| [태권도 진흥 및 태권도공원 조성 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257313&efYd=20240118) | 2024-01-18 | [27](KoreanLaw/Source/Taekwondo.lean) | 0 | [9](KoreanLaw/Taekwondo.lean) |
| [통일교육 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285149&efYd=20261001) | 2026-10-01 | [22](KoreanLaw/Source/UnificationEducation.lean) | 1 | [10](KoreanLaw/UnificationEducation.lean) |
| [특수외국어 교육 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286097&efYd=20261120) | 2026-11-20 | [15](KoreanLaw/Source/StrategicLanguages.lean) | 0 | [7](KoreanLaw/StrategicLanguages.lean) |
| [2028 울산국제정원박람회 지원 및 사후활용에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283677&efYd=20260828) | 2026-08-28 | [37](KoreanLaw/Source/UlsanExpo.lean) | 0 | [11](KoreanLaw/UlsanExpo.lean) |
| [겨레말큰사전남북공동편찬사업회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238041&efYd=20211221) | 2021-12-21 | [24](KoreanLaw/Source/SharedDictionary.lean) | 0 | [11](KoreanLaw/SharedDictionary.lean) |
| [경륜ㆍ경정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253533&efYd=20230808) | 2023-08-08 | [38](KoreanLaw/Source/CycleRacing.lean) | 0 | [19](KoreanLaw/CycleRacing.lean) |
| [경제자유구역 및 제주국제자유도시의 외국교육기관 설립ㆍ운영에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230353&efYd=20210323) | 2021-03-23 | [25](KoreanLaw/Source/ForeignSchools.lean) | 1 | [8](KoreanLaw/ForeignSchools.lean) |
| [고도 보존 및 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277169&efYd=20260102) | 2026-01-02 | [40](KoreanLaw/Source/AncientCapitals.lean) | 0 | [16](KoreanLaw/AncientCapitals.lean) |
| [고등ㆍ평생교육지원특별회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280425&efYd=20260101) | 2026-01-01 | [11](KoreanLaw/Source/HigherEducationAccount.lean) | 0 | [2](KoreanLaw/HigherEducationAccount.lean) |
| [과학관의 설립ㆍ운영 및 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265829&efYd=20250423) | 2025-04-23 | [38](KoreanLaw/Source/ScienceMuseums.lean) | 2 | [11](KoreanLaw/ScienceMuseums.lean) |
| [광주과학기술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276209&efYd=20251001) | 2025-10-01 | [41](KoreanLaw/Source/Gist.lean) | 0 | [12](KoreanLaw/Gist.lean) |
| [교육국제화특구의 지정ㆍ운영 및 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230359&efYd=20210323) | 2021-03-23 | [22](KoreanLaw/Source/EducationZones.lean) | 0 | [7](KoreanLaw/EducationZones.lean) |
| [국가유산보호기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260477&efYd=20240517) | 2024-05-17 | [13](KoreanLaw/Source/HeritageFund.lean) | 0 | [4](KoreanLaw/HeritageFund.lean) |
| [국가유산수리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279661&efYd=20261112) | 2026-11-12 | [86](KoreanLaw/Source/HeritageRepair.lean) | 1 | [45](KoreanLaw/HeritageRepair.lean) |
| [국가유산영향진단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260463&efYd=20250214) | 2025-02-14 | [31](KoreanLaw/Source/HeritageImpact.lean) | 0 | [10](KoreanLaw/HeritageImpact.lean) |
| [국립대학법인 서울대학교 설립ㆍ운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276167&efYd=20260102) | 2026-01-02 | [43](KoreanLaw/Source/SeoulUniversity.lean) | 0 | [17](KoreanLaw/SeoulUniversity.lean) |
| [국립항공박물관법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=210189&efYd=20191121) | 2019-11-21 | [25](KoreanLaw/Source/AviationMuseum.lean) | 0 | [9](KoreanLaw/AviationMuseum.lean) |
| [국립해양과학관의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267433&efYd=20250321) | 2025-03-21 | [26](KoreanLaw/Source/MarineScienceCenter.lean) | 0 | [9](KoreanLaw/MarineScienceCenter.lean) |
| [국립해양박물관 등의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251923&efYd=20240101) | 2024-01-01 | [26](KoreanLaw/Source/MaritimeMuseums.lean) | 0 | [9](KoreanLaw/MaritimeMuseums.lean) |
| [국악진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252827&efYd=20240726) | 2024-07-26 | [19](KoreanLaw/Source/TraditionalMusic.lean) | 0 | [5](KoreanLaw/TraditionalMusic.lean) |
| [국제경기대회 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286365&efYd=20260903) | 2026-09-03 | [37](KoreanLaw/Source/InternationalSports.lean) | 1 | [13](KoreanLaw/InternationalSports.lean) |
| [국제문화행사 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285637&efYd=20261029) | 2026-10-29 | [19](KoreanLaw/Source/InternationalCulture.lean) | 0 | [6](KoreanLaw/InternationalCulture.lean) |
| [근현대문화유산의 보존 및 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283675&efYd=20260828) | 2026-08-28 | [63](KoreanLaw/Source/ModernHeritage.lean) | 0 | [19](KoreanLaw/ModernHeritage.lean) |
| [대구경북과학기술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276221&efYd=20251001) | 2025-10-01 | [42](KoreanLaw/Source/Dgist.lean) | 0 | [14](KoreanLaw/Dgist.lean) |
| [대학교원 기간임용제 탈락자 구제를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=208425&efYd=20190423) | 2019-04-23 | [10](KoreanLaw/Source/FacultyRemedy.lean) | 0 | [3](KoreanLaw/FacultyRemedy.lean) |
| [독학에 의한 학위취득에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=169467&efYd=20150928) | 2015-09-28 | [8](KoreanLaw/Source/IndependentDegrees.lean) | 0 | [1](KoreanLaw/IndependentDegrees.lean) |
| [등대유산 보존 및 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259269&efYd=20250124) | 2025-01-24 | [22](KoreanLaw/Source/Lighthouses.lean) | 0 | [8](KoreanLaw/Lighthouses.lean) |
| [문화예술후원 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251065&efYd=20240517) | 2024-05-17 | [15](KoreanLaw/Source/ArtsPatronage.lean) | 0 | [5](KoreanLaw/ArtsPatronage.lean) |
| [문화유산과 자연환경자산에 관한 국민신탁법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276729&efYd=20251001) | 2025-10-01 | [31](KoreanLaw/Source/NationalTrust.lean) | 0 | [12](KoreanLaw/NationalTrust.lean) |
| [문화유산의 보존 및 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283305&efYd=20260624) | 2026-06-24 | [161](KoreanLaw/Source/CulturalHeritage.lean) | 20 | [49](KoreanLaw/CulturalHeritage.lean) |
| [방송문화진흥회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277335&efYd=20251001) | 2025-10-01 | [19](KoreanLaw/Source/BroadcastFoundation.lean) | 0 | [8](KoreanLaw/BroadcastFoundation.lean) |
| [사료의 수집ㆍ편찬 및 한국사의 보급 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230421&efYd=20210323) | 2021-03-23 | [20](KoreanLaw/Source/KoreanHistory.lean) | 1 | [5](KoreanLaw/KoreanHistory.lean) |
| [서예진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=205601&efYd=20190612) | 2019-06-12 | [11](KoreanLaw/Source/Calligraphy.lean) | 0 | [5](KoreanLaw/Calligraphy.lean) |
| [성균관ㆍ향교ㆍ서원전통문화의 계승ㆍ발전 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252867&efYd=20240126) | 2024-01-26 | [10](KoreanLaw/Source/ConfucianHeritage.lean) | 0 | [4](KoreanLaw/ConfucianHeritage.lean) |
| [세계유산의 보존ㆍ관리 및 활용에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285669&efYd=20260517) | 2026-05-17 | [33](KoreanLaw/Source/WorldHeritage.lean) | 0 | [13](KoreanLaw/WorldHeritage.lean) |
| [스카우트활동 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276883&efYd=20251001) | 2025-10-01 | [11](KoreanLaw/Source/Scouts.lean) | 0 | [3](KoreanLaw/Scouts.lean) |
| [신라왕경 핵심유적 복원ㆍ정비에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260493&efYd=20240517) | 2024-05-17 | [9](KoreanLaw/Source/SillaCapital.lean) | 0 | [4](KoreanLaw/SillaCapital.lean) |
| [씨름 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231331&efYd=20210714) | 2021-07-14 | [8](KoreanLaw/Source/Ssireum.lean) | 0 | [3](KoreanLaw/Ssireum.lean) |
| [아시아문화중심도시 조성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284133&efYd=20260701) | 2026-07-01 | [56](KoreanLaw/Source/CultureHub.lean) | 2 | [21](KoreanLaw/CultureHub.lean) |
| [여수세계박람회 기념 및 사후활용에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=250989&efYd=20230516) | 2023-05-16 | [31](KoreanLaw/Source/YeosuExpo.lean) | 7 | [5](KoreanLaw/YeosuExpo.lean) |
| [역사문화권 정비 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286447&efYd=20261203) | 2026-12-03 | [35](KoreanLaw/Source/HistoricRegions.lean) | 0 | [13](KoreanLaw/HistoricRegions.lean) |
| [영화 및 비디오물의 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279649&efYd=20260512) | 2026-05-12 | [131](KoreanLaw/Source/Films.lean) | 1 | [57](KoreanLaw/Films.lean) |
| [울산과학기술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276239&efYd=20260102) | 2026-01-02 | [40](KoreanLaw/Source/Unist.lean) | 0 | [11](KoreanLaw/Unist.lean) |
| [유네스코 활동에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276183&efYd=20251001) | 2025-10-01 | [27](KoreanLaw/Source/Unesco.lean) | 0 | [10](KoreanLaw/Unesco.lean) |
| [이러닝(전자학습)산업 발전 및 이러닝 활용 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276573&efYd=20251001) | 2025-10-01 | [33](KoreanLaw/Source/Elearning.lean) | 2 | [4](KoreanLaw/Elearning.lean) |
| [인문학 및 인문정신문화의 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=205795&efYd=20190619) | 2019-06-19 | [19](KoreanLaw/Source/Humanities.lean) | 0 | [6](KoreanLaw/Humanities.lean) |
| [인쇄문화산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270193&efYd=20250626) | 2025-06-26 | [15](KoreanLaw/Source/Printing.lean) | 2 | [3](KoreanLaw/Printing.lean) |
| [자연유산의 보존 및 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283307&efYd=20260624) | 2026-06-24 | [76](KoreanLaw/Source/NaturalHeritage.lean) | 5 | [22](KoreanLaw/NaturalHeritage.lean) |
| [전시산업발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283983&efYd=20260310) | 2026-03-10 | [29](KoreanLaw/Source/Exhibitions.lean) | 7 | [4](KoreanLaw/Exhibitions.lean) |
| [전통무예진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279673&efYd=20260512) | 2026-05-12 | [14](KoreanLaw/Source/MartialArts.lean) | 0 | [5](KoreanLaw/MartialArts.lean) |
| [전통문화산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254833&efYd=20240915) | 2024-09-15 | [21](KoreanLaw/Source/TraditionalCulture.lean) | 0 | [7](KoreanLaw/TraditionalCulture.lean) |
| [전통사찰의 보존 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260375&efYd=20250214) | 2025-02-14 | [29](KoreanLaw/Source/Temples.lean) | 4 | [8](KoreanLaw/Temples.lean) |
| [지방대학 및 지역균형인재 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283299&efYd=20260811) | 2026-08-11 | [27](KoreanLaw/Source/LocalUniversities.lean) | 8 | [8](KoreanLaw/LocalUniversities.lean) |
| [지방문화원진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=219091&efYd=20210101) | 2021-01-01 | [23](KoreanLaw/Source/LocalCulturalCenters.lean) | 4 | [6](KoreanLaw/LocalCulturalCenters.lean) |
| [지역신문발전지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268751&efYd=20250801) | 2025-08-01 | [21](KoreanLaw/Source/LocalNewspapers.lean) | 0 | [10](KoreanLaw/LocalNewspapers.lean) |
| [치유관광산업 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270583&efYd=20260409) | 2026-04-09 | [26](KoreanLaw/Source/WellnessTourism.lean) | 0 | [14](KoreanLaw/WellnessTourism.lean) |
| [폐교재산의 활용촉진을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268523&efYd=20250722) | 2025-07-22 | [12](KoreanLaw/Source/ClosedSchools.lean) | 0 | [5](KoreanLaw/ClosedSchools.lean) |
| [풍납토성 보존 및 관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285675&efYd=20260517) | 2026-05-17 | [13](KoreanLaw/Source/Pungnap.lean) | 0 | [4](KoreanLaw/Pungnap.lean) |
| [학교시설사업 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279619&efYd=20251111) | 2025-11-11 | [18](KoreanLaw/Source/SchoolFacilities.lean) | 1 | [4](KoreanLaw/SchoolFacilities.lean) |
| [학교용지 확보 등에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286359&efYd=20261203) | 2026-12-03 | [18](KoreanLaw/Source/SchoolSites.lean) | 0 | [5](KoreanLaw/SchoolSites.lean) |
| [한국고전번역원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=287799&efYd=20260707) | 2026-07-07 | [25](KoreanLaw/Source/ClassicsInstitute.lean) | 0 | [8](KoreanLaw/ClassicsInstitute.lean) |
| [한국과학우주청소년단 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259397&efYd=20240527) | 2024-05-27 | [11](KoreanLaw/Source/SpaceYouth.lean) | 0 | [3](KoreanLaw/SpaceYouth.lean) |
| [한국관광공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253609&efYd=20230808) | 2023-08-08 | [19](KoreanLaw/Source/TourismOrganization.lean) | 0 | [6](KoreanLaw/TourismOrganization.lean) |
| [한국교육학술정보원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=230419&efYd=20210323) | 2021-03-23 | [25](KoreanLaw/Source/EducationInformation.lean) | 0 | [12](KoreanLaw/EducationInformation.lean) |
| [한국대학교육협의회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=205806&efYd=20190619) | 2019-06-19 | [22](KoreanLaw/Source/UniversityCouncil.lean) | 2 | [5](KoreanLaw/UniversityCouncil.lean) |
| [한국에너지공과대학교법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276631&efYd=20260102) | 2026-01-02 | [31](KoreanLaw/Source/EnergyUniversity.lean) | 0 | [13](KoreanLaw/EnergyUniversity.lean) |
| [한국전문대학교육협의회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=208436&efYd=20191024) | 2019-10-24 | [21](KoreanLaw/Source/CollegeCouncil.lean) | 1 | [5](KoreanLaw/CollegeCouncil.lean) |
| [한국전통문화대학교 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260509&efYd=20240517) | 2024-05-17 | [21](KoreanLaw/Source/HeritageUniversity.lean) | 0 | [4](KoreanLaw/HeritageUniversity.lean) |
| [한국청소년연맹 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276913&efYd=20251001) | 2025-10-01 | [12](KoreanLaw/Source/YouthFederation.lean) | 1 | [2](KoreanLaw/YouthFederation.lean) |
| [한국학중앙연구원 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=210142&efYd=20200221) | 2020-02-21 | [12](KoreanLaw/Source/KoreanStudies.lean) | 1 | [3](KoreanLaw/KoreanStudies.lean) |
| [한국해양소년단연맹 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=214541&efYd=20200819) | 2020-08-19 | [13](KoreanLaw/Source/SeaScouts.lean) | 1 | [3](KoreanLaw/SeaScouts.lean) |
| [행정중심복합도시 국립박물관단지 운영 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243273&efYd=20220911) | 2022-09-11 | [26](KoreanLaw/Source/MuseumComplex.lean) | 0 | [11](KoreanLaw/MuseumComplex.lean) |
| [향교재산법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253509&efYd=20240517) | 2024-05-17 | [13](KoreanLaw/Source/ConfucianProperty.lean) | 0 | [6](KoreanLaw/ConfucianProperty.lean) |

</details>

<details>
<summary>정보·산업</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [전자서명법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=236201&efYd=20221020) | 2022-10-20 | [26](KoreanLaw/Source/ElectronicSignature.lean) | 0 | [8](KoreanLaw/ElectronicSignature.lean) |
| [위치정보의 보호 및 이용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277359&efYd=20251001) | 2025-10-01 | [53](KoreanLaw/Source/LocationInformation.lean) | 0 | [25](KoreanLaw/LocationInformation.lean) |
| [인터넷주소자원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285201&efYd=20261001) | 2026-10-01 | [29](KoreanLaw/Source/InternetAddresses.lean) | 0 | [11](KoreanLaw/InternetAddresses.lean) |
| [클라우드컴퓨팅 발전 및 이용자 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277387&efYd=20251001) | 2025-10-01 | [40](KoreanLaw/Source/CloudComputing.lean) | 0 | [14](KoreanLaw/CloudComputing.lean) |
| [정보통신기반 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259005&efYd=20250124) | 2025-01-24 | [32](KoreanLaw/Source/InformationInfrastructure.lean) | 7 | [10](KoreanLaw/InformationInfrastructure.lean) |
| [정보보호산업의 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258523&efYd=20240710) | 2024-07-10 | [41](KoreanLaw/Source/InformationSecurityIndustry.lean) | 0 | [16](KoreanLaw/InformationSecurityIndustry.lean) |
| [정보통신 진흥 및 융합 활성화 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285533&efYd=20260421) | 2026-04-21 | [59](KoreanLaw/Source/CommunicationsConvergence.lean) | 7 | [25](KoreanLaw/CommunicationsConvergence.lean) |
| [가상융합산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260801&efYd=20240828) | 2024-08-28 | [35](KoreanLaw/Source/VirtualConvergence.lean) | 0 | [6](KoreanLaw/VirtualConvergence.lean) |
| [콘텐츠산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268753&efYd=20260201) | 2026-02-01 | [61](KoreanLaw/Source/ContentIndustry.lean) | 0 | [20](KoreanLaw/ContentIndustry.lean) |
| [국가지식정보 연계 및 활용 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276213&efYd=20251001) | 2025-10-01 | [24](KoreanLaw/Source/KnowledgeInformation.lean) | 0 | [7](KoreanLaw/KnowledgeInformation.lean) |
| [국가초고성능컴퓨터 활용 및 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276215&efYd=20260102) | 2026-01-02 | [23](KoreanLaw/Source/Supercomputing.lean) | 0 | [6](KoreanLaw/Supercomputing.lean) |
| [국가전략기술 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283415&efYd=20260820) | 2026-08-20 | [31](KoreanLaw/Source/StrategicTechnology.lean) | 0 | [11](KoreanLaw/StrategicTechnology.lean) |
| [기술의 이전 및 사업화 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286279&efYd=20261127) | 2026-11-27 | [61](KoreanLaw/Source/TechnologyTransfer.lean) | 2 | [19](KoreanLaw/TechnologyTransfer.lean) |
| [산업기술의 유출방지 및 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280043&efYd=20260603) | 2026-06-03 | [54](KoreanLaw/Source/IndustrialTechnologyProtection.lean) | 0 | [24](KoreanLaw/IndustrialTechnologyProtection.lean) |
| [산업기술혁신 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284363&efYd=20260918) | 2026-09-18 | [72](KoreanLaw/Source/IndustrialInnovation.lean) | 0 | [19](KoreanLaw/IndustrialInnovation.lean) |
| [기초연구진흥 및 기술개발지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268777&efYd=20260201) | 2026-02-01 | [30](KoreanLaw/Source/BasicResearch.lean) | 6 | [4](KoreanLaw/BasicResearch.lean) |
| [연구실 안전환경 조성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283355&efYd=20260520) | 2026-05-20 | [46](KoreanLaw/Source/LaboratorySafety.lean) | 0 | [25](KoreanLaw/LaboratorySafety.lean) |
| [중소기업창업 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281995&efYd=20260701) | 2026-07-01 | [67](KoreanLaw/Source/StartupSupport.lean) | 1 | [23](KoreanLaw/StartupSupport.lean) |
| [여성기업지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255889&efYd=20240501) | 2024-05-01 | [29](KoreanLaw/Source/WomenEnterprises.lean) | 1 | [11](KoreanLaw/WomenEnterprises.lean) |
| [장애인기업활동 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280145&efYd=20260603) | 2026-06-03 | [30](KoreanLaw/Source/DisabilityEnterprises.lean) | 1 | [10](KoreanLaw/DisabilityEnterprises.lean) |
| [정보통신망 이용촉진 및 정보보호 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290001&efYd=20261002) | 2026-10-02 | [167](KoreanLaw/Source/InformationNetworks.lean) | 48 | [60](KoreanLaw/InformationNetworks.lean) |
| [소프트웨어 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265845&efYd=20250423) | 2025-04-23 | [81](KoreanLaw/Source/Software.lean) | 0 | [30](KoreanLaw/Software.lean) |
| [디지털포용법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268533&efYd=20260122) | 2026-01-22 | [37](KoreanLaw/Source/DigitalInclusion.lean) | 0 | [13](KoreanLaw/DigitalInclusion.lean) |
| [인공지능 및 데이터 기반 행정 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283735&efYd=20260828) | 2026-08-28 | [33](KoreanLaw/Source/DataAdministration.lean) | 0 | [8](KoreanLaw/DataAdministration.lean) |
| [정보통신산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280045&efYd=20260603) | 2026-06-03 | [53](KoreanLaw/Source/DigitalIndustry.lean) | 9 | [10](KoreanLaw/DigitalIndustry.lean) |
| [발명진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277197&efYd=20251001) | 2025-10-01 | [114](KoreanLaw/Source/Inventions.lean) | 18 | [44](KoreanLaw/Inventions.lean) |
| [부정경쟁방지 및 영업비밀보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277201&efYd=20260528) | 2026-05-28 | [47](KoreanLaw/Source/UnfairCompetition.lean) | 1 | [17](KoreanLaw/UnfairCompetition.lean) |
| [벤처기업육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286283&efYd=20261127) | 2026-11-27 | [106](KoreanLaw/Source/VentureBusinesses.lean) | 24 | [46](KoreanLaw/VentureBusinesses.lean) |
| [벤처투자 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281983&efYd=20260701) | 2026-07-01 | [85](KoreanLaw/Source/VentureInvestment.lean) | 0 | [46](KoreanLaw/VentureInvestment.lean) |
| [산업 디지털 전환 및 인공지능 활용 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284365&efYd=20260918) | 2026-09-18 | [31](KoreanLaw/Source/IndustryDigital.lean) | 0 | [9](KoreanLaw/IndustryDigital.lean) |
| [디자인보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277191&efYd=20251128) | 2025-11-28 | [239](KoreanLaw/Source/DesignProtection.lean) | 1 | [66](KoreanLaw/DesignProtection.lean) |
| [반도체집적회로의 배치설계에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277193&efYd=20251001) | 2025-10-01 | [55](KoreanLaw/Source/ChipLayouts.lean) | 14 | [20](KoreanLaw/ChipLayouts.lean) |
| [방송미디어통신위원회의 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286823&efYd=20261210) | 2026-12-10 | [31](KoreanLaw/Source/MediaCommission.lean) | 0 | [13](KoreanLaw/MediaCommission.lean) |
| [방송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285487&efYd=20260421) | 2026-04-21 | [144](KoreanLaw/Source/Broadcasting.lean) | 23 | [53](KoreanLaw/Broadcasting.lean) |
| [산업디자인진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276523&efYd=20251001) | 2025-10-01 | [26](KoreanLaw/Source/IndustrialDesign.lean) | 3 | [10](KoreanLaw/IndustrialDesign.lean) |
| [상표법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279819&efYd=20251111) | 2025-11-11 | [246](KoreanLaw/Source/Trademarks.lean) | 2 | [75](KoreanLaw/Trademarks.lean) |
| [저작권법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285693&efYd=20261029) | 2026-10-29 | [202](KoreanLaw/Source/Copyright.lean) | 2 | [60](KoreanLaw/Copyright.lean) |
| [전기통신사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286079&efYd=20261120) | 2026-11-20 | [165](KoreanLaw/Source/TelecomBusiness.lean) | 4 | [89](KoreanLaw/TelecomBusiness.lean) |
| [전파법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285531&efYd=20261022) | 2026-10-22 | [143](KoreanLaw/Source/RadioWaves.lean) | 13 | [55](KoreanLaw/RadioWaves.lean) |
| [정보통신공사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285469&efYd=20261022) | 2026-10-22 | [99](KoreanLaw/Source/CommunicationsWorks.lean) | 17 | [35](KoreanLaw/CommunicationsWorks.lean) |
| [특허법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279827&efYd=20251111) | 2025-11-11 | [298](KoreanLaw/Source/Patents.lean) | 30 | [93](KoreanLaw/Patents.lean) |
| [자율주행자동차 상용화 촉진 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289899&efYd=20261223) | 2026-12-23 | [57](KoreanLaw/Source/AutonomousVehicles.lean) | 0 | [24](KoreanLaw/AutonomousVehicles.lean) |
| [드론 활용의 촉진 및 기반조성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280123&efYd=20260603) | 2026-06-03 | [28](KoreanLaw/Source/Drones.lean) | 0 | [17](KoreanLaw/Drones.lean) |
| [지능형 로봇 개발 및 보급 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276607&efYd=20251001) | 2025-10-01 | [60](KoreanLaw/Source/Robots.lean) | 20 | [17](KoreanLaw/Robots.lean) |
| [삼차원프린팅산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249971&efYd=20230418) | 2023-04-18 | [23](KoreanLaw/Source/Printing3D.lean) | 0 | [10](KoreanLaw/Printing3D.lean) |
| [국가첨단전략산업 경쟁력 강화 및 보호에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286519&efYd=20260602) | 2026-06-02 | [56](KoreanLaw/Source/StrategicIndustries.lean) | 0 | [26](KoreanLaw/StrategicIndustries.lean) |
| [중견기업 성장촉진 및 경쟁력 강화에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276603&efYd=20251001) | 2025-10-01 | [42](KoreanLaw/Source/MidMarket.lean) | 0 | [11](KoreanLaw/MidMarket.lean) |
| [중소기업진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284099&efYd=20260701) | 2026-07-01 | [134](KoreanLaw/Source/SmallBusinessPromotion.lean) | 49 | [28](KoreanLaw/SmallBusinessPromotion.lean) |
| [중소기업 스마트제조혁신 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=247251&efYd=20230704) | 2023-07-04 | [33](KoreanLaw/Source/SmartManufacturing.lean) | 0 | [8](KoreanLaw/SmartManufacturing.lean) |
| [기업부설연구소등의 연구개발 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282553&efYd=20260201) | 2026-02-01 | [27](KoreanLaw/Source/CorporateLabs.lean) | 0 | [13](KoreanLaw/CorporateLabs.lean) |
| [연구산업진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231603&efYd=20211021) | 2021-10-21 | [18](KoreanLaw/Source/ResearchIndustry.lean) | 0 | [7](KoreanLaw/ResearchIndustry.lean) |
| [인터넷 멀티미디어 방송사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286115&efYd=20260519) | 2026-05-19 | [36](KoreanLaw/Source/InternetBroadcasting.lean) | 1 | [15](KoreanLaw/InternetBroadcasting.lean) |
| [신문 등의 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277349&efYd=20251001) | 2025-10-01 | [42](KoreanLaw/Source/Newspapers.lean) | 0 | [22](KoreanLaw/Newspapers.lean) |
| [지역방송발전지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277381&efYd=20251001) | 2025-10-01 | [18](KoreanLaw/Source/LocalBroadcasting.lean) | 0 | [8](KoreanLaw/LocalBroadcasting.lean) |
| [뉴스통신 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276389&efYd=20251001) | 2025-10-01 | [45](KoreanLaw/Source/NewsAgencies.lean) | 0 | [22](KoreanLaw/NewsAgencies.lean) |
| [전자무역 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276599&efYd=20251001) | 2025-10-01 | [33](KoreanLaw/Source/ElectronicTrade.lean) | 4 | [10](KoreanLaw/ElectronicTrade.lean) |
| [불공정무역행위 조사 및 산업피해구제에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283925&efYd=20260310) | 2026-03-10 | [58](KoreanLaw/Source/TradePractices.lean) | 1 | [25](KoreanLaw/TradePractices.lean) |
| [분산에너지 활성화 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289747&efYd=20261216) | 2026-12-16 | [66](KoreanLaw/Source/DistributedEnergy.lean) | 0 | [29](KoreanLaw/DistributedEnergy.lean) |
| [에너지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284379&efYd=20260918) | 2026-09-18 | [32](KoreanLaw/Source/Energy.lean) | 2 | [17](KoreanLaw/Energy.lean) |
| [소상공인 생계형 적합업종 지정에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290199&efYd=20260929) | 2026-09-29 | [20](KoreanLaw/Source/LivelihoodIndustries.lean) | 0 | [11](KoreanLaw/LivelihoodIndustries.lean) |
| [실용신안법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277207&efYd=20251001) | 2025-10-01 | [65](KoreanLaw/Source/UtilityModels.lean) | 4 | [31](KoreanLaw/UtilityModels.lean) |
| [기술사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=234749&efYd=20220218) | 2022-02-18 | [34](KoreanLaw/Source/Engineers.lean) | 2 | [15](KoreanLaw/Engineers.lean) |
| [중소기업 기술혁신 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281987&efYd=20260701) | 2026-07-01 | [52](KoreanLaw/Source/SmeInnovation.lean) | 3 | [15](KoreanLaw/SmeInnovation.lean) |
| [중소기업기술 보호 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281991&efYd=20260701) | 2026-07-01 | [39](KoreanLaw/Source/SmeTechnology.lean) | 0 | [13](KoreanLaw/SmeTechnology.lean) |
| [산업표준화법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283931&efYd=20260310) | 2026-03-10 | [50](KoreanLaw/Source/IndustrialStandards.lean) | 2 | [17](KoreanLaw/IndustrialStandards.lean) |
| [기상산업진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270217&efYd=20260326) | 2026-03-26 | [31](KoreanLaw/Source/WeatherIndustry.lean) | 0 | [16](KoreanLaw/WeatherIndustry.lean) |
| [대외무역법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285575&efYd=20261022) | 2026-10-22 | [76](KoreanLaw/Source/ForeignTrade.lean) | 3 | [31](KoreanLaw/ForeignTrade.lean) |
| [무역보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276501&efYd=20260102) | 2026-01-02 | [92](KoreanLaw/Source/TradeInsurance.lean) | 41 | [15](KoreanLaw/TradeInsurance.lean) |
| [계량에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280029&efYd=20260303) | 2026-03-03 | [76](KoreanLaw/Source/Measurement.lean) | 6 | [35](KoreanLaw/Measurement.lean) |
| [전기사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289751&efYd=20261216) | 2026-12-16 | [144](KoreanLaw/Source/Electricity.lean) | 31 | [42](KoreanLaw/Electricity.lean) |
| [기업구조조정 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=293575&efYd=20261224) | 2026-12-24 | [36](KoreanLaw/Source/CorporateRestructuring.lean) | 0 | [21](KoreanLaw/CorporateRestructuring.lean) |
| [외국인투자 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276565&efYd=20260102) | 2026-01-02 | [48](KoreanLaw/Source/ForeignInvestment.lean) | 9 | [23](KoreanLaw/ForeignInvestment.lean) |
| [가맹사업 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276455&efYd=20251001) | 2025-10-01 | [19](KoreanLaw/Source/FranchisePromotion.lean) | 1 | [4](KoreanLaw/FranchisePromotion.lean) |
| [경영지도사 및 기술지도사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290223&efYd=20260929) | 2026-09-29 | [44](KoreanLaw/Source/ManagementConsultants.lean) | 0 | [19](KoreanLaw/ManagementConsultants.lean) |
| [공간정보산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258475&efYd=20240710) | 2024-07-10 | [36](KoreanLaw/Source/SpatialIndustry.lean) | 0 | [11](KoreanLaw/SpatialIndustry.lean) |
| [광융합기술 개발 및 기반조성 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276471&efYd=20251001) | 2025-10-01 | [20](KoreanLaw/Source/Photonics.lean) | 0 | [6](KoreanLaw/Photonics.lean) |
| [국가과학기술 경쟁력 강화를 위한 이공계지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286493&efYd=20261210) | 2026-12-10 | [35](KoreanLaw/Source/ScienceTalent.lean) | 2 | [9](KoreanLaw/ScienceTalent.lean) |
| [국가연구개발사업 등의 성과평가 및 성과관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255639&efYd=20231031) | 2023-10-31 | [30](KoreanLaw/Source/ResearchEvaluation.lean) | 0 | [14](KoreanLaw/ResearchEvaluation.lean) |
| [국방과학기술혁신 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283941&efYd=20260911) | 2026-09-11 | [21](KoreanLaw/Source/DefenseTechnology.lean) | 0 | [6](KoreanLaw/DefenseTechnology.lean) |
| [국방반도체 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286713&efYd=20261210) | 2026-12-10 | [27](KoreanLaw/Source/DefenseChips.lean) | 0 | [10](KoreanLaw/DefenseChips.lean) |
| [그린바이오산업 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276411&efYd=20251001) | 2025-10-01 | [22](KoreanLaw/Source/GreenBio.lean) | 0 | [10](KoreanLaw/GreenBio.lean) |
| [기후변화대응 기술개발 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286073&efYd=20260519) | 2026-05-19 | [17](KoreanLaw/Source/ClimateTechnology.lean) | 0 | [5](KoreanLaw/ClimateTechnology.lean) |
| [농업과학기술정보서비스의 제공 및 이용 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251913&efYd=20240621) | 2024-06-21 | [15](KoreanLaw/Source/FarmInformation.lean) | 0 | [4](KoreanLaw/FarmInformation.lean) |
| [뇌연구 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276219&efYd=20251001) | 2025-10-01 | [26](KoreanLaw/Source/BrainResearch.lean) | 2 | [8](KoreanLaw/BrainResearch.lean) |
| [대한무역투자진흥공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276493&efYd=20251001) | 2025-10-01 | [18](KoreanLaw/Source/TradeAgency.lean) | 0 | [4](KoreanLaw/TradeAgency.lean) |
| [무역거래기반 조성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276499&efYd=20251001) | 2025-10-01 | [16](KoreanLaw/Source/TradeInfrastructure.lean) | 2 | [3](KoreanLaw/TradeInfrastructure.lean) |
| [방위사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288739&efYd=20261112) | 2026-11-12 | [88](KoreanLaw/Source/DefenseProcurement.lean) | 12 | [28](KoreanLaw/DefenseProcurement.lean) |
| [변리사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277199&efYd=20251001) | 2025-10-01 | [66](KoreanLaw/Source/PatentAttorneys.lean) | 4 | [30](KoreanLaw/PatentAttorneys.lean) |
| [뿌리산업 진흥과 첨단화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276515&efYd=20251001) | 2025-10-01 | [32](KoreanLaw/Source/RootIndustry.lean) | 0 | [14](KoreanLaw/RootIndustry.lean) |
| [산업발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276525&efYd=20251001) | 2025-10-01 | [53](KoreanLaw/Source/IndustrialDevelopment.lean) | 5 | [15](KoreanLaw/IndustrialDevelopment.lean) |
| [공기업의 경영구조개선 및 민영화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276063&efYd=20260102) | 2026-01-02 | [21](KoreanLaw/Source/Privatization.lean) | 0 | [5](KoreanLaw/Privatization.lean) |
| [과학기술분야 정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290749&efYd=20261002) | 2026-10-02 | [47](KoreanLaw/Source/ScienceInstitutes.lean) | 0 | [17](KoreanLaw/ScienceInstitutes.lean) |
| [과학기술유공자 예우 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=201137&efYd=20180417) | 2018-04-17 | [14](KoreanLaw/Source/DistinguishedScientists.lean) | 0 | [5](KoreanLaw/DistinguishedScientists.lean) |
| [광업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283921&efYd=20260310) | 2026-03-10 | [111](KoreanLaw/Source/Mining.lean) | 3 | [32](KoreanLaw/Mining.lean) |
| [국가기간 전력망 확충 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284293&efYd=20260918) | 2026-09-18 | [33](KoreanLaw/Source/PowerGrid.lean) | 0 | [16](KoreanLaw/PowerGrid.lean) |
| [국가연구개발혁신법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290757&efYd=20261002) | 2026-10-02 | [42](KoreanLaw/Source/ResearchInnovation.lean) | 0 | [22](KoreanLaw/ResearchInnovation.lean) |
| [국가자원안보 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286277&efYd=20261127) | 2026-11-27 | [44](KoreanLaw/Source/ResourceSecurity.lean) | 0 | [15](KoreanLaw/ResourceSecurity.lean) |
| [국제과학비즈니스벨트 조성 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286281&efYd=20261127) | 2026-11-27 | [59](KoreanLaw/Source/ScienceBelt.lean) | 0 | [18](KoreanLaw/ScienceBelt.lean) |
| [국제회의산업 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251115&efYd=20230516) | 2023-05-16 | [21](KoreanLaw/Source/Conventions.lean) | 1 | [3](KoreanLaw/Conventions.lean) |
| [극지활동 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231495&efYd=20211014) | 2021-10-14 | [16](KoreanLaw/Source/PolarActivities.lean) | 0 | [5](KoreanLaw/PolarActivities.lean) |
| [기업 활력 제고를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285493&efYd=20261022) | 2026-10-22 | [51](KoreanLaw/Source/BusinessRevitalization.lean) | 1 | [19](KoreanLaw/BusinessRevitalization.lean) |
| [기업활동 규제완화에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276485&efYd=20251001) | 2025-10-01 | [87](KoreanLaw/Source/BusinessDeregulation.lean) | 33 | [18](KoreanLaw/BusinessDeregulation.lean) |
| [나노기술개발 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268829&efYd=20250801) | 2025-08-01 | [21](KoreanLaw/Source/Nanotechnology.lean) | 0 | [5](KoreanLaw/Nanotechnology.lean) |
| [대ㆍ중소기업 상생협력 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280153&efYd=20261203) | 2026-12-03 | [75](KoreanLaw/Source/BusinessCooperation.lean) | 4 | [32](KoreanLaw/BusinessCooperation.lean) |
| [대한석탄공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276495&efYd=20260102) | 2026-01-02 | [19](KoreanLaw/Source/CoalCorporation.lean) | 0 | [5](KoreanLaw/CoalCorporation.lean) |
| [대형가속기 구축 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269941&efYd=20250919) | 2025-09-19 | [13](KoreanLaw/Source/Accelerators.lean) | 0 | [4](KoreanLaw/Accelerators.lean) |
| [도시가스사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286287&efYd=20261127) | 2026-11-27 | [125](KoreanLaw/Source/UrbanGas.lean) | 24 | [40](KoreanLaw/UrbanGas.lean) |
| [미래자동차 부품산업의 전환촉진 및 생태계 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281887&efYd=20260701) | 2026-07-01 | [34](KoreanLaw/Source/AutoComponents.lean) | 0 | [9](KoreanLaw/AutoComponents.lean) |
| [반도체산업 경쟁력 강화 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284355&efYd=20260918) | 2026-09-18 | [44](KoreanLaw/Source/Semiconductors.lean) | 0 | [14](KoreanLaw/Semiconductors.lean) |
| [발전소주변지역 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276507&efYd=20251001) | 2025-10-01 | [28](KoreanLaw/Source/PlantNeighbors.lean) | 6 | [11](KoreanLaw/PlantNeighbors.lean) |
| [방사선 및 방사성동위원소 이용진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289767&efYd=20260915) | 2026-09-15 | [26](KoreanLaw/Source/RadiationUse.lean) | 0 | [7](KoreanLaw/RadiationUse.lean) |
| [방송광고판매대행 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277227&efYd=20260102) | 2026-01-02 | [45](KoreanLaw/Source/BroadcastAds.lean) | 0 | [22](KoreanLaw/BroadcastAds.lean) |
| [비파괴검사기술의 진흥 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231655&efYd=20220421) | 2022-04-21 | [27](KoreanLaw/Source/NondestructiveTesting.lean) | 2 | [10](KoreanLaw/NondestructiveTesting.lean) |
| [산업기술단지 지원에 관한 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=214237&efYd=20200512) | 2020-05-12 | [36](KoreanLaw/Source/TechnologyParks.lean) | 1 | [12](KoreanLaw/TechnologyParks.lean) |
| [산업기술연구조합 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=203170&efYd=20180518) | 2018-05-18 | [21](KoreanLaw/Source/ResearchAssociations.lean) | 2 | [5](KoreanLaw/ResearchAssociations.lean) |
| [산업융합 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280047&efYd=20260603) | 2026-06-03 | [51](KoreanLaw/Source/IndustrialConvergence.lean) | 0 | [19](KoreanLaw/IndustrialConvergence.lean) |
| [산업재산 정보의 관리 및 활용 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277203&efYd=20260102) | 2026-01-02 | [31](KoreanLaw/Source/IndustrialPropertyData.lean) | 0 | [15](KoreanLaw/IndustrialPropertyData.lean) |
| [산업집적활성화 및 공장설립에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284369&efYd=20260918) | 2026-09-18 | [131](KoreanLaw/Source/IndustrialClusters.lean) | 6 | [55](KoreanLaw/IndustrialClusters.lean) |
| [상공회의소법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280033&efYd=20260303) | 2026-03-03 | [62](KoreanLaw/Source/Chambers.lean) | 0 | [24](KoreanLaw/Chambers.lean) |
| [생명공학육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270775&efYd=20260423) | 2026-04-23 | [30](KoreanLaw/Source/Biotechnology.lean) | 0 | [7](KoreanLaw/Biotechnology.lean) |
| [생명연구자원의 확보ㆍ관리 및 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268787&efYd=20260201) | 2026-02-01 | [31](KoreanLaw/Source/ResearchBioresources.lean) | 0 | [12](KoreanLaw/ResearchBioresources.lean) |
| [석유 및 석유대체연료 사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290131&efYd=20261002) | 2026-10-02 | [75](KoreanLaw/Source/Petroleum.lean) | 0 | [32](KoreanLaw/Petroleum.lean) |
| [석유화학산업의 경쟁력 강화 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281891&efYd=20260421) | 2026-04-21 | [18](KoreanLaw/Source/Petrochemicals.lean) | 0 | [4](KoreanLaw/Petrochemicals.lean) |
| [석재산업 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286921&efYd=20261217) | 2026-12-17 | [29](KoreanLaw/Source/StoneIndustry.lean) | 1 | [12](KoreanLaw/StoneIndustry.lean) |
| [석탄산업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276537&efYd=20251001) | 2025-10-01 | [61](KoreanLaw/Source/CoalIndustry.lean) | 21 | [17](KoreanLaw/CoalIndustry.lean) |
| [세계무역기구협정의 이행에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=81706&efYd=20071214) | 2007-12-14 | [14](KoreanLaw/Source/WorldTrade.lean) | 1 | [1](KoreanLaw/WorldTrade.lean) |
| [소재ㆍ부품ㆍ장비산업 경쟁력 강화 및 공급망 안정화를 위한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276539&efYd=20260102) | 2026-01-02 | [87](KoreanLaw/Source/IndustrialMaterials.lean) | 0 | [29](KoreanLaw/IndustrialMaterials.lean) |
| [소형모듈원자로 개발 촉진 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283879&efYd=20260911) | 2026-09-11 | [19](KoreanLaw/Source/ModularReactors.lean) | 0 | [4](KoreanLaw/ModularReactors.lean) |
| [송ㆍ변전설비 주변지역의 보상 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280061&efYd=20260603) | 2026-06-03 | [14](KoreanLaw/Source/TransmissionNeighbors.lean) | 0 | [7](KoreanLaw/TransmissionNeighbors.lean) |
| [수소경제 육성 및 수소 안전관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284335&efYd=20260918) | 2026-09-18 | [82](KoreanLaw/Source/Hydrogen.lean) | 0 | [37](KoreanLaw/Hydrogen.lean) |
| [승강기산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259435&efYd=20240731) | 2024-07-31 | [19](KoreanLaw/Source/ElevatorIndustry.lean) | 0 | [9](KoreanLaw/ElevatorIndustry.lean) |
| [양자과학기술 및 양자산업 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286075&efYd=20261120) | 2026-11-20 | [42](KoreanLaw/Source/Quantum.lean) | 0 | [17](KoreanLaw/Quantum.lean) |
| [에너지산업융복합단지의 지정 및 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286577&efYd=20260602) | 2026-06-02 | [26](KoreanLaw/Source/EnergyClusters.lean) | 0 | [9](KoreanLaw/EnergyClusters.lean) |
| [에너지이용 합리화법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276559&efYd=20260528) | 2026-05-28 | [87](KoreanLaw/Source/EnergyEfficiency.lean) | 4 | [30](KoreanLaw/EnergyEfficiency.lean) |
| [엔지니어링산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280053&efYd=20260603) | 2026-06-03 | [50](KoreanLaw/Source/EngineeringIndustry.lean) | 0 | [21](KoreanLaw/EngineeringIndustry.lean) |
| [여성과학기술인 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285529&efYd=20261022) | 2026-10-22 | [20](KoreanLaw/Source/WomenScientists.lean) | 1 | [9](KoreanLaw/WomenScientists.lean) |
| [연구개발특구의 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286285&efYd=20261127) | 2026-11-27 | [110](KoreanLaw/Source/ResearchZones.lean) | 1 | [43](KoreanLaw/ResearchZones.lean) |
| [옥외광고물 등의 관리와 옥외광고산업 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273367&efYd=20260215) | 2026-02-15 | [39](KoreanLaw/Source/OutdoorAds.lean) | 0 | [21](KoreanLaw/OutdoorAds.lean) |
| [우주개발 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289567&efYd=20260915) | 2026-09-15 | [53](KoreanLaw/Source/SpaceDevelopment.lean) | 1 | [22](KoreanLaw/SpaceDevelopment.lean) |
| [원자력 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283881&efYd=20260911) | 2026-09-11 | [24](KoreanLaw/Source/NuclearPromotion.lean) | 0 | [11](KoreanLaw/NuclearPromotion.lean) |
| [원전비리 방지를 위한 원자력발전사업자등의 관리ㆍ감독에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276567&efYd=20260102) | 2026-01-02 | [31](KoreanLaw/Source/NuclearOperators.lean) | 0 | [8](KoreanLaw/NuclearOperators.lean) |
| [유통산업발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283979&efYd=20260310) | 2026-03-10 | [71](KoreanLaw/Source/Retail.lean) | 6 | [32](KoreanLaw/Retail.lean) |
| [자유무역지역의 지정 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276577&efYd=20260102) | 2026-01-02 | [79](KoreanLaw/Source/FreeTradeZones.lean) | 5 | [31](KoreanLaw/FreeTradeZones.lean) |
| [재생에너지 개발ㆍ이용ㆍ보급 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284289&efYd=20260918) | 2026-09-18 | [59](KoreanLaw/Source/RenewableEnergy.lean) | 10 | [21](KoreanLaw/RenewableEnergy.lean) |
| [적합성평가 관리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276579&efYd=20251001) | 2025-10-01 | [29](KoreanLaw/Source/Conformity.lean) | 0 | [14](KoreanLaw/Conformity.lean) |
| [전기공사공제조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280037&efYd=20260303) | 2026-03-03 | [59](KoreanLaw/Source/ElectricalMutual.lean) | 9 | [15](KoreanLaw/ElectricalMutual.lean) |
| [전기공사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284381&efYd=20260918) | 2026-09-18 | [55](KoreanLaw/Source/ElectricalWork.lean) | 1 | [20](KoreanLaw/ElectricalWork.lean) |
| [전력기술관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276593&efYd=20251001) | 2025-10-01 | [44](KoreanLaw/Source/PowerTechnology.lean) | 7 | [22](KoreanLaw/PowerTechnology.lean) |
| [전원개발촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276597&efYd=20251001) | 2025-10-01 | [22](KoreanLaw/Source/PowerDevelopment.lean) | 1 | [6](KoreanLaw/PowerDevelopment.lean) |
| [전통시장 및 상점가 육성을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280271&efYd=20261217) | 2026-12-17 | [107](KoreanLaw/Source/TraditionalMarkets.lean) | 1 | [47](KoreanLaw/TraditionalMarkets.lean) |
| [중소기업 사업전환 촉진에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277125&efYd=20251001) | 2025-10-01 | [40](KoreanLaw/Source/SmeConversion.lean) | 1 | [14](KoreanLaw/SmeConversion.lean) |
| [중소기업제품 구매촉진 및 판로지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284097&efYd=20260701) | 2026-07-01 | [52](KoreanLaw/Source/SmePurchasing.lean) | 0 | [29](KoreanLaw/SmePurchasing.lean) |
| [중소기업협동조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280149&efYd=20260603) | 2026-06-03 | [156](KoreanLaw/Source/SmeCooperatives.lean) | 0 | [41](KoreanLaw/SmeCooperatives.lean) |
| [지능형전력망의 구축 및 이용촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279783&efYd=20260101) | 2026-01-01 | [39](KoreanLaw/Source/SmartGrid.lean) | 0 | [19](KoreanLaw/SmartGrid.lean) |
| [지역중소기업 육성 및 혁신촉진 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286267&efYd=20261127) | 2026-11-27 | [35](KoreanLaw/Source/RegionalSmes.lean) | 0 | [16](KoreanLaw/RegionalSmes.lean) |
| [집단에너지사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284393&efYd=20260918) | 2026-09-18 | [67](KoreanLaw/Source/DistrictEnergy.lean) | 7 | [28](KoreanLaw/DistrictEnergy.lean) |
| [천문법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259395&efYd=20240527) | 2024-05-27 | [8](KoreanLaw/Source/Astronomy.lean) | 0 | [2](KoreanLaw/Astronomy.lean) |
| [철강산업 경쟁력 강화 및 탄소중립 전환을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284395&efYd=20260918) | 2026-09-18 | [46](KoreanLaw/Source/Steel.lean) | 0 | [15](KoreanLaw/Steel.lean) |
| [첨단산업 인재혁신 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276615&efYd=20251001) | 2025-10-01 | [38](KoreanLaw/Source/AdvancedTalent.lean) | 0 | [14](KoreanLaw/AdvancedTalent.lean) |
| [탄소소재 융복합기술 개발 및 기반 조성 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=271273&efYd=20251128) | 2025-11-28 | [16](KoreanLaw/Source/CarbonMaterials.lean) | 1 | [6](KoreanLaw/CarbonMaterials.lean) |
| [통상조약의 체결절차 및 이행에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276619&efYd=20251001) | 2025-10-01 | [22](KoreanLaw/Source/TradeTreaties.lean) | 1 | [4](KoreanLaw/TradeTreaties.lean) |
| [통상환경변화 대응 및 지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285481&efYd=20261022) | 2026-10-22 | [29](KoreanLaw/Source/TradeResponse.lean) | 3 | [11](KoreanLaw/TradeResponse.lean) |
| [특정연구기관 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267365&efYd=20241220) | 2024-12-20 | [14](KoreanLaw/Source/ResearchInstitutions.lean) | 1 | [2](KoreanLaw/ResearchInstitutions.lean) |
| [한국가스공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284399&efYd=20260918) | 2026-09-18 | [27](KoreanLaw/Source/GasCorporation.lean) | 3 | [8](KoreanLaw/GasCorporation.lean) |
| [한국광해광업공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281913&efYd=20260331) | 2026-03-31 | [23](KoreanLaw/Source/MiningAgency.lean) | 0 | [5](KoreanLaw/MiningAgency.lean) |
| [한국석유공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276629&efYd=20251001) | 2025-10-01 | [21](KoreanLaw/Source/OilCorporation.lean) | 0 | [6](KoreanLaw/OilCorporation.lean) |
| [한국연구재단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276253&efYd=20251001) | 2025-10-01 | [24](KoreanLaw/Source/ResearchFoundation.lean) | 0 | [9](KoreanLaw/ResearchFoundation.lean) |
| [한국전력공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276633&efYd=20260102) | 2026-01-02 | [21](KoreanLaw/Source/PowerCorporation.lean) | 0 | [7](KoreanLaw/PowerCorporation.lean) |
| [합성생물학 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276255&efYd=20260423) | 2026-04-23 | [30](KoreanLaw/Source/SyntheticBiology.lean) | 0 | [9](KoreanLaw/SyntheticBiology.lean) |
| [항공우주산업개발 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286709&efYd=20261210) | 2026-12-10 | [27](KoreanLaw/Source/AerospaceIndustry.lean) | 11 | [6](KoreanLaw/AerospaceIndustry.lean) |
| [해외자원개발 사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276637&efYd=20251001) | 2025-10-01 | [39](KoreanLaw/Source/OverseasResources.lean) | 5 | [20](KoreanLaw/OverseasResources.lean) |
| [해외진출기업의 국내복귀 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286617&efYd=20260602) | 2026-06-02 | [30](KoreanLaw/Source/ReturningCompanies.lean) | 0 | [15](KoreanLaw/ReturningCompanies.lean) |
| [핵융합에너지 개발진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276257&efYd=20251001) | 2025-10-01 | [18](KoreanLaw/Source/Fusion.lean) | 1 | [7](KoreanLaw/Fusion.lean) |
| [협동연구개발촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268823&efYd=20260201) | 2026-02-01 | [17](KoreanLaw/Source/JointResearch.lean) | 0 | [4](KoreanLaw/JointResearch.lean) |

</details>

<details>
<summary>안전·환경</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [중대재해 처벌 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228817&efYd=20220127) | 2022-01-27 | [16](KoreanLaw/Source/SeriousAccidents.lean) | 0 | [7](KoreanLaw/SeriousAccidents.lean) |
| [어린이안전관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260823&efYd=20250828) | 2025-08-28 | [19](KoreanLaw/Source/ChildSafety.lean) | 0 | [7](KoreanLaw/ChildSafety.lean) |
| [어린이제품 안전 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280051&efYd=20261203) | 2026-12-03 | [47](KoreanLaw/Source/ChildProducts.lean) | 0 | [25](KoreanLaw/ChildProducts.lean) |
| [화재의 예방 및 안전관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283705&efYd=20260227) | 2026-02-27 | [52](KoreanLaw/Source/FirePrevention.lean) | 0 | [22](KoreanLaw/FirePrevention.lean) |
| [소방시설 설치 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=236977&efYd=20241201) | 2024-12-01 | [61](KoreanLaw/Source/FireFacilities.lean) | 0 | [33](KoreanLaw/FireFacilities.lean) |
| [위험물안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259933&efYd=20250807) | 2025-08-07 | [46](KoreanLaw/Source/HazardousMaterials.lean) | 0 | [24](KoreanLaw/HazardousMaterials.lean) |
| [전기안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284385&efYd=20260918) | 2026-09-18 | [55](KoreanLaw/Source/ElectricalSafety.lean) | 0 | [25](KoreanLaw/ElectricalSafety.lean) |
| [재해구호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259439&efYd=20240731) | 2024-07-31 | [47](KoreanLaw/Source/DisasterRelief.lean) | 0 | [19](KoreanLaw/DisasterRelief.lean) |
| [지진ㆍ화산재해대책법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260835&efYd=20250828) | 2025-08-28 | [43](KoreanLaw/Source/EarthquakeDisasters.lean) | 0 | [18](KoreanLaw/EarthquakeDisasters.lean) |
| [교통안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254099&efYd=20240817) | 2024-08-17 | [75](KoreanLaw/Source/TrafficSafety.lean) | 2 | [25](KoreanLaw/TrafficSafety.lean) |
| [교통약자의 이동편의 증진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268757&efYd=20260201) | 2026-02-01 | [51](KoreanLaw/Source/AccessibleTransport.lean) | 1 | [16](KoreanLaw/AccessibleTransport.lean) |
| [주차장법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283743&efYd=20260828) | 2026-08-28 | [71](KoreanLaw/Source/Parking.lean) | 2 | [33](KoreanLaw/Parking.lean) |
| [항공보안법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286951&efYd=20261217) | 2026-12-17 | [66](KoreanLaw/Source/AviationSecurity.lean) | 2 | [32](KoreanLaw/AviationSecurity.lean) |
| [소음ㆍ진동관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276753&efYd=20251001) | 2025-10-01 | [75](KoreanLaw/Source/NoiseVibration.lean) | 2 | [19](KoreanLaw/NoiseVibration.lean) |
| [환경보건법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279803&efYd=20260512) | 2026-05-12 | [54](KoreanLaw/Source/EnvironmentalHealth.lean) | 2 | [23](KoreanLaw/EnvironmentalHealth.lean) |
| [환경영향평가법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276833&efYd=20251023) | 2025-10-23 | [90](KoreanLaw/Source/EnvironmentalAssessment.lean) | 0 | [40](KoreanLaw/EnvironmentalAssessment.lean) |
| [환경오염피해 배상책임 및 구제에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279801&efYd=20260512) | 2026-05-12 | [54](KoreanLaw/Source/PollutionDamage.lean) | 5 | [13](KoreanLaw/PollutionDamage.lean) |
| [순환경제사회 전환 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283397&efYd=20260219) | 2026-02-19 | [52](KoreanLaw/Source/CircularEconomy.lean) | 0 | [25](KoreanLaw/CircularEconomy.lean) |
| [습지보전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276763&efYd=20251001) | 2025-10-01 | [34](KoreanLaw/Source/Wetlands.lean) | 1 | [11](KoreanLaw/Wetlands.lean) |
| [지하수법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276791&efYd=20260926) | 2026-09-26 | [73](KoreanLaw/Source/Groundwater.lean) | 3 | [38](KoreanLaw/Groundwater.lean) |
| [시설물의 안전 및 유지관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283765&efYd=20260828) | 2026-08-28 | [74](KoreanLaw/Source/FacilitySafety.lean) | 10 | [32](KoreanLaw/FacilitySafety.lean) |
| [풍수해ㆍ지진재해보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268881&efYd=20260201) | 2026-02-01 | [42](KoreanLaw/Source/DisasterInsurance.lean) | 0 | [12](KoreanLaw/DisasterInsurance.lean) |
| [자연공원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288003&efYd=20260707) | 2026-07-07 | [111](KoreanLaw/Source/NatureParks.lean) | 27 | [29](KoreanLaw/NatureParks.lean) |
| [산림보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286917&efYd=20261217) | 2026-12-17 | [114](KoreanLaw/Source/ForestProtection.lean) | 53 | [32](KoreanLaw/ForestProtection.lean) |
| [보행안전 및 편의증진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248781&efYd=20230915) | 2023-09-15 | [37](KoreanLaw/Source/Pedestrians.lean) | 0 | [16](KoreanLaw/Pedestrians.lean) |
| [교통사고처리 특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268077&efYd=20250604) | 2025-06-04 | [6](KoreanLaw/Source/TrafficAccidents.lean) | 0 | [5](KoreanLaw/TrafficAccidents.lean) |
| [어린이놀이시설 안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283741&efYd=20260227) | 2026-02-27 | [40](KoreanLaw/Source/Playgrounds.lean) | 6 | [14](KoreanLaw/Playgrounds.lean) |
| [실내공기질 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276765&efYd=20260326) | 2026-03-26 | [46](KoreanLaw/Source/IndoorAir.lean) | 1 | [17](KoreanLaw/IndoorAir.lean) |
| [다중이용업소의 안전관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=247231&efYd=20240104) | 2024-01-04 | [39](KoreanLaw/Source/PublicVenues.lean) | 0 | [18](KoreanLaw/PublicVenues.lean) |
| [동물보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291441&efYd=20261027) | 2026-10-27 | [117](KoreanLaw/Source/AnimalProtection.lean) | 0 | [56](KoreanLaw/AnimalProtection.lean) |
| [대기환경보전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286741&efYd=20261210) | 2026-12-10 | [165](KoreanLaw/Source/CleanAir.lean) | 19 | [67](KoreanLaw/CleanAir.lean) |
| [대중교통의 육성 및 이용촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268839&efYd=20250801) | 2025-08-01 | [39](KoreanLaw/Source/PublicTransport.lean) | 0 | [11](KoreanLaw/PublicTransport.lean) |
| [소방의 화재조사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268791&efYd=20260201) | 2026-02-01 | [23](KoreanLaw/Source/FireInvestigation.lean) | 0 | [6](KoreanLaw/FireInvestigation.lean) |
| [수도법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284311&efYd=20260918) | 2026-09-18 | [123](KoreanLaw/Source/WaterSupply.lean) | 0 | [53](KoreanLaw/WaterSupply.lean) |
| [자동차손해배상 보장법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290659&efYd=20261002) | 2026-10-02 | [86](KoreanLaw/Source/AutoLiability.lean) | 6 | [33](KoreanLaw/AutoLiability.lean) |
| [재난 및 안전관리 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282883&efYd=20260722) | 2026-07-22 | [156](KoreanLaw/Source/DisasterSafety.lean) | 9 | [58](KoreanLaw/DisasterSafety.lean) |
| [전기용품 및 생활용품 안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276591&efYd=20251001) | 2025-10-01 | [59](KoreanLaw/Source/ConsumerProductSafety.lean) | 0 | [28](KoreanLaw/ConsumerProductSafety.lean) |
| [하수도법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276803&efYd=20251001) | 2025-10-01 | [99](KoreanLaw/Source/Sewerage.lean) | 0 | [42](KoreanLaw/Sewerage.lean) |
| [화학물질관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285367&efYd=20261008) | 2026-10-08 | [79](KoreanLaw/Source/Chemicals.lean) | 3 | [40](KoreanLaw/Chemicals.lean) |
| [환경분쟁 조정 및 환경피해 구제 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276831&efYd=20251001) | 2025-10-01 | [92](KoreanLaw/Source/EnvironmentDisputes.lean) | 0 | [29](KoreanLaw/EnvironmentDisputes.lean) |
| [물환경보전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283441&efYd=20260219) | 2026-02-19 | [147](KoreanLaw/Source/WaterEnvironment.lean) | 3 | [56](KoreanLaw/WaterEnvironment.lean) |
| [폐기물관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279797&efYd=20261112) | 2026-11-12 | [110](KoreanLaw/Source/WasteDisposal.lean) | 11 | [55](KoreanLaw/WasteDisposal.lean) |
| [자연환경보전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270179&efYd=20260926) | 2026-09-26 | [91](KoreanLaw/Source/NatureConservation.lean) | 3 | [34](KoreanLaw/NatureConservation.lean) |
| [자연재해대책법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276321&efYd=20260102) | 2026-01-02 | [134](KoreanLaw/Source/NaturalDisasters.lean) | 10 | [39](KoreanLaw/NaturalDisasters.lean) |
| [승강기 안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259475&efYd=20250131) | 2025-01-31 | [83](KoreanLaw/Source/ElevatorSafety.lean) | 4 | [41](KoreanLaw/ElevatorSafety.lean) |
| [미세먼지 저감 및 관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283033&efYd=20260127) | 2026-01-27 | [32](KoreanLaw/Source/FineDust.lean) | 0 | [17](KoreanLaw/FineDust.lean) |
| [대기관리권역의 대기환경개선에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276713&efYd=20251001) | 2025-10-01 | [57](KoreanLaw/Source/AirRegions.lean) | 0 | [28](KoreanLaw/AirRegions.lean) |
| [오존층 보호 등을 위한 특정물질의 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283977&efYd=20260310) | 2026-03-10 | [38](KoreanLaw/Source/Ozone.lean) | 4 | [16](KoreanLaw/Ozone.lean) |
| [잔류성오염물질 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276787&efYd=20251001) | 2025-10-01 | [44](KoreanLaw/Source/PersistentPollutants.lean) | 2 | [19](KoreanLaw/PersistentPollutants.lean) |
| [화학물질의 등록 및 평가 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279805&efYd=20260512) | 2026-05-12 | [67](KoreanLaw/Source/ChemicalsRegistration.lean) | 6 | [34](KoreanLaw/ChemicalsRegistration.lean) |
| [물의 재이용 촉진 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286775&efYd=20261210) | 2026-12-10 | [29](KoreanLaw/Source/WaterReuse.lean) | 1 | [15](KoreanLaw/WaterReuse.lean) |
| [하천법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284435&efYd=20260918) | 2026-09-18 | [104](KoreanLaw/Source/Rivers.lean) | 14 | [36](KoreanLaw/Rivers.lean) |
| [도시하천유역 침수피해방지대책법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276721&efYd=20251001) | 2025-10-01 | [19](KoreanLaw/Source/UrbanFlooding.lean) | 0 | [3](KoreanLaw/UrbanFlooding.lean) |
| [도시숲 등의 조성 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283953&efYd=20260911) | 2026-09-11 | [30](KoreanLaw/Source/UrbanForests.lean) | 0 | [14](KoreanLaw/UrbanForests.lean) |
| [백두대간 보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284357&efYd=20260918) | 2026-09-18 | [21](KoreanLaw/Source/Mountains.lean) | 1 | [8](KoreanLaw/Mountains.lean) |
| [동물원 및 수족관의 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276725&efYd=20251001) | 2025-10-01 | [32](KoreanLaw/Source/Zoos.lean) | 0 | [19](KoreanLaw/Zoos.lean) |
| [갯벌 및 그 주변지역의 지속가능한 관리와 복원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277057&efYd=20251001) | 2025-10-01 | [42](KoreanLaw/Source/TidalFlats.lean) | 0 | [18](KoreanLaw/TidalFlats.lean) |
| [해양폐기물 및 해양오염퇴적물 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285945&efYd=20261113) | 2026-11-13 | [44](KoreanLaw/Source/MarineDebris.lean) | 0 | [20](KoreanLaw/MarineDebris.lean) |
| [수상에서의 수색ㆍ구조 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289945&efYd=20260922) | 2026-09-22 | [62](KoreanLaw/Source/WaterRescue.lean) | 0 | [25](KoreanLaw/WaterRescue.lean) |
| [항공ㆍ철도 사고조사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283035&efYd=20260228) | 2026-02-28 | [45](KoreanLaw/Source/AccidentInvestigation.lean) | 0 | [18](KoreanLaw/AccidentInvestigation.lean) |
| [산림재난방지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285927&efYd=20261113) | 2026-11-13 | [81](KoreanLaw/Source/ForestDisasters.lean) | 0 | [28](KoreanLaw/ForestDisasters.lean) |
| [수상레저안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267437&efYd=20250621) | 2025-06-21 | [64](KoreanLaw/Source/WaterLeisure.lean) | 0 | [32](KoreanLaw/WaterLeisure.lean) |
| [철도안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286991&efYd=20261217) | 2026-12-17 | [150](KoreanLaw/Source/RailwaySafety.lean) | 24 | [48](KoreanLaw/RailwaySafety.lean) |
| [원자력안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286119&efYd=20261120) | 2026-11-20 | [159](KoreanLaw/Source/NuclearSafety.lean) | 0 | [71](KoreanLaw/NuclearSafety.lean) |
| [한국환경공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276811&efYd=20260102) | 2026-01-02 | [34](KoreanLaw/Source/EnvironmentCorporation.lean) | 0 | [5](KoreanLaw/EnvironmentCorporation.lean) |
| [연안사고 예방에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270841&efYd=20251023) | 2025-10-23 | [30](KoreanLaw/Source/CoastalAccidents.lean) | 0 | [14](KoreanLaw/CoastalAccidents.lean) |
| [인공조명에 의한 빛공해 방지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276779&efYd=20251001) | 2025-10-01 | [23](KoreanLaw/Source/LightPollution.lean) | 0 | [10](KoreanLaw/LightPollution.lean) |
| [악취방지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276767&efYd=20251001) | 2025-10-01 | [38](KoreanLaw/Source/OdorControl.lean) | 2 | [22](KoreanLaw/OdorControl.lean) |
| [가축분뇨의 관리 및 이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284291&efYd=20260918) | 2026-09-18 | [62](KoreanLaw/Source/LivestockWaste.lean) | 1 | [36](KoreanLaw/LivestockWaste.lean) |
| [건설폐기물의 재활용촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276695&efYd=20251001) | 2025-10-01 | [71](KoreanLaw/Source/ConstructionWaste.lean) | 4 | [31](KoreanLaw/ConstructionWaste.lean) |
| [고준위 방사성폐기물 관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286515&efYd=20260602) | 2026-06-02 | [50](KoreanLaw/Source/HighLevelWaste.lean) | 0 | [21](KoreanLaw/HighLevelWaste.lean) |
| [공항소음 방지 및 소음대책지역 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=261147&efYd=20240920) | 2024-09-20 | [32](KoreanLaw/Source/AirportNoise.lean) | 0 | [9](KoreanLaw/AirportNoise.lean) |
| [광산안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276465&efYd=20251001) | 2025-10-01 | [34](KoreanLaw/Source/MineSafety.lean) | 3 | [8](KoreanLaw/MineSafety.lean) |
| [국토안전관리원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276957&efYd=20260102) | 2026-01-02 | [25](KoreanLaw/Source/InfrastructureSafety.lean) | 0 | [4](KoreanLaw/InfrastructureSafety.lean) |
| [기상관측표준화법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277217&efYd=20251001) | 2025-10-01 | [35](KoreanLaw/Source/WeatherObservation.lean) | 0 | [18](KoreanLaw/WeatherObservation.lean) |
| [남극활동 및 환경보호에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276263&efYd=20251001) | 2025-10-01 | [28](KoreanLaw/Source/Antarctic.lean) | 0 | [19](KoreanLaw/Antarctic.lean) |
| [녹색제품 구매촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276711&efYd=20251001) | 2025-10-01 | [31](KoreanLaw/Source/GreenPurchasing.lean) | 3 | [10](KoreanLaw/GreenPurchasing.lean) |
| [목재의 지속가능한 이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286915&efYd=20261217) | 2026-12-17 | [64](KoreanLaw/Source/Timber.lean) | 1 | [36](KoreanLaw/Timber.lean) |
| [무인도서의 보전 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277061&efYd=20251001) | 2025-10-01 | [40](KoreanLaw/Source/UninhabitedIslands.lean) | 1 | [18](KoreanLaw/UninhabitedIslands.lean) |
| [방사성폐기물 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276509&efYd=20251001) | 2025-10-01 | [47](KoreanLaw/Source/RadioactiveWaste.lean) | 0 | [19](KoreanLaw/RadioactiveWaste.lean) |
| [사방사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268865&efYd=20260201) | 2026-02-01 | [38](KoreanLaw/Source/ErosionControl.lean) | 4 | [10](KoreanLaw/ErosionControl.lean) |
| [산림자원의 조성 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286919&efYd=20261217) | 2026-12-17 | [124](KoreanLaw/Source/ForestResources.lean) | 22 | [54](KoreanLaw/ForestResources.lean) |
| [생물다양성 보전 및 이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279787&efYd=20261112) | 2026-11-12 | [47](KoreanLaw/Source/Biodiversity.lean) | 1 | [18](KoreanLaw/Biodiversity.lean) |
| [선박교통관제에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267401&efYd=20250621) | 2025-06-21 | [28](KoreanLaw/Source/VesselTraffic.lean) | 1 | [9](KoreanLaw/VesselTraffic.lean) |
| [선박안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246611&efYd=20230628) | 2023-06-28 | [104](KoreanLaw/Source/ShipSafety.lean) | 18 | [31](KoreanLaw/ShipSafety.lean) |
| [소규모 공공시설 안전관리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254811&efYd=20240915) | 2024-09-15 | [23](KoreanLaw/Source/SmallPublicFacilities.lean) | 0 | [6](KoreanLaw/SmallPublicFacilities.lean) |
| [소방시설공사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259473&efYd=20250131) | 2025-01-31 | [59](KoreanLaw/Source/FireInstallation.lean) | 1 | [28](KoreanLaw/FireInstallation.lean) |
| [소방장비관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286461&efYd=20261203) | 2026-12-03 | [57](KoreanLaw/Source/FireEquipment.lean) | 0 | [21](KoreanLaw/FireEquipment.lean) |
| [송유관 안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283975&efYd=20260310) | 2026-03-10 | [20](KoreanLaw/Source/OilPipelines.lean) | 0 | [9](KoreanLaw/OilPipelines.lean) |
| [재난안전산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238809&efYd=20230105) | 2023-01-05 | [29](KoreanLaw/Source/DisasterIndustry.lean) | 0 | [14](KoreanLaw/DisasterIndustry.lean) |
| [개발도상국 산림을 통한 온실가스 배출 감축 및 탄소 축적 증진 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254039&efYd=20240217) | 2024-02-17 | [21](KoreanLaw/Source/ForestCarbonAid.lean) | 0 | [9](KoreanLaw/ForestCarbonAid.lean) |
| [경북ㆍ경남ㆍ울산 초대형산불 피해구제 및 지원 등을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279289&efYd=20260129) | 2026-01-29 | [68](KoreanLaw/Source/WildfireRelief.lean) | 0 | [20](KoreanLaw/WildfireRelief.lean) |
| [고압가스 안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283919&efYd=20260310) | 2026-03-10 | [78](KoreanLaw/Source/HighPressureGas.lean) | 8 | [38](KoreanLaw/HighPressureGas.lean) |
| [공공폐자원관리시설의 설치ㆍ운영 및 주민지원 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276697&efYd=20251001) | 2025-10-01 | [43](KoreanLaw/Source/PublicWasteFacilities.lean) | 0 | [13](KoreanLaw/PublicWasteFacilities.lean) |
| [광산피해의 방지 및 복구에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276467&efYd=20251001) | 2025-10-01 | [58](KoreanLaw/Source/MineRemediation.lean) | 16 | [15](KoreanLaw/MineRemediation.lean) |
| [국립공원공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279767&efYd=20260512) | 2026-05-12 | [27](KoreanLaw/Source/ParkService.lean) | 0 | [4](KoreanLaw/ParkService.lean) |
| [국립생태원의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276701&efYd=20260102) | 2026-01-02 | [35](KoreanLaw/Source/EcologyInstitute.lean) | 0 | [11](KoreanLaw/EcologyInstitute.lean) |
| [금강수계 물관리 및 주민지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276703&efYd=20251001) | 2025-10-01 | [49](KoreanLaw/Source/GeumRiver.lean) | 1 | [21](KoreanLaw/GeumRiver.lean) |
| [급경사지 재해예방에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260239&efYd=20240814) | 2024-08-14 | [43](KoreanLaw/Source/SteepSlopes.lean) | 0 | [15](KoreanLaw/SteepSlopes.lean) |
| [기상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284327&efYd=20260918) | 2026-09-18 | [81](KoreanLaw/Source/Meteorology.lean) | 15 | [20](KoreanLaw/Meteorology.lean) |
| [기후ㆍ기후변화 감시 및 예측 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279769&efYd=20261112) | 2026-11-12 | [30](KoreanLaw/Source/ClimateObservation.lean) | 0 | [14](KoreanLaw/ClimateObservation.lean) |
| [낙동강수계 물관리 및 주민지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276707&efYd=20251001) | 2025-10-01 | [52](KoreanLaw/Source/NakdongRiver.lean) | 2 | [21](KoreanLaw/NakdongRiver.lean) |
| [녹색기후기금의 운영지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276097&efYd=20260102) | 2026-01-02 | [6](KoreanLaw/Source/ClimateFund.lean) | 0 | [1](KoreanLaw/ClimateFund.lean) |
| [녹색융합클러스터의 조성 및 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276709&efYd=20251001) | 2025-10-01 | [24](KoreanLaw/Source/GreenClusters.lean) | 0 | [11](KoreanLaw/GreenClusters.lean) |
| [댐 주변지역 친환경 보전 및 활용에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=287813&efYd=20260707) | 2026-07-07 | [31](KoreanLaw/Source/DamConservation.lean) | 0 | [11](KoreanLaw/DamConservation.lean) |
| [댐건설ㆍ관리 및 주변지역지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284331&efYd=20260918) | 2026-09-18 | [63](KoreanLaw/Source/Dams.lean) | 5 | [14](KoreanLaw/Dams.lean) |
| [독도 등 도서지역의 생태계 보전에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276723&efYd=20260926) | 2026-09-26 | [20](KoreanLaw/Source/IslandEcosystems.lean) | 1 | [9](KoreanLaw/IslandEcosystems.lean) |
| [물관리기술 발전 및 물산업 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285321&efYd=20260708) | 2026-07-08 | [25](KoreanLaw/Source/WaterIndustry.lean) | 0 | [5](KoreanLaw/WaterIndustry.lean) |
| [물순환 촉진 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276735&efYd=20260102) | 2026-01-02 | [34](KoreanLaw/Source/WaterCycle.lean) | 0 | [10](KoreanLaw/WaterCycle.lean) |
| [사격 및 사격장 안전관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=223475&efYd=20210609) | 2021-06-09 | [29](KoreanLaw/Source/ShootingSafety.lean) | 1 | [16](KoreanLaw/ShootingSafety.lean) |
| [생물자원관의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276745&efYd=20251001) | 2025-10-01 | [34](KoreanLaw/Source/BiologicalInstitutes.lean) | 0 | [11](KoreanLaw/BiologicalInstitutes.lean) |
| [생활주변방사선 안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259305&efYd=20240123) | 2024-01-23 | [36](KoreanLaw/Source/NaturalRadiation.lean) | 0 | [14](KoreanLaw/NaturalRadiation.lean) |
| [생활화학제품 및 살생물제의 안전관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282555&efYd=20260701) | 2026-07-01 | [85](KoreanLaw/Source/Biocides.lean) | 0 | [48](KoreanLaw/Biocides.lean) |
| [석면안전관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276749&efYd=20251001) | 2025-10-01 | [55](KoreanLaw/Source/AsbestosSafety.lean) | 0 | [19](KoreanLaw/AsbestosSafety.lean) |
| [소방산업의 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257279&efYd=20231226) | 2023-12-26 | [40](KoreanLaw/Source/FireIndustry.lean) | 0 | [9](KoreanLaw/FireIndustry.lean) |
| [수도권매립지관리공사의 설립 및 운영 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276755&efYd=20260102) | 2026-01-02 | [34](KoreanLaw/Source/LandfillCorporation.lean) | 0 | [13](KoreanLaw/LandfillCorporation.lean) |
| [수자원의 조사ㆍ계획 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285271&efYd=20261008) | 2026-10-08 | [44](KoreanLaw/Source/WaterResources.lean) | 0 | [16](KoreanLaw/WaterResources.lean) |
| [액화석유가스의 안전관리 및 사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276549&efYd=20251128) | 2025-11-28 | [88](KoreanLaw/Source/LiquefiedGas.lean) | 4 | [34](KoreanLaw/LiquefiedGas.lean) |
| [야생생물 보호 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286743&efYd=20261210) | 2026-12-10 | [139](KoreanLaw/Source/Wildlife.lean) | 7 | [65](KoreanLaw/Wildlife.lean) |
| [영산강ㆍ섬진강수계 물관리 및 주민지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284137&efYd=20260701) | 2026-07-01 | [48](KoreanLaw/Source/YeongsanRiver.lean) | 1 | [21](KoreanLaw/YeongsanRiver.lean) |
| [온실가스 배출권의 할당 및 거래에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279295&efYd=20260429) | 2026-04-29 | [52](KoreanLaw/Source/EmissionsTrading.lean) | 1 | [29](KoreanLaw/EmissionsTrading.lean) |
| [온천법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=245249&efYd=20230516) | 2023-05-16 | [47](KoreanLaw/Source/HotSprings.lean) | 1 | [26](KoreanLaw/HotSprings.lean) |
| [원자력시설 등의 방호 및 방사능 방재 대책법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268613&efYd=20260101) | 2026-01-01 | [62](KoreanLaw/Source/NuclearProtection.lean) | 2 | [23](KoreanLaw/NuclearProtection.lean) |
| [원자력안전 정보공개 및 소통에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259307&efYd=20240724) | 2024-07-24 | [21](KoreanLaw/Source/NuclearDisclosure.lean) | 0 | [8](KoreanLaw/NuclearDisclosure.lean) |
| [유기성 폐자원을 활용한 바이오가스의 생산 및 이용 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284317&efYd=20260918) | 2026-09-18 | [21](KoreanLaw/Source/Biogas.lean) | 0 | [10](KoreanLaw/Biogas.lean) |
| [유전자변형생물체의 국가간 이동 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276569&efYd=20251001) | 2025-10-01 | [51](KoreanLaw/Source/ModifiedOrganisms.lean) | 2 | [18](KoreanLaw/ModifiedOrganisms.lean) |
| [유전자원의 접근ㆍ이용 및 이익 공유에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276777&efYd=20251001) | 2025-10-01 | [28](KoreanLaw/Source/GeneticResources.lean) | 0 | [12](KoreanLaw/GeneticResources.lean) |
| [이산화탄소 포집ㆍ수송ㆍ저장 및 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279781&efYd=20260101) | 2026-01-01 | [54](KoreanLaw/Source/CarbonCapture.lean) | 0 | [26](KoreanLaw/CarbonCapture.lean) |
| [자원의 절약과 재활용촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283445&efYd=20260820) | 2026-08-20 | [102](KoreanLaw/Source/Recycling.lean) | 16 | [36](KoreanLaw/Recycling.lean) |
| [재난관리자원의 관리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276325&efYd=20251001) | 2025-10-01 | [65](KoreanLaw/Source/DisasterResources.lean) | 0 | [18](KoreanLaw/DisasterResources.lean) |
| [재난안전통신망법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=232629&efYd=20211209) | 2021-12-09 | [29](KoreanLaw/Source/DisasterCommunications.lean) | 0 | [9](KoreanLaw/DisasterCommunications.lean) |
| [재해경감을 위한 기업의 자율활동 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228707&efYd=20210112) | 2021-01-12 | [44](KoreanLaw/Source/BusinessContinuity.lean) | 0 | [18](KoreanLaw/BusinessContinuity.lean) |
| [재해위험 개선사업 및 이주대책에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276327&efYd=20260102) | 2026-01-02 | [40](KoreanLaw/Source/DisasterZones.lean) | 0 | [14](KoreanLaw/DisasterZones.lean) |
| [저수지ㆍ댐의 안전관리 및 재해예방에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276329&efYd=20251001) | 2025-10-01 | [34](KoreanLaw/Source/ReservoirSafety.lean) | 0 | [12](KoreanLaw/ReservoirSafety.lean) |
| [전기ㆍ전자제품 및 자동차의 자원순환에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286767&efYd=20261210) | 2026-12-10 | [64](KoreanLaw/Source/ElectronicRecycling.lean) | 3 | [22](KoreanLaw/ElectronicRecycling.lean) |
| [중ㆍ저준위 방사성폐기물 처분시설의 유치지역지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276605&efYd=20260102) | 2026-01-02 | [20](KoreanLaw/Source/WasteHostRegion.lean) | 0 | [5](KoreanLaw/WasteHostRegion.lean) |
| [지진ㆍ지진해일ㆍ화산의 관측 및 경보에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268815&efYd=20260201) | 2026-02-01 | [38](KoreanLaw/Source/SeismicMonitoring.lean) | 0 | [13](KoreanLaw/SeismicMonitoring.lean) |
| [초고층 및 지하연계 복합건축물 재난관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260837&efYd=20250828) | 2025-08-28 | [39](KoreanLaw/Source/HighRise.lean) | 0 | [16](KoreanLaw/HighRise.lean) |
| [탄소흡수원 유지 및 증진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255825&efYd=20240501) | 2024-05-01 | [39](KoreanLaw/Source/CarbonSinks.lean) | 0 | [14](KoreanLaw/CarbonSinks.lean) |
| [토양환경보전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281911&efYd=20260331) | 2026-03-31 | [74](KoreanLaw/Source/Soil.lean) | 1 | [36](KoreanLaw/Soil.lean) |
| [폐기물의 국가 간 이동 및 그 처리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276799&efYd=20251001) | 2025-10-01 | [47](KoreanLaw/Source/WasteShipments.lean) | 3 | [23](KoreanLaw/WasteShipments.lean) |
| [폐기물처리시설 설치촉진 및 주변지역지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276801&efYd=20251001) | 2025-10-01 | [40](KoreanLaw/Source/WasteFacilities.lean) | 2 | [14](KoreanLaw/WasteFacilities.lean) |
| [포항지진의 진상조사 및 피해구제 등을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259511&efYd=20240731) | 2024-07-31 | [40](KoreanLaw/Source/Pohang.lean) | 0 | [17](KoreanLaw/Pohang.lean) |
| [한강수계 상수원수질개선 및 주민지원 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276807&efYd=20251001) | 2025-10-01 | [52](KoreanLaw/Source/HanRiver.lean) | 1 | [22](KoreanLaw/HanRiver.lean) |
| [한국수자원공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284403&efYd=20260918) | 2026-09-18 | [49](KoreanLaw/Source/WaterCorporation.lean) | 6 | [8](KoreanLaw/WaterCorporation.lean) |
| [한국원자력안전기술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265973&efYd=20251023) | 2025-10-23 | [28](KoreanLaw/Source/NuclearInstitute.lean) | 1 | [10](KoreanLaw/NuclearInstitute.lean) |
| [한국환경산업기술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276813&efYd=20260102) | 2026-01-02 | [34](KoreanLaw/Source/EnvironmentalTechnologyAgency.lean) | 0 | [8](KoreanLaw/EnvironmentalTechnologyAgency.lean) |
| [화학무기ㆍ생물무기의 금지와 특정화학물질ㆍ생물작용제 등의 제조ㆍ수출입 규제 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276643&efYd=20251001) | 2025-10-01 | [38](KoreanLaw/Source/WeaponsControl.lean) | 1 | [15](KoreanLaw/WeaponsControl.lean) |
| [환경개선비용 부담법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276819&efYd=20251001) | 2025-10-01 | [24](KoreanLaw/Source/EnvironmentCosts.lean) | 14 | [3](KoreanLaw/EnvironmentCosts.lean) |
| [환경교육의 활성화 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276821&efYd=20260926) | 2026-09-26 | [35](KoreanLaw/Source/EnvironmentalEducation.lean) | 0 | [14](KoreanLaw/EnvironmentalEducation.lean) |
| [환경기술 및 환경산업 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286769&efYd=20261210) | 2026-12-10 | [86](KoreanLaw/Source/EnvironmentalIndustry.lean) | 6 | [35](KoreanLaw/EnvironmentalIndustry.lean) |
| [환경범죄 등의 단속 및 가중처벌에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286745&efYd=20261210) | 2026-12-10 | [21](KoreanLaw/Source/EnvironmentalCrimes.lean) | 0 | [10](KoreanLaw/EnvironmentalCrimes.lean) |
| [환경분야 시험ㆍ검사 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284109&efYd=20260701) | 2026-07-01 | [43](KoreanLaw/Source/EnvironmentalTesting.lean) | 1 | [22](KoreanLaw/EnvironmentalTesting.lean) |
| [환경오염시설의 통합관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286781&efYd=20261210) | 2026-12-10 | [62](KoreanLaw/Source/PollutionFacilities.lean) | 0 | [36](KoreanLaw/PollutionFacilities.lean) |
| [환경친화적 산업구조로의 전환촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276645&efYd=20251001) | 2025-10-01 | [53](KoreanLaw/Source/GreenIndustry.lean) | 7 | [14](KoreanLaw/GreenIndustry.lean) |

</details>

<details>
<summary>국방·보훈</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [30개월 이상 복무한 상등병 만기전역자의 특별진급을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231363&efYd=20211014) | 2021-10-14 | [10](KoreanLaw/Source/CorporalPromotion.lean) | 0 | [5](KoreanLaw/CorporalPromotion.lean) |
| [6ㆍ25 전사자유해의 발굴 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260413&efYd=20240517) | 2024-05-17 | [18](KoreanLaw/Source/WarRemains.lean) | 1 | [5](KoreanLaw/WarRemains.lean) |
| [6ㆍ25전쟁 무공훈장 수여 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=287977&efYd=20260707) | 2026-07-07 | [11](KoreanLaw/Source/WarDecorations.lean) | 0 | [2](KoreanLaw/WarDecorations.lean) |
| [공군항공과학고등학교 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=192430&efYd=20170622) | 2017-06-22 | [13](KoreanLaw/Source/AirForceSchool.lean) | 0 | [3](KoreanLaw/AirForceSchool.lean) |
| [국가유공자 등 단체 설립에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283429&efYd=20260520) | 2026-05-20 | [41](KoreanLaw/Source/VeteransGroups.lean) | 4 | [17](KoreanLaw/VeteransGroups.lean) |
| [국립묘지의 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260765&efYd=20250228) | 2025-02-28 | [38](KoreanLaw/Source/NationalCemeteries.lean) | 0 | [13](KoreanLaw/NationalCemeteries.lean) |
| [국방개혁에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286089&efYd=20261120) | 2026-11-20 | [32](KoreanLaw/Source/DefenseReform.lean) | 1 | [5](KoreanLaw/DefenseReform.lean) |
| [국방과학연구소법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259617&efYd=20240206) | 2024-02-06 | [25](KoreanLaw/Source/DefenseScience.lean) | 0 | [6](KoreanLaw/DefenseScience.lean) |
| [국방대학교 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=192435&efYd=20170622) | 2017-06-22 | [11](KoreanLaw/Source/DefenseUniversity.lean) | 0 | [2](KoreanLaw/DefenseUniversity.lean) |
| [국방정보화 기반조성 및 국방정보자원관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268033&efYd=20250107) | 2025-01-07 | [29](KoreanLaw/Source/DefenseInformation.lean) | 0 | [11](KoreanLaw/DefenseInformation.lean) |
| [국방첨단과학기술사관학교 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258697&efYd=20260117) | 2026-01-17 | [13](KoreanLaw/Source/DefenseScienceAcademy.lean) | 0 | [5](KoreanLaw/DefenseScienceAcademy.lean) |
| [군 공항 이전 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276297&efYd=20260102) | 2026-01-02 | [25](KoreanLaw/Source/AirbaseRelocation.lean) | 0 | [6](KoreanLaw/AirbaseRelocation.lean) |
| [군보건의료에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269899&efYd=20250919) | 2025-09-19 | [24](KoreanLaw/Source/MilitaryMedicine.lean) | 0 | [9](KoreanLaw/MilitaryMedicine.lean) |
| [군사기지 및 군사시설 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258703&efYd=20240717) | 2024-07-17 | [26](KoreanLaw/Source/MilitaryBases.lean) | 0 | [11](KoreanLaw/MilitaryBases.lean) |
| [군사법원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290125&efYd=20261002) | 2026-10-02 | [699](KoreanLaw/Source/MilitaryCourts.lean) | 23 | [106](KoreanLaw/MilitaryCourts.lean) |
| [군수품관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286491&efYd=20261210) | 2026-12-10 | [40](KoreanLaw/Source/MilitarySupplies.lean) | 3 | [5](KoreanLaw/MilitarySupplies.lean) |
| [군에서의 형의 집행 및 군수용자의 처우에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=213837&efYd=20200204) | 2020-02-04 | [119](KoreanLaw/Source/MilitaryCorrections.lean) | 0 | [33](KoreanLaw/MilitaryCorrections.lean) |
| [군용물 등 범죄에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289813&efYd=20261002) | 2026-10-02 | [6](KoreanLaw/Source/MilitaryGoodsCrimes.lean) | 0 | [3](KoreanLaw/MilitaryGoodsCrimes.lean) |
| [군용비행장ㆍ군사격장 소음 방지 및 피해 보상에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276303&efYd=20251001) | 2025-10-01 | [26](KoreanLaw/Source/MilitaryNoise.lean) | 0 | [9](KoreanLaw/MilitaryNoise.lean) |
| [군용전기통신법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259061&efYd=20240123) | 2024-01-23 | [23](KoreanLaw/Source/MilitaryTelecom.lean) | 3 | [11](KoreanLaw/MilitaryTelecom.lean) |
| [군용항공기 비행안전성 인증에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258705&efYd=20240717) | 2024-07-17 | [18](KoreanLaw/Source/AircraftCertification.lean) | 0 | [5](KoreanLaw/AircraftCertification.lean) |
| [군용항공기 운용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252881&efYd=20240126) | 2024-01-26 | [17](KoreanLaw/Source/MilitaryAircraft.lean) | 0 | [7](KoreanLaw/MilitaryAircraft.lean) |
| [군인 재해보상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268039&efYd=20250708) | 2025-07-08 | [61](KoreanLaw/Source/ServiceCompensation.lean) | 0 | [25](KoreanLaw/ServiceCompensation.lean) |
| [군인사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290773&efYd=20261210) | 2026-12-10 | [112](KoreanLaw/Source/MilitaryPersonnel.lean) | 9 | [44](KoreanLaw/MilitaryPersonnel.lean) |
| [군인연금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286749&efYd=20261210) | 2026-12-10 | [56](KoreanLaw/Source/MilitaryPension.lean) | 0 | [31](KoreanLaw/MilitaryPension.lean) |
| [대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국 군대의 지위에 관한 협정의 시행에 관한 민사특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=91501&efYd=20090130) | 2009-01-30 | [6](KoreanLaw/Source/SofaCivil.lean) | 1 | [1](KoreanLaw/SofaCivil.lean) |
| [대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국 군대의 지위에 관한 협정의 시행에 관한 형사특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=112382&efYd=20110414) | 2011-04-14 | [6](KoreanLaw/Source/SofaCriminal.lean) | 0 | [1](KoreanLaw/SofaCriminal.lean) |
| [대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국 군대의 지위에 관한 협정의 시행에 따른 국가 및 지방자치단체의 재산의 관리와 처분에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276307&efYd=20260102) | 2026-01-02 | [7](KoreanLaw/Source/SofaProperty.lean) | 1 | [1](KoreanLaw/SofaProperty.lean) |
| [대한민국과 아메리카합중국 간의 상호방위조약 제4조에 의한 시설과 구역 및 대한민국에서의 합중국군대의 지위에 관한 협정의 실시에 따른 관세법 등의 임시특례에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267531&efYd=20250101) | 2025-01-01 | [12](KoreanLaw/Source/SofaCustoms.lean) | 2 | [4](KoreanLaw/SofaCustoms.lean) |
| [대한민국재향군인회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276371&efYd=20260102) | 2026-01-02 | [42](KoreanLaw/Source/VeteransAssociation.lean) | 5 | [18](KoreanLaw/VeteransAssociation.lean) |
| [민ㆍ군기술협력사업 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268783&efYd=20260201) | 2026-02-01 | [27](KoreanLaw/Source/CivilMilitaryTechnology.lean) | 1 | [8](KoreanLaw/CivilMilitaryTechnology.lean) |
| [방어해면법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269917&efYd=20250318) | 2025-03-18 | [11](KoreanLaw/Source/DefenseWaters.lean) | 0 | [4](KoreanLaw/DefenseWaters.lean) |
| [방위산업 발전 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=287981&efYd=20261008) | 2026-10-08 | [32](KoreanLaw/Source/DefenseIndustry.lean) | 0 | [13](KoreanLaw/DefenseIndustry.lean) |
| [방위산업기술 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286753&efYd=20261210) | 2026-12-10 | [30](KoreanLaw/Source/DefenseTechnologyProtection.lean) | 0 | [15](KoreanLaw/DefenseTechnologyProtection.lean) |
| [보훈기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248551&efYd=20230605) | 2023-06-05 | [22](KoreanLaw/Source/VeteransFund.lean) | 5 | [4](KoreanLaw/VeteransFund.lean) |
| [비상대비에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238763&efYd=20220705) | 2022-07-05 | [49](KoreanLaw/Source/EmergencyPreparedness.lean) | 5 | [12](KoreanLaw/EmergencyPreparedness.lean) |
| [사관학교 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231325&efYd=20211014) | 2021-10-14 | [10](KoreanLaw/Source/MilitaryAcademies.lean) | 1 | [2](KoreanLaw/MilitaryAcademies.lean) |
| [예비군법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286865&efYd=20261210) | 2026-12-10 | [29](KoreanLaw/Source/Reserves.lean) | 1 | [6](KoreanLaw/Reserves.lean) |
| [육군3사관학교 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=245999&efYd=20230614) | 2023-06-14 | [10](KoreanLaw/Source/ThirdArmyAcademy.lean) | 1 | [2](KoreanLaw/ThirdArmyAcademy.lean) |
| [재일교포 북송저지 특수임무수행자 보상에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254031&efYd=20240217) | 2024-02-17 | [20](KoreanLaw/Source/Repatriation.lean) | 0 | [9](KoreanLaw/Repatriation.lean) |
| [전사ㆍ순직한 진급예정자의 진급에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283689&efYd=20260227) | 2026-02-27 | [7](KoreanLaw/Source/PosthumousPromotion.lean) | 0 | [4](KoreanLaw/PosthumousPromotion.lean) |
| [전쟁기념사업회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248505&efYd=20230605) | 2023-06-05 | [21](KoreanLaw/Source/WarMemorial.lean) | 0 | [7](KoreanLaw/WarMemorial.lean) |
| [제2연평해전 전사자 보상에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248507&efYd=20230605) | 2023-06-05 | [11](KoreanLaw/Source/SecondYeonpyeong.lean) | 0 | [6](KoreanLaw/SecondYeonpyeong.lean) |
| [주한미군 공여구역주변지역 등 지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276339&efYd=20251001) | 2025-10-01 | [40](KoreanLaw/Source/UsFacilities.lean) | 3 | [10](KoreanLaw/UsFacilities.lean) |
| [지뢰 등 특정 재래식무기 사용 및 이전의 규제에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=153871&efYd=20140810) | 2014-08-10 | [10](KoreanLaw/Source/ConventionalWeapons.lean) | 0 | [5](KoreanLaw/ConventionalWeapons.lean) |
| [지뢰의 제거 등 지뢰대응활동에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260445&efYd=20250221) | 2025-02-21 | [28](KoreanLaw/Source/Demining.lean) | 0 | [12](KoreanLaw/Demining.lean) |
| [징발법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=153886&efYd=20140810) | 2014-08-10 | [36](KoreanLaw/Source/Requisition.lean) | 2 | [10](KoreanLaw/Requisition.lean) |
| [징발재산 정리에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276313&efYd=20260102) | 2026-01-02 | [26](KoreanLaw/Source/RequisitionProperty.lean) | 0 | [7](KoreanLaw/RequisitionProperty.lean) |
| [천안함 피격사건 피해구제 및 지원 등을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266667&efYd=20250604) | 2025-06-04 | [8](KoreanLaw/Source/Cheonan.lean) | 0 | [2](KoreanLaw/Cheonan.lean) |
| [통합방위법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276315&efYd=20251001) | 2025-10-01 | [27](KoreanLaw/Source/IntegratedDefense.lean) | 0 | [10](KoreanLaw/IntegratedDefense.lean) |
| [특수임무수행자 보상에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266669&efYd=20250401) | 2025-04-01 | [27](KoreanLaw/Source/SpecialMissionCompensation.lean) | 0 | [7](KoreanLaw/SpecialMissionCompensation.lean) |
| [특수임무유공자 예우 및 단체설립에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289315&efYd=20260908) | 2026-09-08 | [119](KoreanLaw/Source/SpecialMissionMerit.lean) | 7 | [41](KoreanLaw/SpecialMissionMerit.lean) |
| [한국국방연구원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=240041&efYd=20220203) | 2022-02-03 | [23](KoreanLaw/Source/DefenseInstitute.lean) | 0 | [5](KoreanLaw/DefenseInstitute.lean) |

</details>

<details>
<summary>농림·수산·식품</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [가축 및 축산물 이력관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=241933&efYd=20230427) | 2023-04-27 | [38](KoreanLaw/Source/LivestockTraceability.lean) | 1 | [13](KoreanLaw/LivestockTraceability.lean) |
| [가축전염병 예방법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285137&efYd=20261001) | 2026-10-01 | [102](KoreanLaw/Source/AnimalInfections.lean) | 4 | [47](KoreanLaw/AnimalInfections.lean) |
| [간척지의 농어업적 이용 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284337&efYd=20260918) | 2026-09-18 | [41](KoreanLaw/Source/ReclaimedFarms.lean) | 0 | [18](KoreanLaw/ReclaimedFarms.lean) |
| [곤충산업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=206325&efYd=20190701) | 2019-07-01 | [22](KoreanLaw/Source/InsectIndustry.lean) | 0 | [11](KoreanLaw/InsectIndustry.lean) |
| [공급망 위험 대응을 위한 필수농자재등 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284341&efYd=20261217) | 2026-12-17 | [19](KoreanLaw/Source/FarmSupplies.lean) | 0 | [11](KoreanLaw/FarmSupplies.lean) |
| [관상어산업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=214441&efYd=20200519) | 2020-05-19 | [25](KoreanLaw/Source/OrnamentalFish.lean) | 0 | [9](KoreanLaw/OrnamentalFish.lean) |
| [국립농업박물관법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=232867&efYd=20211216) | 2021-12-16 | [25](KoreanLaw/Source/AgricultureMuseum.lean) | 0 | [11](KoreanLaw/AgricultureMuseum.lean) |
| [국유림의 경영 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285543&efYd=20261022) | 2026-10-22 | [36](KoreanLaw/Source/NationalForests.lean) | 1 | [19](KoreanLaw/NationalForests.lean) |
| [귀농어ㆍ귀촌 활성화 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286529&efYd=20260602) | 2026-06-02 | [30](KoreanLaw/Source/RuralReturn.lean) | 0 | [9](KoreanLaw/RuralReturn.lean) |
| [기능성 양잠산업 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246625&efYd=20230628) | 2023-06-28 | [15](KoreanLaw/Source/Sericulture.lean) | 0 | [6](KoreanLaw/Sericulture.lean) |
| [김산업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270825&efYd=20251023) | 2025-10-23 | [27](KoreanLaw/Source/Laver.lean) | 0 | [9](KoreanLaw/Laver.lean) |
| [김치산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246627&efYd=20221227) | 2022-12-27 | [30](KoreanLaw/Source/Kimchi.lean) | 0 | [6](KoreanLaw/Kimchi.lean) |
| [낙농진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=214351&efYd=20210101) | 2021-01-01 | [19](KoreanLaw/Source/Dairy.lean) | 0 | [5](KoreanLaw/Dairy.lean) |
| [낚시 관리 및 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267435&efYd=20250621) | 2025-06-21 | [63](KoreanLaw/Source/Angling.lean) | 0 | [26](KoreanLaw/Angling.lean) |
| [내수면 가두리양식어업 면허기간 연장불허에 따른 손실보상에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273683&efYd=20251217) | 2025-12-17 | [17](KoreanLaw/Source/CageAquaculture.lean) | 0 | [6](KoreanLaw/CageAquaculture.lean) |
| [내수면어업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259909&efYd=20250807) | 2025-08-07 | [35](KoreanLaw/Source/InlandFishery.lean) | 0 | [16](KoreanLaw/InlandFishery.lean) |
| [농림수산식품투자조합 결성 및 운용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251935&efYd=20231221) | 2023-12-21 | [35](KoreanLaw/Source/AgriFoodFunds.lean) | 0 | [16](KoreanLaw/AgriFoodFunds.lean) |
| [농림식품과학기술 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=231609&efYd=20211021) | 2021-10-21 | [30](KoreanLaw/Source/AgriFoodScience.lean) | 0 | [9](KoreanLaw/AgriFoodScience.lean) |
| [농수산물 유통 및 가격안정에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290693&efYd=20261002) | 2026-10-02 | [119](KoreanLaw/Source/FarmDistribution.lean) | 4 | [39](KoreanLaw/FarmDistribution.lean) |
| [농수산물 품질관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273431&efYd=20260827) | 2026-08-27 | [131](KoreanLaw/Source/FarmQuality.lean) | 4 | [64](KoreanLaw/FarmQuality.lean) |
| [농수산자조금의 조성 및 운용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=223591&efYd=20201208) | 2020-12-08 | [40](KoreanLaw/Source/FarmCheckoff.lean) | 0 | [22](KoreanLaw/FarmCheckoff.lean) |
| [농약관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285915&efYd=20260512) | 2026-05-12 | [59](KoreanLaw/Source/Pesticides.lean) | 3 | [28](KoreanLaw/Pesticides.lean) |
| [농어업경영체 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286905&efYd=20260828) | 2026-08-28 | [57](KoreanLaw/Source/FarmBusinesses.lean) | 6 | [26](KoreanLaw/FarmBusinesses.lean) |
| [농어업인 부채경감에 관한 특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276421&efYd=20260102) | 2026-01-02 | [15](KoreanLaw/Source/FarmerDebt.lean) | 0 | [7](KoreanLaw/FarmerDebt.lean) |
| [농어업인 삶의 질 향상 및 농어촌지역 개발촉진에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291457&efYd=20261027) | 2026-10-27 | [64](KoreanLaw/Source/RuralLife.lean) | 0 | [17](KoreanLaw/RuralLife.lean) |
| [농어업재해대책법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273323&efYd=20260815) | 2026-08-15 | [19](KoreanLaw/Source/FarmDisasters.lean) | 1 | [7](KoreanLaw/FarmDisasters.lean) |
| [농어업재해보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273371&efYd=20260815) | 2026-08-15 | [47](KoreanLaw/Source/FarmInsurance.lean) | 1 | [13](KoreanLaw/FarmInsurance.lean) |
| [농어촌 전기공급사업 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276489&efYd=20251001) | 2025-10-01 | [27](KoreanLaw/Source/RuralElectricity.lean) | 3 | [5](KoreanLaw/RuralElectricity.lean) |
| [농어촌마을 주거환경 개선 및 리모델링 촉진을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276429&efYd=20260102) | 2026-01-02 | [46](KoreanLaw/Source/RuralHousing.lean) | 0 | [16](KoreanLaw/RuralHousing.lean) |
| [농어촌정비법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283947&efYd=20260911) | 2026-09-11 | [155](KoreanLaw/Source/RuralDevelopment.lean) | 0 | [52](KoreanLaw/RuralDevelopment.lean) |
| [농업ㆍ농촌 공익기능 증진 직접지불제도 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285917&efYd=20261113) | 2026-11-13 | [46](KoreanLaw/Source/DirectPayments.lean) | 0 | [17](KoreanLaw/DirectPayments.lean) |
| [농업기계화 촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251915&efYd=20240621) | 2024-06-21 | [43](KoreanLaw/Source/FarmMachinery.lean) | 2 | [13](KoreanLaw/FarmMachinery.lean) |
| [농업생명자원의 보존ㆍ관리 및 이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276435&efYd=20251001) | 2025-10-01 | [36](KoreanLaw/Source/AgriculturalBioresources.lean) | 9 | [12](KoreanLaw/AgriculturalBioresources.lean) |
| [농업생산기반시설 및 주변지역 활용에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284353&efYd=20260918) | 2026-09-18 | [33](KoreanLaw/Source/FarmInfrastructure.lean) | 0 | [12](KoreanLaw/FarmInfrastructure.lean) |
| [농업인등의 농외소득 활동 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286899&efYd=20260616) | 2026-06-16 | [16](KoreanLaw/Source/OffFarmIncome.lean) | 0 | [6](KoreanLaw/OffFarmIncome.lean) |
| [농업협동조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290695&efYd=20261002) | 2026-10-02 | [230](KoreanLaw/Source/FarmCooperatives.lean) | 20 | [80](KoreanLaw/FarmCooperatives.lean) |
| [농업협동조합의 구조개선에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276437&efYd=20260102) | 2026-01-02 | [38](KoreanLaw/Source/FarmRestructuring.lean) | 0 | [12](KoreanLaw/FarmRestructuring.lean) |
| [농촌 지역 공동체 기반 경제ㆍ사회 서비스 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254045&efYd=20240817) | 2024-08-17 | [23](KoreanLaw/Source/RuralServices.lean) | 0 | [13](KoreanLaw/RuralServices.lean) |
| [농촌공간 재구조화 및 재생지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286909&efYd=20261217) | 2026-12-17 | [49](KoreanLaw/Source/RuralSpace.lean) | 0 | [24](KoreanLaw/RuralSpace.lean) |
| [농촌융복합산업 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259081&efYd=20240724) | 2024-07-24 | [49](KoreanLaw/Source/RuralConvergence.lean) | 0 | [19](KoreanLaw/RuralConvergence.lean) |
| [농촌진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283753&efYd=20260828) | 2026-08-28 | [37](KoreanLaw/Source/RuralExtension.lean) | 0 | [10](KoreanLaw/RuralExtension.lean) |
| [도시농업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276441&efYd=20251001) | 2025-10-01 | [28](KoreanLaw/Source/UrbanFarming.lean) | 0 | [13](KoreanLaw/UrbanFarming.lean) |
| [도시와 농어촌 간의 교류촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267363&efYd=20260101) | 2026-01-01 | [30](KoreanLaw/Source/RuralExchange.lean) | 2 | [9](KoreanLaw/RuralExchange.lean) |
| [말산업 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267327&efYd=20250621) | 2025-06-21 | [33](KoreanLaw/Source/Horses.lean) | 0 | [10](KoreanLaw/Horses.lean) |
| [민간인 통제선 이북지역의 산지관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253441&efYd=20240517) | 2024-05-17 | [32](KoreanLaw/Source/BorderForests.lean) | 1 | [10](KoreanLaw/BorderForests.lean) |
| [밀산업 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=210268&efYd=20200228) | 2020-02-28 | [20](KoreanLaw/Source/Wheat.lean) | 0 | [5](KoreanLaw/Wheat.lean) |
| [방조제 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=218153&efYd=20200526) | 2020-05-26 | [16](KoreanLaw/Source/SeaDikes.lean) | 3 | [3](KoreanLaw/SeaDikes.lean) |
| [비료관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276443&efYd=20251001) | 2025-10-01 | [39](KoreanLaw/Source/Fertilizers.lean) | 6 | [18](KoreanLaw/Fertilizers.lean) |
| [사료관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255451&efYd=20240425) | 2024-04-25 | [42](KoreanLaw/Source/Feed.lean) | 0 | [19](KoreanLaw/Feed.lean) |
| [산림교육의 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283755&efYd=20260828) | 2026-08-28 | [26](KoreanLaw/Source/ForestEducation.lean) | 0 | [18](KoreanLaw/ForestEducation.lean) |
| [산림기술 진흥 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283711&efYd=20260828) | 2026-08-28 | [33](KoreanLaw/Source/ForestTechnology.lean) | 0 | [19](KoreanLaw/ForestTechnology.lean) |
| [산림문화ㆍ휴양에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267329&efYd=20250621) | 2025-06-21 | [72](KoreanLaw/Source/ForestRecreation.lean) | 12 | [22](KoreanLaw/ForestRecreation.lean) |
| [산림조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284305&efYd=20260918) | 2026-09-18 | [170](KoreanLaw/Source/ForestCooperatives.lean) | 1 | [62](KoreanLaw/ForestCooperatives.lean) |
| [산림조합의 구조개선에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277183&efYd=20260102) | 2026-01-02 | [45](KoreanLaw/Source/ForestRestructuring.lean) | 0 | [14](KoreanLaw/ForestRestructuring.lean) |
| [산지관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289913&efYd=20260922) | 2026-09-22 | [83](KoreanLaw/Source/MountainLand.lean) | 5 | [49](KoreanLaw/MountainLand.lean) |
| [소금산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255831&efYd=20240501) | 2024-05-01 | [70](KoreanLaw/Source/Salt.lean) | 3 | [29](KoreanLaw/Salt.lean) |
| [소나무재선충병 방제특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268875&efYd=20260201) | 2026-02-01 | [33](KoreanLaw/Source/PineWilt.lean) | 1 | [11](KoreanLaw/PineWilt.lean) |
| [수목원ㆍ정원의 조성 및 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285157&efYd=20261001) | 2026-10-01 | [58](KoreanLaw/Source/Arboreta.lean) | 1 | [20](KoreanLaw/Arboreta.lean) |
| [수산과학기술진흥을 위한 시험연구 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277065&efYd=20251001) | 2025-10-01 | [18](KoreanLaw/Source/FisheriesResearch.lean) | 0 | [5](KoreanLaw/FisheriesResearch.lean) |
| [수산물 유통의 관리 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255833&efYd=20240501) | 2024-05-01 | [66](KoreanLaw/Source/SeafoodDistribution.lean) | 0 | [23](KoreanLaw/SeafoodDistribution.lean) |
| [수산부산물 재활용 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277067&efYd=20251001) | 2025-10-01 | [21](KoreanLaw/Source/FishByproducts.lean) | 0 | [8](KoreanLaw/FishByproducts.lean) |
| [수산식품산업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255869&efYd=20250501) | 2025-05-01 | [47](KoreanLaw/Source/FishFood.lean) | 0 | [22](KoreanLaw/FishFood.lean) |
| [수산업ㆍ어촌 공익기능 증진을 위한 직접지불제도 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291469&efYd=20261027) | 2026-10-27 | [36](KoreanLaw/Source/FisheriesPayments.lean) | 0 | [19](KoreanLaw/FisheriesPayments.lean) |
| [수산업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285535&efYd=20261022) | 2026-10-22 | [116](KoreanLaw/Source/FisheriesAct.lean) | 0 | [44](KoreanLaw/FisheriesAct.lean) |
| [수산업협동조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291277&efYd=20261027) | 2026-10-27 | [219](KoreanLaw/Source/FishCooperatives.lean) | 7 | [84](KoreanLaw/FishCooperatives.lean) |
| [수산업협동조합의 부실예방 및 구조개선에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277071&efYd=20260102) | 2026-01-02 | [49](KoreanLaw/Source/FishRestructuring.lean) | 0 | [17](KoreanLaw/FishRestructuring.lean) |
| [수산자원관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284375&efYd=20260918) | 2026-09-18 | [82](KoreanLaw/Source/FishResources.lean) | 5 | [22](KoreanLaw/FishResources.lean) |
| [수산종자산업육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259239&efYd=20240123) | 2024-01-23 | [43](KoreanLaw/Source/FishSeeds.lean) | 0 | [20](KoreanLaw/FishSeeds.lean) |
| [스마트농업 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=272909&efYd=20260123) | 2026-01-23 | [26](KoreanLaw/Source/SmartFarming.lean) | 0 | [15](KoreanLaw/SmartFarming.lean) |
| [식물방역법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286943&efYd=20261217) | 2026-12-17 | [91](KoreanLaw/Source/PlantQuarantine.lean) | 0 | [40](KoreanLaw/PlantQuarantine.lean) |
| [식물신품종 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276445&efYd=20251001) | 2025-10-01 | [138](KoreanLaw/Source/PlantVarieties.lean) | 0 | [58](KoreanLaw/PlantVarieties.lean) |
| [식품산업진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285931&efYd=20261113) | 2026-11-13 | [57](KoreanLaw/Source/FoodIndustry.lean) | 6 | [22](KoreanLaw/FoodIndustry.lean) |
| [쌀가공산업 육성 및 쌀 이용 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259041&efYd=20240724) | 2024-07-24 | [32](KoreanLaw/Source/RiceProcessing.lean) | 9 | [3](KoreanLaw/RiceProcessing.lean) |
| [양곡관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285933&efYd=20260827) | 2026-08-27 | [59](KoreanLaw/Source/Grain.lean) | 6 | [22](KoreanLaw/Grain.lean) |
| [양봉산업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=272867&efYd=20260123) | 2026-01-23 | [21](KoreanLaw/Source/Apiculture.lean) | 0 | [8](KoreanLaw/Apiculture.lean) |
| [양식산업발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285151&efYd=20261001) | 2026-10-01 | [85](KoreanLaw/Source/Aquaculture.lean) | 0 | [38](KoreanLaw/Aquaculture.lean) |
| [어선안전조업 및 어선원의 안전ㆍ보건 증진 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281973&efYd=20260701) | 2026-07-01 | [59](KoreanLaw/Source/FishingSafety.lean) | 0 | [16](KoreanLaw/FishingSafety.lean) |
| [어업자원보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=192584&efYd=20170922) | 2017-09-22 | [4](KoreanLaw/Source/FishingProtection.lean) | 0 | [2](KoreanLaw/FishingProtection.lean) |
| [어장관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270839&efYd=20251023) | 2025-10-23 | [37](KoreanLaw/Source/FishingGrounds.lean) | 2 | [17](KoreanLaw/FishingGrounds.lean) |
| [어촌ㆍ어항법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284087&efYd=20260701) | 2026-07-01 | [83](KoreanLaw/Source/FishingVillages.lean) | 1 | [29](KoreanLaw/FishingVillages.lean) |
| [어촌특화발전 지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246757&efYd=20230628) | 2023-06-28 | [42](KoreanLaw/Source/VillageSpecialization.lean) | 1 | [11](KoreanLaw/VillageSpecialization.lean) |
| [연근해어업의 구조개선 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283833&efYd=20260911) | 2026-09-11 | [26](KoreanLaw/Source/CoastalFishery.lean) | 0 | [12](KoreanLaw/CoastalFishery.lean) |
| [염업조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246895&efYd=20221227) | 2022-12-27 | [61](KoreanLaw/Source/SaltCooperative.lean) | 0 | [30](KoreanLaw/SaltCooperative.lean) |
| [엽연초생산협동조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276133&efYd=20260102) | 2026-01-02 | [53](KoreanLaw/Source/TobaccoCooperatives.lean) | 5 | [19](KoreanLaw/TobaccoCooperatives.lean) |
| [영농형 태양광 발전사업의 활성화 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286945&efYd=20261217) | 2026-12-17 | [30](KoreanLaw/Source/Agrivoltaics.lean) | 0 | [14](KoreanLaw/Agrivoltaics.lean) |
| [외식산업 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=214493&efYd=20210219) | 2021-02-19 | [21](KoreanLaw/Source/Restaurants.lean) | 0 | [9](KoreanLaw/Restaurants.lean) |
| [원양산업발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284315&efYd=20260918) | 2026-09-18 | [51](KoreanLaw/Source/DistantWater.lean) | 3 | [21](KoreanLaw/DistantWater.lean) |
| [인삼산업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286925&efYd=20260917) | 2026-09-17 | [44](KoreanLaw/Source/Ginseng.lean) | 12 | [14](KoreanLaw/Ginseng.lean) |
| [임업 및 산촌 진흥촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=242929&efYd=20220911) | 2022-09-11 | [63](KoreanLaw/Source/ForestryPromotion.lean) | 1 | [21](KoreanLaw/ForestryPromotion.lean) |
| [임업ㆍ산림 공익기능 증진을 위한 직접지불제도 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283913&efYd=20260310) | 2026-03-10 | [33](KoreanLaw/Source/ForestPayments.lean) | 0 | [15](KoreanLaw/ForestPayments.lean) |
| [자유무역협정 체결에 따른 농어업인 등의 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285547&efYd=20260421) | 2026-04-21 | [26](KoreanLaw/Source/TradeAdjustment.lean) | 0 | [8](KoreanLaw/TradeAdjustment.lean) |
| [자율관리어업 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=239439&efYd=20230112) | 2023-01-12 | [14](KoreanLaw/Source/VoluntaryFisheries.lean) | 0 | [6](KoreanLaw/VoluntaryFisheries.lean) |
| [전통 소싸움경기에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=241979&efYd=20230427) | 2023-04-27 | [32](KoreanLaw/Source/Bullfighting.lean) | 0 | [18](KoreanLaw/Bullfighting.lean) |
| [전통주 등의 산업진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286889&efYd=20261217) | 2026-12-17 | [39](KoreanLaw/Source/TraditionalLiquor.lean) | 0 | [14](KoreanLaw/TraditionalLiquor.lean) |
| [종자산업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246599&efYd=20240628) | 2024-06-28 | [72](KoreanLaw/Source/Seeds.lean) | 0 | [30](KoreanLaw/Seeds.lean) |
| [지역농림어업 발전사업 협력 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246837&efYd=20231228) | 2023-12-28 | [14](KoreanLaw/Source/RegionalFarmProjects.lean) | 0 | [8](KoreanLaw/RegionalFarmProjects.lean) |
| [지역농산물 이용촉진 등 농산물 직거래 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285549&efYd=20261022) | 2026-10-22 | [34](KoreanLaw/Source/LocalFood.lean) | 0 | [16](KoreanLaw/LocalFood.lean) |
| [지역특화작목 연구개발 및 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=206593&efYd=20190709) | 2019-07-09 | [17](KoreanLaw/Source/SpecialtyCrops.lean) | 0 | [7](KoreanLaw/SpecialtyCrops.lean) |
| [차산업 발전 및 차문화 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286891&efYd=20261217) | 2026-12-17 | [25](KoreanLaw/Source/Tea.lean) | 0 | [8](KoreanLaw/Tea.lean) |
| [청원산림보호직원 배치에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=136917&efYd=20130323) | 2013-03-23 | [12](KoreanLaw/Source/ForestGuards.lean) | 0 | [4](KoreanLaw/ForestGuards.lean) |
| [초지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286893&efYd=20260616) | 2026-06-16 | [42](KoreanLaw/Source/Grassland.lean) | 15 | [17](KoreanLaw/Grassland.lean) |
| [축산계열화사업에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286895&efYd=20260616) | 2026-06-16 | [63](KoreanLaw/Source/LivestockIntegration.lean) | 12 | [29](KoreanLaw/LivestockIntegration.lean) |
| [축산법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289591&efYd=20260915) | 2026-09-15 | [83](KoreanLaw/Source/Livestock.lean) | 4 | [41](KoreanLaw/Livestock.lean) |
| [축산자조금의 조성 및 운용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=214187&efYd=20200211) | 2020-02-11 | [35](KoreanLaw/Source/LivestockCheckoff.lean) | 0 | [20](KoreanLaw/LivestockCheckoff.lean) |
| [치유농업 연구개발 및 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251877&efYd=20240621) | 2024-06-21 | [20](KoreanLaw/Source/HealingFarms.lean) | 0 | [11](KoreanLaw/HealingFarms.lean) |
| [친환경농어업 육성 및 유기식품 등의 관리ㆍ지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289593&efYd=20260915) | 2026-09-15 | [75](KoreanLaw/Source/OrganicFarming.lean) | 0 | [31](KoreanLaw/OrganicFarming.lean) |
| [탄소중립에 따른 한우산업 전환 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=272913&efYd=20260723) | 2026-07-23 | [33](KoreanLaw/Source/BeefTransition.lean) | 0 | [10](KoreanLaw/BeefTransition.lean) |
| [푸드테크산업 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283407&efYd=20260219) | 2026-02-19 | [20](KoreanLaw/Source/FoodTech.lean) | 0 | [9](KoreanLaw/FoodTech.lean) |
| [한국4에이치활동 지원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285207&efYd=20260331) | 2026-03-31 | [12](KoreanLaw/Source/FourH.lean) | 0 | [5](KoreanLaw/FourH.lean) |
| [한국농수산대학교 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=237141&efYd=20220601) | 2022-06-01 | [14](KoreanLaw/Source/AgricultureCollege.lean) | 0 | [4](KoreanLaw/AgricultureCollege.lean) |
| [한국농수산식품유통공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=214501&efYd=20210219) | 2021-02-19 | [18](KoreanLaw/Source/AgriTrade.lean) | 0 | [5](KoreanLaw/AgriTrade.lean) |
| [한국농어촌공사 및 농지관리기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=287807&efYd=20260707) | 2026-07-07 | [62](KoreanLaw/Source/RuralCorporation.lean) | 12 | [12](KoreanLaw/RuralCorporation.lean) |
| [한국마사회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265371&efYd=20250131) | 2025-01-31 | [78](KoreanLaw/Source/RacingAuthority.lean) | 7 | [22](KoreanLaw/RacingAuthority.lean) |
| [한국진도개 보호ㆍ육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260511&efYd=20240517) | 2024-05-17 | [15](KoreanLaw/Source/JindoDogs.lean) | 1 | [5](KoreanLaw/JindoDogs.lean) |
| [한식진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=287809&efYd=20260707) | 2026-07-07 | [20](KoreanLaw/Source/KoreanFood.lean) | 0 | [7](KoreanLaw/KoreanFood.lean) |
| [해외농업ㆍ산림자원 개발협력법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284325&efYd=20260918) | 2026-09-18 | [47](KoreanLaw/Source/OverseasFarming.lean) | 1 | [27](KoreanLaw/OverseasFarming.lean) |
| [화훼산업 발전 및 화훼문화 진흥에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270779&efYd=20250422) | 2025-04-22 | [21](KoreanLaw/Source/Floriculture.lean) | 0 | [8](KoreanLaw/Floriculture.lean) |
| [후계농어업인 및 청년농어업인 육성ㆍ지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285161&efYd=20260701) | 2026-07-01 | [18](KoreanLaw/Source/NextFarmers.lean) | 0 | [4](KoreanLaw/NextFarmers.lean) |

</details>

<details>
<summary>지역·자치</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [강원특별자치도 설치 및 미래산업글로벌도시 조성을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285473&efYd=20261022) | 2026-10-22 | [121](KoreanLaw/Source/Gangwon.lean) | 0 | [34](KoreanLaw/Gangwon.lean) |
| [경상북도와 대구광역시 간 관할구역 변경에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=247229&efYd=20230701) | 2023-07-01 | [1](KoreanLaw/Source/Gunwi.lean) | 0 | [1](KoreanLaw/Gunwi.lean) |
| [경제자유구역의 지정 및 운영에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286513&efYd=20260602) | 2026-06-02 | [80](KoreanLaw/Source/FreeEconomicZones.lean) | 3 | [33](KoreanLaw/FreeEconomicZones.lean) |
| [광주 군 공항 이전 및 종전부지 개발 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284123&efYd=20260701) | 2026-07-01 | [22](KoreanLaw/Source/GwangjuAirbase.lean) | 0 | [2](KoreanLaw/GwangjuAirbase.lean) |
| [규제자유특구 및 지역특화발전특구에 관한 규제특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284299&efYd=20260918) | 2026-09-18 | [155](KoreanLaw/Source/RegulationZones.lean) | 1 | [39](KoreanLaw/RegulationZones.lean) |
| [기업도시개발 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276961&efYd=20260102) | 2026-01-02 | [65](KoreanLaw/Source/EnterpriseCities.lean) | 2 | [25](KoreanLaw/EnterpriseCities.lean) |
| [노후거점산업단지의 활력증진 및 경쟁력강화를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284349&efYd=20260918) | 2026-09-18 | [26](KoreanLaw/Source/IndustrialRevival.lean) | 0 | [8](KoreanLaw/IndustrialRevival.lean) |
| [도심융합특구 조성 및 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284073&efYd=20260701) | 2026-07-01 | [46](KoreanLaw/Source/ConvergenceZones.lean) | 0 | [17](KoreanLaw/ConvergenceZones.lean) |
| [도청이전을 위한 도시건설 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286555&efYd=20260602) | 2026-06-02 | [44](KoreanLaw/Source/ProvincialRelocation.lean) | 0 | [12](KoreanLaw/ProvincialRelocation.lean) |
| [독도의 지속가능한 이용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=148466&efYd=20140701) | 2014-07-01 | [13](KoreanLaw/Source/Dokdo.lean) | 0 | [6](KoreanLaw/Dokdo.lean) |
| [동ㆍ서ㆍ남해안 및 내륙권 발전 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276985&efYd=20260102) | 2026-01-02 | [47](KoreanLaw/Source/CoastalDevelopment.lean) | 1 | [18](KoreanLaw/CoastalDevelopment.lean) |
| [부산 해양수도 이전기관 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280207&efYd=20261205) | 2026-12-05 | [12](KoreanLaw/Source/BusanMaritime.lean) | 0 | [2](KoreanLaw/BusanMaritime.lean) |
| [새만금사업 추진 및 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284373&efYd=20260918) | 2026-09-18 | [131](KoreanLaw/Source/Saemangeum.lean) | 1 | [37](KoreanLaw/Saemangeum.lean) |
| [석탄산업전환지역 개발 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281897&efYd=20260331) | 2026-03-31 | [28](KoreanLaw/Source/CoalTransition.lean) | 0 | [7](KoreanLaw/CoalTransition.lean) |
| [세종특별자치시 설치 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286573&efYd=20260602) | 2026-06-02 | [30](KoreanLaw/Source/Sejong.lean) | 0 | [7](KoreanLaw/Sejong.lean) |
| [울릉도ㆍ흑산도 등 국토외곽 먼섬 지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286583&efYd=20260602) | 2026-06-02 | [12](KoreanLaw/Source/RemoteIslands.lean) | 0 | [2](KoreanLaw/RemoteIslands.lean) |
| [울산광역시설치등에관한법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=2516&efYd=19970715) | 1997-07-15 | [6](KoreanLaw/Source/Ulsan.lean) | 0 | [1](KoreanLaw/Ulsan.lean) |
| [인천광역시 남구 명칭 변경에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=202767&efYd=20180701) | 2018-07-01 | [1](KoreanLaw/Source/Michuhol.lean) | 0 | [1](KoreanLaw/Michuhol.lean) |
| [인천광역시 서구 명칭 변경에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286453&efYd=20260701) | 2026-07-01 | [1](KoreanLaw/Source/SeoguName.lean) | 0 | [1](KoreanLaw/SeoguName.lean) |
| [인천광역시 제물포구ㆍ영종구 및 검단구 설치 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281877&efYd=20260701) | 2026-07-01 | [3](KoreanLaw/Source/IncheonDistricts.lean) | 0 | [1](KoreanLaw/IncheonDistricts.lean) |
| [전남광주통합특별시 설치를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286371&efYd=20261203) | 2026-12-03 | [408](KoreanLaw/Source/JeonnamGwangju.lean) | 0 | [73](KoreanLaw/JeonnamGwangju.lean) |
| [전북특별자치도 설치 및 글로벌생명경제도시 조성을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285925&efYd=20261113) | 2026-11-13 | [153](KoreanLaw/Source/Jeonbuk.lean) | 0 | [34](KoreanLaw/Jeonbuk.lean) |
| [접경지역 지원 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276333&efYd=20251001) | 2025-10-01 | [31](KoreanLaw/Source/BorderRegions.lean) | 1 | [12](KoreanLaw/BorderRegions.lean) |
| [제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280433&efYd=20261224) | 2026-12-24 | [494](KoreanLaw/Source/Jeju.lean) | 19 | [108](KoreanLaw/Jeju.lean) |
| [주한미군기지 이전에 따른 평택시 등의 지원 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286757&efYd=20260609) | 2026-06-09 | [44](KoreanLaw/Source/Pyeongtaek.lean) | 0 | [5](KoreanLaw/Pyeongtaek.lean) |
| [중부내륙연계발전지역 지원에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286601&efYd=20260602) | 2026-06-02 | [27](KoreanLaw/Source/CentralInland.lean) | 0 | [11](KoreanLaw/CentralInland.lean) |
| [지방자치분권 및 균형성장에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286503&efYd=20261203) | 2026-12-03 | [101](KoreanLaw/Source/Decentralization.lean) | 1 | [27](KoreanLaw/Decentralization.lean) |
| [지역 개발 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286609&efYd=20260602) | 2026-06-02 | [86](KoreanLaw/Source/RegionalDevelopment.lean) | 0 | [30](KoreanLaw/RegionalDevelopment.lean) |
| [지역 산업위기 대응 및 지역경제 회복을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286611&efYd=20260602) | 2026-06-02 | [29](KoreanLaw/Source/RegionalIndustryCrisis.lean) | 0 | [9](KoreanLaw/RegionalIndustryCrisis.lean) |
| [충청북도 청주시 설치 및 지원특례에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228621&efYd=20220113) | 2022-01-13 | [4](KoreanLaw/Source/Cheongju.lean) | 0 | [1](KoreanLaw/Cheongju.lean) |
| [평화경제특별구역의 지정 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251565&efYd=20231214) | 2023-12-14 | [44](KoreanLaw/Source/PeaceZones.lean) | 0 | [21](KoreanLaw/PeaceZones.lean) |

</details>

<details>
<summary>조세·재정</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [개별소비세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280345&efYd=20260424) | 2026-04-24 | [40](KoreanLaw/Source/ExciseTax.lean) | 1 | [17](KoreanLaw/ExciseTax.lean) |
| [공공자금관리기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276059&efYd=20260102) | 2026-01-02 | [19](KoreanLaw/Source/PublicFundManagement.lean) | 1 | [5](KoreanLaw/PublicFundManagement.lean) |
| [공공차관의 도입 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276061&efYd=20260102) | 2026-01-02 | [26](KoreanLaw/Source/PublicLoans.lean) | 0 | [9](KoreanLaw/PublicLoans.lean) |
| [관세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290673&efYd=20261002) | 2026-10-02 | [424](KoreanLaw/Source/Customs.lean) | 11 | [170](KoreanLaw/Customs.lean) |
| [교육세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280369&efYd=20260101) | 2026-01-01 | [14](KoreanLaw/Source/EducationTax.lean) | 1 | [4](KoreanLaw/EducationTax.lean) |
| [교통ㆍ에너지ㆍ환경세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276071&efYd=20260102) | 2026-01-02 | [27](KoreanLaw/Source/TransportTax.lean) | 0 | [9](KoreanLaw/TransportTax.lean) |
| [교통시설특별회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276947&efYd=20260102) | 2026-01-02 | [15](KoreanLaw/Source/TransportAccount.lean) | 1 | [2](KoreanLaw/TransportAccount.lean) |
| [국고금 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276079&efYd=20260102) | 2026-01-02 | [50](KoreanLaw/Source/Treasury.lean) | 0 | [4](KoreanLaw/Treasury.lean) |
| [국유재산특례제한법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283411&efYd=20260701) | 2026-07-01 | [14](KoreanLaw/Source/StatePropertyExceptions.lean) | 0 | [5](KoreanLaw/StatePropertyExceptions.lean) |
| [국제조세조정에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280389&efYd=20260102) | 2026-01-02 | [100](KoreanLaw/Source/InternationalTax.lean) | 0 | [46](KoreanLaw/InternationalTax.lean) |
| [농어촌구조개선 특별회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286541&efYd=20260602) | 2026-06-02 | [15](KoreanLaw/Source/RuralAccount.lean) | 0 | [1](KoreanLaw/RuralAccount.lean) |
| [농어촌특별세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285905&efYd=20260512) | 2026-05-12 | [14](KoreanLaw/Source/RuralTax.lean) | 0 | [4](KoreanLaw/RuralTax.lean) |
| [등기특별회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=197503&efYd=20170919) | 2017-09-19 | [9](KoreanLaw/Source/RegistryAccount.lean) | 0 | [1](KoreanLaw/RegistryAccount.lean) |
| [미래대응기금 설치 및 운용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=292783&efYd=20261216) | 2026-12-16 | [18](KoreanLaw/Source/FutureFund.lean) | 0 | [4](KoreanLaw/FutureFund.lean) |
| [법인세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280349&efYd=20260701) | 2026-07-01 | [213](KoreanLaw/Source/CorporateTax.lean) | 32 | [81](KoreanLaw/CorporateTax.lean) |
| [복권 및 복권기금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276115&efYd=20260102) | 2026-01-02 | [42](KoreanLaw/Source/Lottery.lean) | 0 | [23](KoreanLaw/Lottery.lean) |
| [소방재정지원 및 시ㆍ도 소방특별회계 설치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228561&efYd=20220113) | 2022-01-13 | [9](KoreanLaw/Source/FireAccount.lean) | 0 | [2](KoreanLaw/FireAccount.lean) |
| [에너지 및 자원사업 특별회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276553&efYd=20251001) | 2025-10-01 | [15](KoreanLaw/Source/EnergyAccount.lean) | 1 | [2](KoreanLaw/EnergyAccount.lean) |
| [예산회계에관한특례법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276135&efYd=20260102) | 2026-01-02 | [3](KoreanLaw/Source/BudgetExceptions.lean) | 0 | [1](KoreanLaw/BudgetExceptions.lean) |
| [우체국보험특별회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=258517&efYd=20240710) | 2024-07-10 | [12](KoreanLaw/Source/PostalInsuranceAccount.lean) | 1 | [1](KoreanLaw/PostalInsuranceAccount.lean) |
| [인지세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276139&efYd=20260102) | 2026-01-02 | [15](KoreanLaw/Source/StampTax.lean) | 1 | [4](KoreanLaw/StampTax.lean) |
| [임시수입부가세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=98243&efYd=20091231) | 2009-12-31 | [8](KoreanLaw/Source/ImportSurcharge.lean) | 1 | [2](KoreanLaw/ImportSurcharge.lean) |
| [자유무역협정의 이행을 위한 관세법의 특례에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276141&efYd=20260102) | 2026-01-02 | [47](KoreanLaw/Source/TradeTariffs.lean) | 0 | [22](KoreanLaw/TradeTariffs.lean) |
| [정부보관금에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276145&efYd=20260102) | 2026-01-02 | [6](KoreanLaw/Source/GovernmentDeposits.lean) | 1 | [1](KoreanLaw/GovernmentDeposits.lean) |
| [조세범 처벌절차법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290733&efYd=20261002) | 2026-10-02 | [19](KoreanLaw/Source/TaxOffenseProcedure.lean) | 0 | [5](KoreanLaw/TaxOffenseProcedure.lean) |
| [조세특례제한법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284389&efYd=20260918) | 2026-09-18 | [462](KoreanLaw/Source/TaxIncentives.lean) | 97 | [257](KoreanLaw/TaxIncentives.lean) |
| [종합부동산세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280417&efYd=20260101) | 2026-01-01 | [30](KoreanLaw/Source/RealEstateTax.lean) | 3 | [12](KoreanLaw/RealEstateTax.lean) |
| [주류 면허 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286429&efYd=20260701) | 2026-07-01 | [40](KoreanLaw/Source/LiquorLicenses.lean) | 0 | [13](KoreanLaw/LiquorLicenses.lean) |
| [주타이베이 대한민국 대표부와 주한국 타이베이 대표부 간의 소득에 관한 조세의 이중과세 방지와 탈세 예방을 위한 약정의 이행에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276267&efYd=20260102) | 2026-01-02 | [2](KoreanLaw/Source/TaipeiTax.lean) | 0 | [1](KoreanLaw/TaipeiTax.lean) |
| [증권에 의한 세입납부에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=97987&efYd=20091229) | 2009-12-29 | [6](KoreanLaw/Source/SecuritiesTaxPayment.lean) | 1 | [1](KoreanLaw/SecuritiesTaxPayment.lean) |
| [지방세법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282559&efYd=20260701) | 2026-07-01 | [254](KoreanLaw/Source/LocalTaxAct.lean) | 9 | [85](KoreanLaw/LocalTaxAct.lean) |
| [지방세특례제한법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286607&efYd=20260602) | 2026-06-02 | [267](KoreanLaw/Source/LocalTaxIncentives.lean) | 2 | [163](KoreanLaw/LocalTaxIncentives.lean) |
| [지방자치단체 기금관리기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291235&efYd=20261020) | 2026-10-20 | [34](KoreanLaw/Source/LocalFunds.lean) | 0 | [10](KoreanLaw/LocalFunds.lean) |
| [지방행정제재ㆍ부과금의 징수 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283249&efYd=20260205) | 2026-02-05 | [36](KoreanLaw/Source/LocalAdministrativeCharges.lean) | 0 | [17](KoreanLaw/LocalAdministrativeCharges.lean) |
| [한국재정정보원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276155&efYd=20260102) | 2026-01-02 | [21](KoreanLaw/Source/FiscalInformation.lean) | 0 | [7](KoreanLaw/FiscalInformation.lean) |
| [한국지방재정공제회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=204784&efYd=20190417) | 2019-04-17 | [26](KoreanLaw/Source/LocalFinanceMutual.lean) | 0 | [9](KoreanLaw/LocalFinanceMutual.lean) |

</details>

<details>
<summary>교통·해양</summary>

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [건널목 개량촉진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=195219&efYd=20170726) | 2017-07-26 | [8](KoreanLaw/Source/RailCrossings.lean) | 0 | [2](KoreanLaw/RailCrossings.lean) |
| [건설기계관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283763&efYd=20260828) | 2026-08-28 | [84](KoreanLaw/Source/ConstructionMachinery.lean) | 5 | [36](KoreanLaw/ConstructionMachinery.lean) |
| [공유수면 관리 및 매립에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284343&efYd=20260918) | 2026-09-18 | [68](KoreanLaw/Source/PublicWaters.lean) | 0 | [42](KoreanLaw/PublicWaters.lean) |
| [공항시설법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286979&efYd=20261217) | 2026-12-17 | [92](KoreanLaw/Source/AirportFacilities.lean) | 0 | [48](KoreanLaw/AirportFacilities.lean) |
| [국가철도공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259233&efYd=20240123) | 2024-01-23 | [41](KoreanLaw/Source/RailAuthority.lean) | 9 | [7](KoreanLaw/RailAuthority.lean) |
| [국가통합교통체계효율화법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268731&efYd=20260201) | 2026-02-01 | [125](KoreanLaw/Source/IntegratedTransport.lean) | 2 | [45](KoreanLaw/IntegratedTransport.lean) |
| [국립해양생물자원관의 설립 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=193436&efYd=20171019) | 2017-10-19 | [23](KoreanLaw/Source/MarineBioresources.lean) | 0 | [9](KoreanLaw/MarineBioresources.lean) |
| [국제선박등록법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=206734&efYd=20200116) | 2020-01-16 | [16](KoreanLaw/Source/InternationalShips.lean) | 3 | [7](KoreanLaw/InternationalShips.lean) |
| [국제항공 탄소 배출량 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276953&efYd=20251001) | 2025-10-01 | [18](KoreanLaw/Source/AviationCarbon.lean) | 0 | [8](KoreanLaw/AviationCarbon.lean) |
| [국제항해선박 등에 대한 해적행위 피해예방에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=234719&efYd=20220218) | 2022-02-18 | [50](KoreanLaw/Source/Piracy.lean) | 0 | [18](KoreanLaw/Piracy.lean) |
| [국제항해선박 및 항만시설의 보안에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259267&efYd=20240724) | 2024-07-24 | [61](KoreanLaw/Source/MaritimeSecurity.lean) | 0 | [22](KoreanLaw/MaritimeSecurity.lean) |
| [국토교통과학기술 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268733&efYd=20260201) | 2026-02-01 | [19](KoreanLaw/Source/TransportResearch.lean) | 0 | [6](KoreanLaw/TransportResearch.lean) |
| [궤도운송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284463&efYd=20260918) | 2026-09-18 | [39](KoreanLaw/Source/Tramways.lean) | 1 | [16](KoreanLaw/Tramways.lean) |
| [대구경북통합신공항 건설을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276969&efYd=20260102) | 2026-01-02 | [43](KoreanLaw/Source/DaeguAirport.lean) | 0 | [11](KoreanLaw/DaeguAirport.lean) |
| [대도시권 광역교통 관리에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280117&efYd=20260603) | 2026-06-03 | [46](KoreanLaw/Source/MetroTransport.lean) | 1 | [18](KoreanLaw/MetroTransport.lean) |
| [도선법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257781&efYd=20240630) | 2024-06-30 | [49](KoreanLaw/Source/Pilotage.lean) | 13 | [14](KoreanLaw/Pilotage.lean) |
| [도심항공교통 활용 촉진 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255409&efYd=20261025) | 2026-10-25 | [31](KoreanLaw/Source/UrbanAirMobility.lean) | 0 | [15](KoreanLaw/UrbanAirMobility.lean) |
| [마리나항만의 조성 및 관리 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=255865&efYd=20250501) | 2025-05-01 | [60](KoreanLaw/Source/Marinas.lean) | 1 | [27](KoreanLaw/Marinas.lean) |
| [모빌리티 혁신 및 활성화 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276989&efYd=20260102) | 2026-01-02 | [29](KoreanLaw/Source/Mobility.lean) | 0 | [17](KoreanLaw/Mobility.lean) |
| [물류정책기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276993&efYd=20251001) | 2025-10-01 | [93](KoreanLaw/Source/Logistics.lean) | 6 | [40](KoreanLaw/Logistics.lean) |
| [배타적 경제수역에서의 외국인어업 등에 대한 주권적 권리의 행사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285969&efYd=20260512) | 2026-05-12 | [29](KoreanLaw/Source/ForeignFishing.lean) | 1 | [12](KoreanLaw/ForeignFishing.lean) |
| [북극항로 활용 촉진 및 연관산업 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286929&efYd=20261217) | 2026-12-17 | [16](KoreanLaw/Source/ArcticRoute.lean) | 0 | [7](KoreanLaw/ArcticRoute.lean) |
| [비상사태등에 대비하기 위한 해운 및 항만 기능 유지에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257783&efYd=20240630) | 2024-06-30 | [20](KoreanLaw/Source/EmergencyShipping.lean) | 0 | [12](KoreanLaw/EmergencyShipping.lean) |
| [사도법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=205846&efYd=20190119) | 2019-01-19 | [19](KoreanLaw/Source/PrivateRoads.lean) | 0 | [6](KoreanLaw/PrivateRoads.lean) |
| [선박관리산업발전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=210204&efYd=20200221) | 2020-02-21 | [23](KoreanLaw/Source/ShipManagement.lean) | 1 | [11](KoreanLaw/ShipManagement.lean) |
| [선박등기법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265383&efYd=20250131) | 2025-01-31 | [6](KoreanLaw/Source/ShipRegistration.lean) | 0 | [1](KoreanLaw/ShipRegistration.lean) |
| [선박법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243141&efYd=20230611) | 2023-06-11 | [45](KoreanLaw/Source/Ships.lean) | 15 | [11](KoreanLaw/Ships.lean) |
| [선박소유자 등의 책임제한절차에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=97989&efYd=20091229) | 2009-12-29 | [95](KoreanLaw/Source/ShipownerLimitation.lean) | 0 | [6](KoreanLaw/ShipownerLimitation.lean) |
| [선박의 입항 및 출항 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285971&efYd=20261113) | 2026-11-13 | [64](KoreanLaw/Source/PortEntry.lean) | 4 | [25](KoreanLaw/PortEntry.lean) |
| [선박투자회사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273631&efYd=20260910) | 2026-09-10 | [68](KoreanLaw/Source/ShipInvestment.lean) | 1 | [31](KoreanLaw/ShipInvestment.lean) |
| [선박평형수(船舶平衡水) 관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281967&efYd=20260701) | 2026-07-01 | [61](KoreanLaw/Source/BallastWater.lean) | 0 | [22](KoreanLaw/BallastWater.lean) |
| [수상레저기구의 등록 및 검사에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243139&efYd=20230611) | 2023-06-11 | [32](KoreanLaw/Source/LeisureCraft.lean) | 0 | [11](KoreanLaw/LeisureCraft.lean) |
| [수중레저활동의 안전 및 활성화 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270837&efYd=20260423) | 2026-04-23 | [32](KoreanLaw/Source/UnderwaterRecreation.lean) | 0 | [16](KoreanLaw/UnderwaterRecreation.lean) |
| [어선법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273691&efYd=20251221) | 2025-12-21 | [72](KoreanLaw/Source/FishingVessels.lean) | 8 | [29](KoreanLaw/FishingVessels.lean) |
| [연안관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277079&efYd=20251001) | 2025-10-01 | [55](KoreanLaw/Source/Coastline.lean) | 15 | [16](KoreanLaw/Coastline.lean) |
| [유선 및 도선 사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=248145&efYd=20240215) | 2024-02-15 | [52](KoreanLaw/Source/ExcursionBoats.lean) | 1 | [21](KoreanLaw/ExcursionBoats.lean) |
| [인천국제공항공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260393&efYd=20240814) | 2024-08-14 | [20](KoreanLaw/Source/IncheonAirport.lean) | 1 | [4](KoreanLaw/IncheonAirport.lean) |
| [자율운항선박 개발 및 상용화 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281889&efYd=20260701) | 2026-07-01 | [29](KoreanLaw/Source/AutonomousShips.lean) | 0 | [15](KoreanLaw/AutonomousShips.lean) |
| [지능형 해상교통정보서비스의 제공 및 이용 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243149&efYd=20230611) | 2023-06-11 | [31](KoreanLaw/Source/SmartNavigation.lean) | 0 | [10](KoreanLaw/SmartNavigation.lean) |
| [철도물류산업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277029&efYd=20251001) | 2025-10-01 | [21](KoreanLaw/Source/RailLogistics.lean) | 0 | [6](KoreanLaw/RailLogistics.lean) |
| [철도지하화 및 철도부지 통합개발에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259587&efYd=20250131) | 2025-01-31 | [21](KoreanLaw/Source/UndergroundRail.lean) | 0 | [6](KoreanLaw/UndergroundRail.lean) |
| [크루즈산업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=210363&efYd=20200228) | 2020-02-28 | [21](KoreanLaw/Source/Cruise.lean) | 0 | [7](KoreanLaw/Cruise.lean) |
| [한국공항공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273393&efYd=20250826) | 2025-08-26 | [23](KoreanLaw/Source/AirportsCorporation.lean) | 2 | [4](KoreanLaw/AirportsCorporation.lean) |
| [한국교통안전공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=198271&efYd=20180101) | 2018-01-01 | [39](KoreanLaw/Source/TransportAuthority.lean) | 18 | [5](KoreanLaw/TransportAuthority.lean) |
| [한국도로공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284401&efYd=20260918) | 2026-09-18 | [28](KoreanLaw/Source/ExpresswayCorporation.lean) | 1 | [11](KoreanLaw/ExpresswayCorporation.lean) |
| [한국도로교통공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259489&efYd=20240731) | 2024-07-31 | [21](KoreanLaw/Source/RoadAuthority.lean) | 0 | [6](KoreanLaw/RoadAuthority.lean) |
| [한국철도공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277049&efYd=20260102) | 2026-01-02 | [21](KoreanLaw/Source/RailCorporation.lean) | 1 | [8](KoreanLaw/RailCorporation.lean) |
| [한국해양과학기술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277085&efYd=20260102) | 2026-01-02 | [28](KoreanLaw/Source/OceanInstitute.lean) | 0 | [7](KoreanLaw/OceanInstitute.lean) |
| [한국해양교통안전공단법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=206378&efYd=20190701) | 2019-07-01 | [21](KoreanLaw/Source/MaritimeAuthority.lean) | 0 | [6](KoreanLaw/MaritimeAuthority.lean) |
| [한국해양수산연수원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=169529&efYd=20150327) | 2015-03-27 | [19](KoreanLaw/Source/MaritimeTraining.lean) | 4 | [5](KoreanLaw/MaritimeTraining.lean) |
| [한국해양진흥공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285203&efYd=20260331) | 2026-03-31 | [25](KoreanLaw/Source/OceanBusiness.lean) | 0 | [7](KoreanLaw/OceanBusiness.lean) |
| [한국해운조합법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265373&efYd=20250131) | 2025-01-31 | [56](KoreanLaw/Source/ShippingAssociation.lean) | 7 | [18](KoreanLaw/ShippingAssociation.lean) |
| [항공사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280131&efYd=20260603) | 2026-06-03 | [96](KoreanLaw/Source/AviationBusiness.lean) | 0 | [49](KoreanLaw/AviationBusiness.lean) |
| [항공안전기술원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289903&efYd=20260922) | 2026-09-22 | [24](KoreanLaw/Source/AviationInstitute.lean) | 0 | [8](KoreanLaw/AviationInstitute.lean) |
| [항공안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285967&efYd=20261113) | 2026-11-13 | [209](KoreanLaw/Source/AviationSafety.lean) | 0 | [110](KoreanLaw/AviationSafety.lean) |
| [항로표지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270843&efYd=20251023) | 2025-10-23 | [61](KoreanLaw/Source/NavigationAids.lean) | 1 | [25](KoreanLaw/NavigationAids.lean) |
| [항만공사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284405&efYd=20260918) | 2026-09-18 | [56](KoreanLaw/Source/PortAuthorities.lean) | 0 | [18](KoreanLaw/PortAuthorities.lean) |
| [항만기술산업의 육성 및 지원에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259247&efYd=20250124) | 2025-01-24 | [19](KoreanLaw/Source/PortTechnology.lean) | 0 | [8](KoreanLaw/PortTechnology.lean) |
| [항만법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285879&efYd=20261113) | 2026-11-13 | [113](KoreanLaw/Source/Ports.lean) | 0 | [46](KoreanLaw/Ports.lean) |
| [항만안전특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283835&efYd=20260911) | 2026-09-11 | [19](KoreanLaw/Source/PortSafety.lean) | 0 | [9](KoreanLaw/PortSafety.lean) |
| [항만운송사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285943&efYd=20260813) | 2026-08-13 | [59](KoreanLaw/Source/PortTransport.lean) | 16 | [25](KoreanLaw/PortTransport.lean) |
| [항만인력공급체제의 개편을 위한 지원특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=183706&efYd=20160529) | 2016-05-29 | [14](KoreanLaw/Source/PortLabor.lean) | 4 | [3](KoreanLaw/PortLabor.lean) |
| [항만지역등 대기질 개선에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277091&efYd=20251001) | 2025-10-01 | [25](KoreanLaw/Source/PortAir.lean) | 0 | [8](KoreanLaw/PortAir.lean) |
| [해상교통안전법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252871&efYd=20240726) | 2024-07-26 | [118](KoreanLaw/Source/MaritimeTraffic.lean) | 0 | [46](KoreanLaw/MaritimeTraffic.lean) |
| [해상풍력 보급 촉진 및 산업 육성에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284323&efYd=20260918) | 2026-09-18 | [51](KoreanLaw/Source/OffshoreWind.lean) | 0 | [23](KoreanLaw/OffshoreWind.lean) |
| [해수욕장의 이용 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285153&efYd=20260701) | 2026-07-01 | [48](KoreanLaw/Source/Beaches.lean) | 0 | [14](KoreanLaw/Beaches.lean) |
| [해양경찰장비 도입 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268819&efYd=20260201) | 2026-02-01 | [24](KoreanLaw/Source/CoastGuardEquipment.lean) | 0 | [6](KoreanLaw/CoastGuardEquipment.lean) |
| [해양공간계획 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=228157&efYd=20210706) | 2021-07-06 | [22](KoreanLaw/Source/MarineSpace.lean) | 0 | [5](KoreanLaw/MarineSpace.lean) |
| [해양과학조사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224669&efYd=20210623) | 2021-06-23 | [27](KoreanLaw/Source/MarineResearch.lean) | 1 | [7](KoreanLaw/MarineResearch.lean) |
| [해양교육 및 해양문화의 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259273&efYd=20250124) | 2025-01-24 | [29](KoreanLaw/Source/OceanEducation.lean) | 1 | [13](KoreanLaw/OceanEducation.lean) |
| [해양레저관광진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259593&efYd=20250131) | 2025-01-31 | [13](KoreanLaw/Source/MarineTourism.lean) | 0 | [3](KoreanLaw/MarineTourism.lean) |
| [해양사고의 조사 및 심판에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289925&efYd=20261223) | 2026-12-23 | [129](KoreanLaw/Source/MarineAccidents.lean) | 3 | [34](KoreanLaw/MarineAccidents.lean) |
| [해양산업클러스터의 지정 및 육성 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246829&efYd=20230628) | 2023-06-28 | [44](KoreanLaw/Source/MarineClusters.lean) | 0 | [17](KoreanLaw/MarineClusters.lean) |
| [해양생태계의 보전 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=259955&efYd=20250807) | 2025-08-07 | [75](KoreanLaw/Source/MarineEcosystems.lean) | 0 | [27](KoreanLaw/MarineEcosystems.lean) |
| [해양수산과학기술 육성법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268821&efYd=20260201) | 2026-02-01 | [31](KoreanLaw/Source/MarineTechnology.lean) | 1 | [13](KoreanLaw/MarineTechnology.lean) |
| [해양수산생명자원의 확보ㆍ관리 및 이용 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277097&efYd=20251001) | 2025-10-01 | [44](KoreanLaw/Source/MarineLifeResources.lean) | 0 | [19](KoreanLaw/MarineLifeResources.lean) |
| [해양심층수의 개발 및 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270847&efYd=20251023) | 2025-10-23 | [62](KoreanLaw/Source/DeepWater.lean) | 2 | [29](KoreanLaw/DeepWater.lean) |
| [해양이용영향평가법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284407&efYd=20260918) | 2026-09-18 | [54](KoreanLaw/Source/MarineImpact.lean) | 0 | [20](KoreanLaw/MarineImpact.lean) |
| [해양재난구조대의 설치 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257823&efYd=20250103) | 2025-01-03 | [17](KoreanLaw/Source/MarineRescue.lean) | 0 | [6](KoreanLaw/MarineRescue.lean) |
| [해양조사와 해양정보 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277099&efYd=20260102) | 2026-01-02 | [66](KoreanLaw/Source/Hydrography.lean) | 0 | [37](KoreanLaw/Hydrography.lean) |
| [해양치유자원의 관리 및 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=267393&efYd=20250321) | 2025-03-21 | [39](KoreanLaw/Source/MarineHealing.lean) | 0 | [18](KoreanLaw/MarineHealing.lean) |
| [해양환경 보전 및 활용에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257721&efYd=20250103) | 2025-01-03 | [28](KoreanLaw/Source/MarineConservation.lean) | 0 | [5](KoreanLaw/MarineConservation.lean) |
| [해양환경관리법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283747&efYd=20260828) | 2026-08-28 | [160](KoreanLaw/Source/MarineEnvironment.lean) | 22 | [52](KoreanLaw/MarineEnvironment.lean) |
| [해운법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291467&efYd=20261027) | 2026-10-27 | [92](KoreanLaw/Source/Shipping.lean) | 4 | [42](KoreanLaw/Shipping.lean) |
| [해저광물자원 개발법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276641&efYd=20260102) | 2026-01-02 | [43](KoreanLaw/Source/SeabedMining.lean) | 8 | [11](KoreanLaw/SeabedMining.lean) |
| [허베이 스피리트호 유류오염사고 피해주민의 지원 및 해양환경의 복원 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277105&efYd=20251001) | 2025-10-01 | [17](KoreanLaw/Source/HebeiSpirit.lean) | 0 | [6](KoreanLaw/HebeiSpirit.lean) |
| [화물자동차 운수사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286393&efYd=20260701) | 2026-07-01 | [128](KoreanLaw/Source/Trucking.lean) | 16 | [61](KoreanLaw/Trucking.lean) |
| [환경친화적 선박의 개발 및 보급 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268825&efYd=20260201) | 2026-02-01 | [16](KoreanLaw/Source/GreenShips.lean) | 0 | [7](KoreanLaw/GreenShips.lean) |
| [환경친화적 자동차의 개발 및 보급 촉진에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283991&efYd=20260310) | 2026-03-10 | [24](KoreanLaw/Source/GreenCars.lean) | 1 | [11](KoreanLaw/GreenCars.lean) |

</details>

### 기타 법률

[국가법령정보센터 현행법령 목록](https://www.law.go.kr/LSW/lsSc.do?menuId=1&subMenuId=15&tabMenuId=81&lsCls=AA1&outmax=60)에서 시행 예정본을 제외하고 법령명 오름차순으로 처음 10개 법률을 골랐습니다.

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [10ㆍ27법난 피해자의 명예회복 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253527&efYd=20230808) | 2023-08-08 | [8](KoreanLaw/Source/October27.lean) | 1 | [7](KoreanLaw/October27.lean) |
| [10ㆍ29이태원참사 피해자 권리보장과 진상규명 및 재발방지를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289579&efYd=20260915) | 2026-09-15 | [84](KoreanLaw/Source/Itaewon.lean) | 0 | [22](KoreanLaw/Itaewon.lean) |
| [112신고의 운영 및 처리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257787&efYd=20240703) | 2024-07-03 | [18](KoreanLaw/Source/Report112.lean) | 0 | [18](KoreanLaw/Report112.lean) |
| [119구조ㆍ구급에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266637&efYd=20250604) | 2025-06-04 | [43](KoreanLaw/Source/Rescue119.lean) | 0 | [15](KoreanLaw/Rescue119.lean) |
| [119긴급신고의 관리 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257743&efYd=20240703) | 2024-07-03 | [27](KoreanLaw/Source/Emergency119.lean) | 0 | [17](KoreanLaw/Emergency119.lean) |
| [12ㆍ29여객기참사 피해구제 및 지원 등을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285359&efYd=20260708) | 2026-07-08 | [40](KoreanLaw/Source/FlightDecember29.lean) | 0 | [10](KoreanLaw/FlightDecember29.lean) |
| [1959년 12월 31일 이전에 퇴직한 군인의 퇴직급여금지급에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283697&efYd=20260528) | 2026-05-28 | [17](KoreanLaw/Source/Veterans1959.lean) | 0 | [16](KoreanLaw/Veterans1959.lean) |
| [1980년해직공무원의보상등에관한특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=3274&efYd=19890329) | 1989-03-29 | [6](KoreanLaw/Source/Dismissal1980.lean) | 0 | [6](KoreanLaw/Dismissal1980.lean) |
| [1인 창조기업 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281977&efYd=20260331) | 2026-03-31 | [24](KoreanLaw/Source/SoloEnterprise.lean) | 0 | [24](KoreanLaw/SoloEnterprise.lean) |
| [2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265869&efYd=20241022) | 2024-10-22 | [99](KoreanLaw/Source/PyeongChang2018.lean) | 0 | [20](KoreanLaw/PyeongChang2018.lean) |

총 **1,737개 법령**의 본문 86,663개 조문(삭제 표시 3,761개 포함)과 헌법 전문, 부칙 29,560건을 수록했습니다. 삭제 표시가 없는 82,902개 조문 중 29,544개에 개별 Lean 정의가 있습니다. 이 수에는 용어·기관 선언이나 일부 요건만 옮긴 조문도 포함합니다. 조문 이동 기록만 남은 경우에는 새 규칙을 만들지 않습니다.

## 실행

[Lean 설치](https://lean-lang.org/install/) 후 저장소에서 실행합니다. Lean 버전은 [lean-toolchain](lean-toolchain)에 고정돼 있습니다.

```sh
lake build
lake test
lake exe law 헌법 49
lake exe law 국세기본법 27
lake exe law 주택임대차보호법 4
lake exe law 아동수당법 10
lake exe law 농지법 제24조의2
lake exe law 국민건강보험법 104
lake exe law "청소년 기본법" 제52조의2
lake exe law 형사소송법 제275조의2
lake exe law "1인 창조기업 육성에 관한 법률" 2
lake exe law 검색 "무죄로 추정"
```

```lean
import KoreanLaw
open KoreanLaw

#eval (article? .civil 4).map (·.text)
#check Constitution.ordinary
#eval decide (Youth.youth 24)
#eval Farmland.durationYears true (some 2) false false
#eval Broadcasting.nominations [2, 3, 5]
#eval HousingLease.termMonths (some 6) true
#eval Subcontracting.dueDay (some 75) false
#eval ChildAllowance.ageEligible 2017 6 2029 12
#eval decide (LocalReferendum.wins 100 25 20 11)
#eval decide (MicroEnterprises.qualifies True 10 True)
```

[아동수당법](KoreanLaw/ChildAllowance.lean) 제4조제1항은 13세 미만을 기준으로 합니다. [법률 제21489호 부칙 제2조](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286729&efYd=20260910)에 따라 2026~2029년에는 연령 상한이 차례로 9세, 10세, 11세, 12세로 바뀝니다. 2017년생은 이 기간에 생일이 지나도 그해 12월까지 포함됩니다. 위 예시의 `ageEligible`은 2026년 이후 생년월과 지급 연월로 연령 요건만 확인합니다. 신청ㆍ지급 결정과 소급 지급 여부는 따로 살펴야 합니다.

## 현행 시행본 확인과 갱신

Python 3.10 이상과 `beautifulsoup4`, `lxml`이 필요합니다. [시행본 목록](scripts/editions.json)은 분야별로 모듈명, 법령명, 시행본 번호, 시행일, 마지막 본조 번호, 본문 수, 삭제 수, 부칙 수와 원문 출처를 기록합니다.

```sh
python scripts/check_current.py
python scripts/check_current.py --update
python scripts/import_laws.py --check
python scripts/translate_rules.py
python -m unittest discover -s scripts
lake build
lake test
python scripts/build_site.py
```

- [현행본 검사](scripts/check_current.py)는 시행 예정본을 제외한 현행 법률 목록 및 헌법과 번호ㆍ시행일을 비교합니다. 차이가 있으면 변경 목록을 출력하고 종료 코드 1을 반환합니다. 같은 공포번호로도 조항별 시행일이 다를 수 있습니다.
- `--update`는 변경된 판을 센터에서 받아 전체 변환에 성공하면 시행본 목록, 원문, 자동 생성 구역을 갱신합니다. 제명 변경, 폐지 또는 새 이미지 등 자동으로 확인할 수 없는 경우에는 원문을 검토합니다. 같은 판에 결정 주석 등이 추가된 경우는 [원문 대조](scripts/import_laws.py)의 `--check`로 확인합니다.
- [자동 생성 구역 대조](scripts/translate_rules.py)는 수록한 모든 법령에서 [정의와 기관 설치 문형](scripts/declarations.py)을 확인하고, 1,512개 법률에서 부분 조건도 비교합니다. `--write`로 자동 생성 구역을 갱신할 수 있습니다. 이 구역 밖의 수동 정의는 유지합니다. 새 법령 모듈을 추가할 때는 [모듈 목록](KoreanLaw/Statutes.lean)도 갱신합니다. 부분 조건은 수치 비교, 주기, 정족수, 열거된 호의 결합 등 해당 조건만 추출합니다. 정의 조문에서 추출한 부분 조건에는 식별한 용어를 주석에 함께 표시합니다.
- 갱신 후에는 부칙의 시행일ㆍ경과규정ㆍ적용례를 확인하고 수동 정의와 이 문서의 수록 범위를 검토합니다. 예를 들어 고등교육법 법률 제22139호는 2026년 12월 16일 시행됐으나, 제17조의2와 제34조의9의 시행은 6개월 뒤입니다. 제34조제5항 및 제14항부터 제18항까지는 2027학년도 대학수학능력시험 시행일 이후 부정행위가 적발된 사람부터 적용합니다.

## 수치와 예외 검증

[법인세법 제55조제1항](KoreanLaw/CorporateTax.lean)은 일반 내국법인과 제60조의2제1항제1호의 내국법인에 대해 별도 세율표를 적용합니다. 1원 차이도 보존하도록 세율표 적용액의 100배를 계산하고 구간 경계와 전후 1원을 검사합니다. 별도 가산 세액은 포함하지 않습니다.

[행정심판법 제7조제5항](KoreanLaw/AdministrativeAppeals.lean)은 위원장 외 8명을 지정하는 원칙과 별도 근거가 있는 6명 구성, 위원장의 공무원 여부에 따른 위촉위원 하한을 구분합니다. 위임 근거의 확인은 별도 입력입니다.

[병역법 제6조제2항](https://kds5601.github.io/Korean_Law_Lean/#read/286867/6/1)은 통지서 송달 기한을 원칙적으로 병역의무 이행 30일 전까지로 정하고, 병력동원훈련 등 대통령령으로 정한 경우에는 7일 전까지로 정합니다. [`serviceNotice`](KoreanLaw/Conscription.lean)는 두 문장을 각각 한 명제로 옮깁니다. 제3항의 불가피한 사유로 대통령령이 별도 기한을 정했는지는 `noticeDeadline`에서 확인합니다.

[지방교육재정교부금법 제14조의2](KoreanLaw/EducationGrants.lean)는 법률 제21029호 부칙에 따라 2025년 8월 26일부터 2027년 12월 31일까지 유효합니다. 고등학교 등 무상교육 비용 중 국가가 추가로 교부할 금액의 상한(1,000분의 475)과 지방자치단체가 교육비특별회계에 전출할 금액의 비율(1,000분의 50)을 구분합니다.

[소득세법 제55조](KoreanLaw/IncomeTax.lean)는 종합소득과세표준을 원 단위로 받아 기본세액과 초과액에 대한 세액을 합산합니다. 결과는 원 미만 처리 전의 0.01원 단위입니다. [테스트](Tests.lean)는 모든 구간 경계에서 1원 전·경계값·1원 후를 검사합니다. [뉴스통신진흥회 이사회의 의결](KoreanLaw/NewsAgencies.lean)도 안건에 따라 재적이사와 출석이사를 구분합니다.

```lean
import KoreanLaw
open KoreanLaw

#eval IncomeTax.incomeTax100 1_000_000_001           -- 38406000045
#eval decide (NewsAgencies.resolution false ⟨9, 6, 4⟩) -- true
#eval decide (NewsAgencies.resolution true ⟨9, 6, 4⟩)  -- false
```

## 출처와 한계

- [국가법령정보센터](https://www.law.go.kr/) 본문에서 줄바꿈과 공백을 정리하고 조 번호, 개정 주석, 삭제 표시를 유지합니다. 헌법 전문과 부칙은 별도 텍스트로 둡니다.
- 1,238개 법령은 센터의 HTML을 직접 변환했고, 499개 법률은 센터의 시행본 번호와 시행일이 일치하는 [legalize-kr 원문 보관본](https://github.com/legalize-kr/legalize-kr/tree/9f6eee86c0bd8e90bee596abc8c286645d31c2ef/kr)을 사용했습니다. 출처 값 `html`은 센터, `archive`는 지정된 보관본, 40자리 커밋 값은 별도로 지정한 보관본을 뜻합니다. 보관본은 센터 HTML과 문장별로 대조하지 않았습니다. 별도 첨부된 별표ㆍ서식은 제외했습니다.
- [이미지 전사 목록](scripts/table_text.json)은 센터의 이미지 번호별로 대체 텍스트를 이용한 표와 따로 옮긴 표·기호를 구분합니다. 공직선거법·국민투표법의 기표 도안은 문자로 설명했습니다.
- 병역법 부칙의 [종전 처분과 개정 후 처분 대응표](https://www.law.go.kr/LSW/flDownload.do?flSeq=24731169) 6행, 장사 등에 관한 법률 부칙의 [별표 연번 206](https://www.law.go.kr/LSW/flDownload.do?flSeq=13171873), 철도안전법의 [소훼 한자 표기](https://www.law.go.kr/LSW/flDownload.do?flSeq=117710477)를 전사했습니다.
- 환경정책기본법 부칙에서 토지이용규제 기본법 별표 연번 235의 근거 법률란을 개정하는 [이미지](https://www.law.go.kr/LSW/flDownload.do?flSeq=6186609)는 “「환경정책기본법」 제38조”로 옮겼습니다.
- 정부조직법과 평창 특별법 부칙에 이미지로 실린 표는 각각 17개와 2개로, 각 행을 읽어 당시의 법령명과 문구대로 옮겼습니다. 국세기본법과 지방세기본법의 산식 5개에는 원문 이미지의 LaTeX 대체 텍스트와 변수 설명을 사용했습니다. Lean 산식은 반올림 전 값을 유리수로 표현합니다.
- 한부모가족지원법 부칙의 [시설 전환표](https://www.law.go.kr/LSW/flDownload.do?flSeq=40707155)는 합친 셀을 각 행에 반복해 전사했습니다. 국민기초생활 보장법 부칙의 법률명 및 영유아보육법ㆍ모자보건법ㆍ디자인보호법ㆍ자동차손해배상 보장법의 이미지 한자는 원문에 넣었습니다. 방송법 제46조제3항제1호는 센터 수식의 대체 텍스트를 사용했습니다. [이미지별 전사](scripts/import_laws.py)는 파일 번호로 확인할 수 있습니다.
- 소득세법·상속세 및 증여세법·부가가치세법의 세율표 등은 센터가 제공한 대체 텍스트를 바탕으로 옮겼습니다. 소득세법 제55조제1항의 [원본 표](https://www.law.go.kr/LSW/flDownload.do?flSeq=123278409)에서 10억원 초과 구간의 기본세액 3억8,406만원을 확인해 대체 텍스트의 누락을 보완했습니다. 소득세법 부칙의 [퇴직소득 산출세액](https://www.law.go.kr/LSW/flDownload.do?flSeq=18912138)과 폐기물관리법 부칙의 [허가 대응표](https://www.law.go.kr/LSW/flDownload.do?flSeq=6002307)는 원본 이미지에서 전사했습니다.
- 현행 법률에도 유효기간이 지난 조문이 남아 있을 수 있습니다. 예를 들어 [평창 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265869&efYd=20241022) 제정 부칙 제2조는 제5조 등 일부 조문의 유효기간을 2019년 3월 31일까지로 정했습니다.
- `lake test`는 자료의 구조와 조문 번호, 예시 문장의 분리 상태, 가상 조문과 명제의 모순 검사 결과를 확인합니다. 형식화의 법적 타당성, 개별 조문의 유효기간, 경과규정 적용은 원문을 확인하세요.
- 직접 작성한 코드에는 [Apache License 2.0](LICENSE)을 적용합니다. 인용한 법령 원문은 [저작권법 제7조](https://www.law.go.kr/법령/저작권법/제7조)를 참조하세요.
