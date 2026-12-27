import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 대기환경보전법 -/

namespace KoreanLaw.CleanAir

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«대기오염물질» : LegalTerm .cleanAir :=
  ⟨"대기오염물질", "제2조제1호", "“대기오염물질”이란 대기 중에 존재하는 물질 중 제7조에 따른 심사ㆍ평가 결과 대기오염의 원인으로 인정된 가스ㆍ입자상물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«유해성대기감시물질» : LegalTerm .cleanAir :=
  ⟨"유해성대기감시물질", "제2조제1호의2", "“유해성대기감시물질”이란 대기오염물질 중 제7조에 따른 심사ㆍ평가 결과 사람의 건강이나 동식물의 생육(生育)에 위해를 끼칠 수 있어 지속적인 측정이나 감시ㆍ관찰 등이 필요하다고 인정된 물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기후ㆍ생태계 변화유발물질» : LegalTerm .cleanAir :=
  ⟨"기후ㆍ생태계 변화유발물질", "제2조제2호", "“기후ㆍ생태계 변화유발물질”이란 지구 온난화 등으로 생태계의 변화를 가져올 수 있는 기체상물질(氣體狀物質)로서 온실가스와 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«온실가스» : LegalTerm .cleanAir :=
  ⟨"온실가스", "제2조제3호", "“온실가스”란 적외선 복사열을 흡수하거나 다시 방출하여 온실효과를 유발하는 대기 중의 가스상태 물질로서 이산화탄소, 메탄, 아산화질소, 수소불화탄소, 과불화탄소, 육불화황을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«가스» : LegalTerm .cleanAir :=
  ⟨"가스", "제2조제4호", "“가스”란 물질이 연소ㆍ합성ㆍ분해될 때에 발생하거나 물리적 성질로 인하여 발생하는 기체상물질을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«입자상물질» : LegalTerm .cleanAir :=
  ⟨"입자상물질", "제2조제5호", "“입자상물질(粒子狀物質)”이란 물질이 파쇄ㆍ선별ㆍ퇴적ㆍ이적(移積)될 때, 그 밖에 기계적으로 처리되거나 연소ㆍ합성ㆍ분해될 때에 발생하는 고체상(固體狀) 또는 액체상(液體狀)의 미세한 물질을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«먼지» : LegalTerm .cleanAir :=
  ⟨"먼지", "제2조제6호", "“먼지”란 대기 중에 떠다니거나 흩날려 내려오는 입자상물질을 말한다. 이 경우 먼지는 여과성(濾過性) 먼지와 응축성(凝縮性) 먼지를 포함한다."⟩

/-- 제2조제6호의2. 정의 선언. -/
def «정의».«여과성 먼지» : LegalTerm .cleanAir :=
  ⟨"여과성 먼지", "제2조제6호의2", "“여과성 먼지”란 대기오염물질배출시설에서 고체 또는 액체 상태로 배출되는 먼지를 말한다."⟩

