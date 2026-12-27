import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 소나무재선충병 방제특별법 -/

namespace KoreanLaw.PineWilt

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«소나무재선충병» : LegalTerm .pineWilt :=
  ⟨"소나무재선충병", "제2조제1호", "“소나무재선충병”(이하 “재선충병”이라 한다)이란 소나무재선충(이하 “재선충”이라 한다)에 감염되어 소나무류가 고사하는 병을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«소나무류» : LegalTerm .pineWilt :=
  ⟨"소나무류", "제2조제2호", "“소나무류”란 소나무, 해송, 잣나무와 그 밖에 산림청장이 재선충병에 감염되는 것으로 인정하여 고시하는 수종을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«재선충병 감염우려목» : LegalTerm .pineWilt :=
  ⟨"재선충병 감염우려목", "제2조제3호", "“재선충병 감염우려목”(이하 “감염우려목”이라 한다)이란 제9조제1항에 따른 소나무류반출금지구역의 소나무류 중 재선충병 감염 여부 확인을 받지 아니한 소나무류를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«훈증» : LegalTerm .pineWilt :=
  ⟨"훈증", "제2조제4호", "“훈증”이란 재선충병에 감염된 소나무류(이하 “감염목”이라 한다) 또는 감염우려목을 벌채ㆍ집재한 후 재선충과 이를 매개하는 솔수염하늘소 등 해충(이하 “매개충”이라 한다)의 유충을 죽이는 효과가 인정된 농약을 넣은 후 비닐로 밀봉하는 것을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«소나무재선충병중앙방제대책본부» : Institution .pineWilt :=
  ⟨"소나무재선충병중앙방제대책본부", "제5조제1항", .required, "산림청장은 재선충병이 발생한 지역(이하 “발생지역”이라 한다)에 대한 방제와 확산을 방지하고 제6조에 따른 예비관찰조사에 필요한 지원을 신속히 강구하기 위하여 산림청에 소나무재선충병중앙방제대책본부(이하 “중앙방제대책본부”라 한다)를 설치ㆍ운영하여야 한다."⟩

/-- 제5조제2항. 설치 선언. -/
def «설치».«소나무재선충병지역방제대책본부» : Institution .pineWilt :=
  ⟨"소나무재선충병지역방제대책본부", "제5조제2항", .required, "발생지역에서 방제대책을 효율적으로 추진하기 위하여 지방자치단체의 장, 지방산림청장 및 지방산림청 국유림관리소장(이하 “국유림관리소장”이라 한다)은 소나무재선충병지역방제대책본부(이하 “지역방제대책본부”라 한다)를 설치ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조. 법인의 대표자 또는 대리인·사용인·그 밖의 종업원의 업무상 제17조 위반에 대한 법인·개인 벌금형. 행위자 처벌과 별도로 주의·감독 예외를 적용한다. -/
abbrev employerFine (coveredActor onBusiness listedOffense dueCare supervision principalFined :
    Prop) : Prop :=
  coveredActor ∧ onBusiness ∧ listedOffense ∧ ¬(dueCare ∧ supervision) → principalFined

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조의2제2항. 타인의 토지에의 출입 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조의3제2항. 방제사업의 설계ㆍ감리 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조의4제1항. 방제사업의 대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항제4호. 소나무류의 이동제한 등 중 ‘2년 이상’. -/
abbrev bound10p2i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제12조제6항. 발생지역 주변 산림관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조. 포상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound17p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제17조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제17조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount17p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제17조제3항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount17p3 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제18조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare18 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제19조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount19p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.PineWilt
