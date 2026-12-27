import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 항공안전법 -/

namespace KoreanLaw.AviationSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«항공기» : LegalTerm .aviationSafety :=
  ⟨"항공기", "제2조제1호", "“항공기”란 공기의 반작용(지표면 또는 수면에 대한 공기의 반작용은 제외한다. 이하 같다)으로 뜰 수 있는 기기로서 최대이륙중량, 좌석 수 등 국토교통부령으로 정하는 기준에 해당하는 다음 각 목의 기기와 그 밖에 대통령령으로 정하는 기기를 말한다.\n가. 비행기\n나. 헬리콥터\n다. 비행선\n라. 활공기(滑空機)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«경량항공기» : LegalTerm .aviationSafety :=
  ⟨"경량항공기", "제2조제2호", "“경량항공기”란 항공기 외에 공기의 반작용으로 뜰 수 있는 기기로서 최대이륙중량, 좌석 수 등 국토교통부령으로 정하는 기준에 해당하는 비행기, 헬리콥터, 자이로플레인(gyroplane) 및 동력패러슈트(powered parachute) 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«초경량비행장치» : LegalTerm .aviationSafety :=
  ⟨"초경량비행장치", "제2조제3호", "“초경량비행장치”란 항공기와 경량항공기 외에 공기의 반작용으로 뜰 수 있는 장치로서 자체중량, 좌석 수 등 국토교통부령으로 정하는 기준에 해당하는 동력비행장치, 행글라이더, 패러글라이더, 기구류 및 무인비행장치 등을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«국가기관등항공기» : LegalTerm .aviationSafety :=
  ⟨"국가기관등항공기", "제2조제4호", "“국가기관등항공기”란 국가, 지방자치단체, 그 밖에 「공공기관의 운영에 관한 법률」에 따른 공공기관으로서 대통령령으로 정하는 공공기관(이하 “국가기관등”이라 한다)이 소유하거나 임차(賃借)한 항공기로서 다음 각 목의 어느 하나에 해당하는 업무를 수행하기 위하여 사용되는 항공기를 말한다. 다만, 군용ㆍ경찰용ㆍ세관용 항공기는 제외한다.\n가. 재난ㆍ재해 등으로 인한 수색(搜索)ㆍ구조\n나. 산불의 진화 및 예방\n다. 응급환자의 후송 등 구조ㆍ구급활동\n라. 그 밖에 공공의 안녕과 질서유지를 위하여 필요한 업무"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«항공업무» : LegalTerm .aviationSafety :=
  ⟨"항공업무", "제2조제5호", "“항공업무”란 다음 각 목의 어느 하나에 해당하는 업무를 말한다.\n가. 항공기의 운항(무선설비의 조작을 포함한다) 업무(제46조에 따른 항공기 조종연습은 제외한다)\n나. 항공교통관제 업무\n다. 항공기의 운항관리 업무\n라. 정비ㆍ수리ㆍ개조(이하 “정비등”이라 한다)된 항공기ㆍ발동기ㆍ프로펠러(이하 “항공기등”이라 한다), 장비품 또는 부품에 대하여 안전하게 운용할 수 있는 성능(이하 “감항성”이라 한다)이 있는지를 확인하는 업무 및 경량항공기 또는 그 장비품ㆍ부품의 정비사항을 확인하는 업무"⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«항공교통관제 업무» : LegalTerm .aviationSafety :=
  ⟨"항공교통관제 업무", "제2조제5호의2", "“항공교통관제 업무”란 항공기(경량항공기를 포함한다. 이하 이 호에서 같다) 간 또는 항공기와 장애물 간 충돌을 방지하고 항공교통 질서를 유지 및 촉진하기 위하여 유선ㆍ무선 통신 등을 이용하는 업무로서 다음 각 목의 어느 하나에 해당하는 업무를 말한다. 다만, 제47조에 따른 항공교통관제연습은 제외한다.\n가. 비행장관제업무: 비행장 또는 공항의 기동지역(유도로 및 활주로를 말한다) 및 주위 공역(空域)에서 운항하는 항공기의 이동을 관찰하고, 항공기에 항공교통과 안전에 관한 지시 또는 안내를 하거나 정보를 전달하는 업무\n나. 접근관제업무: 비행장 또는 공항을 출발하거나 비행장 또는 공항에 도착하는 항공기의 이동을 관찰하고, 항공기에 항공교통과 안전에 관한 지시 또는 안내를 하거나 정보를 전달하는 업무\n다. 지역관제업무: 관제구(접근관제업무가 제공되는 관제구는 제외한다)를 비행하는 항공기의 이동을 관찰하고, 항공기에 항공교통과 안전에 관한 지시 또는 안내를 하거나 정보를 전달하는 업무\n라. 그 밖에 가목부터 다목까지의 업무를 보조하는 업무 등 국토교통부령으로 정하는 업무"⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«항공기사고» : LegalTerm .aviationSafety :=
  ⟨"항공기사고", "제2조제6호", "“항공기사고”란 사람이 비행을 목적으로 항공기에 탑승하였을 때부터 탑승한 모든 사람이 항공기에서 내릴 때까지[사람이 탑승하지 아니하고 원격조종 등의 방법으로 비행하는 항공기(이하 “무인항공기”라 한다)의 경우에는 비행을 목적으로 움직이는 순간부터 비행이 종료되어 발동기가 정지되는 순간까지를 말한다] 항공기의 운항과 관련하여 발생한 다음 각 목의 어느 하나에 해당하는 것으로서 국토교통부령으로 정하는 것을 말한다.\n가. 사람의 사망, 중상 또는 행방불명\n나. 항공기의 파손 또는 구조적 손상\n다. 항공기의 위치를 확인할 수 없거나 항공기에 접근이 불가능한 경우"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«경량항공기사고» : LegalTerm .aviationSafety :=
  ⟨"경량항공기사고", "제2조제7호", "“경량항공기사고”란 비행을 목적으로 경량항공기의 발동기가 시동되는 순간부터 비행이 종료되어 발동기가 정지되는 순간까지 발생한 다음 각 목의 어느 하나에 해당하는 것으로서 국토교통부령으로 정하는 것을 말한다.\n가. 경량항공기에 의한 사람의 사망, 중상 또는 행방불명\n나. 경량항공기의 추락, 충돌 또는 화재 발생\n다. 경량항공기의 위치를 확인할 수 없거나 경량항공기에 접근이 불가능한 경우"⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«초경량비행장치사고» : LegalTerm .aviationSafety :=
  ⟨"초경량비행장치사고", "제2조제8호", "“초경량비행장치사고”란 초경량비행장치를 사용하여 비행을 목적으로 이륙[이수(離水)를 포함한다. 이하 같다]하는 순간부터 착륙[착수(着水)를 포함한다. 이하 같다]하는 순간까지 발생한 다음 각 목의 어느 하나에 해당하는 것으로서 국토교통부령으로 정하는 것을 말한다.\n가. 초경량비행장치에 의한 사람의 사망, 중상 또는 행방불명\n나. 초경량비행장치의 추락, 충돌 또는 화재 발생\n다. 초경량비행장치의 위치를 확인할 수 없거나 초경량비행장치에 접근이 불가능한 경우"⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«항공기준사고» : LegalTerm .aviationSafety :=
  ⟨"항공기준사고", "제2조제9호", "“항공기준사고”(航空機準事故)란 항공안전에 중대한 위해를 끼쳐 항공기사고로 이어질 수 있었던 것으로서 국토교통부령으로 정하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«항공안전장애» : LegalTerm .aviationSafety :=
  ⟨"항공안전장애", "제2조제10호", "“항공안전장애”란 항공기사고 및 항공기준사고 외에 항공기의 운항 등과 관련하여 항공안전에 영향을 미치거나 미칠 우려가 있는 것을 말한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«항공안전위해요인» : LegalTerm .aviationSafety :=
  ⟨"항공안전위해요인", "제2조제10호의2", "“항공안전위해요인”이란 항공기사고, 항공기준사고 또는 항공안전장애를 발생시킬 수 있거나 발생 가능성의 확대에 기여할 수 있는 상황, 상태 또는 물적ㆍ인적요인 등을 말한다."⟩

