import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 군사기지 및 군사시설 보호법 -/

namespace KoreanLaw.MilitaryBases

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«군사기지» : LegalTerm .militaryBases :=
  ⟨"군사기지", "제2조제1호", "“군사기지”란 군사시설이 위치한 군부대의 주둔지ㆍ해군기지ㆍ항공작전기지ㆍ방공(防空)기지ㆍ군용전기통신기지, 그 밖에 군사작전을 수행하기 위한 근거지를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«군사시설» : LegalTerm .militaryBases :=
  ⟨"군사시설", "제2조제2호", "“군사시설”이란 전투진지, 군사목적을 위한 장애물, 폭발물 관련 시설, 사격장, 훈련장, 군용전기통신설비, 군사목적을 위한 연구시설 및 시험시설ㆍ시험장, 그 밖에 군사목적에 직접 공용(供用)되는 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«해군기지» : LegalTerm .militaryBases :=
  ⟨"해군기지", "제2조제3호", "“해군기지”란 군의 해상작전의 근거지로서 다음 각 목의 것을 말한다.\n가. 군항 : 해군 주세력의 근거지\n나. 해군작전기지 : 함대별 작전근거지"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«항공작전기지» : LegalTerm .militaryBases :=
  ⟨"항공작전기지", "제2조제4호", "“항공작전기지”란 군의 항공작전의 근거지로서 다음 각 목의 것을 말한다.\n가. 전술항공작전기지 : 군의 전술항공기를 운용할 수 있는 기지\n나. 지원항공작전기지 : 군의 지원항공기를 운용할 수 있는 기지\n다. 헬기전용작전기지 : 군의 회전익항공기(回轉翼航空機)를 운용할 수 있는 기지\n라. 예비항공작전기지 : 전시ㆍ사변 또는 이에 준하는 비상시에 항공작전기지로 활용할 수 있는 비상활주로, 헬기예비작전기지 및 민간비행장"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«군용항공기» : LegalTerm .militaryBases :=
  ⟨"군용항공기", "제2조제5호", "“군용항공기”란 군이 사용하는 비행기ㆍ회전익항공기ㆍ비행선(飛行船)ㆍ활공기(滑空機), 그 밖의 항공기기를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«군사기지 및 군사시설 보호구역» : LegalTerm .militaryBases :=
  ⟨"군사기지 및 군사시설 보호구역", "제2조제6호", "“군사기지 및 군사시설 보호구역”이란 군사기지 및 군사시설을 보호하고 군사작전을 원활히 수행하기 위하여 국방부장관이 제4조 및 제5조에 따라 지정하는 구역으로서 다음 각 목의 것을 말한다.\n가. 통제보호구역 : 군사기지 및 군사시설 보호구역(이하 “보호구역”이라 한다) 중 고도의 군사활동 보장이 요구되는 군사분계선의 인접지역과 중요한 군사기지 및 군사시설의 기능보전이 요구되는 구역\n나. 제한보호구역 : 보호구역 중 군사작전의 원활한 수행을 위하여 필요한 지역과 군사기지 및 군사시설의 보호 또는 지역주민의 안전이 요구되는 구역"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«민간인통제선» : LegalTerm .militaryBases :=
  ⟨"민간인통제선", "제2조제7호", "“민간인통제선”이란 고도의 군사활동 보장이 요구되는 군사분계선의 인접지역에서 군사작전상 민간인의 출입을 통제하기 위하여 국방부장관이 제4조 및 제5조에 따라 지정하는 선을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«비행안전구역» : LegalTerm .militaryBases :=
  ⟨"비행안전구역", "제2조제8호", "“비행안전구역”이란 군용항공기의 이착륙에 있어서의 안전비행을 위하여 국방부장관이 제4조 및 제6조에 따라 지정하는 구역을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«대공방어협조구역» : LegalTerm .militaryBases :=
  ⟨"대공방어협조구역", "제2조제9호", "“대공방어협조구역”이란 대공(對空)방어작전을 보장하기 위하여 국방부장관이 제4조 및 제7조에 따라 지정하는 구역을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«착륙대» : LegalTerm .militaryBases :=
  ⟨"착륙대", "제2조제10호", "“착륙대(着陸帶)”란 활주로와 항공기가 활주로를 이탈하는 경우에 항공기와 탑승자의 피해를 감소시키기 위하여 활주로 주변에 설치하는 안전지대로서 별표 1에 따른 항공작전기지별 제1구역의 지표면을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«기본표면» : LegalTerm .militaryBases :=
  ⟨"기본표면", "제2조제11호", "“기본표면”이란 착륙대의 긴 방향 중심선의 최상부에 접하는 일직선에 중심을 둔 직사각형의 표면(수직투영면이 착륙대와 같은 표면을 말한다)을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«표면높이» : LegalTerm .militaryBases :=
  ⟨"표면높이", "제2조제12호", "“표면높이”란 비행안전구역 안에서의 고도제한 높이로서 별표 1에 따라 산정되는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«최고장애물» : LegalTerm .militaryBases :=
  ⟨"최고장애물", "제2조제13호", "“최고장애물”이란 비행안전구역 안에서 각 구역의 표면높이를 초과하는 자연상태의 가장 높은 장애물로서 활주로를 중심으로 전ㆍ후ㆍ좌ㆍ우 지역별로 구분하여 제14호의 관할부대장이 정하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«관할부대장» : LegalTerm .militaryBases :=
  ⟨"관할부대장", "제2조제14호", "“관할부대장”이란 작전책임지역 안의 군사기지 및 군사시설을 보호ㆍ관리하거나 비행안전 또는 대공방어 등에 관한 사항을 관장하는 대통령령으로 정하는 부대의 장을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«관리부대장» : LegalTerm .militaryBases :=
  ⟨"관리부대장", "제2조제15호", "“관리부대장”이란 관할부대장의 작전책임지역 안에 주둔하고 있으나 지휘계통이 달라 당해 지역의 관할 부대와 독립하여 일정한 범위의 군사기지 및 군사시설을 보호ㆍ관리하거나 비행안전 및 대공방어 등에 관한 사항을 관장하는 대통령령으로 정하는 부대의 장을 말한다."⟩

