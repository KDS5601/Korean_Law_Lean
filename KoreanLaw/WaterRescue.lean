import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수상에서의 수색ㆍ구조 등에 관한 법률 -/

namespace KoreanLaw.WaterRescue

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수상» : LegalTerm .waterRescue :=
  ⟨"수상", "제2조제1호", "“수상”이란 해수면과 내수면을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«해수면» : LegalTerm .waterRescue :=
  ⟨"해수면", "제2조제2호", "“해수면”이란 「수상레저안전법」 제2조제7호에 따른 바다의 수류나 수면을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«내수면» : LegalTerm .waterRescue :=
  ⟨"내수면", "제2조제3호", "“내수면”이란 「수상레저안전법」 제2조제8호에 따른 하천, 댐, 호수, 늪, 저수지, 그 밖에 인공으로 조성된 담수나 기수(汽水)의 수류 또는 수면을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«수난구호» : LegalTerm .waterRescue :=
  ⟨"수난구호", "제2조제4호", "“수난구호”란 수상에서 조난된 사람 및 선박, 항공기, 수상레저기구 등(이하 “선박등”이라 한다)의 수색ㆍ구조ㆍ구난과 구조된 사람ㆍ선박등 및 물건의 보호ㆍ관리ㆍ사후처리에 관한 업무를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«조난사고» : LegalTerm .waterRescue :=
  ⟨"조난사고", "제2조제5호", "“조난사고”란 수상에서 다음 각 목의 사유로 인하여 사람의 생명ㆍ신체 또는 선박등의 안전이 위험에 처한 상태를 말한다.\n가. 사람의 익수ㆍ추락ㆍ고립ㆍ표류 등의 사고\n나. 선박등의 침몰ㆍ좌초ㆍ전복ㆍ충돌ㆍ화재ㆍ기관고장 또는 추락 등의 사고"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«수난구호협력기관» : LegalTerm .waterRescue :=
  ⟨"수난구호협력기관", "제2조제6호", "“수난구호협력기관”이란 수난구호를 위하여 협력하는 중앙행정기관ㆍ지방자치단체, 「재난 및 안전관리 기본법」 제3조제8호에 따른 긴급구조지원기관, 대통령령으로 정하는 공공단체를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수색» : LegalTerm .waterRescue :=
  ⟨"수색", "제2조제7호", "“수색”이란 인원 및 장비를 사용하여 조난을 당한 사람 또는 사람이 탑승하였을 것으로 추정되는 선박등을 찾는 활동을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«구조» : LegalTerm .waterRescue :=
  ⟨"구조", "제2조제8호", "“구조”란 조난을 당한 사람을 구출하여 응급조치 또는 그 밖의 필요한 것을 제공하고 안전한 장소로 인도하기 위한 활동을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«구난» : LegalTerm .waterRescue :=
  ⟨"구난", "제2조제9호", "“구난”이란 조난을 당한 선박등 또는 그 밖의 다른 재산(선박등에 실린 화물을 포함한다)에 관한 원조를 위하여 행하여진 행위 또는 활동을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«구조대» : LegalTerm .waterRescue :=
  ⟨"구조대", "제2조제10호", "“구조대”란 수색 및 구조활동을 신속히 수행할 수 있도록 훈련된 인원으로 편성되고 적절한 장비를 보유한 단위조직을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«해양재난구조대원» : LegalTerm .waterRescue :=
  ⟨"해양재난구조대원", "제2조제11호", "“해양재난구조대원”이란 「해양재난구조대의 설치 및 운영에 관한 법률」에 따라 위촉된 해양재난구조대원을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«표류물» : LegalTerm .waterRescue :=
  ⟨"표류물", "제2조제12호", "“표류물”이란 점유를 이탈하여 수상에 떠 있거나 떠내려가고 있는 물건을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«침몰품» : LegalTerm .waterRescue :=
  ⟨"침몰품", "제2조제13호", "“침몰품”이란 점유를 이탈하여 수상에 가라앉은 물건을 말한다."⟩

/-- 제5조제1항. 설치 선언. -/
def «설치».«중앙구조본부» : Institution .waterRescue :=
  ⟨"중앙구조본부", "제5조제1항", .required, "해수면에서의 수난구호에 관한 사항의 총괄ㆍ조정, 수난구호협력기관과 수난구호민간단체 등이 행하는 수난구호활동의 역할조정과 지휘ㆍ통제 및 수난구호활동의 국제적인 협력을 위하여 해양경찰청에 중앙구조본부를 둔다."⟩

/-- 제5조제2항. 설치 선언. -/
def «설치».«광역구조본부» : Institution .waterRescue :=
  ⟨"광역구조본부", "제5조제2항", .required, "해역별 수난구호에 관한 사항의 총괄ㆍ조정, 해당 지역에 소재하는 수난구호협력기관과 수난구호민간단체 등이 행하는 수난구호활동의 역할조정과 지휘ㆍ통제 및 수난현장에서의 지휘ㆍ통제를 위하여 지방해양경찰청에 광역구조본부를 두고, 해양경찰서에 지역구조본부를 둔다."⟩

/-- 제5조제2항. 설치 선언. -/
def «설치».«지역구조본부» : Institution .waterRescue :=
  ⟨"지역구조본부", "제5조제2항", .required, "해역별 수난구호에 관한 사항의 총괄ㆍ조정, 해당 지역에 소재하는 수난구호협력기관과 수난구호민간단체 등이 행하는 수난구호활동의 역할조정과 지휘ㆍ통제 및 수난현장에서의 지휘ㆍ통제를 위하여 지방해양경찰청에 광역구조본부를 두고, 해양경찰서에 지역구조본부를 둔다."⟩

