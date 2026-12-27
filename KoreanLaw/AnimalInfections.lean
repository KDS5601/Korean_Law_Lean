import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 가축전염병 예방법 -/

namespace KoreanLaw.AnimalInfections

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«가축» : LegalTerm .animalInfections :=
  ⟨"가축", "제2조제1호", "“가축”이란 소, 말, 당나귀, 노새, 면양ㆍ염소[유산양(乳山羊: 젖을 생산하기 위해 사육하는 염소)을 포함한다], 사슴, 돼지, 닭, 오리, 칠면조, 거위, 개, 토끼, 꿀벌 및 그 밖에 대통령령으로 정하는 동물을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«가축전염병» : LegalTerm .animalInfections :=
  ⟨"가축전염병", "제2조제2호", "“가축전염병”이란 다음의 제1종 가축전염병, 제2종 가축전염병 및 제3종 가축전염병을 말한다.\n가. 제1종 가축전염병: 우역(牛疫), 우폐역(牛肺疫), 구제역(口蹄疫), 가성우역(假性牛疫), 블루텅병, 리프트계곡열, 양두(羊痘), 수포성구내염(水疱性口內炎), 아프리카마역(馬疫), 아프리카돼지열병, 돼지열병, 돼지수포병(水疱病), 뉴캣슬병, 고병원성 조류(鳥類)인플루엔자 및 그 밖에 이에 준하는 질병으로서 농림축산식품부령으로 정하는 가축의 전염성 질병\n나. 제2종 가축전염병: 탄저(炭疽), 기종저(氣腫疽), 브루셀라병, 결핵병(結核病), 요네병, 소해면상뇌증(海綿狀腦症), 큐열, 럼피스킨병, 돼지오제스키병, 돼지일본뇌염, 돼지테센병, 스크래피(양해면상뇌증), 비저(鼻疽), 말전염성빈혈, 말바이러스성동맥염(動脈炎), 구역(媾疫), 말전염성자궁염(傳染性子宮炎), 동부말뇌염(腦炎), 서부말뇌염, 베네수엘라말뇌염, 추백리(雛白痢: 병아리흰설사병), 가금(家禽)티푸스, 가금콜레라, 광견병(狂犬病), 사슴만성소모성질병(慢性消耗性疾病) 및 그 밖에 이에 준하는 질병으로서 농림축산식품부령으로 정하는 가축의 전염성 질병\n다. 제3종 가축전염병: 소유행열, 소아카바네병, 닭마이코플라스마병, 저병원성 조류인플루엔자, 부저병(腐蛆病) 및 그 밖에 이에 준하는 질병으로서 농림축산식품부령으로 정하는 가축의 전염성 질병"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«검역시행장» : LegalTerm .animalInfections :=
  ⟨"검역시행장", "제2조제3호", "“검역시행장”이란 제31조에 따른 지정검역물에 대하여 검역을 하는 장소를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«면역요법» : LegalTerm .animalInfections :=
  ⟨"면역요법", "제2조제4호", "“면역요법”이란 특정 가축전염병을 예방하거나 치료할 목적으로 농장의 가축으로부터 채취한 혈액, 장기(臟器), 똥 등을 가공하여 그 농장의 가축에 투여하는 행위를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«병성감정» : LegalTerm .animalInfections :=
  ⟨"병성감정", "제2조제5호", "“병성감정”(病性鑑定)이란 죽은 가축이나 질병이 의심되는 가축에 대하여 임상검사, 병리검사, 혈청검사 등의 방법으로 가축전염병 감염 여부를 확인하는 것을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«특정위험물질» : LegalTerm .animalInfections :=
  ⟨"특정위험물질", "제2조제6호", "“특정위험물질”이란 소해면상뇌증 발생 국가산 소의 조직 중 다음 각 목의 것을 말한다.\n가. 모든 월령(月齡)의 소에서 나온 편도(扁桃)와 회장원위부(回腸遠位部)\n나. 30개월령 이상의 소에서 나온 뇌, 눈, 척수, 머리뼈, 척주\n다. 농림축산식품부장관이 소해면상뇌증 발생 국가별 상황과 국민의 식생활 습관 등을 고려하여 따로 지정ㆍ고시하는 물질"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«가축전염병 특정매개체» : LegalTerm .animalInfections :=
  ⟨"가축전염병 특정매개체", "제2조제7호", "“가축전염병 특정매개체”란 전염병을 전파시키거나 전파시킬 우려가 큰 매개체 중 야생조류 또는 야생멧돼지와 그 밖에 농림축산식품부령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«가축방역위생관리업» : LegalTerm .animalInfections :=
  ⟨"가축방역위생관리업", "제2조제8호", "“가축방역위생관리업”이란 가축전염병 예방을 위한 소독을 하거나 안전한 축산물 생산을 위한 방제를 하는 업을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«고위험가축전염병 병원체» : LegalTerm .animalInfections :=
  ⟨"고위험가축전염병 병원체", "제2조제9호", "“고위험가축전염병 병원체”란 생물테러의 목적으로 이용되거나 사고 등에 의하여 외부에 유출될 경우 공중위생 또는 축산업에 심각한 위험을 초래할 수 있는 가축전염병 병원체를 말하며, 그 구체적인 종류는 농림축산식품부령으로 정한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«가축폐기물처리업» : LegalTerm .animalInfections :=
  ⟨"가축폐기물처리업", "제2조제10호", "“가축폐기물처리업”이란 제20조제1항 및 제2항에 따라 살처분을 명한 가축에 대하여 다음 각 목의 어느 하나에 해당하는 방역업무를 수행하는 업을 말한다.\n가. 해당 가축을 살처분하는 업무\n나. 살처분한 가축의 사체 등[해당 가축의 사육장소에 함께 있어서 가축전염병의 병원체에 오염될 우려가 있는 물품으로서 농림축산식품부령으로 정하는 물품(이하 “오염우려물품”이라 한다)과 잔존물을 포함한다]을 이동ㆍ해체ㆍ매몰, 화학적 처리 또는 소각하는 업무\n다. 살처분하여 매몰한 가축의 사체 등을 발굴하여 소멸하는 업무"⟩