/-- 제2조제10호의3. 정의 선언. -/
def «정의».«위험도» : LegalTerm .aviationSafety :=
  ⟨"위험도", "제2조제10호의3", "“위험도”(Safety risk)란 항공안전위해요인이 항공안전을 저해하는 사례로 발전할 가능성과 그 심각도를 말한다."⟩

/-- 제2조제10호의4. 정의 선언. -/
def «정의».«항공안전데이터» : LegalTerm .aviationSafety :=
  ⟨"항공안전데이터", "제2조제10호의4", "“항공안전데이터”란 항공안전의 유지 또는 증진 등을 위하여 사용되는 다음 각 목의 자료를 말한다.\n가. 제33조에 따른 항공기 등에 발생한 고장, 결함 또는 기능장애에 관한 보고\n나. 제58조제4항에 따른 비행자료 및 분석결과\n다. 제58조제5항에 따른 레이더 자료 및 분석결과\n라. 제59조 및 제61조에 따라 보고된 자료\n마. 제60조 및 「항공ㆍ철도 사고조사에 관한 법률」 제19조에 따른 조사결과\n바. 제132조에 따른 항공안전 활동 과정에서 수집된 자료 및 결과보고\n사. 「기상법」 제12조에 따른 기상업무에 관한 정보\n아. 「항공사업법」 제2조제34호에 따른 공항운영자(이하 “공항운영자”라 한다)가 항공안전관리를 위해 수집ㆍ관리하는 자료 등\n자. 「항공사업법」 제6조제1항 각 호에 따라 구축된 시스템에서 관리되는 정보\n차. 「항공사업법」 제68조제4항에 따른 업무수행 중 수집한 정보ㆍ통계 등\n카. 항공안전을 위해 국제기구 또는 외국정부 등이 우리나라와 공유한 자료\n타. 그 밖에 국토교통부령으로 정하는 자료"⟩

