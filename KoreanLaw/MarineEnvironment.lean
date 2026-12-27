import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 해양환경관리법 -/

namespace KoreanLaw.MarineEnvironment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«해양환경» : LegalTerm .marineEnvironment :=
  ⟨"해양환경", "제2조제1호", "“해양환경”이란 「해양환경 보전 및 활용에 관한 법률」 제2조제1호에 따른 해양환경을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해양오염» : LegalTerm .marineEnvironment :=
  ⟨"해양오염", "제2조제2호", "“해양오염”이란 「해양환경 보전 및 활용에 관한 법률」 제2조제3호에 따른 해양오염을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«배출» : LegalTerm .marineEnvironment :=
  ⟨"배출", "제2조제3호", "“배출”이라 함은 오염물질 등을 유출(流出)ㆍ투기(投棄)하거나 오염물질 등이 누출(漏出)ㆍ용출(溶出)되는 것을 말한다. 다만, 해양오염의 감경ㆍ방지 또는 제거를 위한 학술목적의 조사ㆍ연구의 실시로 인한 유출ㆍ투기 또는 누출ㆍ용출을 제외한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«폐기물» : LegalTerm .marineEnvironment :=
  ⟨"폐기물", "제2조제4호", "“폐기물”이라 함은 해양에 배출되는 경우 그 상태로는 쓸 수 없게 되는 물질로서 해양환경에 해로운 결과를 미치거나 미칠 우려가 있는 물질(제5호ㆍ제7호 및 제8호에 해당하는 물질을 제외한다)을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기름» : LegalTerm .marineEnvironment :=
  ⟨"기름", "제2조제5호", "“기름”이라 함은 「석유 및 석유대체연료 사업법」에 따른 원유 및 석유제품(석유가스를 제외한다)과 이들을 함유하고 있는 액체상태의 유성혼합물(이하 “액상유성혼합물”이라 한다) 및 폐유를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«선박평형수» : LegalTerm .marineEnvironment :=
  ⟨"선박평형수", "제2조제6호", "“선박평형수(船舶平衡水)”란 「선박평형수 관리법」 제2조제2호에 따른 선박평형수를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«유해액체물질» : LegalTerm .marineEnvironment :=
  ⟨"유해액체물질", "제2조제7호", "“유해액체물질”이라 함은 해양환경에 해로운 결과를 미치거나 미칠 우려가 있는 액체물질(기름을 제외한다)과 그 물질이 함유된 혼합 액체물질로서 해양수산부령이 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«포장유해물질» : LegalTerm .marineEnvironment :=
  ⟨"포장유해물질", "제2조제8호", "“포장유해물질”이라 함은 포장된 형태로 선박에 의하여 운송되는 유해물질 중 해양에 배출되는 경우 해양환경에 해로운 결과를 미치거나 미칠 우려가 있는 물질로서 해양수산부령이 정하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«유해방오도료» : LegalTerm .marineEnvironment :=
  ⟨"유해방오도료", "제2조제9호", "“유해방오도료(有害防汚塗料)”라 함은 생물체의 부착을 제한ㆍ방지하기 위하여 선박 또는 해양시설 등에 사용하는 도료(이하 “방오도료”라 한다) 중 유기주석 성분 등 생물체의 파괴작용을 하는 성분이 포함된 것으로서 해양수산부령이 정하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«잔류성오염물질» : LegalTerm .marineEnvironment :=
  ⟨"잔류성오염물질", "제2조제10호", "“잔류성오염물질(殘留性汚染物質)”이라 함은 해양에 유입되어 생물체에 농축되는 경우 장기간 지속적으로 급성ㆍ만성의 독성(毒性) 또는 발암성(發癌性)을 야기하는 화학물질로서 해양수산부령으로 정하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«오염물질» : LegalTerm .marineEnvironment :=
  ⟨"오염물질", "제2조제11호", "“오염물질”이라 함은 해양에 유입 또는 해양으로 배출되어 해양환경에 해로운 결과를 미치거나 미칠 우려가 있는 폐기물ㆍ기름ㆍ유해액체물질 및 포장유해물질을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«오존층파괴물질» : LegalTerm .marineEnvironment :=
  ⟨"오존층파괴물질", "제2조제12호", "“오존층파괴물질”이라 함은 「오존층 보호 등을 위한 특정물질의 관리에 관한 법률」 제2조제1호가목에 해당하는 물질을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«대기오염물질» : LegalTerm .marineEnvironment :=
  ⟨"대기오염물질", "제2조제13호", "“대기오염물질”이란 오존층파괴물질, 휘발성유기화합물과 「대기환경보전법」 제2조제1호의 대기오염물질 및 같은 조 제3호의 온실가스 중 이산화탄소를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«배출규제해역» : LegalTerm .marineEnvironment :=
  ⟨"배출규제해역", "제2조제14호", "“배출규제해역”이란 선박운항에 따른 대기오염 및 이로 인한 육상과 해상에 미치는 악영향을 방지하기 위하여 선박으로부터 해양수산부령으로 정하는 대기오염물질의 배출을 특별히 규제하는 조치가 필요한 해역으로서 해양수산부령이 정하는 해역을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«휘발성유기화합물» : LegalTerm .marineEnvironment :=
  ⟨"휘발성유기화합물", "제2조제15호", "“휘발성유기화합물”이라 함은 탄화수소류 중 기름 및 유해액체물질로서 「대기환경보전법」 제2조제10호에 해당하는 물질을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«선박» : LegalTerm .marineEnvironment :=
  ⟨"선박", "제2조제16호", "“선박”이라 함은 수상(水上) 또는 수중(水中)에서 항해용으로 사용하거나 사용될 수 있는 것(선외기를 장착한 것을 포함한다) 및 해양수산부령이 정하는 고정식ㆍ부유식 시추선 및 플랫폼을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«해양시설» : LegalTerm .marineEnvironment :=
  ⟨"해양시설", "제2조제17호", "“해양시설”이라 함은 해역(「항만법」 제2조제1호의 규정에 따른 항만을 포함한다. 이하 같다)의 안 또는 해역과 육지 사이에 연속하여 설치ㆍ배치하거나 투입되는 시설 또는 구조물로서 해양수산부령이 정하는 것을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«선저폐수» : LegalTerm .marineEnvironment :=
  ⟨"선저폐수", "제2조제18호", "“선저폐수(船底廢水)”라 함은 선박의 밑바닥에 고인 액상유성혼합물을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«항만관리청» : LegalTerm .marineEnvironment :=
  ⟨"항만관리청", "제2조제19호", "“항만관리청”이라 함은 「항만법」 제20조의 관리청, 「어촌ㆍ어항법」 제35조의 어항관리청 및 「항만공사법」에 따른 항만공사를 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«해역관리청» : LegalTerm .marineEnvironment :=
  ⟨"해역관리청", "제2조제20호", "“해역관리청”이란 「해양환경 보전 및 활용에 관한 법률」 제2조제8호에 따른 해역관리청을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«선박에너지효율» : LegalTerm .marineEnvironment :=
  ⟨"선박에너지효율", "제2조제21호", "“선박에너지효율”이란 선박이 화물운송과 관련하여 사용한 에너지량을 이산화탄소 발생비율로 나타낸 것을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«선박에너지효율설계지수» : LegalTerm .marineEnvironment :=
  ⟨"선박에너지효율설계지수", "제2조제22호", "“선박에너지효율설계지수”란 선박의 건조 또는 개조 단계에서 사전적으로 계산된 선박의 에너지효율을 나타내는 지표로, 선박이 1톤의 화물을 1해리 운송할 때 배출할 것으로 예상되는 이산화탄소량을 제41조의2제1항에서 해양수산부장관이 정하여 고시하는 방법에 따라 계산한 지표를 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«선박에너지효율지수» : LegalTerm .marineEnvironment :=
  ⟨"선박에너지효율지수", "제2조제23호", "“선박에너지효율지수”란 현존하는 선박의 운항단계에서 사전적으로 계산된 선박의 에너지효율을 나타내는 지표로, 선박이 1톤의 화물을 1해리 운송할 때 배출할 것으로 예상되는 이산화탄소량을 제41조의5제1항에서 해양수산부장관이 정하여 고시하는 방법에 따라 계산한 지표를 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«선박운항탄소집약도지수» : LegalTerm .marineEnvironment :=
  ⟨"선박운항탄소집약도지수", "제2조제24호", "“선박운항탄소집약도지수”란 사후적으로 계산된 선박의 연간 에너지효율을 나타내는 지표로, 선박이 1톤의 화물을 1해리 운송할 때 배출된 이산화탄소량을 제41조의6제1항에서 해양수산부장관이 정하여 고시하는 방법에 따라 매년 계산한 지표를 말한다."⟩

