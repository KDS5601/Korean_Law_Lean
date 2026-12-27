import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 도로교통법 -/

namespace KoreanLaw.RoadTraffic

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«도로» : LegalTerm .roadTraffic :=
  ⟨"도로", "제2조제1호", "“도로”란 다음 각 목에 해당하는 곳을 말한다.\n가. 「도로법」에 따른 도로\n나. 「유료도로법」에 따른 유료도로\n다. 「농어촌도로 정비법」에 따른 농어촌도로\n라. 그 밖에 현실적으로 불특정 다수의 사람 또는 차마(車馬)가 통행할 수 있도록 공개된 장소로서 안전하고 원활한 교통을 확보할 필요가 있는 장소"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«자동차전용도로» : LegalTerm .roadTraffic :=
  ⟨"자동차전용도로", "제2조제2호", "“자동차전용도로”란 자동차만 다닐 수 있도록 설치된 도로를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«고속도로» : LegalTerm .roadTraffic :=
  ⟨"고속도로", "제2조제3호", "“고속도로”란 자동차의 고속 운행에만 사용하기 위하여 지정된 도로를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«차도» : LegalTerm .roadTraffic :=
  ⟨"차도", "제2조제4호", "“차도”(車道)란 연석선(차도와 보도를 구분하는 돌 등으로 이어진 선을 말한다. 이하 같다), 안전표지 또는 그와 비슷한 인공구조물을 이용하여 경계(境界)를 표시하여 모든 차가 통행할 수 있도록 설치된 도로의 부분을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«중앙선» : LegalTerm .roadTraffic :=
  ⟨"중앙선", "제2조제5호", "“중앙선”이란 차마의 통행 방향을 명확하게 구분하기 위하여 도로에 황색 실선(實線)이나 황색 점선 등의 안전표지로 표시한 선 또는 중앙분리대나 울타리 등으로 설치한 시설물을 말한다. 다만, 제14조제1항 후단에 따라 가변차로(可變車路)가 설치된 경우에는 신호기가 지시하는 진행방향의 가장 왼쪽에 있는 황색 점선을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«차로» : LegalTerm .roadTraffic :=
  ⟨"차로", "제2조제6호", "“차로”란 차마가 한 줄로 도로의 정하여진 부분을 통행하도록 차선(車線)으로 구분한 차도의 부분을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«차선» : LegalTerm .roadTraffic :=
  ⟨"차선", "제2조제7호", "“차선”이란 차로와 차로를 구분하기 위하여 그 경계지점을 안전표지로 표시한 선을 말한다."⟩

/-- 제2조제7호의2. 정의 선언. -/
def «정의».«노면전차 전용로» : LegalTerm .roadTraffic :=
  ⟨"노면전차 전용로", "제2조제7호의2", "“노면전차 전용로”란 도로에서 궤도를 설치하고, 안전표지 또는 인공구조물로 경계를 표시하여 설치한 「도시철도법」 제18조의2제1항 각 호에 따른 도로 또는 차로를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«자전거도로» : LegalTerm .roadTraffic :=
  ⟨"자전거도로", "제2조제8호", "“자전거도로”란 안전표지, 위험방지용 울타리나 그와 비슷한 인공구조물로 경계를 표시하여 자전거 및 개인형 이동장치가 통행할 수 있도록 설치된 「자전거 이용 활성화에 관한 법률」 제3조 각 호의 도로를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«자전거횡단도» : LegalTerm .roadTraffic :=
  ⟨"자전거횡단도", "제2조제9호", "“자전거횡단도”란 자전거 및 개인형 이동장치가 일반도로를 횡단할 수 있도록 안전표지로 표시한 도로의 부분을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«보도» : LegalTerm .roadTraffic :=
  ⟨"보도", "제2조제10호", "“보도”(步道)란 연석선, 안전표지나 그와 비슷한 인공구조물로 경계를 표시하여 보행자(유모차, 보행보조용 의자차, 노약자용 보행기 등 행정안전부령으로 정하는 기구ㆍ장치를 이용하여 통행하는 사람 및 제21호의3에 따른 실외이동로봇을 포함한다. 이하 같다)가 통행할 수 있도록 한 도로의 부분을 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«길가장자리구역» : LegalTerm .roadTraffic :=
  ⟨"길가장자리구역", "제2조제11호", "“길가장자리구역”이란 보도와 차도가 구분되지 아니한 도로에서 보행자의 안전을 확보하기 위하여 안전표지 등으로 경계를 표시한 도로의 가장자리 부분을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«횡단보도» : LegalTerm .roadTraffic :=
  ⟨"횡단보도", "제2조제12호", "“횡단보도”란 보행자가 도로를 횡단할 수 있도록 안전표지로 표시한 도로의 부분을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«교차로» : LegalTerm .roadTraffic :=
  ⟨"교차로", "제2조제13호", "“교차로”란 ‘십’자로, ‘T’자로나 그 밖에 둘 이상의 도로(보도와 차도가 구분되어 있는 도로에서는 차도를 말한다)가 교차하는 부분을 말한다."⟩