/-- 제2조제10호의5. 정의 선언. -/
def «정의».«항공안전정보» : LegalTerm .aviationSafety :=
  ⟨"항공안전정보", "제2조제10호의5", "“항공안전정보”란 항공안전데이터를 안전관리 목적으로 사용하기 위하여 가공(加工)ㆍ정리ㆍ분석한 것을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«비행정보구역» : LegalTerm .aviationSafety :=
  ⟨"비행정보구역", "제2조제11호", "“비행정보구역”이란 항공기, 경량항공기 또는 초경량비행장치의 안전하고 효율적인 비행과 수색 또는 구조에 필요한 정보를 제공하기 위한 공역으로서 「국제민간항공협약」 및 같은 협약 부속서에 따라 국토교통부장관이 그 명칭, 수직 및 수평 범위를 지정ㆍ공고한 공역을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«영공» : LegalTerm .aviationSafety :=
  ⟨"영공", "제2조제12호", "“영공”(領空)이란 대한민국의 영토와 「영해 및 접속수역법」에 따른 내수 및 영해의 상공을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«항공로» : LegalTerm .aviationSafety :=
  ⟨"항공로", "제2조제13호", "“항공로”(航空路)란 국토교통부장관이 항공기, 경량항공기 또는 초경량비행장치의 항행에 적합하다고 지정한 지구의 표면상에 표시한 공간의 길을 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«항공종사자» : LegalTerm .aviationSafety :=
  ⟨"항공종사자", "제2조제14호", "“항공종사자”란 제34조제1항에 따른 항공종사자 자격증명을 받은 사람을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«모의비행훈련장치» : LegalTerm .aviationSafety :=
  ⟨"모의비행훈련장치", "제2조제15호", "“모의비행훈련장치”란 항공기의 조종실을 동일 또는 유사하게 모방한 장치로서 국토교통부령으로 정하는 장치를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«운항승무원» : LegalTerm .aviationSafety :=
  ⟨"운항승무원", "제2조제16호", "“운항승무원”이란 제35조제1호부터 제6호까지의 어느 하나에 해당하는 자격증명을 받은 사람으로서 항공기에 탑승하여 항공업무에 종사하는 사람을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«객실승무원» : LegalTerm .aviationSafety :=
  ⟨"객실승무원", "제2조제17호", "“객실승무원”이란 항공기에 탑승하여 비상시 승객을 탈출시키는 등 승객의 안전을 위한 업무를 수행하는 사람을 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«계기비행» : LegalTerm .aviationSafety :=
  ⟨"계기비행", "제2조제18호", "“계기비행”(計器飛行)이란 항공기의 자세ㆍ고도ㆍ위치 및 비행방향의 측정을 항공기에 장착된 계기에만 의존하여 비행하는 것을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«계기비행방식» : LegalTerm .aviationSafety :=
  ⟨"계기비행방식", "제2조제19호", "“계기비행방식”이란 계기비행을 하는 사람이 제84조제1항에 따라 국토교통부장관 또는 제85조제1항에 따른 항공교통업무증명(이하 “항공교통업무증명”이라 한다)을 받은 자가 지시하는 이동ㆍ이륙ㆍ착륙의 순서 및 시기와 비행의 방법에 따라 비행하는 방식을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«피로위험관리시스템» : LegalTerm .aviationSafety :=
  ⟨"피로위험관리시스템", "제2조제20호", "“피로위험관리시스템”이란 운항승무원과 객실승무원이 충분한 주의력이 있는 상태에서 해당 업무를 할 수 있도록 피로와 관련한 위험요소를 경험과 과학적 원리 및 지식에 기초하여 지속적으로 감독하고 관리하는 시스템을 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«비행장» : LegalTerm .aviationSafety :=
  ⟨"비행장", "제2조제21호", "“비행장”이란 「공항시설법」 제2조제2호에 따른 비행장을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«공항» : LegalTerm .aviationSafety :=
  ⟨"공항", "제2조제22호", "“공항”이란 「공항시설법」 제2조제3호에 따른 공항을 말한다."⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«공항시설» : LegalTerm .aviationSafety :=
  ⟨"공항시설", "제2조제23호", "“공항시설”이란 「공항시설법」 제2조제7호에 따른 공항시설을 말한다."⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«항행안전시설» : LegalTerm .aviationSafety :=
  ⟨"항행안전시설", "제2조제24호", "“항행안전시설”이란 「공항시설법」 제2조제15호에 따른 항행안전시설을 말한다."⟩

/-- 제2조제24호의2. 정의 선언. -/
def «정의».«항공교통관리» : LegalTerm .aviationSafety :=
  ⟨"항공교통관리", "제2조제24호의2", "“항공교통관리”란 항공교통 및 공역을 안전하고 효율적인 방법으로 통합 관리하는 업무로서 다음 각 목의 업무를 말한다.\n가. 제78조에 따른 공역 등의 지정 등에 관한 업무\n나. 제83조에 따른 항공교통업무\n다. 제83조의2에 따른 항공교통흐름 관리업무"⟩

/-- 제2조제24호의3. 정의 선언. -/
def «정의».«항공교통데이터» : LegalTerm .aviationSafety :=
  ⟨"항공교통데이터", "제2조제24호의3", "“항공교통데이터”란 항공교통관리에 필요한 다음 각 목의 자료를 말한다.\n가. 외국정부 또는 국제기구와 항공교통관리를 위하여 항공기 비행정보 등 상호 공유ㆍ교환하는 자료\n나. 공역관리를 위하여 항공교통관제업무 기관 등이 생성ㆍ관리하는 자료\n다. 제58조제5항에 따른 레이더 자료 및 분석결과\n라. 제67조제2항제4호에 따라 항공기를 운항하려는 자가 작성ㆍ제출하여야 하는 비행계획 및 이와 관련된 자료\n마. 제83조의2에 따른 항공교통흐름 관리를 위하여 필요한 자료\n바. 제89조에 따른 항공정보 및 항공지도를 제공하기 위하여 필요한 자료\n사. 공항시설 중 항공기의 이륙ㆍ착륙과 관련된 시설로서 활주로 등 국토교통부령으로 정하는 시설에서 생성ㆍ사용되는 자료\n아. 「공항시설법」 제2조제17호에 따른 항행안전무선시설에서 생성ㆍ사용되는 항공기 위치 등에 관한 자료\n자. 항공기의 공항 내 이동시간 자료 및 항공교통통계 등 공항운영자가 항공기 운항관리를 위하여 생산하는 자료\n차. 「항공사업법」 제18조에 따른 운항시각에 관한 자료\n카. 「기상법」 제14조의2에 따른 항공기상예보 및 항공기상특보 등의 항공기상자료"⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«관제권» : LegalTerm .aviationSafety :=
  ⟨"관제권", "제2조제25호", "“관제권”(管制圈)이란 비행장 또는 공항과 그 주변의 공역으로서 항공교통의 안전을 위하여 국토교통부장관이 지정ㆍ공고한 공역을 말한다."⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«관제구» : LegalTerm .aviationSafety :=
  ⟨"관제구", "제2조제26호", "“관제구”(管制區)란 지표면 또는 수면으로부터 200미터 이상 높이의 공역으로서 항공교통의 안전을 위하여 국토교통부장관이 지정ㆍ공고한 공역을 말한다."⟩