/-- 제15조제1항. 설치 선언. -/
def «설치».«군사기지 및 군사시설 보호 심의위원회_제15조제1항» : Institution .militaryBases :=
  ⟨"군사기지 및 군사시설 보호 심의위원회", "제15조제1항", .qualified, "다음 각 호의 어느 하나에 해당하는 사항을 심의하기 위하여 국방부장관 소속으로 국방부 군사기지 및 군사시설 보호 심의위원회(이하 “국방부심의위원회”라 한다)를 둔다. 다만, 국방부장관은 필요하다고 인정하는 경우 제2호에 해당하는 사항을 제2항에 따른 합동참모본부 군사기지 및 군사시설 보호 심의위원회로 하여금 심의하게 할 수 있다.\n1. 보호구역등의 지정ㆍ변경 또는 해제에 관한 사항\n2. 제13조에 따른 국방부장관 소관 협의에 관한 사항\n3. 제14조에 따른 국방부장관 소관 협의업무의 위탁에 관한 사항\n4. 제16조제1항 및 제2항에 따른 보호구역등 관리기본계획의 수립 및 변경에 관한 사항\n5. 그 밖에 군사기지 및 군사시설 보호와 관련된 중요한 사항으로서 국방부장관이 심의에 부치는 사항"⟩

/-- 제15조제2항. 설치 선언. -/
def «설치».«군사기지 및 군사시설 보호 심의위원회_제15조제2항» : Institution .militaryBases :=
  ⟨"군사기지 및 군사시설 보호 심의위원회", "제15조제2항", .required, "다음 각 호의 어느 하나에 해당하는 사항을 심의하기 위하여 합참의장 소속으로 합동참모본부 군사기지 및 군사시설 보호 심의위원회(이하 “합참심의위원회”라 한다)를 둔다.\n1. 제4조제1항에 따른 합참의장의 건의사항\n2. 제13조제9항 단서에 따른 심의사항\n3. 제14조제1항 단서에 따른 합참의장의 승인에 관한 사항\n4. 제1항 단서에 따라 국방부장관이 심의에 부치는 사항\n5. 그 밖에 군사기지 및 군사시설의 보호와 관련된 중요한 사항으로서 합참의장이 심의에 부치는 사항"⟩