/-- 제2조제13호의2. 정의 선언. -/
def «정의».«회전교차로» : LegalTerm .roadTraffic :=
  ⟨"회전교차로", "제2조제13호의2", "“회전교차로”란 교차로 중 차마가 원형의 교통섬(차마의 안전하고 원활한 교통처리나 보행자 도로횡단의 안전을 확보하기 위하여 교차로 또는 차도의 분기점 등에 설치하는 섬 모양의 시설을 말한다)을 중심으로 반시계방향으로 통행하도록 한 원형의 도로를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«안전지대» : LegalTerm .roadTraffic :=
  ⟨"안전지대", "제2조제14호", "“안전지대”란 도로를 횡단하는 보행자나 통행하는 차마의 안전을 위하여 안전표지나 이와 비슷한 인공구조물로 표시한 도로의 부분을 말한다."⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«신호기» : LegalTerm .roadTraffic :=
  ⟨"신호기", "제2조제15호", "“신호기”란 도로교통에서 문자ㆍ기호 또는 등화(燈火)를 사용하여 진행ㆍ정지ㆍ방향전환ㆍ주의 등의 신호를 표시하기 위하여 사람이나 전기의 힘으로 조작하는 장치를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«안전표지» : LegalTerm .roadTraffic :=
  ⟨"안전표지", "제2조제16호", "“안전표지”란 교통안전에 필요한 주의ㆍ규제ㆍ지시 등을 표시하는 표지판이나 도로의 바닥에 표시하는 기호ㆍ문자 또는 선 등을 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«차마» : LegalTerm .roadTraffic :=
  ⟨"차마", "제2조제17호", "“차마”란 다음 각 목의 차와 우마를 말한다.\n가. “차”란 다음의 어느 하나에 해당하는 것을 말한다.\n1) 자동차\n2) 건설기계\n3) 원동기장치자전거\n4) 자전거\n5) 사람 또는 가축의 힘이나 그 밖의 동력(動力)으로 도로에서 운전되는 것. 다만, 철길이나 가설(架設)된 선을 이용하여 운전되는 것, 유모차, 보행보조용 의자차, 노약자용 보행기, 제21호의3에 따른 실외이동로봇 등 행정안전부령으로 정하는 기구ㆍ장치는 제외한다.\n나. “우마”란 교통이나 운수(運輸)에 사용되는 가축을 말한다."⟩

/-- 제2조제17호가목. 정의 선언. -/
def «정의».«차» : LegalTerm .roadTraffic :=
  ⟨"차", "제2조제17호가목", "“차”란 다음의 어느 하나에 해당하는 것을 말한다.\n1) 자동차\n2) 건설기계\n3) 원동기장치자전거\n4) 자전거\n5) 사람 또는 가축의 힘이나 그 밖의 동력(動力)으로 도로에서 운전되는 것. 다만, 철길이나 가설(架設)된 선을 이용하여 운전되는 것, 유모차, 보행보조용 의자차, 노약자용 보행기, 제21호의3에 따른 실외이동로봇 등 행정안전부령으로 정하는 기구ㆍ장치는 제외한다."⟩

/-- 제2조제17호나목. 정의 선언. -/
def «정의».«우마» : LegalTerm .roadTraffic :=
  ⟨"우마", "제2조제17호나목", "“우마”란 교통이나 운수(運輸)에 사용되는 가축을 말한다."⟩

/-- 제2조제17호의2. 정의 선언. -/
def «정의».«노면전차» : LegalTerm .roadTraffic :=
  ⟨"노면전차", "제2조제17호의2", "“노면전차”란 「도시철도법」 제2조제2호에 따른 노면전차로서 도로에서 궤도를 이용하여 운행되는 차를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«자동차» : LegalTerm .roadTraffic :=
  ⟨"자동차", "제2조제18호", "“자동차”란 철길이나 가설된 선을 이용하지 아니하고 원동기를 사용하여 운전되는 차(견인되는 자동차도 자동차의 일부로 본다)로서 다음 각 목의 차를 말한다.\n가. 「자동차관리법」 제3조에 따른 다음의 자동차. 다만, 원동기장치자전거는 제외한다.\n1) 승용자동차\n2) 승합자동차\n3) 화물자동차\n4) 특수자동차\n5) 이륜자동차\n나. 「건설기계관리법」 제26조제1항 단서에 따른 건설기계"⟩

/-- 제2조제18호의2. 정의 선언. -/
def «정의».«자율주행시스템» : LegalTerm .roadTraffic :=
  ⟨"자율주행시스템", "제2조제18호의2", "“자율주행시스템”이란 「자율주행자동차 상용화 촉진 및 지원에 관한 법률」 제2조제1항제2호에 따른 자율주행시스템을 말한다. 이 경우 그 종류는 완전 자율주행시스템, 부분 자율주행시스템 등 행정안전부령으로 정하는 바에 따라 세분할 수 있다."⟩

/-- 제2조제18호의3. 정의 선언. -/
def «정의».«자율주행자동차» : LegalTerm .roadTraffic :=
  ⟨"자율주행자동차", "제2조제18호의3", "“자율주행자동차”란 「자동차관리법」 제2조제1호의3에 따른 자율주행자동차로서 자율주행시스템을 갖추고 있는 자동차를 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«원동기장치자전거» : LegalTerm .roadTraffic :=
  ⟨"원동기장치자전거", "제2조제19호", "“원동기장치자전거”란 다음 각 목의 어느 하나에 해당하는 차를 말한다.\n가. 「자동차관리법」 제3조에 따른 이륜자동차 가운데 배기량 125시시 이하(전기를 동력으로 하는 경우에는 최고정격출력 11킬로와트 이하)의 이륜자동차\n나. 그 밖에 배기량 125시시 이하(전기를 동력으로 하는 경우에는 최고정격출력 11킬로와트 이하)의 원동기를 단 차(「자전거 이용 활성화에 관한 법률」 제2조제1호의2에 따른 전기자전거 및 제21호의3에 따른 실외이동로봇은 제외한다)"⟩

/-- 제2조제19호의2. 정의 선언. -/
def «정의».«개인형 이동장치» : LegalTerm .roadTraffic :=
  ⟨"개인형 이동장치", "제2조제19호의2", "“개인형 이동장치”란 제19호나목의 원동기장치자전거 중 시속 25킬로미터 이상으로 운행할 경우 전동기가 작동하지 아니하고 차체 중량이 30킬로그램 미만인 것으로서 행정안전부령으로 정하는 것을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«자전거» : LegalTerm .roadTraffic :=
  ⟨"자전거", "제2조제20호", "“자전거”란 「자전거 이용 활성화에 관한 법률」 제2조제1호 및 제1호의2에 따른 자전거 및 전기자전거를 말한다."⟩

