import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 물환경보전법 -/

namespace KoreanLaw.WaterEnvironment

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«물환경» : LegalTerm .waterEnvironment :=
  ⟨"물환경", "제2조제1호", "“물환경”이란 사람의 생활과 생물의 생육에 관계되는 물의 질(이하 “수질”이라 한다) 및 공공수역의 모든 생물과 이들을 둘러싸고 있는 비생물적인 것을 포함한 수생태계(水生態系, 이하 “수생태계”라 한다)를 총칭하여 말한다."⟩

/-- 제2조제1호의2. 정의 선언. -/
def «정의».«점오염원» : LegalTerm .waterEnvironment :=
  ⟨"점오염원", "제2조제1호의2", "“점오염원”(點汚染源)이란 폐수배출시설, 하수발생시설, 축사 등으로서 관로ㆍ수로 등을 통하여 일정한 지점으로 수질오염물질을 배출하는 배출원을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«비점오염원» : LegalTerm .waterEnvironment :=
  ⟨"비점오염원", "제2조제2호", "“비점오염원”(非點汚染源)이란 도시, 도로, 농지, 산지, 공사장 등으로서 불특정 장소에서 불특정하게 수질오염물질을 배출하는 배출원을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«기타수질오염원» : LegalTerm .waterEnvironment :=
  ⟨"기타수질오염원", "제2조제3호", "“기타수질오염원”이란 점오염원 및 비점오염원으로 관리되지 아니하는 수질오염물질을 배출하는 시설 또는 장소로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«폐수» : LegalTerm .waterEnvironment :=
  ⟨"폐수", "제2조제4호", "“폐수”란 물에 액체성 또는 고체성의 수질오염물질이 섞여 있어 그대로는 사용할 수 없는 물을 말한다."⟩

/-- 제2조제4호의2. 정의 선언. -/
def «정의».«폐수관로» : LegalTerm .waterEnvironment :=
  ⟨"폐수관로", "제2조제4호의2", "“폐수관로”란 폐수를 사업장에서 제17호의 공공폐수처리시설로 유입시키기 위하여 제48조제1항에 따라 공공폐수처리시설을 설치ㆍ운영하는 자가 설치ㆍ관리하는 관로와 그 부속시설을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«강우유출수» : LegalTerm .waterEnvironment :=
  ⟨"강우유출수", "제2조제5호", "“강우유출수”(降雨流出水)란 비점오염원의 수질오염물질이 섞여 유출되는 빗물 또는 눈 녹은 물 등을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«불투수면» : LegalTerm .waterEnvironment :=
  ⟨"불투수면", "제2조제6호", "“불투수면”(不透水面)이란 빗물 또는 눈 녹은 물 등이 지하로 스며들 수 없게 하는 아스팔트ㆍ콘크리트 등으로 포장된 도로, 주차장, 보도 등을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«수질오염물질» : LegalTerm .waterEnvironment :=
  ⟨"수질오염물질", "제2조제7호", "“수질오염물질”이란 수질오염의 요인이 되는 물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«특정수질유해물질» : LegalTerm .waterEnvironment :=
  ⟨"특정수질유해물질", "제2조제8호", "“특정수질유해물질”이란 사람의 건강, 재산이나 동식물의 생육(生育)에 직접 또는 간접으로 위해를 줄 우려가 있는 수질오염물질로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«공공수역» : LegalTerm .waterEnvironment :=
  ⟨"공공수역", "제2조제9호", "“공공수역”이란 하천, 호소, 항만, 연안해역, 그 밖에 공공용으로 사용되는 수역과 이에 접속하여 공공용으로 사용되는 기후에너지환경부령으로 정하는 수로를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«폐수배출시설» : LegalTerm .waterEnvironment :=
  ⟨"폐수배출시설", "제2조제10호", "“폐수배출시설”이란 수질오염물질을 배출하는 시설물, 기계, 기구, 그 밖의 물체로서 기후에너지환경부령으로 정하는 것을 말한다. 다만, 「해양환경관리법」 제2조제16호 및 제17호에 따른 선박 및 해양시설은 제외한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«폐수무방류배출시설» : LegalTerm .waterEnvironment :=
  ⟨"폐수무방류배출시설", "제2조제11호", "“폐수무방류배출시설”이란 폐수배출시설에서 발생하는 폐수를 해당 사업장에서 수질오염방지시설을 이용하여 처리하거나 동일 폐수배출시설에 재이용하는 등 공공수역으로 배출하지 아니하는 폐수배출시설을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«수질오염방지시설» : LegalTerm .waterEnvironment :=
  ⟨"수질오염방지시설", "제2조제12호", "“수질오염방지시설”이란 점오염원, 비점오염원 및 기타수질오염원으로부터 배출되는 수질오염물질을 제거하거나 감소하게 하는 시설로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«비점오염저감시설» : LegalTerm .waterEnvironment :=
  ⟨"비점오염저감시설", "제2조제13호", "“비점오염저감시설”이란 수질오염방지시설 중 비점오염원으로부터 배출되는 수질오염물질을 제거하거나 감소하게 하는 시설로서 기후에너지환경부령으로 정하는 것을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«호소» : LegalTerm .waterEnvironment :=
  ⟨"호소", "제2조제14호", "“호소”란 다음 각 목의 어느 하나에 해당하는 지역으로서 만수위(滿水位)[댐의 경우에는 계획홍수위(計劃洪水位)를 말한다] 구역 안의 물과 토지를 말한다.\n가. 댐ㆍ보(洑) 또는 둑(「사방사업법」에 따른 사방시설은 제외한다) 등을 쌓아 하천 또는 계곡에 흐르는 물을 가두어 놓은 곳\n나. 하천에 흐르는 물이 자연적으로 가두어진 곳\n다. 화산활동 등으로 인하여 함몰된 지역에 물이 가두어진 곳"⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«수면관리자» : LegalTerm .waterEnvironment :=
  ⟨"수면관리자", "제2조제15호", "“수면관리자”란 다른 법령에 따라 호소를 관리하는 자를 말한다. 이 경우 동일한 호소를 관리하는 자가 둘 이상인 경우에는 「하천법」에 따른 하천관리청 외의 자가 수면관리자가 된다."⟩