/-- 제2조제6호의3. 정의 선언. -/
def «정의».«응축성 먼지» : LegalTerm .cleanAir :=
  ⟨"응축성 먼지", "제2조제6호의3", "“응축성 먼지”란 대기오염물질배출시설에서 기체 상태로 배출된 이후 대기 중에서 고체 또는 액체 상태로 즉시 응축되는 먼지를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«매연» : LegalTerm .cleanAir :=
  ⟨"매연", "제2조제7호", "“매연”이란 연소할 때에 생기는 유리(遊離) 탄소가 주가 되는 미세한 입자상물질을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«검댕» : LegalTerm .cleanAir :=
  ⟨"검댕", "제2조제8호", "“검댕”이란 연소할 때에 생기는 유리(遊離) 탄소가 응결하여 입자의 지름이 1미크론 이상이 되는 입자상물질을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«특정대기유해물질» : LegalTerm .cleanAir :=
  ⟨"특정대기유해물질", "제2조제9호", "“특정대기유해물질”이란 유해성대기감시물질 중 제7조에 따른 심사ㆍ평가 결과 저농도에서도 장기적인 섭취나 노출에 의하여 사람의 건강이나 동식물의 생육에 직접 또는 간접으로 위해를 끼칠 수 있어 대기 배출에 대한 관리가 필요하다고 인정된 물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«휘발성유기화합물» : LegalTerm .cleanAir :=
  ⟨"휘발성유기화합물", "제2조제10호", "“휘발성유기화합물”이란 탄화수소류 중 석유화학제품, 유기용제, 그 밖의 물질로서 기후에너지환경부장관이 관계 중앙행정기관의 장과 협의하여 고시하는 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«대기오염물질배출시설» : LegalTerm .cleanAir :=
  ⟨"대기오염물질배출시설", "제2조제11호", "“대기오염물질배출시설”이란 대기오염물질을 대기에 배출하는 시설물, 기계, 기구, 그 밖의 물체로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«대기오염방지시설» : LegalTerm .cleanAir :=
  ⟨"대기오염방지시설", "제2조제12호", "“대기오염방지시설”이란 대기오염물질배출시설로부터 나오는 대기오염물질을 연소조절에 의한 방법 등으로 없애거나 줄이는 시설로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .cleanAir :=
  ⟨"자동차", "제2조제13호", "“자동차”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「자동차관리법」 제2조제1호에 규정된 자동차 중 기후에너지환경부령으로 정하는 것\n나. 「건설기계관리법」 제2조제1항제1호에 따른 건설기계 중 주행특성이 가목에 따른 것과 유사한 것으로서 기후에너지환경부령으로 정하는 것"⟩

/-- 제2조제13호의2. 정의 선언. -/
def «정의».«원동기» : LegalTerm .cleanAir :=
  ⟨"원동기", "제2조제13호의2", "“원동기”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「건설기계관리법」 제2조제1항제1호에 따른 건설기계 중 제13호나목 외의 건설기계로서 기후에너지환경부령으로 정하는 건설기계(이하 “건설기계”라 한다)에 사용되는 동력을 발생시키는 장치\n나. 농림용 또는 해상용으로 사용되는 기계로서 기후에너지환경부령으로 정하는 기계에 사용되는 동력을 발생시키는 장치\n다. 「철도산업발전기본법」 제3조제4호에 따른 철도차량 중 동력차에 사용되는 동력을 발생시키는 장치"⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«선박» : LegalTerm .cleanAir :=
  ⟨"선박", "제2조제14호", "“선박”이란 「해양환경관리법」 제2조제16호에 따른 선박을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«첨가제» : LegalTerm .cleanAir :=
  ⟨"첨가제", "제2조제15호", "“첨가제”란 자동차의 성능을 향상시키거나 배출가스를 줄이기 위하여 자동차의 연료에 첨가하는 탄소와 수소만으로 구성된 물질을 제외한 화학물질로서 다음 각 목의 요건을 모두 충족하는 것을 말한다.\n가. 자동차의 연료에 부피 기준(액체첨가제의 경우만 해당한다) 또는 무게 기준(고체첨가제의 경우만 해당한다)으로 1퍼센트 미만의 비율로 첨가하는 물질. 다만, 「석유 및 석유대체연료 사업법」 제2조제7호 및 제8호에 따른 석유정제업자 및 석유수출입업자가 자동차연료인 석유제품을 제조하거나 품질을 보정(補正)하는 과정에 첨가하는 물질의 경우에는 그 첨가비율의 제한을 받지 아니한다.\n나. 「석유 및 석유대체연료 사업법」 제2조제10호에 따른 가짜석유제품 또는 같은 조 제11호에 따른 석유대체연료에 해당하지 아니하는 물질"⟩

/-- 제2조제15호의2. 정의 선언. -/
def «정의».«촉매제» : LegalTerm .cleanAir :=
  ⟨"촉매제", "제2조제15호의2", "“촉매제”란 배출가스를 줄이는 효과를 높이기 위하여 배출가스저감장치에 사용되는 화학물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«저공해자동차» : LegalTerm .cleanAir :=
  ⟨"저공해자동차", "제2조제16호", "“저공해자동차”란 다음 각 목의 자동차로서 대통령령으로 정하는 것을 말한다.\n가. 대기오염물질의 배출이 없는 자동차\n나. 제46조제1항에 따른 제작차의 배출허용기준보다 오염물질을 적게 배출하는 자동차"⟩