/-- 제62조제1항. 설치 선언. -/
def «설치».«방제대책본부» : Institution .marineEnvironment :=
  ⟨"방제대책본부", "제62조제1항", .optional, "해양경찰청장은 해양오염사고로 인한 긴급방제를 총괄지휘하며, 이를 위하여 해양경찰청장 소속으로 방제대책본부를 설치할 수 있다."⟩

/-- 제96조제1항. 설치 선언. -/
def «설치».«해양환경공단» : Institution .marineEnvironment :=
  ⟨"해양환경공단", "제96조제1항", .required, "해양환경의 보전ㆍ관리ㆍ개선을 위한 사업, 해양오염방제사업, 해양환경ㆍ해양오염 관련 기술개발 및 교육훈련을 위한 사업 등을 행하게 하기 위하여 해양환경공단(이하 “공단”이라 한다)을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제102조제3항. 이사회의 의결. 재적 과반수 출석과 출석 과반수 찬성을 각각 계산한다. -/
abbrev resolution (seats attending approval : Nat) : Prop :=
  0 < seats ∧ approval ≤ attending ∧ attending ≤ seats ∧
    majority attending seats ∧ majority approval attending

/-- 제124조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
공단의 임ㆍ직원, 제112조에 따른 형식승인ㆍ검사ㆍ성능시험ㆍ검정 등과 관련한 업무대행기관의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제24호. ‘선박운항탄소집약도지수’의 정의 중 ‘매년’의 주기. -/
abbrev annual2i24 (years : Nat) : Prop :=
  years = 1