/-- 제2조제21호. 정의 선언. -/
def «정의».«자동차등» : LegalTerm .roadTraffic :=
  ⟨"자동차등", "제2조제21호", "“자동차등”이란 자동차와 원동기장치자전거를 말한다."⟩

/-- 제2조제21호의2. 정의 선언. -/
def «정의».«자전거등» : LegalTerm .roadTraffic :=
  ⟨"자전거등", "제2조제21호의2", "“자전거등”이란 자전거와 개인형 이동장치를 말한다."⟩

/-- 제2조제21호의3. 정의 선언. -/
def «정의».«실외이동로봇» : LegalTerm .roadTraffic :=
  ⟨"실외이동로봇", "제2조제21호의3", "“실외이동로봇”이란 「지능형 로봇 개발 및 보급 촉진법」 제2조제1호에 따른 지능형 로봇 중 행정안전부령으로 정하는 것을 말한다."⟩

/-- 제2조제22호. 정의 선언. -/
def «정의».«긴급자동차» : LegalTerm .roadTraffic :=
  ⟨"긴급자동차", "제2조제22호", "“긴급자동차”란 다음 각 목의 자동차로서 그 본래의 긴급한 용도로 사용되고 있는 자동차를 말한다.\n가. 소방차\n나. 구급차\n다. 혈액 공급차량\n라. 그 밖에 대통령령으로 정하는 자동차"⟩

/-- 제2조제23호. 정의 선언. -/
def «정의».«어린이통학버스» : LegalTerm .roadTraffic :=
  ⟨"어린이통학버스", "제2조제23호", "“어린이통학버스”란 다음 각 목의 시설 가운데 어린이(13세 미만인 사람을 말한다. 이하 같다)를 교육 대상으로 하는 시설에서 어린이의 통학 등(현장체험학습 등 비상시적으로 이루어지는 교육활동을 위한 이동을 제외한다)에 이용되는 자동차와 「여객자동차 운수사업법」 제4조제3항에 따른 여객자동차운송사업의 한정면허를 받아 어린이를 여객대상으로 하여 운행되는 운송사업용 자동차를 말한다.\n가. 「유아교육법」에 따른 유치원 및 유아교육진흥원, 「초ㆍ중등교육법」에 따른 초등학교, 특수학교, 대안학교 및 외국인학교\n나. 「영유아보육법」에 따른 어린이집\n다. 「학원의 설립ㆍ운영 및 과외교습에 관한 법률」에 따라 설립된 학원 및 교습소\n라. 「체육시설의 설치ㆍ이용에 관한 법률」에 따라 설립된 체육시설\n마. 「아동복지법」에 따른 아동복지시설(아동보호전문기관은 제외한다)\n바. 「청소년활동 진흥법」에 따른 청소년수련시설\n사. 「장애인복지법」에 따른 장애인복지시설(장애인 직업재활시설은 제외한다)\n아. 「도서관법」에 따른 공공도서관\n자. 「평생교육법」에 따른 시ㆍ도평생교육진흥원 및 시ㆍ군ㆍ구평생학습관\n차. 「사회복지사업법」에 따른 사회복지시설 및 사회복지관\n카. 그 밖에 가목부터 차목까지에 준하는 시설 중 대통령령으로 정하는 어린이 교육시설 및 복지시설"⟩

/-- 제2조제24호. 정의 선언. -/
def «정의».«주차» : LegalTerm .roadTraffic :=
  ⟨"주차", "제2조제24호", "“주차”란 운전자가 승객을 기다리거나 화물을 싣거나 차가 고장 나거나 그 밖의 사유로 차를 계속 정지 상태에 두는 것 또는 운전자가 차에서 떠나서 즉시 그 차를 운전할 수 없는 상태에 두는 것을 말한다."⟩

/-- 제2조제25호. 정의 선언. -/
def «정의».«정차» : LegalTerm .roadTraffic :=
  ⟨"정차", "제2조제25호", "“정차”란 운전자가 5분을 초과하지 아니하고 차를 정지시키는 것으로서 주차 외의 정지 상태를 말한다."⟩

/-- 제2조제26호. 정의 선언. -/
def «정의».«운전» : LegalTerm .roadTraffic :=
  ⟨"운전", "제2조제26호", "“운전”이란 도로(제27조제6항제3호ㆍ제44조ㆍ제45조ㆍ제54조제1항ㆍ제148조ㆍ제148조의2 및 제156조제10호의 경우에는 도로 외의 곳을 포함한다)에서 차마 또는 노면전차를 그 본래의 사용방법에 따라 사용하는 것(조종 또는 자율주행시스템을 사용하는 것을 포함한다)을 말한다."⟩

/-- 제2조제27호. 정의 선언. -/
def «정의».«초보운전자» : LegalTerm .roadTraffic :=
  ⟨"초보운전자", "제2조제27호", "“초보운전자”란 처음 운전면허를 받은 날(처음 운전면허를 받은 날부터 2년이 지나기 전에 운전면허의 취소처분을 받은 경우에는 그 후 다시 운전면허를 받은 날을 말한다)부터 2년이 지나지 아니한 사람을 말한다. 이 경우 원동기장치자전거면허만 받은 사람이 원동기장치자전거면허 외의 운전면허를 받은 경우에는 처음 운전면허를 받은 것으로 본다."⟩

