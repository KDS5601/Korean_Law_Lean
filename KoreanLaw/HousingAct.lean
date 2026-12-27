import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 주택법 -/

namespace KoreanLaw.HousingAct

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«주택» : LegalTerm .housingAct :=
  ⟨"주택", "제2조제1호", "“주택”이란 세대(世帶)의 구성원이 장기간 독립된 주거생활을 할 수 있는 구조로 된 건축물의 전부 또는 일부 및 그 부속토지를 말하며, 단독주택과 공동주택으로 구분한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«단독주택» : LegalTerm .housingAct :=
  ⟨"단독주택", "제2조제2호", "“단독주택”이란 1세대가 하나의 건축물 안에서 독립된 주거생활을 할 수 있는 구조로 된 주택을 말하며, 그 종류와 범위는 대통령령으로 정한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공동주택» : LegalTerm .housingAct :=
  ⟨"공동주택", "제2조제3호", "“공동주택”이란 건축물의 벽ㆍ복도ㆍ계단이나 그 밖의 설비 등의 전부 또는 일부를 공동으로 사용하는 각 세대가 하나의 건축물 안에서 각각 독립된 주거생활을 할 수 있는 구조로 된 주택을 말하며, 그 종류와 범위는 대통령령으로 정한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«준주택» : LegalTerm .housingAct :=
  ⟨"준주택", "제2조제4호", "“준주택”이란 주택 외의 건축물과 그 부속토지로서 주거시설로 이용가능한 시설 등을 말하며, 그 범위와 종류는 대통령령으로 정한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«국민주택» : LegalTerm .housingAct :=
  ⟨"국민주택", "제2조제5호", "“국민주택”이란 다음 각 목의 어느 하나에 해당하는 주택으로서 국민주택규모 이하인 주택을 말한다.\n가. 국가ㆍ지방자치단체, 「한국토지주택공사법」에 따른 한국토지주택공사(이하 “한국토지주택공사”라 한다) 또는 「지방공기업법」 제49조에 따라 주택사업을 목적으로 설립된 지방공사(이하 “지방공사”라 한다)가 건설하는 주택\n나. 국가ㆍ지방자치단체의 재정 또는 「주택도시기금법」에 따른 주택도시기금(이하 “주택도시기금”이라 한다)으로부터 자금을 지원받아 건설되거나 개량되는 주택"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«국민주택규모» : LegalTerm .housingAct :=
  ⟨"국민주택규모", "제2조제6호", "“국민주택규모”란 주거의 용도로만 쓰이는 면적(이하 “주거전용면적”이라 한다)이 1호(戶) 또는 1세대당 85제곱미터 이하인 주택(「수도권정비계획법」 제2조제1호에 따른 수도권을 제외한 도시지역이 아닌 읍 또는 면 지역은 1호 또는 1세대당 주거전용면적이 100제곱미터 이하인 주택을 말한다)을 말한다. 이 경우 주거전용면적의 산정방법은 국토교통부령으로 정한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«민영주택» : LegalTerm .housingAct :=
  ⟨"민영주택", "제2조제7호", "“민영주택”이란 국민주택을 제외한 주택을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«임대주택» : LegalTerm .housingAct :=
  ⟨"임대주택", "제2조제8호", "“임대주택”이란 임대를 목적으로 하는 주택으로서, 「공공주택 특별법」 제2조제1호가목에 따른 공공임대주택과 「민간임대주택에 관한 특별법」 제2조제1호에 따른 민간임대주택으로 구분한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«토지임대부 분양주택» : LegalTerm .housingAct :=
  ⟨"토지임대부 분양주택", "제2조제9호", "“토지임대부 분양주택”이란 토지의 소유권은 제15조에 따른 사업계획의 승인을 받아 토지임대부 분양주택 건설사업을 시행하는 자가 가지고, 건축물 및 복리시설(福利施設) 등에 대한 소유권[건축물의 전유부분(專有部分)에 대한 구분소유권은 이를 분양받은 자가 가지고, 건축물의 공용부분ㆍ부속건물 및 복리시설은 분양받은 자들이 공유한다]은 주택을 분양받은 자가 가지는 주택을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«사업주체» : LegalTerm .housingAct :=
  ⟨"사업주체", "제2조제10호", "“사업주체”란 제15조에 따른 주택건설사업계획 또는 대지조성사업계획의 승인을 받아 그 사업을 시행하는 다음 각 목의 자를 말한다.\n가. 국가ㆍ지방자치단체\n나. 한국토지주택공사 또는 지방공사\n다. 제4조에 따라 등록한 주택건설사업자 또는 대지조성사업자\n라. 그 밖에 이 법에 따라 주택건설사업 또는 대지조성사업을 시행하는 자"⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«주택조합» : LegalTerm .housingAct :=
  ⟨"주택조합", "제2조제11호", "“주택조합”이란 많은 수의 구성원이 제15조에 따른 사업계획의 승인을 받아 주택을 마련하거나 제66조에 따라 리모델링하기 위하여 결성하는 다음 각 목의 조합을 말한다.\n가. 지역주택조합: 다음 구분에 따른 지역에 거주하는 주민이 주택을 마련하기 위하여 설립한 조합\n1) 서울특별시ㆍ인천광역시 및 경기도\n2) 대전광역시ㆍ충청남도 및 세종특별자치시\n3) 충청북도\n4) 전남광주통합특별시\n5) 전북특별자치도\n6) 대구광역시 및 경상북도\n7) 부산광역시ㆍ울산광역시 및 경상남도\n8) 강원특별자치도\n9) 제주특별자치도\n나. 직장주택조합: 같은 직장의 근로자가 주택을 마련하기 위하여 설립한 조합\n다. 리모델링주택조합: 공동주택의 소유자가 그 주택을 리모델링하기 위하여 설립한 조합"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«주택단지» : LegalTerm .housingAct :=
  ⟨"주택단지", "제2조제12호", "“주택단지”란 제15조에 따른 주택건설사업계획 또는 대지조성사업계획의 승인을 받아 주택과 그 부대시설 및 복리시설을 건설하거나 대지를 조성하는 데 사용되는 일단(一團)의 토지를 말한다. 다만, 다음 각 목의 시설로 분리된 토지는 각각 별개의 주택단지로 본다.\n가. 철도ㆍ고속도로ㆍ자동차전용도로\n나. 폭 20미터 이상인 일반도로\n다. 폭 8미터 이상인 도시계획예정도로\n라. 가목부터 다목까지의 시설에 준하는 것으로서 대통령령으로 정하는 시설"⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«부대시설» : LegalTerm .housingAct :=
  ⟨"부대시설", "제2조제13호", "“부대시설”이란 주택에 딸린 다음 각 목의 시설 또는 설비를 말한다.\n가. 주차장, 관리사무소, 담장 및 주택단지 안의 도로\n나. 「건축법」 제2조제1항제4호에 따른 건축설비\n다. 가목 및 나목의 시설ㆍ설비에 준하는 것으로서 대통령령으로 정하는 시설 또는 설비"⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«복리시설» : LegalTerm .housingAct :=
  ⟨"복리시설", "제2조제14호", "“복리시설”이란 주택단지의 입주자 등의 생활복리를 위한 다음 각 목의 공동시설을 말한다.\n가. 어린이놀이터, 근린생활시설, 유치원, 주민운동시설 및 경로당\n나. 그 밖에 입주자 등의 생활복리를 위하여 대통령령으로 정하는 공동시설"⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«기반시설» : LegalTerm .housingAct :=
  ⟨"기반시설", "제2조제15호", "“기반시설”이란 「국토의 계획 및 이용에 관한 법률」 제2조제6호에 따른 기반시설을 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«기간시설» : LegalTerm .housingAct :=
  ⟨"기간시설", "제2조제16호", "“기간시설”(基幹施設)이란 도로ㆍ상하수도ㆍ전기시설ㆍ가스시설ㆍ통신시설ㆍ지역난방시설 등을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«간선시설» : LegalTerm .housingAct :=
  ⟨"간선시설", "제2조제17호", "“간선시설”(幹線施設)이란 도로ㆍ상하수도ㆍ전기시설ㆍ가스시설ㆍ통신시설 및 지역난방시설 등 주택단지(둘 이상의 주택단지를 동시에 개발하는 경우에는 각각의 주택단지를 말한다) 안의 기간시설을 그 주택단지 밖에 있는 같은 종류의 기간시설에 연결시키는 시설을 말한다. 다만, 가스시설ㆍ통신시설 및 지역난방시설의 경우에는 주택단지 안의 기간시설을 포함한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«공구» : LegalTerm .housingAct :=
  ⟨"공구", "제2조제18호", "“공구”란 하나의 주택단지에서 대통령령으로 정하는 기준에 따라 둘 이상으로 구분되는 일단의 구역으로, 착공신고 및 사용검사를 별도로 수행할 수 있는 구역을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«세대구분형 공동주택» : LegalTerm .housingAct :=
  ⟨"세대구분형 공동주택", "제2조제19호", "“세대구분형 공동주택”이란 공동주택의 주택 내부 공간의 일부를 세대별로 구분하여 생활이 가능한 구조로 하되, 그 구분된 공간의 일부를 구분소유 할 수 없는 주택으로서 대통령령으로 정하는 건설기준, 설치기준, 면적기준 등에 적합한 주택을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«도시형 생활주택» : LegalTerm .housingAct :=
  ⟨"도시형 생활주택", "제2조제20호", "“도시형 생활주택”이란 다음 각 목의 어느 하나에 해당하는 세대수 미만의 국민주택규모에 해당하는 주택으로서 대통령령으로 정하는 주택을 말한다.\n가. 「국토의 계획 및 이용에 관한 법률」에 따른 준주거지역, 상업지역 또는 공업지역에 건설하는 경우: 500세대. 다만, 「민간임대주택에 관한 특별법」 제2조제13호가목에 해당하는 시설로부터 500미터 거리 이내에 건설하는 경우에는 500세대 이상 700세대 미만의 세대수 중 특별시ㆍ통합특별시ㆍ광역시ㆍ특별자치시ㆍ도 또는 특별자치도(이하 “시ㆍ도”라 한다)의 조례로 달리 정하는 세대수\n나. 가목에 해당하지 아니하는 지역에 건설하는 경우: 300세대"⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«에너지절약형 친환경주택» : LegalTerm .housingAct :=
  ⟨"에너지절약형 친환경주택", "제2조제21호", "“에너지절약형 친환경주택”이란 저에너지 건물 조성기술 등 대통령령으로 정하는 기술을 이용하여 에너지 사용량을 절감하거나 이산화탄소 배출량을 저감할 수 있도록 건설된 주택을 말하며, 그 종류와 범위는 대통령령으로 정한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«건강친화형 주택» : LegalTerm .housingAct :=
  ⟨"건강친화형 주택", "제2조제22호", "“건강친화형 주택”이란 건강하고 쾌적한 실내환경의 조성을 위하여 실내공기의 오염물질 등을 최소화할 수 있도록 대통령령으로 정하는 기준에 따라 건설된 주택을 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«장수명 주택» : LegalTerm .housingAct :=
  ⟨"장수명 주택", "제2조제23호", "“장수명 주택”이란 구조적으로 오랫동안 유지ㆍ관리될 수 있는 내구성을 갖추고, 입주자의 필요에 따라 내부 구조를 쉽게 변경할 수 있는 가변성과 수리 용이성 등이 우수한 주택을 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«공공택지» : LegalTerm .housingAct :=
  ⟨"공공택지", "제2조제24호", "“공공택지”란 다음 각 목의 어느 하나에 해당하는 공공사업에 의하여 개발ㆍ조성되는 공동주택이 건설되는 용지를 말한다.\n가. 제24조제2항에 따른 국민주택건설사업 또는 대지조성사업\n나. 「택지개발촉진법」에 따른 택지개발사업. 다만, 같은 법 제7조제1항제4호에 따른 주택건설등 사업자가 같은 법 제12조제5항에 따라 활용하는 택지는 제외한다.\n다. 「산업입지 및 개발에 관한 법률」에 따른 산업단지개발사업\n라. 「공공주택 특별법」에 따른 공공주택지구조성사업\n마. 「민간임대주택에 관한 특별법」에 따른 공공지원민간임대주택 공급촉진지구 조성사업(같은 법 제23조제1항제2호에 해당하는 시행자가 같은 법 제34조에 따른 수용 또는 사용의 방식으로 시행하는 사업만 해당한다)\n바. 「도시개발법」에 따른 도시개발사업[같은 법 제11조제1항제1호부터 제4호까지의 시행자 또는 같은 항 제11호에 해당하는 시행자(같은 법 제11조제1항제1호부터 제4호까지의 시행자가 100분의 50을 초과하여 출자한 경우에 한정한다)가 같은 법 제21조에 따른 수용 또는 사용의 방식으로 시행하는 사업과 혼용방식 중 수용 또는 사용의 방식이 적용되는 구역에서 시행하는 사업만 해당한다]\n사. 「경제자유구역의 지정 및 운영에 관한 특별법」에 따른 경제자유구역개발사업(수용 또는 사용의 방식으로 시행하는 사업과 혼용방식 중 수용 또는 사용의 방식이 적용되는 구역에서 시행하는 사업만 해당한다)\n아. 「혁신도시 조성 및 발전에 관한 특별법」에 따른 혁신도시개발사업\n자. 「신행정수도 후속대책을 위한 연기ㆍ공주지역 행정중심복합도시 건설을 위한 특별법」에 따른 행정중심복합도시건설사업\n차. 「공익사업을 위한 토지 등의 취득 및 보상에 관한 법률」 제4조에 따른 공익사업으로서 대통령령으로 정하는 사업"⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«리모델링» : LegalTerm .housingAct :=
  ⟨"리모델링", "제2조제25호", "“리모델링”이란 제66조제1항 및 제2항에 따라 건축물의 노후화 억제 또는 기능 향상 등을 위한 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 대수선(大修繕)\n나. 제49조에 따른 사용검사일(주택단지 안의 공동주택 전부에 대하여 임시사용승인을 받은 경우에는 그 임시사용승인일을 말한다) 또는 「건축법」 제22조에 따른 사용승인일부터 15년[15년 이상 20년 미만의 연수 중 시ㆍ도의 조례로 정하는 경우에는 그 연수로 한다]이 지난 공동주택을 각 세대의 주거전용면적(「건축법」 제38조에 따른 건축물대장 중 집합건축물대장의 전유부분의 면적을 말한다)의 30퍼센트 이내(세대의 주거전용면적이 85제곱미터 미만인 경우에는 40퍼센트 이내)에서 증축하는 행위. 이 경우 공동주택의 기능 향상 등을 위하여 공용부분에 대하여도 별도로 증축할 수 있고, 입주자 공유가 아닌 복리시설은 기존 건축물 연면적 합계의 30퍼센트 이내에서 대통령령으로 정하는 범위에서 증축(전부 또는 일부를 해체하고 새롭게 설치하는 것을 포함한다)할 수 있다.\n다. 나목에 따른 각 세대의 증축 가능 면적을 합산한 면적의 범위에서 기존 세대수의 15퍼센트 이내에서 세대수를 증가하거나 주거전용면적이 85제곱미터를 초과하는 세대를 각각 소유권의 목적으로 할 수 있는 두 개 이상의 부분으로 분할하여 기존 세대수의 5퍼센트 이내에서 추가로 세대수를 증가하는 증축 행위(이하 “세대수 증가형 리모델링”이라 한다). 다만, 수직으로 증축하는 행위(이하 “수직증축형 리모델링”이라 한다)는 다음 요건을 모두 충족하는 경우로 한정한다.\n1) 최대 3개층 이하로서 대통령령으로 정하는 범위에서 증축할 것\n2) 리모델링 대상 건축물의 구조도 보유 등 대통령령으로 정하는 요건을 갖출 것"⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«리모델링 기본계획» : LegalTerm .housingAct :=
  ⟨"리모델링 기본계획", "제2조제26호", "“리모델링 기본계획”이란 세대수 증가형 리모델링으로 인한 도시과밀, 이주수요 집중 등을 체계적으로 관리하기 위하여 수립하는 계획을 말한다."⟩