/-- 제4조제1항. 설치 선언. -/
def «설치».«지방가축방역심의회» : Institution .animalInfections :=
  ⟨"지방가축방역심의회", "제4조제1항", .required, "가축방역과 관련된 주요 정책을 심의하기 위하여 농림축산식품부장관 소속으로 중앙가축방역심의회를 두고, 시ㆍ도지사 및 특별자치시장 소속으로 지방가축방역심의회를 둔다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«가축위생방역 지원본부» : Institution .animalInfections :=
  ⟨"가축위생방역 지원본부", "제9조제1항", .required, "가축방역 및 축산물위생관리에 관한 업무를 효율적으로 수행하기 위하여 가축위생방역 지원본부(이하 “방역본부”라 한다)를 설립한다."⟩

/-- 제48조의3제1항. 설치 선언. -/
def «설치».«가축전염병피해보상협의회» : Institution .animalInfections :=
  ⟨"가축전염병피해보상협의회", "제48조의3제1항", .required, "가축전염병으로 피해를 입은 가축 소유자 또는 시설 등에 대한 신속하고 합리적인 보상 및 지원을 위하여 시ㆍ도지사 소속으로 가축전염병피해보상협의회(이하 “협의회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 국가와 지방자치단체의 책무. 3년 단위의 수립 및 시행 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp implemented : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 3 ∧ drawnUp ∧ implemented

/-- 제9조제3항. 방역본부의 성립 시점. 주된 사무소 소재지의 설립등기를 기준으로 한다. -/
abbrev incorporation (formationEntry properVenue : Prop) : Prop :=
  formationEntry ∧ properVenue

/-- 제9조제11항. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
방역본부의 임원 및 직원. -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