/-- 제2조제28호. 정의 선언. -/
def «정의».«서행» : LegalTerm .roadTraffic :=
  ⟨"서행", "제2조제28호", "“서행”(徐行)이란 운전자가 차 또는 노면전차를 즉시 정지시킬 수 있는 정도의 느린 속도로 진행하는 것을 말한다."⟩

/-- 제2조제29호. 정의 선언. -/
def «정의».«앞지르기» : LegalTerm .roadTraffic :=
  ⟨"앞지르기", "제2조제29호", "“앞지르기”란 차의 운전자가 앞서가는 다른 차의 옆을 지나서 그 차의 앞으로 나가는 것을 말한다."⟩

/-- 제2조제30호. 정의 선언. -/
def «정의».«일시정지» : LegalTerm .roadTraffic :=
  ⟨"일시정지", "제2조제30호", "“일시정지”란 차 또는 노면전차의 운전자가 그 차 또는 노면전차의 바퀴를 일시적으로 완전히 정지시키는 것을 말한다."⟩

/-- 제2조제31호. 정의 선언. -/
def «정의».«보행자전용도로» : LegalTerm .roadTraffic :=
  ⟨"보행자전용도로", "제2조제31호", "“보행자전용도로”란 보행자만 다닐 수 있도록 안전표지나 그와 비슷한 인공구조물로 표시한 도로를 말한다."⟩

/-- 제2조제31호의2. 정의 선언. -/
def «정의».«보행자우선도로» : LegalTerm .roadTraffic :=
  ⟨"보행자우선도로", "제2조제31호의2", "“보행자우선도로”란 「보행안전 및 편의증진에 관한 법률」 제2조제3호에 따른 보행자우선도로를 말한다."⟩

/-- 제2조제32호. 정의 선언. -/
def «정의».«자동차운전학원» : LegalTerm .roadTraffic :=
  ⟨"자동차운전학원", "제2조제32호", "“자동차운전학원”이란 자동차등의 운전에 관한 지식ㆍ기능을 교육하는 시설로서 다음 각 목의 시설 외의 시설을 말한다.\n가. 교육 관계 법령에 따른 학교에서 소속 학생 및 교직원의 연수를 위하여 설치한 시설\n나. 사업장 등의 시설로서 소속 직원의 연수를 위한 시설\n다. 전산장치에 의한 모의운전 연습시설\n라. 지방자치단체 등이 신체장애인의 운전교육을 위하여 설치하는 시설 가운데 시ㆍ도경찰청장이 인정하는 시설\n마. 대가(代價)를 받지 아니하고 운전교육을 하는 시설\n바. 운전면허를 받은 사람을 대상으로 다양한 운전경험을 체험할 수 있도록 하기 위하여 도로가 아닌 장소에서 운전교육을 하는 시설"⟩

/-- 제2조제33호. 정의 선언. -/
def «정의».«모범운전자» : LegalTerm .roadTraffic :=
  ⟨"모범운전자", "제2조제33호", "“모범운전자”란 제146조에 따라 무사고운전자 또는 유공운전자의 표시장을 받거나 2년 이상 사업용 자동차 운전에 종사하면서 교통사고를 일으킨 전력이 없는 사람으로서 경찰청장이 정하는 바에 따라 선발되어 교통안전 봉사활동에 종사하는 사람을 말한다."⟩

/-- 제2조제34호. 정의 선언. -/
def «정의».«음주운전 방지장치» : LegalTerm .roadTraffic :=
  ⟨"음주운전 방지장치", "제2조제34호", "“음주운전 방지장치”란 술에 취한 상태에서 자동차등을 운전하려는 경우 시동이 걸리지 아니하도록 하는 것으로서 행정안전부령으로 정하는 것을 말한다."⟩

/-- 제2조제35호. 정의 선언. -/
def «정의».«약물» : LegalTerm .roadTraffic :=
  ⟨"약물", "제2조제35호", "“약물”이란 다음 각 목의 어느 하나에 해당하는 물질을 말한다.\n가. 「마약류 관리에 관한 법률」 제2조제1호에 따른 마약ㆍ향정신성의약품 및 대마\n나. 「화학물질관리법」 제22조제1항에 따른 환각물질"⟩

/-- 제5조의2. 설치 선언. -/
def «설치».«모범운전자연합회» : Institution .roadTraffic :=
  ⟨"모범운전자연합회", "제5조의2", .optional, "모범운전자들의 상호협력을 증진하고 교통안전 봉사활동을 효율적으로 운영하기 위하여 모범운전자연합회를 설립할 수 있다."⟩

/-- 제94조제2항. 설치 선언. -/
def «설치».«이의심의위원회» : Institution .roadTraffic :=
  ⟨"이의심의위원회", "제94조제2항", .required, "시ㆍ도경찰청장은 제1항에 따른 이의를 심의하기 위하여 행정안전부령으로 정하는 바에 따라 운전면허행정처분 이의심의위원회(이하 “이의심의위원회”라 한다)를 두어야 한다."⟩

/-- 제119조제1항. 설치 선언. -/
def «설치».«자동차운전 전문학원연합회» : Institution .roadTraffic :=
  ⟨"자동차운전 전문학원연합회", "제119조제1항", .optional, "전문학원의 설립자는 전문학원의 건전한 육성발전과 전문학원 간의 상호협조 및 공동이익의 증진을 위하여 자동차운전 전문학원연합회(이하 “연합회”라 한다)를 설립할 수 있다."⟩

/-- 제161조의2제1항. 정의 선언. -/
def «정의».«과태료 납부대행기관» : LegalTerm .roadTraffic :=
  ⟨"과태료 납부대행기관", "제161조의2제1항", "과태료 납부금액이 대통령령으로 정하는 금액 이하인 경우에는 대통령령으로 정하는 과태료 납부대행기관을 통하여 신용카드, 직불카드 등(이하 “신용카드등”이라 한다)으로 낼 수 있다. 이 경우 “과태료 납부대행기관”이란 정보통신망을 이용하여 신용카드등에 의한 결제를 수행하는 기관으로서 대통령령으로 정하는 바에 따라 과태료 납부대행기관으로 지정받은 자를 말한다."⟩