/-- 제2조제27호. 정의 선언. -/
def «정의».«입주자» : LegalTerm .housingAct :=
  ⟨"입주자", "제2조제27호", "“입주자”란 다음 각 목의 구분에 따른 자를 말한다.\n가. 제8조ㆍ제54조ㆍ제57조의2ㆍ제64조ㆍ제88조ㆍ제91조 및 제104조의 경우: 주택을 공급받는 자\n나. 제66조의 경우: 주택의 소유자 또는 그 소유자를 대리하는 배우자 및 직계존비속"⟩

/-- 제2조제28호. 정의 선언. -/
def «정의».«사용자» : LegalTerm .housingAct :=
  ⟨"사용자", "제2조제28호", "“사용자”란 「공동주택관리법」 제2조제6호에 따른 사용자를 말한다."⟩

/-- 제2조제29호. 정의 선언. -/
def «정의».«관리주체» : LegalTerm .housingAct :=
  ⟨"관리주체", "제2조제29호", "“관리주체”란 「공동주택관리법」 제2조제10호에 따른 관리주체를 말한다."⟩

/-- 제56조제2항. 정의 선언. -/
def «정의».«입주자저축» : LegalTerm .housingAct :=
  ⟨"입주자저축", "제56조제2항", "제1항에서 “입주자저축”이란 국민주택과 민영주택을 공급받기 위하여 가입하는 주택청약종합저축을 말한다."⟩

