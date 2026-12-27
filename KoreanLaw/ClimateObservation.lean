import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 기후ㆍ기후변화 감시 및 예측 등에 관한 법률 -/

namespace KoreanLaw.ClimateObservation

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«기후» : LegalTerm .climateObservation :=
  ⟨"기후", "제2조제1호", "“기후”란 「기상법」 제2조제6호에 따른 기후를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«기후변화» : LegalTerm .climateObservation :=
  ⟨"기후변화", "제2조제2호", "“기후변화”란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제1호에 따른 기후변화를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기후위기» : LegalTerm .climateObservation :=
  ⟨"기후위기", "제2조제3호", "“기후위기”란 「기후위기 대응을 위한 탄소중립ㆍ녹색성장 기본법」 제2조제2호에 따른 기후위기를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«지구대기감시 물질» : LegalTerm .climateObservation :=
  ⟨"지구대기감시 물질", "제2조제4호", "“지구대기감시 물질”이란 성층권 오존, 대기 중의 주요 온실가스, 에어로졸, 지역 대기질(大氣質)에 영향을 미치는 주요 가스상ㆍ입자상 물질 등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«기후변화 관측» : LegalTerm .climateObservation :=
  ⟨"기후변화 관측", "제2조제5호", "“기후변화 관측”이란 다음 각 목의 관측을 말한다.\n가. 지구대기감시: 지구대기감시 물질을 과학적인 방법으로 관찰ㆍ측정하는 것\n나. 기후 관측: 장기간의 기후특성을 파악하기 위하여 온도, 기압, 풍향, 풍속, 강수량 등을 과학적인 방법으로 관찰ㆍ측정하는 것"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«기후변화 감시» : LegalTerm .climateObservation :=
  ⟨"기후변화 감시", "제2조제6호", "“기후변화 감시”란 기후변화 관측에 기반하여 기후변화의 과거 진행 경과와 현재 진행 상황을 파악ㆍ분석하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«기후예측» : LegalTerm .climateObservation :=
  ⟨"기후예측", "제2조제7호", "“기후예측”이란 화산과 태양활동 같은 자연적인 변동성과 온실가스나 에어로졸 변화 등 인위적인 변동성을 고려한 지구시스템 기후모델을 이용하여 미래의 기후를 예상하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«기후변화 예측» : LegalTerm .climateObservation :=
  ⟨"기후변화 예측", "제2조제8호", "“기후변화 예측”이란 미래 온실가스 배출 정도 등을 규정한 국제 실험 기준과 지구시스템 기후모델을 이용하여 기후변화 시나리오를 생산ㆍ분석하고 이를 기반으로 미래의 기후변화를 예상하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«이상기후» : LegalTerm .climateObservation :=
  ⟨"이상기후", "제2조제9호", "“이상기후”란 기온ㆍ강수량 등의 기후요소가 평균상태에 비하여 현저히 높거나 낮은 수치를 나타내는 현상을 말한다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«기후변화에 관한 정부 간 협의체 대응협의회» : Institution .climateObservation :=
  ⟨"기후변화에 관한 정부 간 협의체 대응협의회", "제19조제1항", .required, "기후변화에 관한 정부 간 협의체에 대한 범정부 차원의 효과적인 대응을 위하여 기상청장 소속으로 기후변화에 관한 정부 간 협의체 대응협의회(이하 이 조에서 “대응협의회”라 한다)를 둔다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«아시아ㆍ태평양경제협력체 기후센터» : Institution .climateObservation :=
  ⟨"아시아ㆍ태평양경제협력체 기후센터", "제20조제1항", .required, "기상청장은 아시아ㆍ태평양 지역의 기후ㆍ기후변화 감시 및 예측과 관련한 다음 각 호의 사업을 효율적으로 수행하기 위하여 아시아ㆍ태평양경제협력체 기후센터(이하 “아태기후센터”라 한다)를 설립한다.\n1. 아시아ㆍ태평양경제협력체의 기후 관련 국제협력체의 기후정보서비스 및 기후변화 관련 기술 개발\n2. 기후ㆍ기후변화 감시 및 예측 정보 등의 활용 촉진을 위한 협력\n3. 그 밖에 아태기후센터의 설립목적을 달성하기 위하여 기상청장이 필요하다고 인정하는 사업"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제20조제2항. 아태기후센터의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application3 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제4조제1항. 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle4p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조제3항. 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems4p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제4조제4항. 기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4p4 (years : Nat) : Prop :=
  years = 1

/-- 제5조제2항제2호. 기후변화 관측망의 구축ㆍ운영 등 중 ‘10년 이상’. -/
abbrev bound5p2i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제15조제2항. 기후위기 대응 관련 대책 지원을 위한 조사ㆍ연구 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제5항. 기후ㆍ기후변화 감시 및 예측 기술의 연구ㆍ개발 사업 및 전문인력 양성사업 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제5항제2호. 기후ㆍ기후변화 감시 및 예측 기술의 연구ㆍ개발 사업 및 전문인력 양성사업 추진 중 ‘1년 이상’. -/
abbrev bound17p5i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제19조제2항. 기후변화에 관한 정부 간 협의체 대응협의회 중 ‘20명 이내’. -/
abbrev bound19p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제23조제2항. 기후변화과학교육사 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조의2제1항. 기후변화과학교육사의 자격취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제1항. 기후변화과학교육사의 자격취소 등 중 ‘3년 이내’. -/
abbrev bound23s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제23조의3제2항. 기후변화과학교육사 양성기관의 지정 및 지정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem23s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조의2. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem24s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제25조. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제1항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount26p1 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.ClimateObservation