/-- 제2조제26호의2. 정의 선언. -/
def «정의».«항공교통관제시설» : LegalTerm .aviationSafety :=
  ⟨"항공교통관제시설", "제2조제26호의2", "“항공교통관제시설”이란 항공교통관제 업무를 수행하기 위하여 설치한 비행장관제탑, 접근관제시설, 지역관제시설 등의 시설로서 국토교통부령으로 정하는 시설을 말한다."⟩

/-- 제2조제27호. 정의 선언. -/
def «정의».«항공운송사업» : LegalTerm .aviationSafety :=
  ⟨"항공운송사업", "제2조제27호", "“항공운송사업”이란 「항공사업법」 제2조제7호에 따른 항공운송사업을 말한다."⟩

/-- 제2조제28호. 정의 선언. -/
def «정의».«항공운송사업자» : LegalTerm .aviationSafety :=
  ⟨"항공운송사업자", "제2조제28호", "“항공운송사업자”란 「항공사업법」 제2조제8호에 따른 항공운송사업자를 말한다."⟩

/-- 제2조제29호. 정의 선언. -/
def «정의».«항공기사용사업» : LegalTerm .aviationSafety :=
  ⟨"항공기사용사업", "제2조제29호", "“항공기사용사업”이란 「항공사업법」 제2조제15호에 따른 항공기사용사업을 말한다."⟩

/-- 제2조제30호. 정의 선언. -/
def «정의».«항공기사용사업자» : LegalTerm .aviationSafety :=
  ⟨"항공기사용사업자", "제2조제30호", "“항공기사용사업자”란 「항공사업법」 제2조제16호에 따른 항공기사용사업자를 말한다."⟩

/-- 제2조제31호. 정의 선언. -/
def «정의».«항공기정비업자» : LegalTerm .aviationSafety :=
  ⟨"항공기정비업자", "제2조제31호", "“항공기정비업자”란 「항공사업법」 제2조제18호에 따른 항공기정비업자를 말한다."⟩

/-- 제2조제32호. 정의 선언. -/
def «정의».«초경량비행장치사용사업» : LegalTerm .aviationSafety :=
  ⟨"초경량비행장치사용사업", "제2조제32호", "“초경량비행장치사용사업”이란 「항공사업법」 제2조제23호에 따른 초경량비행장치사용사업을 말한다."⟩

/-- 제2조제33호. 정의 선언. -/
def «정의».«초경량비행장치사용사업자» : LegalTerm .aviationSafety :=
  ⟨"초경량비행장치사용사업자", "제2조제33호", "“초경량비행장치사용사업자”란 「항공사업법」 제2조제24호에 따른 초경량비행장치사용사업자를 말한다."⟩

/-- 제2조제34호. 정의 선언. -/
def «정의».«이착륙장» : LegalTerm .aviationSafety :=
  ⟨"이착륙장", "제2조제34호", "“이착륙장”이란 「공항시설법」 제2조제19호에 따른 이착륙장을 말한다."⟩

/-- 제77조의2제3항. 설치 선언. -/
def «설치».«추진협의체» : Institution .aviationSafety :=
  ⟨"추진협의체", "제77조의2제3항", .optional, "국토교통부장관은 국가항행계획의 수립ㆍ시행을 위하여 관계 행정기관, 「공공기관의 운영에 관한 법률」에 따른 공공기관, 공항운영자, 항공운송사업자, 「항공사업법」 제2조제20호에 따른 항공기취급업자 및 관련 전문기관으로 구성되는 국가항행계획 추진협의체를 구성ㆍ운영할 수 있다."⟩

/-- 제80조제1항. 설치 선언. -/
def «설치».«공역위원회» : Institution .aviationSafety :=
  ⟨"공역위원회", "제80조제1항", .required, "제78조에 따른 공역의 설정 및 관리에 필요한 사항을 심의하기 위하여 국토교통부장관 소속으로 공역위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 항공안전정책기본계획의 수립 등. 5년 단위의 수립 의무에 한정하며 계획 내용과 절차는 별도로 확인한다. -/
abbrev planningDuty (drawnUp : Prop) (cycleYears : Nat) : Prop :=
  cycleYears = 5 ∧ drawnUp

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 항공안전정책기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 항공안전정책기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제6조의2제1항. 항공안전의 날 중 ‘매년’의 주기. -/
abbrev annual6s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조제1항. 항공기 등록의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제10조제1항제4호. 항공기 등록의 제한 중 ‘2분의 1 이상’. -/
abbrev ratio10p1i4 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제10조제1항제5호. 항공기 등록의 제한 중 ‘2분의 1 이상’. -/
abbrev ratio10p1i5 (part base : Nat) : Prop :=
  0 < base ∧ 2 * part ≥ 1 * base

/-- 제13조. 항공기 변경등록 중 ‘15일 이내’. -/
abbrev bound13 (days : Nat) : Prop :=
  days ≤ 15

/-- 제14조. 항공기 이전등록 중 ‘15일 이내’. -/
abbrev bound14 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조제1항. 항공기 말소등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 항공기 말소등록 중 ‘15일 이내’. -/
abbrev bound15p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제15조제2항. 항공기 말소등록 중 ‘7일 이상’. -/
abbrev bound15p2 (days : Nat) : Prop :=
  days ≥ 7