/-- 제59조제1항. 설치 선언. -/
def «설치».«분양가심사위원회» : Institution .housingAct :=
  ⟨"분양가심사위원회", "제59조제1항", .required, "시장ㆍ군수ㆍ구청장은 제57조에 관한 사항을 심의하기 위하여 분양가심사위원회를 설치ㆍ운영하여야 한다."⟩

/-- 제61조제2항. 정의 선언. -/
def «정의».«소유권이전등기를 신청할 수 있는 날» : LegalTerm .housingAct :=
  ⟨"소유권이전등기를 신청할 수 있는 날", "제61조제2항", "제1항에서 “소유권이전등기를 신청할 수 있는 날”이란 사업주체가 입주예정자에게 통보한 입주가능일을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제93조제2항. 검사계획의 사전 통지와 긴급ㆍ검사목적 달성 곤란 예외. -/
abbrev inspectionNotice (urgent defeatsPurpose notified : Prop) (daysBefore : Nat) : Prop :=
  urgent ∨ defeatsPurpose ∨ (notified ∧ 7 ≤ daysBefore)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 등록사업자의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제8조제1항. 주택건설사업의 등록말소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제8조제1항. 주택건설사업의 등록말소 등 중 ‘1년 이내’. -/
abbrev bound8p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제8조제1항제4호. 주택건설사업의 등록말소 등 중 ‘6개월 이내’. -/
abbrev bound8p1i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제1항. 영업실적 등의 제출 중 ‘1년 이상’. -/
abbrev bound10p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제10조제1항. 영업실적 등의 제출 중 ‘매년’의 주기. -/
abbrev annual10p1 (years : Nat) : Prop :=
  years = 1