/-- 제42조제8항. 검역시행장의 지정을 취소하려는 경우 청문을 해야 한다. 해당 처분의 근거와 권한은 별도로 확인한다. -/
abbrev priorHearing (competentAuthority specifiedDispositionIntended hearingHeld : Prop) : Prop :=
  competentAuthority ∧ specifiedDispositionIntended → hearingHeld

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조제1항. 국가와 지방자치단체의 책무 중 ‘3년마다’. -/
abbrev cycle3p1 (years : Nat) : Prop :=
  years = 3

/-- 제3조의4제3항. 중점방역관리지구 중 ‘1회 이상’. -/
abbrev bound3s4p3 (times : Nat) : Prop :=
  times ≥ 1

/-- 제3조의4제4항. 중점방역관리지구 중 ‘1년 이내’. -/
abbrev bound3s4p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조제11항. 가축의 소유자등의 방역 및 검역 의무 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p11 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제5조의2제4항. 방역관리 책임자 중 ‘30일 이내’. -/
abbrev bound5s2p4 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의2제5항. 방역관리 책임자 중 ‘30일 이내’. -/
abbrev bound5s2p5 (days : Nat) : Prop :=
  days ≤ 30

/-- 제5조의3제2항. 가축방역위생관리업의 신고 등 중 ‘30일 이상’. -/
abbrev bound5s3p2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제5조의3제3항. 가축방역위생관리업의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의3제3항제3호. 가축방역위생관리업의 신고 등 중 ‘6개월 이상’. -/
abbrev bound5s3p3i3 (months : Nat) : Prop :=
  months ≥ 6

/-- 제5조의3제5항. 가축방역위생관리업의 신고 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s3p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제5조의3제5항. 가축방역위생관리업의 신고 등 중 ‘6개월 이내’. -/
abbrev bound5s3p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조의4제2항. 방역위생관리업자에 대한 교육 등 중 ‘1회 이상’. -/
abbrev bound5s4p2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제5조의6. 가축폐기물처리업 등록의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제5조의7. 가축폐기물처리업의 등록취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s7 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제5조의7. 가축폐기물처리업의 등록취소 등 중 ‘6개월 이내’. -/
abbrev bound5s7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조의7제2호. 가축폐기물처리업의 등록취소 등 중 ‘1년 이내’. -/
abbrev bound5s7i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제5조의7제3호. 가축폐기물처리업의 등록취소 등 중 ‘2년 이내’. -/
abbrev bound5s7i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제5조의7제3호. 가축폐기물처리업의 등록취소 등 중 ‘2년 이상’. -/
abbrev bound5s7i3n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제5조의9. 영업자에 대한 정기점검 중 ‘1회 이상’. -/
abbrev bound5s9 (times : Nat) : Prop :=
  times ≥ 1

/-- 제6조의2제1항. 가금 축산계열화사업자의 방역관리 중 ‘3개월 이내’. -/
abbrev bound6s2p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제6조의2제1항. 가금 축산계열화사업자의 방역관리 중 ‘2년마다’. -/
abbrev cycle6s2p1 (years : Nat) : Prop :=
  years = 2

/-- 제6조의2제4항. 가금 축산계열화사업자의 방역관리 중 ‘3개월 이내’. -/
abbrev bound6s2p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제9조제4항. 가축위생방역 지원본부 중 각 호의 결합(모두). -/
abbrev allItems9p4 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제11조제1항. 죽거나 병든 가축의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제1항. 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조의2제1항. 지정취소 등 중 ‘6개월 이내’. -/
abbrev bound12s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제3항. 역학조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조제7항. 역학조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제5항. 고위험가축전염병 병원체 분리ㆍ분양 및 이동 등 중 ‘매년’의 주기. -/
abbrev annual14p5 (years : Nat) : Prop :=
  years = 1

/-- 제15조제1항. 검사ㆍ주사ㆍ약물목욕ㆍ면역요법 또는 투약 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 가축 등의 출입 및 거래 기록의 작성ㆍ보존 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 소독설비ㆍ방역시설 구비 및 소독 실시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제17조제8항. 소독설비ㆍ방역시설 구비 및 소독 실시 등 중 ‘1회 이상’. -/
abbrev bound17p8 (times : Nat) : Prop :=
  times ≥ 1

