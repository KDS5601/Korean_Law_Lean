# Korean Law in Lean

대한민국 법령을 Lean 4로 형식화해 조문 간의 모순을 찾고, 누구나 법을 더 쉽게 이해하고 활용할 수 있도록 돕습니다.

현재는 **조문을 옮기는 단계**입니다. 법령 사이의 충돌을 판정하거나 우선 적용할 조문을 선택하지 않습니다.

## 열람 페이지

저장소에서 [Lean 4](https://lean-lang.org/install/)와 Python 3.10 이상으로 다음 명령을 실행합니다.

```sh
python scripts/build_site.py
```

생성된 `dist/index.html`을 브라우저에서 여세요. 원문, 부칙, Lean 코드와 검색 기능을 한 파일에 담아 오프라인에서도 읽을 수 있습니다. 외부 출처 링크를 열 때는 인터넷이 필요합니다.

- **조문 열람**에서 법령을 선택하고 조 번호를 누르면 원하는 조로 이동합니다. `/` 키로 전체 검색을 열고 `민법 제119조`, `무죄로 추정`, `ageOfMajority`처럼 검색할 수 있습니다.
- **개별 정의**에는 해당 조문에서 직접 옮긴 Lean 코드가 표시됩니다. 공통 정의와 자료형은 연결된 모듈에서 확인하세요. 개별 정의를 작성하지 않은 조문에는 **구조 조회** 예제가 표시됩니다.
- **검토할 문장**에는 Lean이 조건·단서를 분리하지 못했거나 여러 문장을 하나의 효과로 남긴 경우만 표시합니다. ‘정당한 사유’ 같은 표현, 준용·위임 문구, 개별 정의의 유무는 검토 사유에서 제외합니다. 법령과 사유를 선택하고 결과를 누르면 해당 원문으로 이동합니다.
- **개별 정의 없는 조문**에는 삭제 표시를 제외하고 아직 별도 정의를 작성하지 않은 조문을 모았습니다.

[페이지 생성기](scripts/build_site.py)는 [Lean이 출력한 조문 자료](scripts/Export.lean)와 각 모듈의 조 번호 주석을 연결합니다. [Lean의 문장 구조 분리 규칙](KoreanLaw/Translation.lean)이 효과에 남은 연결 표현과 문장 경계를 찾아 검토 사유를 표시합니다. 이 방식에는 누락이나 오분류가 있을 수 있습니다. 사유가 겹쳐도 번호 없는 본문 또는 한 항을 한 번만 셉니다. 호와 목은 해당 본문이나 항에 속합니다.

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
한 조의 모든 항과 예외를 형식화했다는 뜻은 아닙니다.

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

국적과 국가기관, 지방자치, 공무원, 청원, 정보공개와 개인정보 보호, 행정절차와 행정쟁송, 민사집행과 비송사건, 법원 조직, 국세와 지방세 등 각 분야에서 공통 기준이 되는 법률을 모았습니다. 이 분류는 열람을 위한 것이며 개별 사건에서의 우선순위를 정하지 않습니다.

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

총 **37개 법령**의 본문 6,830개 조문(삭제 표시 307개 포함)과 헌법 전문, 부칙 806건을 수록했습니다. 삭제 표시가 없는 6,523개 조문 중 727개에 개별 Lean 정의가 있습니다.

## 실행

[Lean 설치](https://lean-lang.org/install/) 후 저장소에서 실행합니다. Lean 버전은 [lean-toolchain](lean-toolchain)에 고정돼 있습니다.

```sh
lake build
lake test
lake exe law 헌법 49
lake exe law 국세기본법 27
lake exe law 형사소송법 제275조의2
lake exe law "1인 창조기업 육성에 관한 법률" 2
lake exe law 검색 "무죄로 추정"
```

```lean
import KoreanLaw
open KoreanLaw

#eval (article? .civil 4).map (·.text)
#check Constitution.ordinary
```

## 출처와 한계

- [국가법령정보센터](https://www.law.go.kr/) 본문에서 줄바꿈과 공백을 정리하고 조 번호, 개정 주석, 삭제 표시를 유지합니다. 헌법 전문과 부칙은 별도 텍스트로 둡니다.
- 정부조직법과 평창 특별법 부칙에 이미지로 실린 표는 각각 17개와 2개로, 각 행을 읽어 당시의 법령명과 문구대로 옮겼습니다. 국세기본법과 지방세기본법의 산식 5개에는 원문 이미지의 LaTeX 대체 텍스트와 변수 설명을 사용했습니다. Lean 산식은 반올림 전 값을 유리수로 표현합니다.
- 현행 법률에도 유효기간이 지난 조문이 남아 있을 수 있습니다. 예를 들어 [평창 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265869&efYd=20241022) 제정 부칙 제2조는 제5조 등 일부 조문의 유효기간을 2019년 3월 31일까지로 정했습니다.
- [변환 스크립트](scripts/import_laws.py)는 시행본 번호와 시행일을 고정합니다. 원문 대조에는 Python 3.10 이상과 `beautifulsoup4`, `lxml`이 필요합니다. `python scripts/import_laws.py --check`로 다시 대조할 수 있습니다.
- `lake test`는 자료의 구조와 조문 번호, 예시 문장의 검토 대상 분류를 검사합니다. 형식화의 법적 타당성, 개별 조문의 유효기간, 경과규정 적용은 원문을 확인하세요.
- 직접 작성한 코드에는 [Apache License 2.0](LICENSE)을 적용합니다. 인용한 법령 원문은 [저작권법 제7조](https://www.law.go.kr/법령/저작권법/제7조)를 참조하세요.