/-- 제2조제16호의2. 정의 선언. -/
def «정의».«저공해건설기계» : LegalTerm .cleanAir :=
  ⟨"저공해건설기계", "제2조제16호의2", "“저공해건설기계”란 다음 각 목의 건설기계로서 대통령령으로 정하는 것을 말한다.\n가. 대기오염물질의 배출이 없는 건설기계\n나. 제46조제1항에 따른 제작차의 배출허용기준보다 오염물질을 적게 배출하는 건설기계"⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«배출가스저감장치» : LegalTerm .cleanAir :=
  ⟨"배출가스저감장치", "제2조제17호", "“배출가스저감장치”란 자동차 또는 건설기계에서 배출되는 대기오염물질을 줄이기 위하여 자동차 또는 건설기계에 부착 또는 교체하는 장치로서 기후에너지환경부령으로 정하는 저감효율에 적합한 장치를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«저공해엔진» : LegalTerm .cleanAir :=
  ⟨"저공해엔진", "제2조제18호", "“저공해엔진”이란 자동차 또는 건설기계에서 배출되는 대기오염물질을 줄이기 위한 엔진(엔진 개조에 사용하는 부품을 포함한다)으로서 기후에너지환경부령으로 정하는 배출허용기준에 맞는 엔진을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«공회전제한장치» : LegalTerm .cleanAir :=
  ⟨"공회전제한장치", "제2조제19호", "“공회전제한장치”란 자동차에서 배출되는 대기오염물질을 줄이고 연료를 절약하기 위하여 자동차에 부착하는 장치로서 기후에너지환경부령으로 정하는 기준에 적합한 장치를 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«온실가스 배출량» : LegalTerm .cleanAir :=
  ⟨"온실가스 배출량", "제2조제20호", "“온실가스 배출량”이란 자동차에서 단위 주행거리당 배출되는 이산화탄소(CO₂) 배출량(g/㎞)을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«온실가스 평균배출량» : LegalTerm .cleanAir :=
  ⟨"온실가스 평균배출량", "제2조제21호", "“온실가스 평균배출량”이란 자동차제작자가 판매한 자동차 중 기후에너지환경부령으로 정하는 자동차의 온실가스 배출량의 합계를 해당 자동차 총 대수로 나누어 산출한 평균값(g/㎞)을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«장거리이동대기오염물질» : LegalTerm .cleanAir :=
  ⟨"장거리이동대기오염물질", "제2조제22호", "“장거리이동대기오염물질”이란 황사, 먼지 등 발생 후 장거리 이동을 통하여 국가 간에 영향을 미치는 대기오염물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«냉매» : LegalTerm .cleanAir :=
  ⟨"냉매", "제2조제23호", "“냉매(冷媒)”란 기후ㆍ생태계 변화유발물질 중 열전달을 통한 냉난방, 냉동ㆍ냉장 등의 효과를 목적으로 사용되는 물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제78조제1항. 설치 선언. -/
def «설치».«한국자동차환경협회» : Institution .cleanAir :=
  ⟨"한국자동차환경협회", "제78조제1항", .optional, "자동차와 건설기계의 배출가스로 인하여 인체 및 환경에 발생하는 위해를 줄이기 위하여 제80조의 업무를 수행하기 위한 한국자동차환경협회를 설립할 수 있다."⟩