/-- 제162조제1항. 정의 선언. -/
def «정의».«범칙행위» : LegalTerm .roadTraffic :=
  ⟨"범칙행위", "제162조제1항", "이 장에서 “범칙행위”란 제156조 각 호 또는 제157조 각 호의 죄에 해당하는 위반행위를 말하며, 그 구체적인 범위는 대통령령으로 정한다."⟩

/-- 제162조제2항. 정의 선언. -/
def «정의».«범칙자» : LegalTerm .roadTraffic :=
  ⟨"범칙자", "제162조제2항", "이 장에서 “범칙자”란 범칙행위를 한 사람으로서 다음 각 호의 어느 하나에 해당하지 아니하는 사람을 말한다.\n1. 범칙행위 당시 제92조제1항에 따른 운전면허증등 또는 이를 갈음하는 증명서를 제시하지 못하거나 경찰공무원의 운전자 신원 및 운전면허 확인을 위한 질문에 응하지 아니한 운전자\n2. 범칙행위로 교통사고를 일으킨 사람. 다만, 「교통사고처리 특례법」 제3조제2항 및 제4조에 따라 업무상과실치상죄ㆍ중과실치상죄 또는 이 법 제151조의 죄에 대한 벌을 받지 아니하게 된 사람은 제외한다."⟩

/-- 제162조제3항. 정의 선언. -/
def «정의».«범칙금» : LegalTerm .roadTraffic :=
  ⟨"범칙금", "제162조제3항", "이 장에서 “범칙금”이란 범칙자가 제163조에 따른 통고처분에 따라 국고(國庫) 또는 제주특별자치도의 금고에 내야 할 금전을 말하며, 범칙금의 액수는 범칙행위의 종류 및 차종(車種) 등에 따라 대통령령으로 정한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제81조. 발급 후 1년이 되기 전에도 제1종 또는 제2종 보통면허를 받으면 연습면허의 효력을 잃는다. -/
abbrev learnerPeriod (withinFirstYear classOne classTwo : Prop) : Prop :=
  withinFirstYear ∧ ¬classOne ∧ ¬classTwo

/-- 제44조제4항. 혈중알코올농도를 0.001퍼센트 단위로 입력한다. 0.030퍼센트를 포함한다. -/
abbrev intoxicated (thousandthsOfPercent : Nat) := 30 ≤ thousandthsOfPercent

/-- 제44조제1항. 자동차등에는 본문의 건설기계 포함 범위를 반영한 값을 받는다. -/
abbrev drivingForbidden (thousandthsOfPercent : Nat) (motorVehicle tram bicycle : Prop) :=
  intoxicated thousandthsOfPercent ∧ (motorVehicle ∨ tram ∨ bicycle)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제2조제23호. ‘어린이통학버스’의 정의 중 ‘13세 미만’. -/
abbrev bound2i23 (age : Nat) : Prop :=
  age < 13

/-- 제2조제33호. ‘모범운전자’의 정의 중 ‘2년 이상’. -/
abbrev bound2i33 (years : Nat) : Prop :=
  years ≥ 2

/-- 제5조제1항. 신호 또는 지시에 따를 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제8조제3항. 보행자의 통행 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제11조제1항. 어린이 등에 대한 보호 중 ‘6세 미만’. -/
abbrev bound11p1 (age : Nat) : Prop :=
  age < 6

/-- 제11조제6항. 어린이 등에 대한 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem11p6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제6항제4호. 어린이 등에 대한 보호 중 ‘65세 이상’. -/
abbrev bound11p6i4 (age : Nat) : Prop :=
  age ≥ 65

/-- 제12조제1항. 어린이 보호구역의 지정ㆍ해제 및 관리 중 각 호의 결합(어느 하나). -/
abbrev anyItem12p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제12조의3제2항. 보호구역 통합관리시스템 구축ㆍ운영 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조의4제1항. 보호구역에 대한 실태조사 등 중 ‘1회 이상’. -/
abbrev bound12s4p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제13조제4항. 차마의 통행 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조의2제4항. 자전거등의 통행방법의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제1항. 앞지르기 금지의 시기 및 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제22조제2항. 앞지르기 금지의 시기 및 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제22조제3항. 앞지르기 금지의 시기 및 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제6항. 보행자의 보호 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제31조제1항. 서행 또는 일시정지할 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제31조제2항. 서행 또는 일시정지할 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조. 정차 및 주차의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제33조. 주차금지의 장소 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의2제1항. 정차 또는 주차를 금지하는 장소의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제1항. 주차위반에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제35조제5항. 주차위반에 대한 조치 중 ‘1개월 이내’. -/
abbrev bound35p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제37조제1항. 차와 노면전차의 등화 중 각 호의 결합(어느 하나). -/
abbrev anyItem37p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2. 술에 취한 상태에서의 운전행위 조장 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem44s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제46조제1항. 공동 위험행위의 금지 중 ‘2명 이상’. -/
abbrev bound46p1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제50조제5항. 특정 운전자의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem50p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의3제4항. 음주운전 방지장치 부착 조건부 운전면허를 받은 운전자등의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제50조의3제6항. 음주운전 방지장치 부착 조건부 운전면허를 받은 운전자등의 준수사항 중 ‘2회 이상’. -/
abbrev bound50s3p6 (times : Nat) : Prop :=
  times ≥ 2

/-- 제53조의3제2항제2호. 어린이통학버스 운영자 등에 대한 안전교육 중 ‘2년마다’. -/
abbrev cycle53s3p2i2 (years : Nat) : Prop :=
  years = 2

