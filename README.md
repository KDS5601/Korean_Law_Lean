# Korean Law in Lean

대한민국 법령을 Lean 4로 형식화해 조문 간의 모순을 찾고, 누구나 법을 더 쉽게 이해하고 활용할 수 있도록 돕습니다.

현재는 **조문을 옮기는 단계**입니다. 법령 사이의 충돌을 판정하거나 우선 적용할 조문을 선택하지 않습니다.

## 조문 읽기

`KoreanLaw/Source`에는 국가법령정보센터의 시행본을 조·항·호·목 단위로 수록합니다.
각 법령의 **Lean 정의** 파일에는 조문에 명시된 조건, 예외, 수치 등을 논리식이나 자료형으로 옮깁니다.
예를 들어 민법 제4조의 성년 기준은 만 나이 `age`에 대해 다음과 같이 씁니다.

```lean
abbrev ageOfMajority (age : Nat) := 19 ≤ age
```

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

### 추가 법률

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

총 17개 법령의 본문 4,458개 조문(삭제 표시 139개 포함)과 헌법 전문, 부칙 260건을 수록했습니다. 이 중 본문 434개 조문에 별도 Lean 정의가 있습니다.

## 실행

[Lean 설치](https://lean-lang.org/install/) 후 저장소에서 실행합니다. Lean 버전은 [lean-toolchain](lean-toolchain)에 고정돼 있습니다.

```sh
lake build
lake test
lake exe law 헌법 49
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
- 평창 특별법 부칙에 이미지로 실린 표 두 개는 각 행을 읽어 당시의 법령명과 문구대로 옮겼습니다.
- 현행 법률에도 유효기간이 지난 조문이 남아 있을 수 있습니다. 예를 들어 [평창 특별법](https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=265869&efYd=20241022) 제정 부칙 제2조는 제5조 등 일부 조문의 유효기간을 2019년 3월 31일까지로 정했습니다.
- [변환 스크립트](scripts/import_laws.py)는 시행본 번호와 시행일을 고정합니다. 원문 대조에는 Python 3.10 이상과 `beautifulsoup4`, `lxml`이 필요합니다. `python scripts/import_laws.py --check`로 다시 대조할 수 있습니다.
- `lake test`는 자료의 구조와 조문 번호를 검사합니다. 형식화의 법적 타당성, 개별 조문의 유효기간, 경과규정 적용은 원문을 확인하세요.
- 직접 작성한 코드에는 [Apache License 2.0](LICENSE)을 적용합니다. 인용한 법령 원문은 [저작권법 제7조](https://www.law.go.kr/법령/저작권법/제7조)를 참조하세요.
