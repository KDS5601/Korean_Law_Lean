import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 갯벌 및 그 주변지역의 지속가능한 관리와 복원에 관한 법률 -/

namespace KoreanLaw.TidalFlats

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«갯벌» : LegalTerm .tidalFlats :=
  ⟨"갯벌", "제2조제1호", "“갯벌”이란 만조(滿潮) 때 수위선(水位線)과 지면의 경계선으로부터 간조(干潮) 때 수위선과 지면의 경계선까지의 지역으로 자연적으로 형성된 펄, 모래, 자갈 등 평평한 지역을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«주변지역» : LegalTerm .tidalFlats :=
  ⟨"주변지역", "제2조제2호", "“주변지역”이란 바닷가[「해양조사와 해양정보 활용에 관한 법률」 제8조제1항제3호에 따른 해안선으로부터 지적공부(地籍公簿)에 등록된 지역까지의 사이를 말한다]와 「해양조사와 해양정보 활용에 관한 법률」 제8조제1항제2호를 기준으로 한 수심 6미터 이내의 해역을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«갯벌생태계» : LegalTerm .tidalFlats :=
  ⟨"갯벌생태계", "제2조제3호", "“갯벌생태계”란 갯벌 및 그 주변지역(이하 “갯벌등”이라 한다)에 서식하는 생물공동체와 이를 둘러싼 무기적(無機的) 또는 유기적 환경이 결합된 물질계 또는 기능계를 의미한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«청정갯벌» : LegalTerm .tidalFlats :=
  ⟨"청정갯벌", "제2조제4호", "“청정갯벌”이란 갯벌생태계의 건강성과 갯벌등에서 안전한 수산자원의 생산을 위하여 제14조에 따라 해양수산부장관이 지정한 갯벌등을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«갯벌복원» : LegalTerm .tidalFlats :=
  ⟨"갯벌복원", "제2조제5호", "“갯벌복원”이란 갯벌에 서식하는 생물의 다양성을 증진하기 위하여 개발사업 등의 영향으로 훼손된 갯벌등의 물리적 형태와 생태적 기능을 본래 갯벌등의 상태로 회복ㆍ증진시키는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«갯벌생태관광» : LegalTerm .tidalFlats :=
  ⟨"갯벌생태관광", "제2조제6호", "“갯벌생태관광”이란 갯벌생태계가 특히 우수하거나 갯벌과 주변 경관이 수려한 지역에서 해양자산의 보전과 지속가능하고 효율적인 이용을 통하여 갯벌등의 중요성을 체험할 수 있는 자연친화적인 관광을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«갯벌생태마을» : LegalTerm .tidalFlats :=
  ⟨"갯벌생태마을", "제2조제7호", "“갯벌생태마을”이란 우수한 갯벌생태계와 수려한 경관을 보유하고 이를 지속가능하게 보전ㆍ이용할 수 있는 역량을 가진 마을로서 제28조에 따라 해양수산부장관 또는 지방자치단체의 장이 지정한 마을을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«갯벌생태계서비스» : LegalTerm .tidalFlats :=
  ⟨"갯벌생태계서비스", "제2조제8호", "“갯벌생태계서비스”란 갯벌등에서의 수산자원 생산, 오염물질 정화, 탄소흡수, 재해방지, 생태관광 및 자연휴양의 문화적 혜택 등 사람을 포함한 생물의 생존에 기여하는 혜택을 의미한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제34조제2항. 보상 청구 수령 후 청구인 협의·보상액 등 결정 및 통지 기한. -/
abbrev compensation (consulted determined notified : Prop) (months : Nat) : Prop :=
  consulted ∧ determined ∧ notified ∧ months ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제7조제1항. 갯벌등의 관리 및 복원에 관한 기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle7p1 (years : Nat) : Prop :=
  years = 5

/-- 제7조제3항. 갯벌등의 관리 및 복원에 관한 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems7p3 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제8조제1항. 갯벌실태조사 중 ‘5년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 5

/-- 제10조제1항. 갯벌관리구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제5항. 갯벌관리구역의 지정 등 중 ‘30일 이내’. -/
abbrev bound10p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제10조제6항. 갯벌관리구역의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제1항. 관리계획의 수립 중 ‘5년마다’. -/
abbrev cycle11p1 (years : Nat) : Prop :=
  years = 5

/-- 제12조. 관리계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems12 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제15조제1항. 청정갯벌에서 생산된 수산물의 우선 구매 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조제1항. 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제2항. 행위제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제1항. 갯벌복원사업의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제2항. 갯벌복원사업의 시행 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조제3항. 갯벌복원사업계획의 수립ㆍ변경 등 중 각 호의 결합(모두). -/
abbrev allItems21p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제28조제1항. 갯벌생태마을의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조제2항. 갯벌생태해설사 양성기관의 지정 및 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 갯벌생태해설사 양성기관의 지정 및 취소 중 ‘1년 이내’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제1항. 타인의 토지등에의 출입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제34조제2항. 손실보상 중 ‘3개월 이내’. -/
abbrev bound34p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제39조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조. 벌칙 중 ‘3년 이하’. -/
abbrev bound39 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount39 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제40조. 벌칙 중 ‘1년 이하’. -/
abbrev bound40 (years : Nat) : Prop :=
  years ≤ 1

/-- 제40조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount40 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare41 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제42조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount42p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.TidalFlats