/-- 제13조제2항. 측정ㆍ분석능력인증 중 ‘3년마다’. -/
abbrev cycle13p2 (years : Nat) : Prop :=
  years = 3

/-- 제13조제3항. 측정ㆍ분석능력인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제3항제4호. 환경관리해역의 지정ㆍ관리 중 ‘3년 이상’. -/
abbrev bound15p3i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제16조제1항. 환경관리해역기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle16p1 (years : Nat) : Prop :=
  years = 5

/-- 제19조제2항. 해양환경개선부담금 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제20조제2항. 부담금 및 가산금의 강제징수 중 ‘30일 이상’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제22조제3항. 오염물질의 배출금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 선박 해양오염방지관리인 중 ‘1명 이상’. -/
abbrev bound32p1 (people : Nat) : Prop :=
  people ≥ 1

/-- 제37조제1항. 선박 및 해양시설에서의 오염물질의 수거ㆍ처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제37조제2항. 선박 및 해양시설에서의 오염물질의 수거ㆍ처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제38조의2제2항. 오염물질저장시설의 운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조의3제1항. 시설의 개선명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제38조의3제1항. 시설의 개선명령 등 중 ‘6개월 이내’. -/
abbrev bound38s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조의3제1항제3호. 시설의 개선명령 등 중 ‘2회 이상’. -/
abbrev bound38s3p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제38조의3제1항제7호. 시설의 개선명령 등 중 ‘1년 이내’. -/
abbrev bound38s3p1i7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제38조의3제1항제7호. 시설의 개선명령 등 중 ‘1년 이상’. -/
abbrev bound38s3p1i7n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제41조의2제1항. 선박에너지효율설계지수의 계산 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조의4제4항. 선박연료유 사용량 등 보고 등 중 ‘5년 이상’. -/
abbrev bound41s4p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제41조의5제1항. 선박에너지효율지수의 계산 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조의6제1항. 선박운항탄소집약도지수의 계산 등 중 ‘매년’의 주기. -/
abbrev annual41s6p1 (years : Nat) : Prop :=
  years = 1

/-- 제44조제3항. 연료유의 황함유량 기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제45조제4항. 연료유의 공급 및 확인 등 중 ‘1년 미만’. -/
abbrev bound45p4 (years : Nat) : Prop :=
  years < 1

/-- 제45조제4항제1호. 연료유의 공급 및 확인 등 중 ‘6개월 이내’. -/
abbrev bound45p4i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제45조제6항. 연료유의 공급 및 확인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조. 적용제외 중 각 호의 결합(어느 하나). -/
abbrev anyItem48 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제3항. 부적합 선박에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조제1항. 재검사 중 ‘90일 이내’. -/
abbrev bound60p1 (days : Nat) : Prop :=
  days ≤ 90