/-- 제17조의3제1항. 차량의 등록 및 출입정보 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제19조제4항. 격리와 가축사육시설의 폐쇄명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p4 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제19조제4항. 격리와 가축사육시설의 폐쇄명령 등 중 ‘6개월 이내’. -/
abbrev bound19p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조제4항제5호의2. 격리와 가축사육시설의 폐쇄명령 등 중 ‘3회 이상’. -/
abbrev bound19p4i5s2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제19조제8항. 격리와 가축사육시설의 폐쇄명령 등 중 ‘6개월 이내’. -/
abbrev bound19p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제19조의3제1항. 과징금 처분 중 ‘1억원 이하’(원 단위). -/
abbrev amount19s3p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제20조제3항. 살처분 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제5항. 사체의 처분제한 중 ‘매년’의 주기. -/
abbrev annual22p5 (years : Nat) : Prop :=
  years = 1

/-- 제31조. 지정검역물 중 각 호의 결합(어느 하나). -/
abbrev anyItem31 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항. 수입금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제2항. 수입금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제33조제1항. 수입금지 물건 등에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제42조제6항. 검역시행장 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제7항. 검역시행장 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제42조제7항. 검역시행장 중 ‘6개월 이내’. -/
abbrev bound42p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제2항. 검역물의 관리인 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제43조제3항. 검역물의 관리인 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제43조제4항. 검역물의 관리인 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제44조제1항. 불합격품 등의 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제46조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조제1항. 보상금 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제48조제3항. 보상금 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제48조제3항제4호. 보상금 등 중 ‘2회 이상’. -/
abbrev bound48p3i4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제49조의2제1항. 심리적ㆍ정신적 치료 중 각 호의 결합(어느 하나). -/
abbrev anyItem49s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조의2제3항. 심리적ㆍ정신적 치료 중 ‘90일 이내’. -/
abbrev bound49s2p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제51조제1항. 보고 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제51조의2제1항. 가축전염병 관리대책의 평가 중 ‘매년’의 주기. -/
abbrev annual51s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제51조의3제1항. 신고포상금 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제52조의2제2항. 행정기관 간의 업무협조 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation52s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제52조의3제2항. 정보 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation52s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제52조의4제2항. 가축전염병 안내ㆍ교육 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation52s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제55조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조의2. 벌칙 중 ‘5년 이하’. -/
abbrev bound55s2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제55조의2. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount55s2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제56조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제56조. 벌칙 중 ‘3년 이하’. -/
abbrev bound56 (years : Nat) : Prop :=
  years ≤ 3

/-- 제56조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount56 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제57조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem57 (item1 item1s2 item1s3 item1s4 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item4 item5 item5s2 item5s3 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제57조. 벌칙 중 ‘1년 이하’. -/
abbrev bound57 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount57 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제58조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem58 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제58조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount58 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제59조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare59 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제60조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제60조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount60p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제60조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount60p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제60조제2항제3호의5. 과태료 중 ‘1회 이상’. -/
abbrev bound60p2i3s5 (times : Nat) : Prop :=
  times ≥ 1

/-- 제60조제2항제3호의6. 과태료 중 ‘1회 이상’. -/
abbrev bound60p2i3s6 (times : Nat) : Prop :=
  times ≥ 1

/-- 제60조제2항제5호의7. 과태료 중 ‘1개월 이내’. -/
abbrev bound60p2i5s7 (months : Nat) : Prop :=
  months ≤ 1

/-- 제60조제2항제5호의8. 과태료 중 ‘1개월 이내’. -/
abbrev bound60p2i5s8 (months : Nat) : Prop :=
  months ≤ 1

/-- 제60조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p3 (item1 item2 item3 item3s2 item4 item4s2 item4s3 item4s4 item4s5 item5 item6 item7 item8 item8s2 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item8s2 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제60조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount60p3 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.AnimalInfections
