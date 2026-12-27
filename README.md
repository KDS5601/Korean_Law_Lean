# Korean Law in Lean

대한민국 법령을 Lean 4로 형식화해 조문 간의 모순을 찾고, 누구나 법을 더 쉽게 이해하고 활용할 수 있도록 돕습니다.

Lean이 수록된 조문에서 **조문 간 모순 후보**와 **한 조문 안에서 동시에 성립할 수 없는 조건**을 자동으로 찾습니다. 법적 효력이나 적용 순위는 판단하지 않습니다.

## 열람 페이지

저장소에서 [Lean 4](https://lean-lang.org/install/)와 Python 3.10 이상으로 다음 명령을 실행합니다.

```sh
python scripts/build_site.py
```

생성된 `dist/index.html`을 브라우저에서 여세요. 원문, 부칙, Lean 코드와 검색 기능을 한 파일에 담아 오프라인에서도 읽을 수 있습니다. 외부 출처 링크를 열 때는 인터넷이 필요합니다.

- **조문 열람**에서 법령을 선택하고 조 번호를 누르면 원하는 조로 이동합니다. `/` 키로 전체 검색을 열고 `민법 제119조`, `무죄로 추정`, `ageOfMajority`처럼 검색할 수 있습니다.
- **개별 정의**에는 해당 조문에서 직접 옮긴 Lean 코드가 표시됩니다. 공통 정의와 자료형은 연결된 모듈에서 확인하세요. 개별 정의를 작성하지 않은 조문에는 **구조 조회** 예제가 표시됩니다.
- **Lean 모순 검사**에서 조문 간·조문 내부 결과와 검사 범위를 볼 수 있습니다. 각 후보에는 Lean이 출력한 이유와 관련 조문으로 이동하는 링크가 있습니다.
- **번역 상태 → 번역 중 미분리 문장**은 Lean이 조건·단서를 나누지 못했거나 여러 문장을 하나의 효과로 남긴 경우입니다. 이 표시는 법문 수정을 권고하지 않습니다. ‘정당한 사유’ 같은 표현, 준용·위임 문구, 개별 정의의 유무는 미분리 사유에서 제외합니다.
- **개별 정의 없는 조문**에는 삭제 표시를 제외하고 아직 별도 정의를 작성하지 않은 조문을 모았습니다.

[페이지 생성기](scripts/build_site.py)는 [Lean이 출력한 조문 자료](scripts/Export.lean)와 각 모듈의 조 번호 주석을 연결합니다. [Lean의 문장 구조 분리 규칙](KoreanLaw/Translation.lean)이 효과에 남은 연결 표현과 문장 경계를 찾아 미분리 유형을 표시합니다. 여러 유형이 겹쳐도 번호 없는 본문 또는 한 항을 한 번만 셉니다. 호와 목은 해당 본문이나 항에 속합니다.

## Lean 모순 검사

```sh
lake exe law 오류
```

명령줄과 열람 페이지는 [동일한 Lean 검사 결과](KoreanLaw/Checked.lean)를 사용합니다. 개별 정의는 Lean 빌드 때 검사하고, 문구 대조는 명령을 실행하거나 페이지를 생성할 때 수행합니다.

- [조문 대조](KoreanLaw/Consistency.lean)는 조건과 예외가 같은 규칙을 묶습니다. 행위를 나타내는 문구가 대응하면 의무·허용과 금지의 충돌을 찾습니다. 수치 대상과 단위가 같으면 두 범위를 동시에 만족하는 자연수가 있는지 검사합니다. 한 조의 여러 항에서 생긴 충돌은 조문 내부로 분류합니다.
- 한 문장에서 적용 조건과 배제 조건이 같거나 연속된 수치 조건의 교집합이 비면 해당 조문을 표시합니다. `Range.conflict_iff`는 두 구간의 검사 결과와 공통값의 부재가 동치임을 증명합니다.
- [개별 정의 검사](KoreanLaw/DefinitionCheck.lean)는 조 번호 주석이 있는 법령별 `Prop` 정의에서 논리적 부정과 자연수·정수 산술의 모순을 찾습니다. 명제 자체, 함의의 전제, 또는 전제와 결론을 함께 가정해 `False`를 도출하고 Lean 커널이 증명을 확인한 경우에만 표시합니다. 정의마다 입력은 독립적입니다. 한 조에 명제가 여러 개 있을 수 있습니다.

문구 대조는 삭제 조문, 전문·부칙, 미분리 문장, 열거 항목이 붙은 문장을 제외합니다. 같은 문구라도 적용 맥락이 다를 수 있고, 다른 말로 쓴 같은 조건을 놓칠 수 있습니다. 수치에는 자연수 단위를 가정합니다. 모순 후보가 0건이어도 전체 법령의 일관성이 증명되지는 않습니다.

## 조문 읽기

`KoreanLaw/Source`에는 국가법령정보센터의 시행본을 조·항·호·목 단위로 수록합니다.
각 법령의 **Lean 정의** 파일에는 조문에 명시된 조건, 예외, 수치 등을 논리식이나 자료형으로 옮깁니다.
예를 들어 민법 제4조의 성년 기준은 만 나이 `age`에 대해 다음과 같이 씁니다.

```lean
abbrev ageOfMajority (age : Nat) := 19 ≤ age
```

[문장 구조](KoreanLaw/Translation.lean)는 삭제되지 않은 조문에서 본문과 항을 읽고 조건, 예외 단서, 효과 및 종결 표현을 구별합니다. 예컨대 민법 제119조는 대리인이 여러 명이라는 조건과 법률 또는 수권행위로 달리 정한 경우의 예외를 포함합니다.

```lean
import KoreanLaw
open KoreanLaw

#eval (article? .civil 119).map (·.clauses)
#check Clause.toProp
```

`Clause.toProp`은 조건과 효과 문구의 의미를 입력받습니다. 조건과 단서가 함께 있으면 `조건 ∧ ¬ 예외 → 효과`로 옮깁니다. 단서가 성립하는 경우의 결과는 추론하지 않습니다. 문장을 분리하기 어려우면 원문을 유지합니다.

## 수록 범위

2026년 12월 12일 기준입니다. 법령명을 누르면 해당 시행본이 열립니다.
본문 수에는 가지번호와 삭제 표시가 포함됩니다. 정의 수는 조문의 일부라도 별도 정의로 옮긴 **조 번호의 수**입니다.
개별 정의에는 기한·인원 같은 수치 조건이나 각 호의 결합 방식만 옮긴 경우도 있습니다. 한 조의 모든 항과 예외를 형식화했다는 뜻은 아닙니다.

### 육법과 행정기본법

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [대한민국헌법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=61603&efYd=19880225) | 1988-02-25 | [130](KoreanLaw/Source/Constitution.lean) | 0 | [130](KoreanLaw/Constitution.lean) |
| [민법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284415&efYd=20260317) | 2026-03-17 | [1,193](KoreanLaw/Source/Civil.lean) | 77 | [35](KoreanLaw/Civil.lean) |
| [형법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290185&efYd=20261002) | 2026-10-02 | [402](KoreanLaw/Source/Criminal.lean) | 7 | [18](KoreanLaw/Criminal.lean) |
| [상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273629&efYd=20260910) | 2026-09-10 | [1,186](KoreanLaw/Source/Commercial.lean) | 41 | [18](KoreanLaw/Commercial.lean) |
| [민사소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290113&efYd=20261002) | 2026-10-02 | [523](KoreanLaw/Source/CivilProcedure.lean) | 0 | [19](KoreanLaw/CivilProcedure.lean) |
| [형사소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290189&efYd=20261002) | 2026-10-02 | [617](KoreanLaw/Source/CriminalProcedure.lean) | 13 | [31](KoreanLaw/CriminalProcedure.lean) |
| [행정기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=269955&efYd=20260319) | 2026-03-19 | [41](KoreanLaw/Source/Administrative.lean) | 0 | [41](KoreanLaw/Administrative.lean) |

### 분야별 일반법

국적과 국가기관, 지방자치, 공무원, 청원, 정보공개와 개인정보 보호, 행정절차와 행정쟁송, 민사집행과 비송사건, 법원 조직, 조세·재정, 노동·복지, 교육·문화, 경제·과학기술, 국토·물관리, 안전·보건, 청소년·청년·고령자 정책, 환경·기후, 건설·농업, 인공지능·데이터 등 각 분야에서 공통 기준이 되는 법률을 모았습니다. 이 분류는 열람을 위한 것이며 개별 사건에서의 우선순위를 정하지 않습니다.

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [행정절차법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=239291&efYd=20230324) | 2023-03-24 | [70](KoreanLaw/Source/AdministrativeProcedure.lean) | 0 | [12](KoreanLaw/AdministrativeProcedure.lean) |
| [행정심판법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=249041&efYd=20230321) | 2023-03-21 | [65](KoreanLaw/Source/AdministrativeAppeals.lean) | 0 | [13](KoreanLaw/AdministrativeAppeals.lean) |
| [행정소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285913&efYd=20260512) | 2026-05-12 | [46](KoreanLaw/Source/AdministrativeLitigation.lean) | 1 | [12](KoreanLaw/AdministrativeLitigation.lean) |
| [행정조사기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285391&efYd=20261208) | 2026-12-08 | [29](KoreanLaw/Source/AdministrativeInvestigation.lean) | 0 | [10](KoreanLaw/AdministrativeInvestigation.lean) |
| [질서위반행위규제법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290635&efYd=20261002) | 2026-10-02 | [61](KoreanLaw/Source/PublicOrder.lean) | 0 | [10](KoreanLaw/PublicOrder.lean) |
| [민사집행법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268837&efYd=20260201) | 2026-02-01 | [313](KoreanLaw/Source/CivilExecution.lean) | 1 | [11](KoreanLaw/CivilExecution.lean) |
| [비송사건절차법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290717&efYd=20261002) | 2026-10-02 | [288](KoreanLaw/Source/NonContentious.lean) | 131 | [11](KoreanLaw/NonContentious.lean) |
| [법원조직법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290233&efYd=20261002) | 2026-10-02 | [132](KoreanLaw/Source/CourtOrganization.lean) | 2 | [11](KoreanLaw/CourtOrganization.lean) |
| [국세기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289999&efYd=20261002) | 2026-10-02 | [142](KoreanLaw/Source/NationalTaxes.lean) | 11 | [12](KoreanLaw/NationalTaxes.lean) |
| [지방세기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290139&efYd=20261002) | 2026-10-02 | [165](KoreanLaw/Source/LocalTaxes.lean) | 0 | [14](KoreanLaw/LocalTaxes.lean) |
| [국적법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286415&efYd=20261203) | 2026-12-03 | [32](KoreanLaw/Source/Nationality.lean) | 0 | [14](KoreanLaw/Nationality.lean) |
| [헌법재판소법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284151&efYd=20260312) | 2026-03-12 | [86](KoreanLaw/Source/ConstitutionalCourt.lean) | 1 | [17](KoreanLaw/ConstitutionalCourt.lean) |
| [국회법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289167&efYd=20261002) | 2026-10-02 | [218](KoreanLaw/Source/NationalAssembly.lean) | 3 | [18](KoreanLaw/NationalAssembly.lean) |
| [정부조직법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285135&efYd=20261002) | 2026-10-02 | [49](KoreanLaw/Source/GovernmentOrganization.lean) | 1 | [17](KoreanLaw/GovernmentOrganization.lean) |
| [지방자치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285291&efYd=20261015) | 2026-10-15 | [215](KoreanLaw/Source/LocalAutonomy.lean) | 0 | [16](KoreanLaw/LocalAutonomy.lean) |
| [국가공무원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286457&efYd=20261203) | 2026-12-03 | [138](KoreanLaw/Source/NationalOfficials.lean) | 9 | [17](KoreanLaw/NationalOfficials.lean) |
| [지방공무원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286499&efYd=20261203) | 2026-12-03 | [132](KoreanLaw/Source/LocalOfficials.lean) | 6 | [17](KoreanLaw/LocalOfficials.lean) |
| [청원법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=224695&efYd=20221223) | 2022-12-23 | [27](KoreanLaw/Source/Petition.lean) | 0 | [19](KoreanLaw/Petition.lean) |
| [공공기관의 정보공개에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=251019&efYd=20231117) | 2023-11-17 | [33](KoreanLaw/Source/InformationDisclosure.lean) | 0 | [20](KoreanLaw/InformationDisclosure.lean) |
| [개인정보 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283839&efYd=20260911) | 2026-09-11 | [131](KoreanLaw/Source/PersonalInformation.lean) | 2 | [22](KoreanLaw/PersonalInformation.lean) |
| [법령 등 공포에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=204777&efYd=20181016) | 2018-10-16 | [15](KoreanLaw/Source/Promulgation.lean) | 1 | [13](KoreanLaw/Promulgation.lean) |
| [양성평등기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283895&efYd=20260911) | 2026-09-11 | [58](KoreanLaw/Source/GenderEquality.lean) | 0 | [11](KoreanLaw/GenderEquality.lean) |
| [행정규제기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285947&efYd=20261113) | 2026-11-13 | [50](KoreanLaw/Source/AdministrativeRegulation.lean) | 0 | [14](KoreanLaw/AdministrativeRegulation.lean) |
| [민원 처리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286421&efYd=20261203) | 2026-12-03 | [51](KoreanLaw/Source/CivilPetitions.lean) | 1 | [11](KoreanLaw/CivilPetitions.lean) |
| [전자정부법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286423&efYd=20261203) | 2026-12-03 | [100](KoreanLaw/Source/ElectronicGovernment.lean) | 4 | [18](KoreanLaw/ElectronicGovernment.lean) |
| [공공기록물 관리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277313&efYd=20251001) | 2025-10-01 | [63](KoreanLaw/Source/PublicRecords.lean) | 2 | [16](KoreanLaw/PublicRecords.lean) |
| [공공데이터의 제공 및 이용 활성화에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283737&efYd=20260828) | 2026-08-28 | [42](KoreanLaw/Source/PublicData.lean) | 0 | [13](KoreanLaw/PublicData.lean) |
| [정부업무평가 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277285&efYd=20260102) | 2026-01-02 | [34](KoreanLaw/Source/GovernmentEvaluation.lean) | 0 | [6](KoreanLaw/GovernmentEvaluation.lean) |
| [통계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285539&efYd=20260722) | 2026-07-22 | [58](KoreanLaw/Source/Statistics.lean) | 1 | [20](KoreanLaw/Statistics.lean) |
| [국가배상법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268079&efYd=20250107) | 2025-01-07 | [19](KoreanLaw/Source/StateCompensation.lean) | 2 | [8](KoreanLaw/StateCompensation.lean) |
| [법률구조법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=239375&efYd=20230112) | 2023-01-12 | [45](KoreanLaw/Source/LegalAid.lean) | 4 | [13](KoreanLaw/LegalAid.lean) |
| [민사조정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=213779&efYd=20200305) | 2020-03-05 | [48](KoreanLaw/Source/CivilConciliation.lean) | 0 | [13](KoreanLaw/CivilConciliation.lean) |
| [중재법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276293&efYd=20251001) | 2025-10-01 | [50](KoreanLaw/Source/Arbitration.lean) | 0 | [15](KoreanLaw/Arbitration.lean) |
| [가사소송법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265309&efYd=20260101) | 2026-01-01 | [90](KoreanLaw/Source/FamilyLitigation.lean) | 2 | [18](KoreanLaw/FamilyLitigation.lean) |
| [국제사법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238791&efYd=20220705) | 2022-07-05 | [96](KoreanLaw/Source/PrivateInternational.lean) | 0 | [32](KoreanLaw/PrivateInternational.lean) |
| [가족관계의 등록 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290741&efYd=20261002) | 2026-10-02 | [139](KoreanLaw/Source/FamilyRegistration.lean) | 1 | [49](KoreanLaw/FamilyRegistration.lean) |
| [부동산등기법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265377&efYd=20250131) | 2025-01-31 | [121](KoreanLaw/Source/RealEstateRegistration.lean) | 1 | [29](KoreanLaw/RealEstateRegistration.lean) |
| [상업등기법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265393&efYd=20250131) | 2025-01-31 | [91](KoreanLaw/Source/CommercialRegistration.lean) | 4 | [15](KoreanLaw/CommercialRegistration.lean) |
| [공탁법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290669&efYd=20261002) | 2026-10-02 | [44](KoreanLaw/Source/CourtDeposit.lean) | 6 | [13](KoreanLaw/CourtDeposit.lean) |
| [주민등록법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268555&efYd=20250722) | 2025-07-22 | [57](KoreanLaw/Source/ResidentRegistration.lean) | 2 | [25](KoreanLaw/ResidentRegistration.lean) |
| [국가재정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=288569&efYd=20260811) | 2026-08-11 | [128](KoreanLaw/Source/NationalFinance.lean) | 3 | [31](KoreanLaw/NationalFinance.lean) |
| [지방재정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291245&efYd=20261020) | 2026-10-20 | [148](KoreanLaw/Source/LocalFinance.lean) | 54 | [20](KoreanLaw/LocalFinance.lean) |
| [국가회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276077&efYd=20260102) | 2026-01-02 | [29](KoreanLaw/Source/NationalAccounting.lean) | 10 | [9](KoreanLaw/NationalAccounting.lean) |
| [지방회계법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291205&efYd=20261020) | 2026-10-20 | [55](KoreanLaw/Source/LocalAccounting.lean) | 0 | [16](KoreanLaw/LocalAccounting.lean) |
| [국가를 당사자로 하는 계약에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283877&efYd=20260611) | 2026-06-11 | [44](KoreanLaw/Source/NationalContracts.lean) | 1 | [15](KoreanLaw/NationalContracts.lean) |
| [지방자치단체를 당사자로 하는 계약에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291241&efYd=20261020) | 2026-10-20 | [54](KoreanLaw/Source/LocalContracts.lean) | 1 | [25](KoreanLaw/LocalContracts.lean) |
| [근로기준법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290781&efYd=20261002) | 2026-10-02 | [133](KoreanLaw/Source/LaborStandards.lean) | 5 | [53](KoreanLaw/LaborStandards.lean) |
| [고용정책 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276847&efYd=20260102) | 2026-01-02 | [51](KoreanLaw/Source/EmploymentPolicy.lean) | 0 | [9](KoreanLaw/EmploymentPolicy.lean) |
| [노동조합 및 노동관계조정법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273667&efYd=20260310) | 2026-03-10 | [108](KoreanLaw/Source/LaborRelations.lean) | 3 | [32](KoreanLaw/LaborRelations.lean) |
| [최저임금법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285389&efYd=20261208) | 2026-12-08 | [34](KoreanLaw/Source/MinimumWage.lean) | 2 | [15](KoreanLaw/MinimumWage.lean) |
| [사회보장기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289735&efYd=20260915) | 2026-09-15 | [48](KoreanLaw/Source/SocialSecurity.lean) | 0 | [11](KoreanLaw/SocialSecurity.lean) |
| [사회복지사업법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270405&efYd=20250401) | 2025-04-01 | [98](KoreanLaw/Source/SocialWelfare.lean) | 22 | [26](KoreanLaw/SocialWelfare.lean) |
| [보건의료기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279701&efYd=20260512) | 2026-05-12 | [65](KoreanLaw/Source/Healthcare.lean) | 0 | [13](KoreanLaw/Healthcare.lean) |
| [국민건강보험법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285273&efYd=20261008) | 2026-10-08 | [150](KoreanLaw/Source/HealthInsurance.lean) | 2 | [45](KoreanLaw/HealthInsurance.lean) |
| [교육기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285783&efYd=20260506) | 2026-05-06 | [44](KoreanLaw/Source/Education.lean) | 0 | [9](KoreanLaw/Education.lean) |
| [건강가정기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276869&efYd=20251001) | 2025-10-01 | [44](KoreanLaw/Source/HealthyFamily.lean) | 2 | [12](KoreanLaw/HealthyFamily.lean) |
| [고등교육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286083&efYd=20261120) | 2026-11-20 | [108](KoreanLaw/Source/HigherEducation.lean) | 1 | [27](KoreanLaw/HigherEducation.lean) |
| [평생교육법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286439&efYd=20261203) | 2026-12-03 | [72](KoreanLaw/Source/LifelongEducation.lean) | 4 | [25](KoreanLaw/LifelongEducation.lean) |
| [문화기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270161&efYd=20250325) | 2025-03-25 | [21](KoreanLaw/Source/Culture.lean) | 0 | [9](KoreanLaw/Culture.lean) |
| [국어기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286629&efYd=20260903) | 2026-09-03 | [29](KoreanLaw/Source/KoreanLanguage.lean) | 0 | [12](KoreanLaw/KoreanLanguage.lean) |
| [소비자기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283837&efYd=20260911) | 2026-09-11 | [99](KoreanLaw/Source/Consumers.lean) | 0 | [37](KoreanLaw/Consumers.lean) |
| [중소기업기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283405&efYd=20260219) | 2026-02-19 | [37](KoreanLaw/Source/SmallEnterprises.lean) | 0 | [14](KoreanLaw/SmallEnterprises.lean) |
| [협동조합 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280423&efYd=20260624) | 2026-06-24 | [152](KoreanLaw/Source/Cooperatives.lean) | 0 | [57](KoreanLaw/Cooperatives.lean) |
| [과학기술기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285191&efYd=20260701) | 2026-07-01 | [71](KoreanLaw/Source/ScienceTechnology.lean) | 17 | [13](KoreanLaw/ScienceTechnology.lean) |
| [지능정보화 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276249&efYd=20260102) | 2026-01-02 | [71](KoreanLaw/Source/IntelligentInformatization.lean) | 5 | [11](KoreanLaw/IntelligentInformatization.lean) |
| [전자문서 및 전자거래 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=236053&efYd=20221020) | 2022-10-20 | [81](KoreanLaw/Source/ElectronicDocuments.lean) | 7 | [32](KoreanLaw/ElectronicDocuments.lean) |
| [국토기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286527&efYd=20260602) | 2026-06-02 | [40](KoreanLaw/Source/NationalTerritory.lean) | 3 | [11](KoreanLaw/NationalTerritory.lean) |
| [물관리기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276731&efYd=20251001) | 2025-10-01 | [46](KoreanLaw/Source/WaterManagement.lean) | 0 | [17](KoreanLaw/WaterManagement.lean) |
| [국제개발협력기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283905&efYd=20260911) | 2026-09-11 | [26](KoreanLaw/Source/InternationalDevelopment.lean) | 0 | [12](KoreanLaw/InternationalDevelopment.lean) |
| [건축기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276923&efYd=20251001) | 2025-10-01 | [26](KoreanLaw/Source/Architecture.lean) | 0 | [12](KoreanLaw/Architecture.lean) |
| [건강검진기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279681&efYd=20260212) | 2026-02-12 | [29](KoreanLaw/Source/HealthScreening.lean) | 0 | [6](KoreanLaw/HealthScreening.lean) |
| [경제안보를 위한 공급망 안정화 지원 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285519&efYd=20260421) | 2026-04-21 | [52](KoreanLaw/Source/SupplyChains.lean) | 0 | [17](KoreanLaw/SupplyChains.lean) |
| [경찰공무원 보건안전 및 복지 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260447&efYd=20240220) | 2024-02-20 | [14](KoreanLaw/Source/PoliceWelfare.lean) | 0 | [4](KoreanLaw/PoliceWelfare.lean) |
| [관광기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285651&efYd=20261029) | 2026-10-29 | [17](KoreanLaw/Source/Tourism.lean) | 1 | [4](KoreanLaw/Tourism.lean) |
| [국가공간정보 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280073&efYd=20261203) | 2026-12-03 | [52](KoreanLaw/Source/SpatialData.lean) | 9 | [14](KoreanLaw/SpatialData.lean) |
| [국가보훈 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260195&efYd=20240213) | 2024-02-13 | [31](KoreanLaw/Source/VeteransPolicy.lean) | 0 | [6](KoreanLaw/VeteransPolicy.lean) |
| [국가유산기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285655&efYd=20260517) | 2026-05-17 | [38](KoreanLaw/Source/Heritage.lean) | 0 | [5](KoreanLaw/Heritage.lean) |
| [국가표준기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283385&efYd=20260219) | 2026-02-19 | [40](KoreanLaw/Source/Standards.lean) | 3 | [7](KoreanLaw/Standards.lean) |
| [국민 안전교육 진흥 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=213521&efYd=20200129) | 2020-01-29 | [20](KoreanLaw/Source/SafetyEducation.lean) | 0 | [6](KoreanLaw/SafetyEducation.lean) |
| [국민여가활성화기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=239563&efYd=20220719) | 2022-07-19 | [17](KoreanLaw/Source/Leisure.lean) | 0 | [3](KoreanLaw/Leisure.lean) |
| [군급식기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=272923&efYd=20260123) | 2026-01-23 | [18](KoreanLaw/Source/MilitaryMeals.lean) | 0 | [7](KoreanLaw/MilitaryMeals.lean) |
| [군인복지기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286699&efYd=20261210) | 2026-12-10 | [20](KoreanLaw/Source/MilitaryWelfare.lean) | 2 | [9](KoreanLaw/MilitaryWelfare.lean) |
| [군인의 지위 및 복무에 관한 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286751&efYd=20261210) | 2026-12-10 | [62](KoreanLaw/Source/MilitaryService.lean) | 0 | [12](KoreanLaw/MilitaryService.lean) |
| [근로복지기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=243061&efYd=20230611) | 2023-06-11 | [120](KoreanLaw/Source/WorkerWelfare.lean) | 3 | [26](KoreanLaw/WorkerWelfare.lean) |
| [디지털 기반의 원격교육 활성화 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283889&efYd=20260911) | 2026-09-11 | [25](KoreanLaw/Source/RemoteEducation.lean) | 0 | [6](KoreanLaw/RemoteEducation.lean) |
| [문화산업진흥 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285643&efYd=20260729) | 2026-07-29 | [83](KoreanLaw/Source/CulturalIndustry.lean) | 13 | [19](KoreanLaw/CulturalIndustry.lean) |
| [민방위기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=270361&efYd=20250401) | 2025-04-01 | [44](KoreanLaw/Source/CivilDefense.lean) | 0 | [10](KoreanLaw/CivilDefense.lean) |
| [방송통신발전 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283381&efYd=20260820) | 2026-08-20 | [57](KoreanLaw/Source/Communications.lean) | 0 | [15](KoreanLaw/Communications.lean) |
| [부담금관리 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276119&efYd=20260102) | 2026-01-02 | [14](KoreanLaw/Source/Charges.lean) | 0 | [6](KoreanLaw/Charges.lean) |
| [산림기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268867&efYd=20260201) | 2026-02-01 | [37](KoreanLaw/Source/Forestry.lean) | 0 | [4](KoreanLaw/Forestry.lean) |
| [생명안전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286349&efYd=20261203) | 2026-12-03 | [25](KoreanLaw/Source/LifeSafety.lean) | 0 | [7](KoreanLaw/LifeSafety.lean) |
| [소방공무원 보건안전 및 복지 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=291075&efYd=20261013) | 2026-10-13 | [19](KoreanLaw/Source/FirefighterWelfare.lean) | 0 | [6](KoreanLaw/FirefighterWelfare.lean) |
| [수산업ㆍ어촌 발전 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277075&efYd=20260102) | 2026-01-02 | [54](KoreanLaw/Source/Fisheries.lean) | 0 | [6](KoreanLaw/Fisheries.lean) |
| [스포츠기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=234571&efYd=20220211) | 2022-02-11 | [27](KoreanLaw/Source/Sports.lean) | 0 | [3](KoreanLaw/Sports.lean) |
| [식품안전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277147&efYd=20251001) | 2025-10-01 | [36](KoreanLaw/Source/FoodSafety.lean) | 0 | [8](KoreanLaw/FoodSafety.lean) |
| [여성폭력방지기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290739&efYd=20261002) | 2026-10-02 | [23](KoreanLaw/Source/ViolencePrevention.lean) | 0 | [6](KoreanLaw/ViolencePrevention.lean) |
| [영상진흥기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=81895&efYd=20071221) | 2007-12-21 | [16](KoreanLaw/Source/Film.lean) | 1 | [2](KoreanLaw/Film.lean) |
| [인구전략기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286721&efYd=20260910) | 2026-09-10 | [48](KoreanLaw/Source/Population.lean) | 0 | [6](KoreanLaw/Population.lean) |
| [인적자원개발 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286589&efYd=20260602) | 2026-06-02 | [17](KoreanLaw/Source/HumanResources.lean) | 0 | [7](KoreanLaw/HumanResources.lean) |
| [자격기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=246585&efYd=20230628) | 2023-06-28 | [47](KoreanLaw/Source/Qualifications.lean) | 0 | [16](KoreanLaw/Qualifications.lean) |
| [자원봉사활동 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253969&efYd=20240217) | 2024-02-17 | [21](KoreanLaw/Source/Volunteering.lean) | 0 | [3](KoreanLaw/Volunteering.lean) |
| [재외동포기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286711&efYd=20260609) | 2026-06-09 | [17](KoreanLaw/Source/OverseasKoreans.lean) | 1 | [6](KoreanLaw/OverseasKoreans.lean) |
| [재한외국인 처우 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=268701&efYd=20250131) | 2025-01-31 | [25](KoreanLaw/Source/ForeignResidents.lean) | 0 | [4](KoreanLaw/ForeignResidents.lean) |
| [전기산업발전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=284409&efYd=20260317) | 2026-03-17 | [18](KoreanLaw/Source/ElectricityIndustry.lean) | 0 | [3](KoreanLaw/ElectricityIndustry.lean) |
| [전기통신기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=206003&efYd=20190625) | 2019-06-25 | [71](KoreanLaw/Source/Telecommunications.lean) | 63 | [3](KoreanLaw/Telecommunications.lean) |
| [제품안전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280055&efYd=20260603) | 2026-06-03 | [42](KoreanLaw/Source/ProductSafety.lean) | 1 | [16](KoreanLaw/ProductSafety.lean) |
| [주거기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280141&efYd=20260603) | 2026-06-03 | [26](KoreanLaw/Source/Housing.lean) | 0 | [7](KoreanLaw/Housing.lean) |
| [지속가능한 기반시설 관리 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=237427&efYd=20221208) | 2022-12-08 | [30](KoreanLaw/Source/Infrastructure.lean) | 0 | [8](KoreanLaw/Infrastructure.lean) |
| [지식재산 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289725&efYd=20260915) | 2026-09-15 | [41](KoreanLaw/Source/IntellectualProperty.lean) | 0 | [6](KoreanLaw/IntellectualProperty.lean) |
| [진실ㆍ화해를 위한 과거사정리 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290637&efYd=20261002) | 2026-10-02 | [66](KoreanLaw/Source/TruthCommission.lean) | 0 | [17](KoreanLaw/TruthCommission.lean) |
| [철도산업발전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286949&efYd=20260917) | 2026-09-17 | [43](KoreanLaw/Source/Railways.lean) | 0 | [9](KoreanLaw/Railways.lean) |
| [청년기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277289&efYd=20251001) | 2025-10-01 | [34](KoreanLaw/Source/YoungAdults.lean) | 0 | [7](KoreanLaw/YoungAdults.lean) |
| [한류산업진흥 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286113&efYd=20261120) | 2026-11-20 | [25](KoreanLaw/Source/KoreanWave.lean) | 0 | [8](KoreanLaw/KoreanWave.lean) |
| [해사안전기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=252901&efYd=20240126) | 2024-01-26 | [33](KoreanLaw/Source/MaritimeSafety.lean) | 0 | [9](KoreanLaw/MaritimeSafety.lean) |
| [해양수산발전 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=277095&efYd=20251001) | 2025-10-01 | [40](KoreanLaw/Source/OceanPolicy.lean) | 3 | [4](KoreanLaw/OceanPolicy.lean) |
| [박물관 및 미술관 진흥법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285667&efYd=20260517) | 2026-05-17 | [48](KoreanLaw/Source/Museums.lean) | 1 | [12](KoreanLaw/Museums.lean) |
| [장애인복지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290211&efYd=20261002) | 2026-10-02 | [147](KoreanLaw/Source/Disability.lean) | 7 | [30](KoreanLaw/Disability.lean) |
| [노인복지법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=290133&efYd=20261002) | 2026-10-02 | [107](KoreanLaw/Source/OlderPersons.lean) | 23 | [26](KoreanLaw/OlderPersons.lean) |
| [국민건강증진법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285763&efYd=20260430) | 2026-04-30 | [64](KoreanLaw/Source/PublicHealth.lean) | 2 | [14](KoreanLaw/PublicHealth.lean) |
| [청소년 보호법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285397&efYd=20261008) | 2026-10-08 | [67](KoreanLaw/Source/YouthProtection.lean) | 1 | [31](KoreanLaw/YouthProtection.lean) |
| [환경정책기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=276839&efYd=20260102) | 2026-01-02 | [71](KoreanLaw/Source/EnvironmentalPolicy.lean) | 1 | [19](KoreanLaw/EnvironmentalPolicy.lean) |
| [소방기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=286459&efYd=20260903) | 2026-09-03 | [90](KoreanLaw/Source/FireServices.lean) | 19 | [24](KoreanLaw/FireServices.lean) |
| [건설산업기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=273435&efYd=20251127) | 2025-11-27 | [148](KoreanLaw/Source/ConstructionIndustry.lean) | 7 | [31](KoreanLaw/ConstructionIndustry.lean) |
| [지속가능발전 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=238845&efYd=20220705) | 2022-07-05 | [32](KoreanLaw/Source/SustainableDevelopment.lean) | 0 | [15](KoreanLaw/SustainableDevelopment.lean) |
| [청소년 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285387&efYd=20261208) | 2026-12-08 | [91](KoreanLaw/Source/Youth.lean) | 27 | [19](KoreanLaw/Youth.lean) |
| [농업ㆍ농촌 및 식품산업 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281879&efYd=20260701) | 2026-07-01 | [81](KoreanLaw/Source/Agriculture.lean) | 0 | [19](KoreanLaw/Agriculture.lean) |
| [기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=279771&efYd=20261112) | 2026-11-12 | [89](KoreanLaw/Source/CarbonNeutrality.lean) | 0 | [24](KoreanLaw/CarbonNeutrality.lean) |
| [소상공인기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=280155&efYd=20260603) | 2026-06-03 | [37](KoreanLaw/Source/MicroEnterprises.lean) | 0 | [15](KoreanLaw/MicroEnterprises.lean) |
| [인공지능 발전과 신뢰 기반 조성 등에 관한 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=282791&efYd=20260721) | 2026-07-21 | [46](KoreanLaw/Source/ArtificialIntelligence.lean) | 0 | [18](KoreanLaw/ArtificialIntelligence.lean) |
| [데이터 산업진흥 및 이용촉진에 관한 기본법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283739&efYd=20260828) | 2026-08-28 | [48](KoreanLaw/Source/DataIndustry.lean) | 0 | [18](KoreanLaw/DataIndustry.lean) |

### 기타 법률

[국가법령정보센터 현행법령 목록](https://www.law.go.kr/LSW/lsSc.do?menuId=1&subMenuId=15&tabMenuId=81&lsCls=AA1&outmax=60)에서 시행 예정본을 제외하고 법령명 오름차순으로 처음 10개 법률을 골랐습니다.

| 법령 | 시행일 | 본문 | 삭제 표시 | Lean 정의 |
|---|---|---:|---:|---:|
| [10ㆍ27법난 피해자의 명예회복 등에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=253527&efYd=20230808) | 2023-08-08 | [8](KoreanLaw/Source/October27.lean) | 1 | [7](KoreanLaw/October27.lean) |
| [10ㆍ29이태원참사 피해자 권리보장과 진상규명 및 재발방지를 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=289579&efYd=20260915) | 2026-09-15 | [84](KoreanLaw/Source/Itaewon.lean) | 0 | [16](KoreanLaw/Itaewon.lean) |
| [112신고의 운영 및 처리에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257787&efYd=20240703) | 2024-07-03 | [18](KoreanLaw/Source/Report112.lean) | 0 | [18](KoreanLaw/Report112.lean) |
| [119구조ㆍ구급에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=266637&efYd=20250604) | 2025-06-04 | [43](KoreanLaw/Source/Rescue119.lean) | 0 | [12](KoreanLaw/Rescue119.lean) |
| [119긴급신고의 관리 및 운영에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=257743&efYd=20240703) | 2024-07-03 | [27](KoreanLaw/Source/Emergency119.lean) | 0 | [16](KoreanLaw/Emergency119.lean) |
| [12ㆍ29여객기참사 피해구제 및 지원 등을 위한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=285359&efYd=20260708) | 2026-07-08 | [40](KoreanLaw/Source/FlightDecember29.lean) | 0 | [10](KoreanLaw/FlightDecember29.lean) |
| [1959년 12월 31일 이전에 퇴직한 군인의 퇴직급여금지급에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=283697&efYd=20260528) | 2026-05-28 | [17](KoreanLaw/Source/Veterans1959.lean) | 0 | [16](KoreanLaw/Veterans1959.lean) |
| [1980년해직공무원의보상등에관한특별조치법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=3274&efYd=19890329) | 1989-03-29 | [6](KoreanLaw/Source/Dismissal1980.lean) | 0 | [6](KoreanLaw/Dismissal1980.lean) |
| [1인 창조기업 육성에 관한 법률](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=281977&efYd=20260331) | 2026-03-31 | [24](KoreanLaw/Source/SoloEnterprise.lean) | 0 | [24](KoreanLaw/SoloEnterprise.lean) |
| [2018 평창 동계올림픽대회 및 동계패럴림픽대회 지원 등에 관한 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265869&efYd=20241022) | 2024-10-22 | [99](KoreanLaw/Source/PyeongChang2018.lean) | 0 | [17](KoreanLaw/PyeongChang2018.lean) |

총 **147개 법령**의 본문 13,013개 조문(삭제 표시 668개 포함)과 헌법 전문, 부칙 2,843건을 수록했습니다. 삭제 표시가 없는 12,345개 조문 중 2,387개에 개별 Lean 정의가 있습니다.

## 실행

[Lean 설치](https://lean-lang.org/install/) 후 저장소에서 실행합니다. Lean 버전은 [lean-toolchain](lean-toolchain)에 고정돼 있습니다.

```sh
lake build
lake test
lake exe law 헌법 49
lake exe law 국세기본법 27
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
#eval decide (MicroEnterprises.qualifies True 10 True)
```

## 출처와 한계

- [국가법령정보센터](https://www.law.go.kr/) 본문에서 줄바꿈과 공백을 정리하고 조 번호, 개정 주석, 삭제 표시를 유지합니다. 헌법 전문과 부칙은 별도 텍스트로 둡니다.
- 「법령 등 공포에 관한 법률」부터 「청소년 보호법」까지 100개 법률은 [legalize-kr 법령 원문 보관본](https://github.com/legalize-kr/legalize-kr/tree/325ccb98a77793892148cff3916654fc328e0219/kr)을 사용했습니다. 보관본에서 시행일이 2026년 12월 12일을 넘지 않는 판을 골랐습니다. 센터의 최신 시행본과 직접 대조하지 못했습니다. 본문과 부칙을 수록했으며 별도 첨부된 별표·서식은 제외했습니다.
- 「환경정책기본법」부터 「데이터 산업진흥 및 이용촉진에 관한 기본법」까지 10개 법률은 국가법령정보센터에서 기준일에 시행 중인 판의 본문과 부칙을 가져왔습니다. 환경정책기본법 부칙에서 토지이용규제 기본법 별표 연번 235의 근거 법률란을 개정하는 [이미지](https://www.law.go.kr/LSW/flDownload.do?flSeq=6186609)는 “「환경정책기본법」 제38조”로 옮겼습니다.
- 정부조직법과 평창 특별법 부칙에 이미지로 실린 표는 각각 17개와 2개로, 각 행을 읽어 당시의 법령명과 문구대로 옮겼습니다. 국세기본법과 지방세기본법의 산식 5개에는 원문 이미지의 LaTeX 대체 텍스트와 변수 설명을 사용했습니다. Lean 산식은 반올림 전 값을 유리수로 표현합니다.
- 현행 법률에도 유효기간이 지난 조문이 남아 있을 수 있습니다. 예를 들어 [평창 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265869&efYd=20241022) 제정 부칙 제2조는 제5조 등 일부 조문의 유효기간을 2019년 3월 31일까지로 정했습니다.
- [변환 스크립트](scripts/import_laws.py)는 시행본 번호와 시행일을 고정합니다. 보관본은 파일을 가져올 커밋도 고정합니다. 원문 대조에는 Python 3.10 이상과 `beautifulsoup4`, `lxml`이 필요합니다. `python scripts/import_laws.py --check`로 다시 대조할 수 있습니다.
- `lake test`는 자료의 구조와 조문 번호, 예시 문장의 분리 상태, 가상 조문과 명제의 모순 검사 결과를 확인합니다. 형식화의 법적 타당성, 개별 조문의 유효기간, 경과규정 적용은 원문을 확인하세요.
- 직접 작성한 코드에는 [Apache License 2.0](LICENSE)을 적용합니다. 인용한 법령 원문은 [저작권법 제7조](https://www.law.go.kr/법령/저작권법/제7조)를 참조하세요.