/-- 제68조제3항. 도로에서의 금지행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem68p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제70조제1항. 도로의 점용허가 등에 관한 통보 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제71조제1항. 도로의 위법 인공구조물에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제73조제2항. 교통안전교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제73조제2항제5호. 교통안전교육 중 ‘1년 이내’. -/
abbrev bound73p2i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제73조제3항. 교통안전교육 중 각 호의 결합(어느 하나). -/
abbrev anyItem73p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제73조제3항. 교통안전교육 중 ‘1년 이내’. -/
abbrev bound73p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제73조제3항제4호. 교통안전교육 중 ‘65세 이상’. -/
abbrev bound73p3i4 (age : Nat) : Prop :=
  age ≥ 65

/-- 제73조제5항. 교통안전교육 중 ‘75세 이상’. -/
abbrev bound73p5 (age : Nat) : Prop :=
  age ≥ 75

/-- 제73조제5항. 교통안전교육 중 ‘75세 이상’. -/
abbrev bound73p5n2 (age : Nat) : Prop :=
  age ≥ 75

/-- 제74조제2항. 교통안전교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제74조제4항. 교통안전교육기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제74조제4항제1호. 교통안전교육기관의 지정 등 중 ‘3년 이내’. -/
abbrev bound74p4i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제74조제4항제2호. 교통안전교육기관의 지정 등 중 ‘3년 이내’. -/
abbrev bound74p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제76조제2항. 교통안전교육강사의 자격기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제76조제2항제2호. 교통안전교육강사의 자격기준 등 중 ‘2년 이상’. -/
abbrev bound76p2i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제76조제3항. 교통안전교육강사의 자격기준 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem76p3 (item2 item4 : Prop) : Prop :=
  item2 ∨ item4

/-- 제78조. 교통안전교육기관 운영의 정지 또는 폐지의 신고 중 ‘1개월 이상’. -/
abbrev bound78 (months : Nat) : Prop :=
  months ≥ 1

/-- 제79조제1항. 교통안전교육기관의 지정취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem79p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제79조제1항. 교통안전교육기관의 지정취소 등 중 ‘1년 이내’. -/
abbrev bound79p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조제1항제1호. 교통안전교육기관의 지정취소 등 중 ‘30일 이내’. -/
abbrev bound79p1i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제80조의2제1항. 음주운전 방지장치 부착 조건부 운전면허 중 ‘5년 이내’. -/
abbrev bound80s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제82조제1항. 운전면허의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제82조제1항제1호. 운전면허의 결격사유 중 ‘16세 미만’. -/
abbrev bound82p1i1 (age : Nat) : Prop :=
  age < 16

/-- 제82조제1항제6호. 운전면허의 결격사유 중 ‘19세 미만’. -/
abbrev bound82p1i6 (age : Nat) : Prop :=
  age < 19

/-- 제82조제1항제6호. 운전면허의 결격사유 중 ‘1년 미만’. -/
abbrev bound82p1i6n2 (years : Nat) : Prop :=
  years < 1

/-- 제82조제2항. 운전면허의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제82조제2항제2호. 운전면허의 결격사유 중 ‘3회 이상’. -/
abbrev bound82p2i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제82조제2항제5호. 운전면허의 결격사유 중 ‘2회 이상’. -/
abbrev bound82p2i5 (times : Nat) : Prop :=
  times ≥ 2

/-- 제84조제1항. 운전면허시험의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제84조제1항제4호. 운전면허시험의 면제 중 ‘6개월 이상’. -/
abbrev bound84p1i4 (months : Nat) : Prop :=
  months ≥ 6

/-- 제87조제1항제1호. 운전면허증의 갱신과 정기 적성검사 중 ‘65세 이상 75세 미만’. -/
abbrev bound87p1i1 (age : Nat) : Prop :=
  age ≥ 65 ∧ age < 75

/-- 제87조제1항제1호. 운전면허증의 갱신과 정기 적성검사 중 ‘75세 이상’. -/
abbrev bound87p1i1n2 (age : Nat) : Prop :=
  age ≥ 75

/-- 제87조제1항제1호. 운전면허증의 갱신과 정기 적성검사 중 ‘6개월 이내’. -/
abbrev bound87p1i1n3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제87조제1항제2호. 운전면허증의 갱신과 정기 적성검사 중 ‘65세 이상 75세 미만’. -/
abbrev bound87p1i2 (age : Nat) : Prop :=
  age ≥ 65 ∧ age < 75

/-- 제87조제1항제2호. 운전면허증의 갱신과 정기 적성검사 중 ‘75세 이상’. -/
abbrev bound87p1i2n2 (age : Nat) : Prop :=
  age ≥ 75

/-- 제87조제1항제2호. 운전면허증의 갱신과 정기 적성검사 중 ‘6개월 이내’. -/
abbrev bound87p1i2n3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제87조제2항. 운전면허증의 갱신과 정기 적성검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조제2항제2호. 운전면허증의 갱신과 정기 적성검사 중 ‘70세 이상’. -/
abbrev bound87p2i2 (age : Nat) : Prop :=
  age ≥ 70

/-- 제90조. 정신 질환 등이 의심되는 사람에 대한 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem90 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조제1항. 임시운전증명서 중 각 호의 결합(어느 하나). -/
abbrev anyItem91p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제92조제1항. 운전면허증 휴대 및 제시 등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제93조제1항. 운전면허의 취소ㆍ정지 중 ‘1년 이내’. -/
abbrev bound93p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제93조제1항. 운전면허의 취소ㆍ정지 중 ‘1년 이내’. -/
abbrev bound93p1n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제93조제1항제5호의3. 운전면허의 취소ㆍ정지 중 ‘3회 이상’. -/
abbrev bound93p1i5s3 (times : Nat) : Prop :=
  times ≥ 3