/-- 제2조제15호의2. 정의 선언. -/
def «정의».«수생태계 건강성» : LegalTerm .waterEnvironment :=
  ⟨"수생태계 건강성", "제2조제15호의2", "“수생태계 건강성”이란 수생태계를 구성하고 있는 요소 중 기후에너지환경부령으로 정하는 물리적ㆍ화학적ㆍ생물적 요소들이 훼손되지 아니하고 각각 온전한 기능을 발휘할 수 있는 상태를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«상수원호소» : LegalTerm .waterEnvironment :=
  ⟨"상수원호소", "제2조제16호", "“상수원호소”란 「수도법」 제7조에 따라 지정된 상수원보호구역(이하 “상수원보호구역”이라 한다) 및 「환경정책기본법」 제38조에 따라 지정된 수질보전을 위한 특별대책지역(이하 “특별대책지역”이라 한다) 밖에 있는 호소 중 호소의 내부 또는 외부에 「수도법」 제3조제17호에 따른 취수시설(이하 “취수시설”이라 한다)을 설치하여 그 호소의 물을 먹는 물로 사용하는 호소로서 기후에너지환경부장관이 정하여 고시한 것을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«공공폐수처리시설» : LegalTerm .waterEnvironment :=
  ⟨"공공폐수처리시설", "제2조제17호", "“공공폐수처리시설”이란 공공폐수처리구역의 폐수를 처리하여 공공수역에 배출하기 위한 처리시설과 이를 보완하는 시설을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«공공폐수처리구역» : LegalTerm .waterEnvironment :=
  ⟨"공공폐수처리구역", "제2조제18호", "“공공폐수처리구역”이란 폐수를 공공폐수처리시설에 유입하여 처리할 수 있는 지역으로서 제49조제3항에 따라 기후에너지환경부장관이 지정한 구역을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«물놀이형 수경시설» : LegalTerm .waterEnvironment :=
  ⟨"물놀이형 수경시설", "제2조제19호", "“물놀이형 수경(水景)시설”이란 수돗물, 지하수 등을 인위적으로 저장 및 순환하여 이용하는 분수, 연못, 폭포, 실개천 등의 인공시설물 중 일반인에게 개방되어 이용자의 신체와 직접 접촉하여 물놀이를 하도록 설치하는 시설을 말한다. 다만, 다음 각 목의 시설은 제외한다.\n가. 「관광진흥법」 제5조제2항 또는 제4항에 따라 테마파크업의 허가를 받거나 신고를 한 자가 설치한 물놀이형 테마파크시설\n나. 「체육시설의 설치ㆍ이용에 관한 법률」 제3조에 따른 체육시설 중 수영장\n다. 기후에너지환경부령으로 정하는 바에 따라 물놀이 시설이 아니라는 것을 알리는 표지판과 울타리를 설치하거나 물놀이를 할 수 없도록 관리인을 두는 경우"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제53조제3항. 제1항의 신고·변경신고 수령일부터 수리 여부 통지 기한. -/
