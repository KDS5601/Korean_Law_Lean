import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 검역법 -/

namespace KoreanLaw.Quarantine

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«검역감염병» : LegalTerm .quarantine :=
  ⟨"검역감염병", "제2조제1호", "“검역감염병”이란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 콜레라\n나. 페스트\n다. 황열\n라. 중증 급성호흡기 증후군(SARS)\n마. 동물인플루엔자 인체감염증\n바. 신종인플루엔자\n사. 중동 호흡기 증후군(MERS)\n아. 에볼라바이러스병\n자. 가목에서 아목까지의 것 외의 감염병으로서 외국에서 발생하여 국내로 들어올 우려가 있거나 우리나라에서 발생하여 외국으로 번질 우려가 있어 질병관리청장이 긴급 검역조치가 필요하다고 인정하여 고시하는 감염병"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«운송수단» : LegalTerm .quarantine :=
  ⟨"운송수단", "제2조제2호", "“운송수단”이란 선박, 항공기, 열차 또는 자동차를 말한다."⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«운송수단의 장» : LegalTerm .quarantine :=
  ⟨"운송수단의 장", "제2조제2호의2", "“운송수단의 장”이란 운송수단을 운행ㆍ조종하는 사람이나 운행ㆍ조종의 책임자 또는 운송수단의 소유자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«검역감염병 환자» : LegalTerm .quarantine :=
  ⟨"검역감염병 환자", "제2조제3호", "“검역감염병 환자”란 검역감염병 병원체가 인체에 침입하여 증상을 나타내는 사람으로서 의사, 치과의사 또는 한의사의 진단 및 검사를 통하여 확인된 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«검역감염병 의사환자» : LegalTerm .quarantine :=
  ⟨"검역감염병 의사환자", "제2조제4호", "“검역감염병 의사환자”란 검역감염병 병원체가 인체에 침입한 것으로 의심되나 검역감염병 환자로 확인되기 전 단계에 있는 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«검역감염병 접촉자» : LegalTerm .quarantine :=
  ⟨"검역감염병 접촉자", "제2조제5호", "“검역감염병 접촉자”란 검역감염병 환자, 검역감염병 의사환자 및 병원체 보유자(이하 “검역감염병 환자등”이라 한다)와 접촉하거나 접촉이 의심되는 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«감염병 매개체» : LegalTerm .quarantine :=
  ⟨"감염병 매개체", "제2조제6호", "“감염병 매개체”란 공중보건에 위해한 감염성 병원체를 전파할 수 있는 설치류나 해충으로서 보건복지부령으로 정하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«검역관리지역» : LegalTerm .quarantine :=
  ⟨"검역관리지역", "제2조제7호", "“검역관리지역”이란 검역감염병이 유행하거나 유행할 우려가 있어 국내로 유입될 가능성이 있는 지역으로서 제5조에 따라 지정된 지역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«중점검역관리지역» : LegalTerm .quarantine :=
  ⟨"중점검역관리지역", "제2조제8호", "“중점검역관리지역”이란 검역관리지역 중 유행하거나 유행할 우려가 있는 검역감염병이 치명적이고 감염력이 높아 집중적인 검역이 필요한 지역으로서 제5조에 따라 지정된 지역을 말한다."⟩

/-- 제12조의2제2항. 설치 선언. -/
def «설치».«해외감염병신고센터» : Institution .quarantine :=
  ⟨"해외감염병신고센터", "제12조의2제2항", .required, "질병관리청장은 제1항 각 호의 어느 하나에 해당하는 사람이 건강 상태 등을 신고할 수 있도록 공항, 항만 및 육로의 입국장 등 보건복지부령으로 정하는 장소에 해외감염병신고센터를 설치하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제13조제1항. 검역증 발급 전 승선·탑승 금지와 검역공무원·검역소장 사전 허가 예외. -/
abbrev boarding (subjectToInspection certificateIssued officer priorPermit boarded : Prop) : Prop :=
  subjectToInspection ∧ ¬certificateIssued ∧ ¬officer ∧ ¬priorPermit → ¬boarded

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조의2제1항. 검역관리 기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle4s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제4조의2제2항. 검역관리 기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems4s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제4조의2제5항. 검역관리 기본계획의 수립ㆍ시행 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation4s2p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 검역조사의 대상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제6조제3항. 검역조사의 대상 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제3항. 검역 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제1항. 신고의무 및 조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조제1항. 검역감염병 환자등의 격리 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제28조의3제1항. 국제공인예방접종지정기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조의3제2항. 국제공인예방접종지정기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem28s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제29조의4제2항. 승객예약자료의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조의5. 관계 기관의 협조 중 각 호의 결합(어느 하나). -/
abbrev anyItem29s5 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제29조의5. 관계 기관의 협조 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제29조의6제2항. 안내ㆍ교육 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation29s6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제39조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제39조제1항. 벌칙 중 ‘1년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제39조제1항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제39조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제2항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제40조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare40 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제41조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item2 item2s2 item3 item4 item6 item7 : Prop) : Prop :=
  item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item6 ∨ item7

/-- 제41조제2항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.Quarantine