/-- 제94조제1항. 운전면허 처분에 대한 이의신청 중 ‘60일 이내’. -/
abbrev bound94p1 (days : Nat) : Prop :=
  days ≤ 60

/-- 제94조제3항. 운전면허 처분에 대한 이의신청 중 ‘90일 이내’. -/
abbrev bound94p3 (days : Nat) : Prop :=
  days ≤ 90

/-- 제95조제1항. 운전면허증의 반납 중 각 호의 결합(어느 하나). -/
abbrev anyItem95p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제95조제1항. 운전면허증의 반납 중 ‘7일 이내’. -/
abbrev bound95p1 (days : Nat) : Prop :=
  days ≤ 7

/-- 제97조제1항. 자동차등의 운전 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제102조제1항. 학원 등록 등의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제102조제1항제5호. 학원 등록 등의 결격사유 중 ‘1년 이내’. -/
abbrev bound102p1i5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제102조제2항. 학원 등록 등의 결격사유 중 ‘3개월 이내’. -/
abbrev bound102p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제104조제2항. 자동차운전 전문학원의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem104p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조제2항제1호. 자동차운전 전문학원의 지정 등 중 ‘3년 이내’. -/
abbrev bound104p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제104조제2항제2호. 자동차운전 전문학원의 지정 등 중 ‘3년 이내’. -/
abbrev bound104p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제105조. 전문학원의 학감 등 중 각 호의 결합(모두). -/
abbrev allItems105 (item2 item3 : Prop) : Prop :=
  item2 ∧ item3

/-- 제105조제2호. 전문학원의 학감 등 중 ‘3년 이상’. -/
abbrev bound105i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제105조제2호. 전문학원의 학감 등 중 ‘3년 이상’. -/
abbrev bound105i2n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제105조제2호. 전문학원의 학감 등 중 ‘5년 이상’. -/
abbrev bound105i2n3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제106조제4항. 전문학원의 강사 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제106조제5항. 전문학원의 강사 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제106조제5항. 전문학원의 강사 중 ‘1년 이내’. -/
abbrev bound106p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제107조제4항. 기능검정원 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p4 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제107조제5항. 기능검정원 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p5 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제107조제5항. 기능검정원 중 ‘1년 이내’. -/
abbrev bound107p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제108조제2항. 기능검정 중 각 호의 결합(어느 하나). -/
abbrev anyItem108p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제112조. 휴원ㆍ폐원의 신고 중 ‘1개월 이상’. -/
abbrev bound112 (months : Nat) : Prop :=
  months ≥ 1

/-- 제112조. 휴원ㆍ폐원의 신고 중 ‘7일 이내’. -/
abbrev bound112n2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제113조제1항. 학원등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem113p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제113조제1항. 학원등에 대한 행정처분 중 ‘1년 이내’. -/
abbrev bound113p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제113조제1항제4호. 학원등에 대한 행정처분 중 ‘2개월 이상’. -/
abbrev bound113p1i4 (months : Nat) : Prop :=
  months ≥ 2