/-- 제20조제9항. 형식증명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제9항. 형식증명 등 중 ‘6개월 이내’. -/
abbrev bound20p9 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제7항. 형식증명승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제21조제7항. 형식증명승인 중 ‘6개월 이내’. -/
abbrev bound21p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제22조제1항. 제작증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제7항. 제작증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조제7항. 제작증명 중 ‘6개월 이내’. -/
abbrev bound22p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제23조제3항. 감항증명 및 감항성 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제7항. 감항증명 및 감항성 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조제7항. 감항증명 및 감항성 유지 중 ‘6개월 이내’. -/
abbrev bound23p7 (months : Nat) : Prop :=
  months ≤ 6

/-- 제24조제3항. 감항승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem24p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제24조제3항. 감항승인 중 ‘6개월 이내’. -/
abbrev bound24p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제25조제3항. 소음기준적합증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제25조제3항. 소음기준적합증명 중 ‘6개월 이내’. -/
abbrev bound25p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제4항. 기술표준품 형식승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제27조제4항. 기술표준품 형식승인 중 ‘6개월 이내’. -/
abbrev bound27p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제28조제5항. 부품등제작자증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제5항. 부품등제작자증명 중 ‘6개월 이내’. -/
abbrev bound28p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제29조제1항. 과징금의 부과 중 ‘1억원 이하’(원 단위). -/
abbrev amount29p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제30조제3항. 수리ㆍ개조승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제2항. 항공기등의 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제2항제3호. 항공기등의 검사 등 중 ‘3년 이상’. -/
abbrev bound31p2i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제31조제2항제4호. 항공기등의 검사 등 중 ‘5년 이상’. -/
abbrev bound31p2i4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제34조제2항. 항공종사자 자격증명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조의2제2항. 자격증명의 유효기간 및 갱신 중 ‘5년마다’. -/
abbrev cycle34s2p2 (years : Nat) : Prop :=
  years = 5