/-- 제11조제2항. 주택조합의 설립 등 중 각 호의 결합(모두). -/
abbrev allItems11p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제11조제3항제1호. 주택조합의 설립 등 중 ‘3분의 2 이상’. -/
abbrev ratio11p3i1 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제3항제2호. 주택조합의 설립 등 중 ‘3분의 2 이상’. -/
abbrev ratio11p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조제3항제3호. 주택조합의 설립 등 중 ‘3분의 2 이상’. -/
abbrev ratio11p3i3 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제11조의2제1항. 주택조합업무의 대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s2p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제11조의3제5항. 조합원 모집 신고 및 공개모집 중 각 호의 결합(어느 하나). -/
abbrev anyItem11s3p5 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제11조의5제1항. 조합원 모집 광고 등에 관한 준수사항 중 각 호의 결합(모두). -/
abbrev allItems11s5p1 (item1 item2 item3 item3s2 item3s3 item3s4 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item3s2 ∧ item3s3 ∧ item3s4 ∧ item4

/-- 제11조의6제2항. 조합 가입 철회 및 가입비 등의 반환 중 ‘30일 이내’. -/
abbrev bound11s6p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제11조의6제4항. 조합 가입 철회 및 가입비 등의 반환 중 ‘7일 이내’. -/
abbrev bound11s6p4 (days : Nat) : Prop :=
  days ≤ 7

/-- 제11조의6제5항. 조합 가입 철회 및 가입비 등의 반환 중 ‘10일 이내’. -/
abbrev bound11s6p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제12조제2항. 실적보고 및 관련 자료의 공개 중 ‘15일 이내’. -/
abbrev bound12p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제12조제3항. 실적보고 및 관련 자료의 공개 중 ‘15일 이내’. -/
abbrev bound12p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제12조제4항. 실적보고 및 관련 자료의 공개 중 ‘매년’의 주기. -/
abbrev annual12p4 (years : Nat) : Prop :=
  years = 1

/-- 제12조의2제2항. 주택조합 사업비의 총회의결 등 중 ‘3분의 2 이상’. -/
abbrev ratio12s2p2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제12조의2제2항. 주택조합 사업비의 총회의결 등 중 ‘3분의 2 이상’. -/
abbrev ratio12s2p2n2 (part base : Nat) : Prop :=
  0 < base ∧ 3 * part ≥ 2 * base

/-- 제13조제1항. 조합임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제2항. 조합임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조제2항. 주택조합에 대한 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제14조의2제4항. 주택조합의 해산 등 중 ‘5분의 1 이상’. -/
abbrev ratio14s2p4 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제14조의2제5항. 주택조합의 해산 등 중 ‘6개월 이내’. -/
abbrev bound14s2p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제14조의5제1항. 공사비 검증요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의5제1항제1호. 공사비 검증요청 등 중 ‘5분의 1 이상’. -/
abbrev ratio14s5p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 5 * part ≥ 1 * base

/-- 제14조의5제1항제3호. 공사비 검증요청 등 중 ‘100분의 3 이상’. -/
abbrev ratio14s5p1i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제14조의5제2항. 공사비 검증요청 등 중 ‘30일 이내’. -/
abbrev bound14s5p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제14조의5제2항. 공사비 검증요청 등 중 ‘30일 이내’. -/
abbrev bound14s5p2n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제16조제1항제1호. 사업계획의 이행 및 취소 등 중 ‘5년 이내’. -/
abbrev bound16p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조제3항. 사업계획의 이행 및 취소 등 중 ‘20일 이내’. -/
abbrev bound16p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제16조제4항. 사업계획의 이행 및 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조제5항. 사업계획의 통합심의 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제19조제3항. 다른 법률에 따른 인가ㆍ허가 등의 의제 등 중 ‘20일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 20

/-- 제22조제1항. 매도청구 등 중 ‘3개월 이상’. -/
abbrev bound22p1 (months : Nat) : Prop :=
  months ≥ 3

/-- 제23조제1항. 소유자를 확인하기 곤란한 대지 등에 대한 처분 중 ‘30일 이상’. -/
abbrev bound23p1 (days : Nat) : Prop :=
  days ≥ 30

/-- 제23조제3항. 소유자를 확인하기 곤란한 대지 등에 대한 처분 중 ‘2인 이상’. -/
abbrev bound23p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제30조제1항. 국공유지 등의 우선 매각 및 임대 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제2항. 국공유지 등의 우선 매각 및 임대 중 ‘2년 이내’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제41조제2항. 바닥충격음 성능등급 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제5항. 바닥충격음 성능등급 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제41조제5항제4호. 바닥충격음 성능등급 인정 등 중 ‘2년 이상’. -/
abbrev bound41p5i4 (years : Nat) : Prop :=
  years ≥ 2

/-- 제41조의2제9항. 바닥충격음 성능검사 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation41s2p9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제41조의2제10항. 바닥충격음 성능검사 등 중 ‘매년’의 주기. -/
abbrev annual41s2p10 (years : Nat) : Prop :=
  years = 1

/-- 제42조제5항. 소음방지대책의 수립 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제3항. 감리자의 업무 등 중 ‘7일 이내’. -/
abbrev bound44p3 (days : Nat) : Prop :=
  days ≤ 7

/-- 제46조제1항. 건축구조기술사와의 협력 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제48조의3제4항. 품질점검단의 설치 및 운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48s3p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제48조의3제5항. 품질점검단의 설치 및 운영 등 중 ‘2년 이상’. -/
abbrev bound48s3p5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제51조제1항. 공업화주택의 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem51p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제52조. 공업화주택의 인정취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem52 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제54조제5항. 주택의 공급 중 ‘2년 이상’. -/
abbrev bound54p5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제54조제8항. 주택의 공급 중 ‘2년 이상’. -/
abbrev bound54p8 (years : Nat) : Prop :=
  years ≥ 2

/-- 제54조의2제2항. 주택의 공급업무의 대행 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem54s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제57조제1항. 주택의 분양가격 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제2항. 주택의 분양가격 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 item4 item4s2 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7

/-- 제57조의2제1항. 분양가상한제 적용주택 등의 입주자의 거주의무 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57s2p1 (item1 item4 : Prop) : Prop :=
  item1 ∨ item4

/-- 제57조의2제1항. 분양가상한제 적용주택 등의 입주자의 거주의무 등 중 ‘3년 이내’. -/
abbrev bound57s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제57조의2제1항. 분양가상한제 적용주택 등의 입주자의 거주의무 등 중 ‘5년 이내’. -/
abbrev bound57s2p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제57조의3제2항. 분양가상한제 적용주택 등의 거주실태 조사 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation57s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조제3항. 분양가심사위원회의 운영 등 중 ‘10명 이내’. -/
abbrev bound59p3 (people : Nat) : Prop :=
  people ≤ 10

/-- 제60조제2항. 견본주택의 건축기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제1항. 저당권설정 등의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제62조제2항. 사용검사 후 매도청구 등 중 ‘4분의 3 이상’. -/
abbrev ratio62p2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 3 * base

/-- 제62조제5항. 사용검사 후 매도청구 등 중 ‘2년 이내’. -/
abbrev bound62p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제63조제8항. 투기과열지구의 지정 및 해제 중 ‘40일 이내’. -/
abbrev bound63p8 (days : Nat) : Prop :=
  days ≤ 40

/-- 제63조의2제1항. 조정대상지역의 지정 및 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제1항. 주택의 전매행위 제한 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제64조제1항. 주택의 전매행위 제한 등 중 ‘10년 이내’. -/
abbrev bound64p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제65조제1항. 공급질서 교란 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제65조제2항. 공급질서 교란 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem65p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조제1항. 리모델링 기본계획 수립절차 중 ‘14일 이상’. -/
abbrev bound72p1 (days : Nat) : Prop :=
  days ≥ 14

/-- 제72조제1항. 리모델링 기본계획 수립절차 중 ‘30일 이내’. -/
abbrev bound72p1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제72조제1항. 리모델링 기본계획 수립절차 중 ‘30일 이내’. -/
abbrev bound72p1n3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제72조제3항. 리모델링 기본계획 수립절차 중 ‘30일 이내’. -/
abbrev bound72p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제73조제2항. 리모델링 기본계획의 고시 등 중 ‘5년마다’. -/
abbrev cycle73p2 (years : Nat) : Prop :=
  years = 5

/-- 제74조제1항. 세대수 증가형 리모델링의 시기 조정 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제74조제2항. 세대수 증가형 리모델링의 시기 조정 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제76조제4항. 공동주택 리모델링에 따른 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조. 부정행위 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem77 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제78조제1항. 토지임대부 분양주택의 토지에 관한 임대차 관계 중 ‘40년 이내’. -/
abbrev bound78p1 (years : Nat) : Prop :=
  years ≤ 40

/-- 제86조제1항. 협회의 설립인가 등 중 ‘50인 이상’. -/
abbrev bound86p1 (people : Nat) : Prop :=
  people ≥ 50

/-- 제93조제1항. 보고ㆍ검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem93p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제93조제1항. 보고ㆍ검사 등 중 ‘30일 이내’. -/
abbrev bound93p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제93조의2제1항. 보고ㆍ검사 등에 따른 자료요청 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation93s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제96조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem96 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제97조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem97 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제98조제1항. 벌칙 중 ‘10년 이하’. -/
abbrev bound98p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제98조제2항. 벌칙 중 ‘3년 이상’. -/
abbrev bound98p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제99조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound99p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount99p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제99조제2항. 벌칙 중 ‘10년 이하’. -/
abbrev bound99p2 (years : Nat) : Prop :=
  years ≤ 10

/-- 제99조제2항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount99p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제100조. 벌칙 중 ‘5년 이하’. -/
abbrev bound100 (years : Nat) : Prop :=
  years ≤ 5

/-- 제100조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount100 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제101조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem101 (item1 item1s2 item1s3 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제101조. 벌칙 중 ‘3년 이하’. -/
abbrev bound101 (years : Nat) : Prop :=
  years ≤ 3

/-- 제101조. 벌칙 중 ‘3년 이하’. -/
abbrev bound101n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제101조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount101 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제102조. 벌칙 중 ‘2년 이하’. -/
abbrev bound102 (years : Nat) : Prop :=
  years ≤ 2

/-- 제102조. 벌칙 중 ‘2년 이하’. -/
abbrev bound102n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제102조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount102 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제103조. 벌칙 중 ‘2년 이하’. -/
abbrev bound103 (years : Nat) : Prop :=
  years ≤ 2

/-- 제103조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount103 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제104조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem104 (item1 item1s2 item1s3 item2 item3 item4s2 item4s3 item4s4 item4s5 item4s6 item6 item7 item8 item9 item10 item11 item12 item12s2 item12s3 item12s4 item13 item14 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item4s6 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item12s3 ∨ item12s4 ∨ item13 ∨ item14

/-- 제104조. 벌칙 중 ‘1년 이하’. -/
abbrev bound104 (years : Nat) : Prop :=
  years ≤ 1

/-- 제104조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount104 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제105조제1항. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount105p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제105조제1항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare105p1 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제105조제2항. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare105p2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제106조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제106조제1항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount106p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제106조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p2 (item1 item2 item3 item4 item5 item5s2 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item6

/-- 제106조제2항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount106p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제106조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p3 (item1 item2 item2s2 item2s3 item3 item3s2 item4 item4s2 item4s3 item4s4 item4s5 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item5 ∨ item6 ∨ item7

/-- 제106조제3항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount106p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제106조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조제4항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount106p4 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.HousingAct