/-- 제113조제2항. 학원등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem113p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제113조제2항. 학원등에 대한 행정처분 중 ‘1년 이내’. -/
abbrev bound113p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제113조제3항. 학원등에 대한 행정처분 중 각 호의 결합(어느 하나). -/
abbrev anyItem113p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제113조제4항. 학원등에 대한 행정처분 중 ‘1년 이내’. -/
abbrev bound113p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제116조제1항. 무등록 유상 운전교육의 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제119조제3항. 자동차운전 전문학원연합회 중 각 호의 결합(모두). -/
abbrev allItems119p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제137조제5항. 운전자에 관한 정보의 관리 및 제공 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem137p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제138조제1항. 운전면허증등의 보관 중 각 호의 결합(어느 하나). -/
abbrev anyItem138p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제139조제1항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem139p1 (item1 item2 item3 item4 item5 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item8 ∨ item9

/-- 제139조제2항. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem139p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제145조제3항. 교통정보의 제공 중 각 호의 결합(어느 하나). -/
abbrev anyItem145p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제147조의2. 규제의 재검토 중 ‘3년마다’. -/
abbrev cycle147s2 (years : Nat) : Prop :=
  years = 3

/-- 제147조의3제2항. 국제협력 전담기관의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem147s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제148조. 벌칙 중 ‘5년 이하’. -/
abbrev bound148 (years : Nat) : Prop :=
  years ≤ 5

/-- 제148조의2제1항제1호. 벌칙 중 ‘1년 이상 6년 이하’. -/
abbrev bound148s2p1i1 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 6

/-- 제148조의2제1항제1호. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount148s2p1i1 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제148조의2제1항제1호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount148s2p1i1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제148조의2제1항제2호. 벌칙 중 ‘2년 이상 6년 이하’. -/
abbrev bound148s2p1i2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 6

/-- 제148조의2제1항제2호. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount148s2p1i2 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제148조의2제1항제2호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount148s2p1i2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제148조의2제1항제3호. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound148s2p1i3 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제148조의2제1항제3호. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount148s2p1i3 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제148조의2제1항제3호. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148s2p1i3n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제148조의2제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem148s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제148조의2제2항. 벌칙 중 ‘1년 이상 5년 이하’. -/
abbrev bound148s2p2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 5

/-- 제148조의2제2항. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount148s2p2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제148조의2제2항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148s2p2n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제148조의2제3항제1호. 벌칙 중 ‘2년 이상 5년 이하’. -/
abbrev bound148s2p3i1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 5

/-- 제148조의2제3항제1호. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount148s2p3i1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제148조의2제3항제1호. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148s2p3i1n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제148조의2제3항제2호. 벌칙 중 ‘1년 이상 2년 이하’. -/
abbrev bound148s2p3i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 2

/-- 제148조의2제3항제2호. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount148s2p3i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제148조의2제3항제2호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount148s2p3i2n2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제148조의2제3항제3호. 벌칙 중 ‘1년 이하’. -/
abbrev bound148s2p3i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제148조의2제3항제3호. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount148s2p3i3 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제148조의2제4항제1호. 벌칙 중 ‘2년 이상 6년 이하’. -/
abbrev bound148s2p4i1 (years : Nat) : Prop :=
  years ≥ 2 ∧ years ≤ 6

/-- 제148조의2제4항제1호. 벌칙 중 ‘1천만원 이상’(원 단위). -/
abbrev amount148s2p4i1 (won : Nat) : Prop :=
  won ≥ 10000000

/-- 제148조의2제4항제1호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount148s2p4i1n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제148조의2제4항제2호. 벌칙 중 ‘1년 이상 6년 이하’. -/
abbrev bound148s2p4i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years ≤ 6

/-- 제148조의2제4항제2호. 벌칙 중 ‘500만원 이상’(원 단위). -/
abbrev amount148s2p4i2 (won : Nat) : Prop :=
  won ≥ 5000000

/-- 제148조의2제4항제2호. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount148s2p4i2n2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제148조의2제5항. 벌칙 중 ‘5년 이하’. -/
abbrev bound148s2p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제148조의2제5항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148s2p5 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제148조의2제6항. 벌칙 중 ‘5년 이하’. -/
abbrev bound148s2p6 (years : Nat) : Prop :=
  years ≤ 5

/-- 제148조의2제6항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount148s2p6 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제148조의2제7항. 벌칙 중 ‘3년 이하’. -/
abbrev bound148s2p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제148조의2제7항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount148s2p7 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제148조의3제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound148s3p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제148조의3제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount148s3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제148조의3제2항. 벌칙 중 ‘1년 이하’. -/
abbrev bound148s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제148조의3제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount148s3p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제148조의3제3항. 벌칙 중 ‘1년 이하’. -/
abbrev bound148s3p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제148조의3제3항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount148s3p3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제149조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound149p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제149조제1항. 벌칙 중 ‘700만원 이하’(원 단위). -/
abbrev amount149p1 (won : Nat) : Prop :=
  won ≤ 7000000

/-- 제149조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound149p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제150조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem150 (item1 item2 item3 item3s2 item3s3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item4 ∨ item5 ∨ item6

/-- 제150조. 벌칙 중 ‘2년 이하’. -/
abbrev bound150 (years : Nat) : Prop :=
  years ≤ 2

/-- 제150조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount150 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제151조. 벌칙 중 ‘2년 이하’. -/
abbrev bound151 (years : Nat) : Prop :=
  years ≤ 2

/-- 제151조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount151 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제151조의2. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem151s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제151조의2. 벌칙 중 ‘1년 이하’. -/
abbrev bound151s2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제151조의2. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount151s2 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제151조의2제2호. 벌칙 중 ‘3회 이상’. -/
abbrev bound151s2i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제152조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem152 (item1 item1s2 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제152조. 벌칙 중 ‘1년 이하’. -/
abbrev bound152 (years : Nat) : Prop :=
  years ≤ 1

/-- 제152조. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount152 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제153조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem153p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제153조제1항. 벌칙 중 ‘6개월 이하’. -/
abbrev bound153p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제153조제1항. 벌칙 중 ‘200만원 이하’(원 단위). -/
abbrev amount153p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제153조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem153p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제153조제2항. 벌칙 중 ‘100만원 이하’(원 단위). -/
abbrev amount153p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제154조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem154 (item1 item2 item3 item3s2 item3s3 item3s4 item3s5 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item3s3 ∨ item3s4 ∨ item3s5 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제154조. 벌칙 중 ‘30만원 이하’(원 단위). -/
abbrev amount154 (won : Nat) : Prop :=
  won ≤ 300000

/-- 제155조. 벌칙 중 ‘20만원 이하’(원 단위). -/
abbrev amount155 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제156조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem156 (item1 item2 item3 item4 item5 item6 item6s2 item7 item10 item11 item12 item12s2 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item10 ∨ item11 ∨ item12 ∨ item12s2 ∨ item13

/-- 제156조. 벌칙 중 ‘20만원 이하’(원 단위). -/
abbrev amount156 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제157조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem157 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제157조. 벌칙 중 ‘20만원 이하’(원 단위). -/
abbrev amount157 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제159조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare159 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제160조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제160조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount160p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제160조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p2 (item1 item2 item3 item4 item4s2 item4s3 item4s4 item4s5 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제160조제2항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount160p2 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제160조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제160조제3항. 과태료 중 ‘1년 이내’. -/
abbrev bound160p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제160조제3항. 과태료 중 ‘3회 이상’. -/
abbrev bound160p3n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제160조제3항. 과태료 중 ‘20만원 이하’(원 단위). -/
abbrev amount160p3 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제160조제3항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount160p3n2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제160조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem160p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제162조제2항. 통칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem162p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제164조제1항. 범칙금의 납부 중 ‘10일 이내’. -/
abbrev bound164p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제164조제1항. 범칙금의 납부 중 ‘5일 이내’. -/
abbrev bound164p1n2 (days : Nat) : Prop :=
  days ≤ 5

/-- 제164조제2항. 범칙금의 납부 중 ‘20일 이내’. -/
abbrev bound164p2 (days : Nat) : Prop :=
  days ≤ 20

/-- 제165조제1항. 통고처분 불이행자 등의 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem165p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.RoadTraffic