/-- 제15조제3항. 설치 선언. -/
def «설치».«군사기지 및 군사시설 보호 심의위원회_제15조제3항» : Institution .militaryBases :=
  ⟨"군사기지 및 군사시설 보호 심의위원회", "제15조제3항", .required, "작전책임지역 또는 관리책임지역과 관련된 다음 각 호의 사항을 심의하기 위하여 관할부대장등 소속으로 관할부대 또는 관리부대 군사기지 및 군사시설 보호 심의위원회(이하 “관할부대심의위원회”라 한다)를 둔다.\n1. 제13조에 따른 관할부대장등 소관 협의에 관한 사항\n2. 제14조에 따른 관할부대장등 소관 협의업무의 위탁에 관한 사항\n3. 제16조제3항에 따른 보호구역등 관리계획의 수립에 관한 사항\n4. 그 밖에 군사기지 및 군사시설 보호와 관련된 중요한 사항으로서 관할부대장등이 심의에 부치는 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제16조제1항. 보호구역등 관리기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제9조제1항. 보호구역에서의 금지 또는 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제10조제1항. 비행안전구역에서의 금지 또는 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제1항. 행정기관의 처분에 관한 협의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제13조제2항. 행정기관의 처분에 관한 협의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제3항. 행정기관의 처분에 관한 협의 등 중 ‘10일 이내’. -/
abbrev bound13p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제13조제6항. 행정기관의 처분에 관한 협의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제10항. 행정기관의 처분에 관한 협의 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 군사기지 및 군사시설 보호 심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제2항. 군사기지 및 군사시설 보호 심의위원회 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제15조제4항. 군사기지 및 군사시설 보호 심의위원회 중 ‘2인 이상’. -/
abbrev bound15p4 (people : Nat) : Prop :=
  people ≥ 2

/-- 제15조제4항. 군사기지 및 군사시설 보호 심의위원회 중 ‘9인 이상 11인 이하’. -/
abbrev bound15p4n2 (people : Nat) : Prop :=
  people ≥ 9 ∧ people ≤ 11

/-- 제15조제4항. 군사기지 및 군사시설 보호 심의위원회 중 ‘5인 이상 9인 이하’. -/
abbrev bound15p4n3 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제15조제4항. 군사기지 및 군사시설 보호 심의위원회 중 ‘2인 이하’. -/
abbrev bound15p4n4 (people : Nat) : Prop :=
  people ≤ 2

/-- 제16조제1항. 보호구역등 관리기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 5

/-- 제16조제3항. 보호구역등 관리기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle16p3 (years : Nat) : Prop :=
  years = 5

/-- 제17조제1항. 토지의 매수청구 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제1항. 손실보상 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제20조제2항. 손실보상 중 ‘1년 이내’. -/
abbrev bound20p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제20조제3항. 손실보상 중 ‘90일 이내’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제21조제1항. 이의신청 특례 중 ‘60일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제21조제2항. 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound21p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제24조제1항. 벌칙 중 ‘3년 이상’. -/
abbrev bound24p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제24조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound24p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제24조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount24p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제24조제3항. 벌칙 중 ‘3년이하’. -/
abbrev bound24p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제3항. 벌칙 중 ‘200만원 이상’(원 단위). -/
abbrev amount24p3 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제24조제3항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p3n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제4항. 벌칙 중 ‘3년 이하’. -/
abbrev bound24p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제24조제4항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount24p4 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제24조제5항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제5항. 벌칙 중 ‘2년 이하’. -/
abbrev bound24p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제24조제5항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount24p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제24조제6항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제24조제6항. 벌칙 중 ‘1년 이하’. -/
abbrev bound24p6 (years : Nat) : Prop :=
  years ≤ 1

/-- 제24조제6항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount24p6 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제24조제7항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount24p7 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제25조제1항. 몰수 중 ‘5년 이내’. -/
abbrev bound25p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제25조제1항. 몰수 중 ‘2회 이상’. -/
abbrev bound25p1n2 (times : Nat) : Prop :=
  times ≥ 2

end KoreanLaw.MilitaryBases