abbrev notice (initial change notified : Prop) (days : Nat) : Prop :=
  initial ∨ change → notified ∧ days ≤ 20

/-- 제53조제4항. 신고수리 여부 또는 처리기간 연장 미통지 시 연장·재연장을 반영한 기간 종료 다음 날 수리 간주. -/
abbrev deemedAcceptance (notified extensionNotice : Prop) (lastDay acceptedDay : Nat) : Prop :=
  ¬notified ∧ ¬extensionNotice → acceptedDay = lastDay + 1

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 수질오염물질의 총량관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제4조의5제1항. 시설별 오염부하량의 할당 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem4s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제4조의6제4항. 초과배출자에 대한 조치명령 등 중 ‘6개월 이내’. -/
abbrev bound4s6p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제5조제2항. 물환경종합정보망의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제15조제1항. 배출 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제4항. 배출 등의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제16조의2제1항. 방사성물질 등의 유입 여부 조사 중 ‘매년’의 주기. -/
abbrev annual16s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의2제2항. 방사성물질 등의 유입 여부 조사 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation16s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제1항. 상수원의 수질보전을 위한 통행제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제2항. 상수원의 수질보전을 위한 통행제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제21조의3제1항. 상수원의 수질개선을 위한 특별조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조의4제3항. 완충저류시설의 설치ㆍ관리 중 ‘5년마다’. -/
abbrev cycle21s4p3 (years : Nat) : Prop :=
  years = 5

/-- 제23조의2제1항. 국가 물환경관리기본계획의 수립 중 ‘10년마다’. -/
abbrev cycle23s2p1 (years : Nat) : Prop :=
  years = 10

/-- 제23조의2제2항. 국가 물환경관리기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems23s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제24조제1항. 대권역 물환경관리계획의 수립 중 ‘10년마다’. -/
abbrev cycle24p1 (years : Nat) : Prop :=
  years = 10

/-- 제24조제2항. 대권역 물환경관리계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems24p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제25조제1항. 중권역 물환경관리계획의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의2제1항. 중점관리저수지의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조의3제2항. 중점관리저수지의 수질 개선 등 중 ‘매년’의 주기. -/
abbrev annual31s3p2 (years : Nat) : Prop :=
  years = 1

/-- 제32조제8항. 배출허용기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제3항. 방지시설의 설치ㆍ설치면제 및 면제자 준수사항 등 중 ‘6개월 이내’. -/
abbrev bound35p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제36조제1항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제36조제2항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제37조제4항. 배출시설 등의 가동시작 신고 중 ‘10일 이내’. -/
abbrev bound37p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제38조제1항. 배출시설 및 방지시설의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제2항. 배출시설 및 방지시설의 운영 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의2제1항. 측정기기의 부착 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의3제1항. 측정기기 관련 금지행위 및 운영ㆍ관리기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의4제2항. 측정기기부착사업자등과 측정기기 관리대행업자에 대한 조치명령 등 중 ‘6개월 이내’. -/
abbrev bound38s4p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조의7. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조의8제1항. 측정기기 관리대행업자의 준수사항 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의9제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s9p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제38조의9제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound38s9p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제38조의9제1항제3호. 등록의 취소 등 중 ‘2개월 이내’. -/
abbrev bound38s9p1i3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제40조. 조업정지명령 중 ‘6개월 이내’. -/
abbrev bound40 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제42조제1항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound42p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제42조제1항제3호. 허가의 취소 등 중 ‘5년 이내’. -/
abbrev bound42p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제42조제2항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제42조제2항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound42p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제43조제1항. 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제2항. 과징금 처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제43조제2항제2호. 과징금 처분 중 ‘30일 이상’. -/
abbrev bound43p2i2 (days : Nat) : Prop :=
  days ≥ 30

/-- 제43조제2항제3호. 과징금 처분 중 ‘5일 이상’. -/
abbrev bound43p2i3 (days : Nat) : Prop :=
  days ≥ 5

/-- 제46조의2제1항. 특정수질유해물질 배출량조사 및 조사결과의 검증 중 ‘매년’의 주기. -/
abbrev annual46s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제48조제1항. 공공폐수처리시설의 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조의6제1항. 강제징수 중 ‘10일 이상’. -/
abbrev bound49s6p1 (days : Nat) : Prop :=
  days ≥ 10