/-- 제80조의2제1항. 설치 선언. -/
def «설치».«굴뚝자동측정기기협회» : Institution .cleanAir :=
  ⟨"굴뚝자동측정기기협회", "제80조의2제1항", .optional, "굴뚝에서 배출되는 대기오염물질을 측정하는 측정기기(이하 이 조에서 “굴뚝자동측정기기”라 한다)에 관한 기술개발 및 관련 산업의 육성 등을 위한 다음 각 호의 사업을 수행하기 위하여 굴뚝자동측정기기협회를 설립할 수 있다.\n1. 굴뚝자동측정기기 관련 기술개발 및 보급\n2. 굴뚝자동측정기기 관련 교육 및 교육교재 개발ㆍ보급\n3. 굴뚝자동측정기기를 운영ㆍ관리하는 자에 대한 교육 및 기술 지원\n4. 기후에너지환경부장관 또는 지방자치단체의 장이 위탁하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제38조의2제11항. 과징금 처분 뒤 2년 경과 전 다시 조업정지 대상이 된 경우 과징금 대체 금지. -/
abbrev substitutionBar (priorPenalty beforeTwoYears subjectToSuspension : Prop) : Prop :=
  priorPenalty ∧ beforeTwoYears ∧ subjectToSuspension

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조의3제4항. 국가 대기질통합관리센터의 지정ㆍ위임 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조의3제4항. 국가 대기질통합관리센터의 지정ㆍ위임 등 중 ‘6개월 이내’. -/
abbrev bound7s3p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제11조제1항. 대기환경개선 종합계획의 수립 등 중 ‘10년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 10

/-- 제11조제2항. 대기환경개선 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item3s7 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item3s3 ∧ item3s4 ∧ item3s5 ∧ item3s6 ∧ item3s7 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제17조제3항. 대기오염물질의 배출원 및 배출량 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조제2항. 방지시설의 설치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제3항. 권리와 의무의 승계 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조의2제2항. 측정기기 관리대행업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조의3제1항. 측정기기 관리대행업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32s3p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제32조의3제1항. 측정기기 관리대행업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound32s3p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제32조의3제1항제2호. 측정기기 관리대행업의 등록취소 등 중 ‘2년 이내’. -/
abbrev bound32s3p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제32조의3제1항제2호. 측정기기 관리대행업의 등록취소 등 중 ‘2년 이상’. -/
abbrev bound32s3p1i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제32조의3제1항제4호. 측정기기 관리대행업의 등록취소 등 중 ‘2개월 이내’. -/
abbrev bound32s3p1i4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제35조제1항. 배출부과금의 부과ㆍ징수 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2제1항. 배출부과금의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의2제2항. 배출부과금의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조의2제3항. 배출부과금의 감면 등 중 ‘3천원 미만’(원 단위). -/
abbrev amount35s2p3 (won : Nat) : Prop :=
  won < 3000

/-- 제35조의4제1항. 배출부과금의 징수유예ㆍ분할납부 및 징수절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제35조의4제2항. 배출부과금의 징수유예ㆍ분할납부 및 징수절차 중 ‘2배 이상’. -/
abbrev bound35s4p2 (multiple : Nat) : Prop :=
  multiple ≥ 2

/-- 제35조의4제4항. 배출부과금의 징수유예ㆍ분할납부 및 징수절차 중 각 호의 결합(어느 하나). -/
abbrev anyItem35s4p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item13s2 item14 item15 item16 item17 item18 item19 item20 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item13s2 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18 ∨ item19 ∨ item20

/-- 제36조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound36p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조제1항제19호. 허가의 취소 등 중 ‘5년 이내’. -/
abbrev bound36p1i19 (years : Nat) : Prop :=
  years ≤ 5

/-- 제37조제1항. 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제37조제2항. 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제2항제2호. 과징금 처분 중 ‘30일 이상’. -/
abbrev bound37p2i2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제38조의2제3항. 비산배출시설의 설치신고 등 중 ‘10일 이내’. -/
abbrev bound38s2p3 (days : Nat) : Prop :=
  days ≤ 10

