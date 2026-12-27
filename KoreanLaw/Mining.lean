import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 광업법 -/

namespace KoreanLaw.Mining

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«광물» : LegalTerm .mining :=
  ⟨"광물", "제3조제1호", "“광물”이란 금광, 은광, 백금광, 동광, 연광(鉛鑛), 아연광, 창연광(蒼鉛鑛), 주석광(朱錫鑛), 안티몬광, 수은광, 철광, 크롬철광, 티탄철광, 유화철광(硫化鐵鑛), 망간광, 니켈광, 코발트광, 텅스텐광, 몰리브덴광, 비소광(砒素鑛), 인광(燐鑛), 붕소광(硼素鑛), 보크사이트, 마그네사이트, 석탄, 흑연, 금강석, 석유(천연피치 및 가연성 천연가스를 포함한다), 운모[견운모(絹雲母) 및 질석(蛭石)을 포함한다], 유황, 석고(石膏), 납석(蠟石), 활석(滑石), 홍주석[홍주석. 규선석(硅線石) 및 남정석(藍晶石)을 포함한다], 형석(螢石), 명반석(明礬石), 중정석(重晶石), 하석(霞石), 규조토(硅藻土), 장석(長石), 불석(沸石), 사문석(蛇紋石), 수정(水晶), 연옥(軟玉), 고령토[도석(陶石), 벤토나이트, 산성백토(酸性白土), 와목점토(蛙目粘土), 목절점토(木節粘土) 및 반토혈암(礬土頁岩)을 포함한다], 석회석[백운석(白雲石) 및 규회석(硅灰石)을 포함한다], 사금(砂金), 규석, 규사, 우라늄광, 리튬광, 카드뮴광, 토륨광, 베릴륨광, 탄탈륨광, 니오비움광, 지르코늄광, 바나듐광 및 희토류광[세륨, 란타늄, 이트륨, 프라세오디뮴, 네오디뮴, 프로메튬, 사마륨, 유로퓸, 가돌리늄, 테르븀, 디스프로슘, 홀뮴, 에르븀, 툴륨, 이터븀, 루테튬, 스칸듐을 함유하는 토석을 말한다] 중 어느 하나에 해당하는 물질을 말하며, 그 물질의 폐광(廢鑛) 또는 광재(鑛滓: 제련하고 난 찌꺼기)로서 토지에 붙어 있는 것은 광물로 본다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«광업» : LegalTerm .mining :=
  ⟨"광업", "제3조제2호", "“광업”이란 광물의 탐사(探査) 및 채굴과 이에 따르는 선광(選鑛)ㆍ제련 또는 그 밖의 사업을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«광업권» : LegalTerm .mining :=
  ⟨"광업권", "제3조제3호", "“광업권”이란 탐사권과 채굴권을 말한다."⟩

/-- 제3조제3호의2. 정의 선언. -/
def «정의».«탐사권» : LegalTerm .mining :=
  ⟨"탐사권", "제3조제3호의2", "“탐사권”이란 등록을 한 일정한 토지의 구역(이하 “광구”라 한다)에서 등록을 한 광물과 이와 같은 광상(鑛床)에 묻혀 있는 다른 광물을 탐사하는 권리를 말한다."⟩

/-- 제3조제3호의3. 정의 선언. -/
def «정의».«채굴권» : LegalTerm .mining :=
  ⟨"채굴권", "제3조제3호의3", "“채굴권”이란 광구에서 등록을 한 광물과 이와 같은 광상에 묻혀 있는 다른 광물을 채굴하고 취득하는 권리를 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«조광권» : LegalTerm .mining :=
  ⟨"조광권", "제3조제4호", "“조광권”(租鑛權)이란 설정행위에 의하여 타인의 광구에서 채굴권의 목적이 되어 있는 광물을 채굴하고 취득하는 권리를 말한다."⟩

/-- 제86조의2제1항. 설치 선언. -/
def «설치».«국가광물정보센터» : Institution .mining :=
  ⟨"국가광물정보센터", "제86조의2제1항", .optional, "산업통상부장관은 중요 광물자원의 탐사 시 확보된 암추(岩錐) 등 지질ㆍ광물 정보를 수집ㆍ보관ㆍ관리하고 이를 분석ㆍ가공하여 정보이용자에게 관련 정보를 제공하기 위하여 국가광물정보센터를 설치ㆍ운영할 수 있다."⟩

/-- 제92조제1항. 설치 선언. -/
def «설치».«광업조정위원회» : Institution .mining :=
  ⟨"광업조정위원회", "제92조제1항", .required, "제90조에 따른 이의신청을 의결하기 위하여 산업통상부에 광업조정위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제103조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제101조 또는 제102조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조. 행위의 효력의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem7 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제10조의2제1항. 외국인의 권리능력 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 단위구역의 예외 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제16조. 소멸 광구의 출원 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조. 소멸 광구의 출원 제한 중 ‘1년 이내’. -/
abbrev bound16 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항. 공동광업출원인 중 ‘2명 이상’. -/
abbrev bound17p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제19조. 출원의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem19 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 광구의 증감ㆍ분할 또는 합병 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제28조제1항. 광업권설정 중 ‘60일 이내’. -/
abbrev bound28p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제35조제1항. 광업권의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제35조제2항. 광업권의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제35조제2항제6호. 광업권의 취소 중 ‘1년 이상’. -/
abbrev bound35p2i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제35조제3항. 광업권의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조. 등록의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제40조제1항. 탐사계획의 신고 중 ‘1년 이내’. -/
abbrev bound40p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제41조제1항. 탐사실적의 인정 및 채굴권설정의 출원 등 중 ‘3년 이내’. -/
abbrev bound41p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조제2항. 채굴계획의 인가 중 ‘3년 이내’. -/
abbrev bound42p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제42조제2항. 채굴계획의 인가 중 ‘11년 이내’. -/
abbrev bound42p2n2 (years : Nat) : Prop :=
  years ≤ 11

/-- 제42조제2항. 채굴계획의 인가 중 ‘7년 이내’. -/
abbrev bound42p2n3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제42조의2제2항. 채굴의 시작, 중단 및 재개 중 ‘1년 이상’. -/
abbrev bound42s2p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제44조제1항. 채굴의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조. 조광권자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조제2항. 설정인가 등 중 ‘60일 이내’. -/
abbrev bound52p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제56조제1항. 조광권의 소멸 중 ‘3개월 이상’. -/
abbrev bound56p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제57조. 조광권의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제57조제6호. 조광권의 취소 중 ‘1년 이상’. -/
abbrev bound57i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제59조. 등록의 효력 중 각 호의 결합(어느 하나). -/
abbrev anyItem59 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제70조. 토지 사용의 목적 중 각 호의 결합(어느 하나). -/
abbrev anyItem70 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제71조. 토지 수용의 목적 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제86조의3제1항. 광업인의 날 중 ‘매년’의 주기. -/
abbrev annual86s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제99조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem99 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조. 벌칙 중 ‘5년 이하’. -/
abbrev bound100 (years : Nat) : Prop :=
  years ≤ 5

/-- 제100조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount100 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제101조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제101조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound101p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제101조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount101p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제101조제2항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount101p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제102조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem102 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제102조. 벌칙 중 ‘1년 이하’. -/
abbrev bound102 (years : Nat) : Prop :=
  years ≤ 1

/-- 제102조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount102 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제103조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare103 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제104조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount104p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제104조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조제2항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount104p2 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제104조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제104조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount104p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.Mining