/-- 제50조제1항. 공공폐수처리시설의 운영ㆍ관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의2제1항. 기술진단 등 중 ‘5년마다’. -/
abbrev cycle50s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제51조제6항. 배수설비 등의 설치 및 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제51조제9항. 배수설비 등의 설치 및 관리 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p9 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제51조의2제1항. 배수설비 등에 관한 조치명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem51s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제1항. 비점오염원의 설치신고ㆍ준수사항ㆍ개선명령 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조제3항. 비점오염원의 설치신고ㆍ준수사항ㆍ개선명령 등 중 ‘20일 이내’. -/
abbrev bound53p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제53조의2제1항. 상수원의 수질보전을 위한 비점오염저감시설 설치 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제53조의4. 성능검사 판정의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조의5제1항. 비점오염원 관리 종합대책의 수립 중 ‘5년마다’. -/
abbrev cycle53s5p1 (years : Nat) : Prop :=
  years = 5

/-- 제53조의5제2항. 비점오염원 관리 종합대책의 수립 중 각 호의 결합(모두). -/
abbrev allItems53s5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제53조의5제4항. 비점오염원 관리 종합대책의 수립 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation53s5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제53조의5제5항. 비점오염원 관리 종합대책의 수립 중 ‘매년’의 주기. -/
abbrev annual53s5p5 (years : Nat) : Prop :=
  years = 1

/-- 제56조제2항. 시행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual56p2 (years : Nat) : Prop :=
  years = 1

/-- 제60조제4항. 기타수질오염원의 설치신고 등 중 ‘5일 이내’. -/
abbrev bound60p4 (days : Nat) : Prop :=
  days ≤ 5

/-- 제60조제4항. 기타수질오염원의 설치신고 등 중 ‘4일 이내’. -/
abbrev bound60p4n2 (days : Nat) : Prop :=
  days ≤ 4

/-- 제61조의2제2항. 물놀이형 수경시설의 신고 및 관리 중 ‘10일 이내’. -/
abbrev bound61s2p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제61조의2제2항. 물놀이형 수경시설의 신고 및 관리 중 ‘5일 이내’. -/
abbrev bound61s2p2n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제63조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem63 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제64조제1항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제1항제1호. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound64p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제64조제1항제3호. 허가의 취소 등 중 ‘2년 이내’. -/
abbrev bound64p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제64조제1항제3호. 허가의 취소 등 중 ‘2년 이상’. -/
abbrev bound64p1i3n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제64조제2항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제64조제2항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound64p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제64조제2항제2호. 허가의 취소 등 중 ‘2회 이상’. -/
abbrev bound64p2i2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제64조제3항. 허가의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제64조제3항. 허가의 취소 등 중 ‘6개월 이내’. -/
abbrev bound64p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제65조제1항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제65조제1항. 권리ㆍ의무의 승계 중 ‘3개월 이내’. -/
abbrev bound65p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제65조제2항. 권리ㆍ의무의 승계 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제72조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem72 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제73조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem73 (item1 item1s2 item2 item2s2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5

/-- 제75조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem75 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조. 벌칙 중 ‘7년 이하’. -/
abbrev bound75 (years : Nat) : Prop :=
  years ≤ 7

/-- 제75조. 벌칙 중 ‘7천만원 이하’(원 단위). -/
abbrev amount75 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제76조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem76 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제76조. 벌칙 중 ‘5년 이하’. -/
abbrev bound76 (years : Nat) : Prop :=
  years ≤ 5

/-- 제76조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount76 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제77조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조. 벌칙 중 ‘3년 이하’. -/
abbrev bound77 (years : Nat) : Prop :=
  years ≤ 3

/-- 제77조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount77 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제78조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78 (item1 item2 item3 item5 item6 item7 item8 item9 item9s2 item10 item10s2 item11 item12 item13 item13s2 item13s3 item14 item15 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10 ∨ item10s2 ∨ item11 ∨ item12 ∨ item13 ∨ item13s2 ∨ item13s3 ∨ item14 ∨ item15 ∨ item17

/-- 제78조. 벌칙 중 ‘1년 이하’. -/
abbrev bound78 (years : Nat) : Prop :=
  years ≤ 1

/-- 제78조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount78 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제79조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제79조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount79 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제80조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제80조. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount80 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제81조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare81 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제82조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item2s2 item3 item3s2 item3s3 item3s4 item3s5 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제82조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제82조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item1s2 item2 item4s2 item4s3 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item4s2 ∨ item4s3 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제82조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount82p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제82조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p3 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item3s6 item4 item4s2 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item3s6 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6

/-- 제82조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount82p3 (won : Nat) : Prop :=
  won ≤ 1000000

end KoreanLaw.WaterEnvironment