/-- 제38조의2제9항. 비산배출시설의 설치신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의2제9항. 비산배출시설의 설치신고 등 중 ‘6개월 이내’. -/
abbrev bound38s2p9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조제4항. 환경기술인 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation40p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제43조제5항. 비산먼지의 규제 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제5항. 비산먼지의 규제 중 ‘6개월 이내’. -/
abbrev bound43p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조제1항. 휘발성유기화합물의 규제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제3항. 휘발성유기화합물의 규제 중 ‘7일 이내’. -/
abbrev bound44p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제44조제10항. 휘발성유기화합물의 규제 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제10항. 휘발성유기화합물의 규제 중 ‘6개월 이내’. -/
abbrev bound44p10 (months : Nat) : Prop :=
  months ≤ 6

/-- 제44조의2제2항. 도료의 휘발성유기화합물함유기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 기존 휘발성유기화합물 배출시설에 대한 규제 중 ‘3개월 이내’. -/
abbrev bound45p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조제1항. 기존 휘발성유기화합물 배출시설에 대한 규제 중 ‘2년 이내’. -/
abbrev bound45p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조제2항. 기존 휘발성유기화합물 배출시설에 대한 규제 중 ‘3개월 이내’. -/
abbrev bound45p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제45조제2항. 기존 휘발성유기화합물 배출시설에 대한 규제 중 ‘2년 이내’. -/
abbrev bound45p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제46조의2제1항. 제작차배출허용기준 관련 연구ㆍ개발 등에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제47조제1항. 기술개발 등에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem47p1 (item1 item1s2 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3

/-- 제48조의3. 인증시험대행기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제48조의3. 인증시험대행기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound48s3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제48조의4제1항. 과징금 처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount48s4p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제50조의2제2항. 자동차의 평균 배출량 등 중 ‘매년’의 주기. -/
abbrev annual50s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제50조의3제3항. 평균 배출허용기준을 초과한 자동차제작자에 대한 상환명령 등 중 ‘2개월 이내’. -/
abbrev bound50s3p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제51조제3항. 결함확인검사 및 결함의 시정 중 ‘매년’의 주기. -/
abbrev annual51p3 (years : Nat) : Prop :=
  years = 1

/-- 제53조제2항. 부품의 결함 보고 및 시정 중 ‘매년’의 주기. -/
abbrev annual53p2 (years : Nat) : Prop :=
  years = 1

/-- 제55조. 인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조제1항. 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조제1항. 저공해자동차의 운행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조제3항. 저공해자동차의 운행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p3 (item1 item1s2 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제58조제17항. 저공해자동차의 운행 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58p17 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제58조의2제1항. 저공해자동차의 보급 중 ‘매년’의 주기. -/
abbrev annual58s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제58조의2제4항. 저공해자동차의 보급 중 ‘매년’의 주기. -/
abbrev annual58s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제58조의4제4항. 저공해자동차 보급 기여금 중 ‘30일 이상’. -/
abbrev bound58s4p4 (days : Nat) : Prop :=
  days ≥ 30

/-- 제58조의7제1항. 저공해자동차의 구매ㆍ임차 실적 중 ‘2개월 이내’. -/
abbrev bound58s7p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제58조의8. 저공해자동차의 구매ㆍ임차 촉진을 위한 협조요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58s8 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제58조의13제3항. 수소연료공급시설 배치계획의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58s13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제58조의14제2항. 수소연료공급시설 설치계획의 승인 중 각 호의 결합(모두). -/
abbrev allItems58s14p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제60조의2제1항. 배출가스저감장치 등의 관리 중 ‘15일 이내’. -/
abbrev bound60s2p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제60조의6. 저감장치 등 인증시험대행기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem60s6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제60조의6. 저감장치 등 인증시험대행기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound60s6 (months : Nat) : Prop :=
  months ≤ 6

/-- 제62조의4제1항. 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem62s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조의4제1항. 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound62s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제63조제2항. 운행차의 배출가스 정밀검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제4항. 운행차의 배출가스 정밀검사 중 ‘2회 이상’. -/
abbrev bound63p4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제68조제4항. 배출가스 전문정비사업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제69조제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제69조제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound69p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제69조제1항제2호. 등록의 취소 등 중 ‘2개월 이내’. -/
abbrev bound69p1i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제69조의2. 결격 사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem69s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제70조의2제1항. 자동차의 운행정지 중 ‘10일 이내’. -/
abbrev bound70s2p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제74조제6항. 자동차연료ㆍ첨가제 또는 촉매제의 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제74조의3. 검사대행기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74s3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제74조의3. 검사대행기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound74s3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제76조의3제2항. 자동차 온실가스 배출량의 보고 중 ‘30일 이내’. -/
abbrev bound76s3p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제76조의3제3항. 자동차 온실가스 배출량의 보고 중 ‘1년 이내’. -/
abbrev bound76s3p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제76조의9제2항. 냉매의 관리기준 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76s9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제76조의11제5항. 냉매회수업의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s11p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제76조의13제1항. 냉매회수업 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76s13p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제76조의13제1항. 냉매회수업 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound76s13p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제76조의13제1항제2호. 냉매회수업 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound76s13p1i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제76조의13제1항제2호. 냉매회수업 등록의 취소 등 중 ‘2년 이상’. -/
abbrev bound76s13p1i2n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제76조의13제1항제5호. 냉매회수업 등록의 취소 등 중 ‘2개월 이내’. -/
abbrev bound76s13p1i5 (months : Nat) : Prop :=
  months ≤ 2

/-- 제77조의3제3항. 자전거 이용 우수 기관 지원 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조. 회원 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제82조제4항. 보고와 검사 등 중 ‘매년’의 주기. -/
abbrev annual82p4 (years : Nat) : Prop :=
  years = 1

/-- 제83조. 관계 기관의 협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation83 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제85조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem85 (item1 item1s2 item2 item3 item4 item4s2 item5 item6 item6s2 item6s3 item7 item8 item8s2 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9

/-- 제86조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem86 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제89조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem89 (item1 item2 item3 item4 item5 item5s2 item6 item6s2 item7 item7s2 item7s3 item8 item8s2 item8s3 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제89조. 벌칙 중 ‘7년 이하’. -/
abbrev bound89 (years : Nat) : Prop :=
  years ≤ 7

/-- 제89조. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount89 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제90조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem90 (item1 item2 item3 item4 item4s2 item4s3 item4s4 item5 item6 item6s2 item7 item8 item10 item11 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8 ∨ item10 ∨ item11

/-- 제90조. 벌칙 중 ‘5년 이하’. -/
abbrev bound90 (years : Nat) : Prop :=
  years ≤ 5

/-- 제90조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount90 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제90조의2. 벌칙 중 ‘3년 이하’. -/
abbrev bound90s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제90조의2. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount90s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제91조. 벌칙 중 ‘1년 이하’. -/
abbrev bound91 (years : Nat) : Prop :=
  years ≤ 1

/-- 제91조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount91 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제91조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조의2. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount91s2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제92조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem92 (item1 item2 item3 item3s2 item4 item4s2 item5 item6 item7 item8 item9 item9s2 item10 item10s2 item11 item11s2 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item10s2 ∨ item11 ∨ item11s2 ∨ item12 ∨ item13 ∨ item14

/-- 제92조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount92 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제93조. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount93 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제94조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p1 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item1s7 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item1s7 ∨ item2 ∨ item3

/-- 제94조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount94p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제94조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p2 (item1 item1s2 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제94조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount94p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제94조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p3 (item1 item3 item4 item4s2 item5 item6 item7 item8 item8s2 item9 item10 item10s2 item10s3 item10s4 item11 item12 item13 item14 item14s2 item14s3 item15 item16 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item10s2 ∨ item10s3 ∨ item10s4 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item14s2 ∨ item14s3 ∨ item15 ∨ item16

/-- 제94조제3항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount94p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제94조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem94p4 (item1s2 item2 item3 item3s2 item3s3 item4 item4s2 item5 item5s2 item6 item6s2 item7 item7s2 item7s3 item8 item9 : Prop) : Prop :=
  item1s2 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item6 ∨ item6s2 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9

/-- 제94조제4항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount94p4 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제94조제5항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount94p5 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제95조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare95 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

end KoreanLaw.CleanAir