/-- 제6조제1항. 설치 선언. -/
def «설치».«해양수색구조기술위원회» : Institution .waterRescue :=
  ⟨"해양수색구조기술위원회", "제6조제1항", .required, "해양에서의 수색구조활동을 신속하고 효과적으로 지원하고, 수색구조 관련 정책조정과 유관기관 및 민간단체와의 협력체제를 구축하기 위하여 중앙구조본부의 장, 광역구조본부의 장 및 지역구조본부의 장(이하 “구조본부의 장”이라 한다) 소속으로 각각 중앙, 광역 및 지역 해양수색구조기술위원회를 둔다."⟩

/-- 제26조제1항. 설치 선언. -/
def «설치».«한국해양구조협회» : Institution .waterRescue :=
  ⟨"한국해양구조협회", "제26조제1항", .required, "해수면에서의 수색구조ㆍ구난활동 지원, 수색구조ㆍ구난에 관한 기술ㆍ제도ㆍ문화 등의 연구ㆍ개발ㆍ홍보 및 교육훈련, 행정기관이 위탁하는 업무의 수행과 해양 구조ㆍ구난 업계의 건전한 발전 및 해양 구조ㆍ구난 관계 종사자의 기술향상을 위하여 한국해양구조협회(이하 “협회”라 한다)를 설립한다."⟩

/-- 제30조의12제1항. 설치 선언. -/
def «설치».«심해잠수구조훈련센터» : Institution .waterRescue :=
  ⟨"심해잠수구조훈련센터", "제30조의12제1항", .optional, "해양경찰청장은 심해(深海)에서의 잠수 및 수난구호를 전문으로 하는 심해잠수사의 양성 및 관리를 위하여 심해잠수구조훈련센터를 설치할 수 있다."⟩

/-- 제39조제2항. 정의 선언. -/
def «정의».«수난구호비용» : LegalTerm .waterRescue :=
  ⟨"수난구호비용", "제39조제2항", "제1항의 “수난구호비용”이란 다음 각 호의 어느 하나에 해당하는 비용을 말한다.\n1. 제16조제3항에 따른 조난된 선박등의 예인에 소요된 비용\n2. 제29조제1항의 명령에 따라 조난된 선박등과 그 여객ㆍ승무원의 수난구호에 종사한 자의 노무에 대한 보수와 그 밖의 구조비용\n3. 제29조제1항에 따른 선박ㆍ자동차ㆍ항공기ㆍ토지ㆍ건물, 그 밖의 물건 등의 사용에 대한 손실보상비용\n4. 구조된 물건의 운반ㆍ보관 또는 공매에 소요된 비용"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조의7제4항. 보수교육 미이수로 정지된 수상구조사 자격의 회복 요건과 회복 시점. -/
abbrev restoration (trainedWithinYear : Prop) (trainingDay restoredDay : Nat) : Prop :=
  trainedWithinYear → restoredDay = trainingDay

/-- 제30조의7제5항. 자격정지 통보를 받은 날부터 자격증 반납 기한. -/
abbrev certificate (notified returned : Prop) (days : Nat) : Prop :=
  notified → returned ∧ days ≤ 15

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제2항. 수난대비기본계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual4p2 (years : Nat) : Prop :=
  years = 1

/-- 제5조제3항. 중앙구조본부 등의 설치 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조의2제1항. 수난대비기본훈련의 실시 등 중 ‘매년’의 주기. -/
abbrev annual5s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제5조의2제2항. 수난대비기본훈련의 실시 등 중 ‘매년’의 주기. -/
abbrev annual5s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제9조제5항. 여객선비상수색구조계획서의 작성 등 중 ‘1회 이상’. -/
abbrev bound9p5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제10조. 선박의 이동 및 대피 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제1항. 조난사실의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조. 조난된 선박등의 예인 시 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem21 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제24조. 구조활동의 종료 또는 중지 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제2항. 국내 조난사고의 조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제30조의3제1항. 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조의7제2항. 자격유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s7p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조의7제4항. 자격유지 중 ‘1년 이내’. -/
abbrev bound30s7p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조의7제5항. 자격유지 중 ‘15일 이내’. -/
abbrev bound30s7p5 (days : Nat) : Prop :=
  days ≤ 15

/-- 제30조의8제1항. 자격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조의8제3항. 자격의 취소 등 중 ‘15일 이내’. -/
abbrev bound30s8p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제34조제2항. 통신설비 등의 이용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제35조제3항. 구조된 사람ㆍ선박등ㆍ물건의 인계 중 ‘7일 이내’. -/
abbrev bound35p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제37조제3항. 인계된 물건의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제2항. 수난구호비용의 지급 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제43조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제43조제1항. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount43p1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제43조제2항제1호. 벌칙 중 ‘3년 이상’. -/
abbrev bound43p2i1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제43조제2항제2호. 벌칙 중 ‘10년 이하’. -/
abbrev bound43p2i2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제43조제2항제2호. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount43p2i2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제44조. 벌칙 중 ‘5년 이하’. -/
abbrev bound44 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount44 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제44조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제44조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound44s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제44조의2. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount44s2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제45조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제46조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제46조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 2000000

end KoreanLaw.WaterRescue