/-- 제60조제2항. 재검사 중 ‘60일 이내’. -/
abbrev bound60p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제63조제1항. 오염물질이 배출되는 경우의 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제64조제2항. 오염물질이 배출된 경우의 방제조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제67조제1항. 방제선등의 배치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem67p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제69조의2제2항. 방제분담금 및 가산금의 강제징수 중 ‘30일 이상’. -/
abbrev bound69s2p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제70조제1항. 해양환경관리업 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제71조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem71 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제74조제3항. 해양환경관리업의 승계 등 중 ‘1개월 이내’. -/
abbrev bound74p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제75조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제75조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound75p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제75조제1항제1호. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound75p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제75조제1항제3호. 등록의 취소 등 중 ‘2회 이상’. -/
abbrev bound75p1i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제75조제1항제8호. 등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound75p1i8 (years : Nat) : Prop :=
  years ≤ 1

/-- 제75조제1항제8호. 등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound75p1i8n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제81조. 조사기관의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem81 (item1 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5

/-- 제82조제1항. 조사기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제82조제1항. 조사기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound82p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제82조제1항제3호. 조사기관의 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound82p1i3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제82조제1항제4호. 조사기관의 지정취소 등 중 ‘2회 이상’. -/
abbrev bound82p1i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제99조제1항. 임원 중 ‘5인 이상 9인 이내’. -/
abbrev bound99p1 (people : Nat) : Prop :=
  people ≥ 5 ∧ people ≤ 9

/-- 제101조제1항. 임원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제107조제3항. 예산 및 결산 등 중 ‘3개월 이내’. -/
abbrev bound107p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제110조제9항. 해양오염방지설비 등의 형식승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem110p9 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제110조제9항. 해양오염방지설비 등의 형식승인 등 중 ‘6개월 이내’. -/
abbrev bound110p9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제110조제9항제4호. 해양오염방지설비 등의 형식승인 등 중 ‘2년 이상’. -/
abbrev bound110p9i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제110조의2제4항. 성능인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem110s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제110조의2제4항제3호. 성능인증 중 ‘2년 이상’. -/
abbrev bound110s2p4i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제110조의3제1항. 형식승인 등을 받은 자의 지위 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem110s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제110조의3제2항. 형식승인 등을 받은 자의 지위 승계 중 ‘1개월 이내’. -/
abbrev bound110s3p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제113조제1항. 업무대행 등의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem113p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제114조제3항. 관계 행정기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation114p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제115조제2항. 출입검사ㆍ보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem115p2 (item1 item2 item3 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item6

/-- 제115조제3항. 출입검사ㆍ보고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem115p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제1항. 국고보조 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem119p1 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제119조의2제1항. 신고포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem119s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제120조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem120 (item1 item1s2 item2 item3 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item5 ∨ item6

/-- 제126조. 벌칙 중 ‘5년 이하’. -/
abbrev bound126 (years : Nat) : Prop :=
  years ≤ 5

/-- 제126조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount126 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제127조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem127 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제127조. 벌칙 중 ‘3년 이하’. -/
abbrev bound127 (years : Nat) : Prop :=
  years ≤ 3

/-- 제127조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount127 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제128조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem128 (item1 item2 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 item11 item12 item13 item16s2 item17 item17s2 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item16s2 ∨ item17 ∨ item17s2 ∨ item18

/-- 제128조. 벌칙 중 ‘2년 이하’. -/
abbrev bound128 (years : Nat) : Prop :=
  years ≤ 2

/-- 제128조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount128 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제129조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem129p1 (item1 item3 item4 item5 item6 item6s2 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제129조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound129p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제129조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount129p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제129조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem129p2 (item2 item3 item4 item5 item6 item7 item8 item8s2 item9 item9s2 item10 item11 item13 item13s2 item13s3 item14 item15 item16 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item9s2 ∨ item10 ∨ item11 ∨ item13 ∨ item13s2 ∨ item13s3 ∨ item14 ∨ item15 ∨ item16

/-- 제129조제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound129p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제129조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount129p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제130조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare130 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제132조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount132p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제132조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p2 (item1 item2 item2s2 item2s3 item2s4 item3 item4 item5 item6 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8

/-- 제132조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount132p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제132조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제132조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount132p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제132조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount132p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제132조제4항제6호의10. 과태료 중 ‘5년 이상’. -/
abbrev bound132p4i6s10 (years : Nat) : Prop :=
  years ≥ 5

end KoreanLaw.MarineEnvironment