/-- 제34조의2제7항. 자격증명의 유효기간 및 갱신 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation34s2p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제36조제3항. 업무범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem36p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제3항. 시험의 실시 및 면제 중 각 호의 결합(모두). -/
abbrev allItems38p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제38조제4항. 시험의 실시 및 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p4 (item1 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제39조의2제5항. 모의비행훈련장치의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem39s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조의2제5항. 모의비행훈련장치의 지정 등 중 ‘6개월 이내’. -/
abbrev bound39s2p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제40조제1항. 항공신체검사증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제41조의2제1항. 건강증진활동계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual41s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제41조의2제2항. 건강증진활동계획의 수립ㆍ시행 중 ‘매년’의 주기. -/
abbrev annual41s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제43조제1항. 자격증명ㆍ항공신체검사증명ㆍ관제적성검사합격의 취소 등 중 ‘1년 이내’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제3항. 자격증명ㆍ항공신체검사증명ㆍ관제적성검사합격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p3 (item1 item2 item2s2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제43조제3항. 자격증명ㆍ항공신체검사증명ㆍ관제적성검사합격의 취소 등 중 ‘1년 이내’. -/
abbrev bound43p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제43조제6항. 자격증명ㆍ항공신체검사증명ㆍ관제적성검사합격의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem43p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제45조제1항. 항공영어구술능력증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem45p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제47조의2제1항. 자격증명을 받지 아니한 사람의 조종연습등에 대한 연습허가ㆍ항공신체검사증명의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제47조의2제1항. 자격증명을 받지 아니한 사람의 조종연습등에 대한 연습허가ㆍ항공신체검사증명의 취소 등 중 ‘1년 이내’. -/
abbrev bound47s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조의2제2항. 자격증명을 받지 아니한 사람의 조종연습등에 대한 연습허가ㆍ항공신체검사증명의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem47s2p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제47조의2제2항. 자격증명을 받지 아니한 사람의 조종연습등에 대한 연습허가ㆍ항공신체검사증명의 취소 등 중 ‘1년 이내’. -/
abbrev bound47s2p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제48조제1항. 전문교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제48조제10항. 전문교육기관의 지정 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation48p10 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제48조제11항. 전문교육기관의 지정 등 중 ‘10일 이내’. -/
abbrev bound48p11 (days : Nat) : Prop :=
  days ≤ 10

/-- 제48조의2제5항. 전문교육기관 지정의 유효기간 및 갱신 중 ‘12개월 이내’. -/
abbrev bound48s2p5 (months : Nat) : Prop :=
  months ≤ 12

/-- 제48조의4제1항. 전문교육기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem48s4p1 (item1 item2 item3 item3s2 item4 item4s2 item4s3 item4s4 item5 item5s2 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item5 ∨ item5s2 ∨ item6 ∨ item7 ∨ item8

/-- 제48조의4제1항. 전문교육기관 지정의 취소 등 중 ‘6개월 이내’. -/
abbrev bound48s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제48조의5제1항. 전문교육기관 지정을 받은 자에 대한 과징금의 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount48s5p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제50조제1항. 항공전문의사 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제50조제1항. 항공전문의사 지정의 취소 등 중 ‘1년 이내’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제55조. 운항승무원의 비행경험 중 각 호의 결합(어느 하나). -/
abbrev anyItem55 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 승무원 등의 피로관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제3항. 승무원 등의 피로관리 중 ‘15개월 이상’. -/
abbrev bound56p3 (months : Nat) : Prop :=
  months ≥ 15

/-- 제58조제2항. 국가 항공안전프로그램 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 item3 item4 item5 item6 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item8

/-- 제58조제5항. 국가 항공안전프로그램 등 중 각 호의 결합(모두). -/
abbrev allItems58p5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제58조의2제1항. 항공안전관리시스템등 승인의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem58s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조의2제1항. 항공안전관리시스템등 승인의 취소 등 중 ‘6개월 이내’. -/
abbrev bound58s2p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제61조제4항. 항공안전 자율보고 중 ‘10일 이내’. -/
abbrev bound61p4 (days : Nat) : Prop :=
  days ≤ 10

/-- 제61조의2제2항. 항공안전데이터 등의 수집 및 처리시스템 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation61s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제63조제1항. 기장 등의 운항자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제68조. 항공기의 비행 중 금지행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제69조제4항. 긴급항공기의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제69조제5항. 긴급항공기의 지정 등 중 ‘2년 이내’. -/
abbrev bound69p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제71조제5항. 위험물 포장 및 용기의 검사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제71조제5항. 위험물 포장 및 용기의 검사 등 중 ‘6개월 이내’. -/
abbrev bound71p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제72조제5항. 위험물취급에 관한 교육 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제72조제5항. 위험물취급에 관한 교육 등 중 ‘6개월 이내’. -/
abbrev bound72p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제75조제1항. 수직분리축소공역 등에서의 항공기 운항 승인 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조의2제2항. 국가항행계획의 수립ㆍ시행 중 각 호의 결합(모두). -/
abbrev allItems77s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제83조의3제2항. 항공교통데이터 수집ㆍ분석ㆍ평가시스템의 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation83s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제85조의2제2항. 항공교통업무증명의 유효기간 및 갱신 중 ‘5년마다’. -/
abbrev cycle85s2p2 (years : Nat) : Prop :=
  years = 5

/-- 제85조의2제5항. 항공교통업무증명의 유효기간 및 갱신 중 ‘12개월 이내’. -/
abbrev bound85s2p5 (months : Nat) : Prop :=
  months ≤ 12

/-- 제86조제1항. 항공교통업무증명의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item1s2 item2 item3 item4 item5 item6 item6s2 item6s3 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item7 ∨ item8

/-- 제86조제1항. 항공교통업무증명의 취소 등 중 ‘6개월 이내’. -/
abbrev bound86p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제87조제1항. 항공교통업무증명을 받은 자에 대한 과징금의 부과 중 ‘1억원 이하’(원 단위). -/
abbrev amount87p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제90조제5항. 항공운송사업자의 운항증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제90조제7항. 항공운송사업자의 운항증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p7 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제91조제1항. 항공운송사업자의 운항증명 취소 등 중 ‘6개월 이내’. -/
abbrev bound91p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제92조제1항. 항공운송사업자에 대한 과징금의 부과 중 ‘100억원 이하’(원 단위). -/
abbrev amount92p1 (won : Nat) : Prop :=
  won ≤ 10000000000

/-- 제93조제5항. 항공운송사업자의 운항규정 및 정비규정 중 ‘10일 이내’. -/
abbrev bound93p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제95조제1항. 항공기사용사업자의 운항증명 취소 등 중 ‘6개월 이내’. -/
abbrev bound95p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제95조제2항. 항공기사용사업자의 운항증명 취소 등 중 ‘6개월 이내’. -/
abbrev bound95p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제95조제4항. 항공기사용사업자의 운항증명 취소 등 중 ‘3억원 이하’(원 단위). -/
abbrev amount95p4 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제97조의2제5항. 정비조직인증의 유효기간 및 갱신 중 ‘12개월 이내’. -/
abbrev bound97s2p5 (months : Nat) : Prop :=
  months ≤ 12

/-- 제98조제1항. 정비조직인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p1 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제98조제1항. 정비조직인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound98p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제99조제1항. 정비조직인증을 받은 자에 대한 과징금의 부과 중 ‘5억원 이하’(원 단위). -/
abbrev amount99p1 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제100조제1항. 외국항공기의 항행 중 각 호의 결합(어느 하나). -/
abbrev anyItem100p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제102조. 증명서 등의 인정 중 각 호의 결합(어느 하나). -/
abbrev anyItem102 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조제1항. 외국인국제항공운송사업자의 항공기 운항의 정지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제105조제1항. 외국인국제항공운송사업자의 항공기 운항의 정지 등 중 ‘6개월 이내’. -/
abbrev bound105p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제109조제2항. 경량항공기 조종사 자격증명 중 각 호의 결합(어느 하나). -/
abbrev anyItem109p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제112조제3항. 경량항공기 조종사 자격증명 시험의 실시 및 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p3 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제114조제1항. 경량항공기 조종사 자격증명등ㆍ항공신체검사증명의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p1 (item1 item2 item3 item4 item5 item5s2 item5s3 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 item16s2 item17 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item16s2 ∨ item17

/-- 제114조제1항. 경량항공기 조종사 자격증명등ㆍ항공신체검사증명의 취소 등 중 ‘1년 이내’. -/
abbrev bound114p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제114조제2항. 경량항공기 조종사 자격증명등ㆍ항공신체검사증명의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem114p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제114조제2항. 경량항공기 조종사 자격증명등ㆍ항공신체검사증명의 취소 등 중 ‘1년 이내’. -/
abbrev bound114p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제117조제4항. 경량항공기 전문교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제122조제2항. 초경량비행장치 신고 중 ‘7일 이내’. -/
abbrev bound122p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제123조제2항. 초경량비행장치 변경신고 등 중 ‘7일 이내’. -/
abbrev bound123p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제123조제4항. 초경량비행장치 변경신고 등 중 ‘15일 이내’. -/
abbrev bound123p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제123조제6항. 초경량비행장치 변경신고 등 중 ‘30일 이상’. -/
abbrev bound123p6 (days : Nat) : Prop :=
  days ≥ 30

/-- 제125조제5항. 초경량비행장치 조종자 증명 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem125p5 (item1 item2 item3 item3s2 item3s3 item3s4 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제125조제5항. 초경량비행장치 조종자 증명 등 중 ‘1년 이내’. -/
abbrev bound125p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제126조제4항. 초경량비행장치 전문교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem126p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제127조제3항. 초경량비행장치 비행승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem127p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제132조제1항. 항공안전 활동 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p1 (item1 item2 item3 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제132조제2항. 항공안전 활동 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제132조의2제1항. 대체안전수단의 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem132s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제132조의2제6항. 대체안전수단의 인정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem132s2p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제133조의2제1항. 안전투자의 공시 중 ‘매년’의 주기. -/
abbrev annual133s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제136조의2. 비밀유지 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem136s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제137조. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem137 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제138조제1항. 항행 중 항공기 위험 발생의 죄 중 ‘5년 이상’. -/
abbrev bound138p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제138조제2항. 항행 중 항공기 위험 발생의 죄 중 ‘5년 이상’. -/
abbrev bound138p2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제139조. 항행 중 항공기 위험 발생으로 인한 치사ㆍ치상의 죄 중 ‘7년 이상’. -/
abbrev bound139 (years : Nat) : Prop :=
  years ≥ 7

/-- 제140조. 항공상 위험 발생 등의 죄 중 ‘10년 이하’. -/
abbrev bound140 (years : Nat) : Prop :=
  years ≤ 10

/-- 제142조제1항. 기장 등의 탑승자 권리행사 방해의 죄 중 ‘1년 이상 10년 이하’. -/
abbrev bound142p1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 10

/-- 제142조제2항. 기장 등의 탑승자 권리행사 방해의 죄 중 ‘3년 이상 15년 이하’. -/
abbrev bound142p2 (years : Nat) : Prop :=
  years ≥ 3 ∧ years ≤ 15

/-- 제143조. 기장의 항공기 이탈의 죄 중 ‘5년 이하’. -/
abbrev bound143 (years : Nat) : Prop :=
  years ≤ 5

/-- 제144조. 감항증명을 받지 아니한 항공기 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem144 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제144조. 감항증명을 받지 아니한 항공기 사용 등의 죄 중 ‘3년 이하’. -/
abbrev bound144 (years : Nat) : Prop :=
  years ≤ 3

/-- 제144조. 감항증명을 받지 아니한 항공기 사용 등의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount144 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제144조의2제1항. 전문교육기관의 지정 등 위반에 관한 죄 중 ‘3년 이하’. -/
abbrev bound144s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제144조의2제1항. 전문교육기관의 지정 등 위반에 관한 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount144s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제144조의2제2항. 전문교육기관의 지정 등 위반에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem144s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제144조의2제2항. 전문교육기관의 지정 등 위반에 관한 죄 중 ‘2년 이하’. -/
abbrev bound144s2p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제144조의2제2항. 전문교육기관의 지정 등 위반에 관한 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount144s2p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제144조의2제3항. 전문교육기관의 지정 등 위반에 관한 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount144s2p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제145조제1항. 운항증명 등의 위반에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem145p1 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제145조제1항. 운항증명 등의 위반에 관한 죄 중 ‘3년 이하’. -/
abbrev bound145p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제145조제1항. 운항증명 등의 위반에 관한 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount145p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제145조제2항. 운항증명 등의 위반에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem145p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제145조제2항. 운항증명 등의 위반에 관한 죄 중 ‘2년 이하’. -/
abbrev bound145p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제145조제2항. 운항증명 등의 위반에 관한 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount145p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제146조. 주류등의 섭취ㆍ사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem146 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제146조. 주류등의 섭취ㆍ사용 등의 죄 중 ‘3년 이하’. -/
abbrev bound146 (years : Nat) : Prop :=
  years ≤ 3

/-- 제146조. 주류등의 섭취ㆍ사용 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount146 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제147조제1항. 항공교통업무증명 위반에 관한 죄 중 ‘3년 이하’. -/
abbrev bound147p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제147조제1항. 항공교통업무증명 위반에 관한 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount147p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제147조제2항. 항공교통업무증명 위반에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem147p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제147조제2항. 항공교통업무증명 위반에 관한 죄 중 ‘2년 이하’. -/
abbrev bound147p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제147조제2항. 항공교통업무증명 위반에 관한 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount147p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제147조제3항. 항공교통업무증명 위반에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem147p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제147조제3항. 항공교통업무증명 위반에 관한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount147p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제148조. 무자격자의 항공업무 종사 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem148 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제148조. 무자격자의 항공업무 종사 등의 죄 중 ‘2년 이하’. -/
abbrev bound148 (years : Nat) : Prop :=
  years ≤ 2

/-- 제148조. 무자격자의 항공업무 종사 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제148조의2. 국가 항공안전프로그램에 관한 죄 중 ‘2년 이하’. -/
abbrev bound148s2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제148조의2. 국가 항공안전프로그램에 관한 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148s2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제148조의3. 항공안전 의무보고에 관한 죄 중 ‘2년 이하’. -/
abbrev bound148s3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제148조의3. 항공안전 의무보고에 관한 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148s3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제148조의4. 항공안전 자율보고에 관한 죄 중 ‘2년 이하’. -/
abbrev bound148s4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제148조의4. 항공안전 자율보고에 관한 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148s4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제149조제1항. 과실에 따른 항공상 위험 발생 등의 죄 중 ‘1년 이하’. -/
abbrev bound149p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제149조제1항. 과실에 따른 항공상 위험 발생 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount149p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제149조제2항. 과실에 따른 항공상 위험 발생 등의 죄 중 ‘3년 이하’. -/
abbrev bound149p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제149조제2항. 과실에 따른 항공상 위험 발생 등의 죄 중 ‘5천만원 이하’(원 단위). -/
abbrev amount149p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제150조. 무표시 등의 죄 중 ‘1년 이하’. -/
abbrev bound150 (years : Nat) : Prop :=
  years ≤ 1

/-- 제150조. 무표시 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount150 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제151조. 승무원을 승무시키지 아니한 죄 중 ‘1년 이하’. -/
abbrev bound151 (years : Nat) : Prop :=
  years ≤ 1

/-- 제151조. 승무원을 승무시키지 아니한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount151 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제152조. 무자격 계기비행 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount152 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제153조. 무선설비 등의 미설치ㆍ운용의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount153 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제153조의2제1항. 항공기 내 흡연의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount153s2p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제153조의2제2항. 항공기 내 흡연의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount153s2p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제154조. 무허가 위험물 운송의 죄 중 ‘2천만원이하’(원 단위). -/
abbrev amount154 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제155조. 수직분리축소공역 등에서 승인 없이 운항한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount155 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제156조. 항공운송사업자 등의 업무 등에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem156 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제156조. 항공운송사업자 등의 업무 등에 관한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount156 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제157조. 외국인국제항공운송사업자의 업무 등에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem157 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제157조. 외국인국제항공운송사업자의 업무 등에 관한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount157 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제158조. 기장 등의 보고의무 등의 위반에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem158 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제158조. 기장 등의 보고의무 등의 위반에 관한 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount158 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제159조제1항. 운항승무원 등의 직무에 관한 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount159p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제159조제2항. 운항승무원 등의 직무에 관한 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem159p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제159조제2항. 운항승무원 등의 직무에 관한 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount159p2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제160조제1항. 경량항공기 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제160조제1항. 경량항공기 불법 사용 등의 죄 중 ‘3년 이하’. -/
abbrev bound160p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제160조제1항. 경량항공기 불법 사용 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount160p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제160조제2항. 경량항공기 불법 사용 등의 죄 중 ‘2년 이하’. -/
abbrev bound160p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제160조제2항. 경량항공기 불법 사용 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount160p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제160조제3항. 경량항공기 불법 사용 등의 죄 중 ‘1년 이하’. -/
abbrev bound160p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제160조제3항. 경량항공기 불법 사용 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount160p3 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제160조제4항. 경량항공기 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제160조제4항. 경량항공기 불법 사용 등의 죄 중 ‘6개월 이하’. -/
abbrev bound160p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제160조제4항. 경량항공기 불법 사용 등의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount160p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제160조제5항. 경량항공기 불법 사용 등의 죄 중 ‘2천만원 이하’(원 단위). -/
abbrev amount160p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제160조제6항. 경량항공기 불법 사용 등의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount160p6 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제160조제7항. 경량항공기 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제160조제7항. 경량항공기 불법 사용 등의 죄 중 ‘300만원 이하’(원 단위). -/
abbrev amount160p7 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제161조제1항. 초경량비행장치 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem161p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제161조제1항. 초경량비행장치 불법 사용 등의 죄 중 ‘3년 이하’. -/
abbrev bound161p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제161조제1항. 초경량비행장치 불법 사용 등의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount161p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제161조제2항. 초경량비행장치 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem161p2 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제161조제2항. 초경량비행장치 불법 사용 등의 죄 중 ‘1년 이하’. -/
abbrev bound161p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제161조제2항. 초경량비행장치 불법 사용 등의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount161p2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제161조제3항. 초경량비행장치 불법 사용 등의 죄 중 ‘6개월 이하’. -/
abbrev bound161p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제161조제3항. 초경량비행장치 불법 사용 등의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount161p3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제161조제4항. 초경량비행장치 불법 사용 등의 죄 중 각 호의 결합(어느 하나). -/
abbrev anyItem161p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제161조제4항. 초경량비행장치 불법 사용 등의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount161p4 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제162조. 명령 위반의 죄 중 ‘1천만원 이하’(원 단위). -/
abbrev amount162 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제163조. 검사 거부 등의 죄 중 ‘500만원 이하’(원 단위). -/
abbrev amount163 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제163조의2. 대체안전수단 인정 등의 위반의 죄 중 ‘3년 이하’. -/
abbrev bound163s2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제163조의2. 대체안전수단 인정 등의 위반의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount163s2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제163조의3. 비밀유지 위반의 죄 중 ‘3년 이하’. -/
abbrev bound163s3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제163조의3. 비밀유지 위반의 죄 중 ‘3천만원 이하’(원 단위). -/
abbrev amount163s3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제164조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare164 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제166조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p1 (item1 item1s2 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15

/-- 제166조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount166p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제166조제2항. 과태료 중 ‘400만원 이하’(원 단위). -/
abbrev amount166p2 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제166조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p3 (item1 item2 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제166조제3항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount166p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제166조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p4 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제166조제4항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount166p4 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제166조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제166조제5항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount166p5 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제166조제6항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제166조제6항. 과태료 중 ‘50만원 이하’(원 단위). -/
abbrev amount166p6 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제166조제7항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p7 (item1 item1s2 item2 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2

/-- 제166조제7항. 과태료 중 ‘30만원 이하’(원 단위). -/
abbrev amount166p7 (won : Nat) : Prop :=
  won ≤ 300000

end KoreanLaw.AviationSafety
