import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 지방세법 -/

namespace KoreanLaw.LocalTaxAct

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제6조제1호. 정의 선언. -/
def «정의».«취득» : LegalTerm .localTaxAct :=
  ⟨"취득", "제6조제1호", "“취득”이란 매매, 교환, 상속, 증여, 기부, 법인에 대한 현물출자, 건축, 개수(改修), 공유수면의 매립, 간척에 의한 토지의 조성 등과 그 밖에 이와 유사한 취득으로서 원시취득(수용재결로 취득한 경우 등 과세대상이 이미 존재하는 상태에서 취득하는 경우는 제외한다), 승계취득 또는 유상ㆍ무상의 모든 취득을 말한다."⟩

/-- 제6조제2호. 정의 선언. -/
def «정의».«부동산» : LegalTerm .localTaxAct :=
  ⟨"부동산", "제6조제2호", "“부동산”이란 토지 및 건축물을 말한다."⟩

/-- 제6조제3호. 정의 선언. -/
def «정의».«토지_제6조제3호» : LegalTerm .localTaxAct :=
  ⟨"토지", "제6조제3호", "“토지”란 「공간정보의 구축 및 관리 등에 관한 법률」에 따라 지적공부(地籍公簿)의 등록대상이 되는 토지와 그 밖에 사용되고 있는 사실상의 토지를 말한다."⟩

/-- 제6조제4호. 정의 선언. -/
def «정의».«건축물_제6조제4호» : LegalTerm .localTaxAct :=
  ⟨"건축물", "제6조제4호", "“건축물”이란 「건축법」 제2조제1항제2호에 따른 건축물(이와 유사한 형태의 건축물을 포함한다)과 토지에 정착하거나 지하 또는 다른 구조물에 설치하는 레저시설, 저장시설, 도크(dock)시설, 접안시설, 도관시설, 급수ㆍ배수시설, 에너지 공급시설 및 그 밖에 이와 유사한 시설(이에 딸린 시설을 포함한다)로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제6조제5호. 정의 선언. -/
def «정의».«건축» : LegalTerm .localTaxAct :=
  ⟨"건축", "제6조제5호", "“건축”이란 「건축법」 제2조제1항제8호에 따른 건축을 말한다."⟩

/-- 제6조제6호. 정의 선언. -/
def «정의».«개수» : LegalTerm .localTaxAct :=
  ⟨"개수", "제6조제6호", "“개수”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「건축법」 제2조제1항제9호에 따른 대수선\n나. 건축물 중 레저시설, 저장시설, 도크(dock)시설, 접안시설, 도관시설, 급수ㆍ배수시설, 에너지 공급시설 및 그 밖에 이와 유사한 시설(이에 딸린 시설을 포함한다)로서 대통령령으로 정하는 것을 수선하는 것\n다. 건축물에 딸린 시설물 중 대통령령으로 정하는 시설물을 한 종류 이상 설치하거나 수선하는 것"⟩

/-- 제6조제7호. 정의 선언. -/
def «정의».«차량» : LegalTerm .localTaxAct :=
  ⟨"차량", "제6조제7호", "“차량”이란 원동기를 장치한 모든 차량과 피견인차 및 궤도로 승객 또는 화물을 운반하는 모든 기구를 말한다."⟩

/-- 제6조제8호. 정의 선언. -/
def «정의».«기계장비» : LegalTerm .localTaxAct :=
  ⟨"기계장비", "제6조제8호", "“기계장비”란 건설공사용, 화물하역용 및 광업용으로 사용되는 기계장비로서 「건설기계관리법」에서 규정한 건설기계 및 이와 유사한 기계장비 중 행정안전부령으로 정하는 것을 말한다."⟩

/-- 제6조제9호. 정의 선언. -/
def «정의».«항공기_제6조제9호» : LegalTerm .localTaxAct :=
  ⟨"항공기", "제6조제9호", "“항공기”란 사람이 탑승ㆍ조종하여 항공에 사용하는 비행기, 비행선, 활공기(滑空機), 회전익(回轉翼) 항공기 및 그 밖에 이와 유사한 비행기구로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제6조제10호. 정의 선언. -/
def «정의».«선박_제6조제10호» : LegalTerm .localTaxAct :=
  ⟨"선박", "제6조제10호", "“선박”이란 기선, 범선, 부선(艀船) 및 그 밖에 명칭에 관계없이 모든 배를 말한다."⟩

/-- 제6조제11호. 정의 선언. -/
def «정의».«입목» : LegalTerm .localTaxAct :=
  ⟨"입목", "제6조제11호", "“입목”이란 지상의 과수, 임목과 죽목(竹木)을 말한다."⟩

/-- 제6조제12호. 정의 선언. -/
def «정의».«광업권» : LegalTerm .localTaxAct :=
  ⟨"광업권", "제6조제12호", "“광업권”이란 「광업법」에 따른 광업권을 말한다."⟩

/-- 제6조제13호. 정의 선언. -/
def «정의».«어업권» : LegalTerm .localTaxAct :=
  ⟨"어업권", "제6조제13호", "“어업권”이란 「수산업법」 또는 「내수면어업법」에 따른 어업권을 말한다."⟩

/-- 제6조제13호의2. 정의 선언. -/
def «정의».«양식업권» : LegalTerm .localTaxAct :=
  ⟨"양식업권", "제6조제13호의2", "“양식업권”이란 「양식산업발전법」에 따른 양식업권을 말한다."⟩

/-- 제6조제14호. 정의 선언. -/
def «정의».«골프회원권» : LegalTerm .localTaxAct :=
  ⟨"골프회원권", "제6조제14호", "“골프회원권”이란 「체육시설의 설치ㆍ이용에 관한 법률」에 따른 회원제 골프장의 회원으로서 골프장을 이용할 수 있는 권리를 말한다."⟩

/-- 제6조제15호. 정의 선언. -/
def «정의».«승마회원권» : LegalTerm .localTaxAct :=
  ⟨"승마회원권", "제6조제15호", "“승마회원권”이란 「체육시설의 설치ㆍ이용에 관한 법률」에 따른 회원제 승마장의 회원으로서 승마장을 이용할 수 있는 권리를 말한다."⟩

/-- 제6조제16호. 정의 선언. -/
def «정의».«콘도미니엄 회원권» : LegalTerm .localTaxAct :=
  ⟨"콘도미니엄 회원권", "제6조제16호", "“콘도미니엄 회원권”이란 「관광진흥법」에 따른 콘도미니엄과 이와 유사한 휴양시설로서 대통령령으로 정하는 시설을 이용할 수 있는 권리를 말한다."⟩

/-- 제6조제17호. 정의 선언. -/
def «정의».«종합체육시설 이용회원권» : LegalTerm .localTaxAct :=
  ⟨"종합체육시설 이용회원권", "제6조제17호", "“종합체육시설 이용회원권”이란 「체육시설의 설치ㆍ이용에 관한 법률」에 따른 회원제 종합 체육시설업에서 그 시설을 이용할 수 있는 회원의 권리를 말한다."⟩

/-- 제6조제18호. 정의 선언. -/
def «정의».«요트회원권» : LegalTerm .localTaxAct :=
  ⟨"요트회원권", "제6조제18호", "“요트회원권”이란 「체육시설의 설치ㆍ이용에 관한 법률」에 따른 회원제 요트장의 회원으로서 요트장을 이용할 수 있는 권리를 말한다."⟩

/-- 제6조제19호. 정의 선언. -/
def «정의».«중과기준세율» : LegalTerm .localTaxAct :=
  ⟨"중과기준세율", "제6조제19호", "“중과기준세율”이란 제11조 및 제12조에 따른 세율에 가감하거나 제15조제2항에 따른 세율의 특례 적용기준이 되는 세율로서 1천분의 20을 말한다."⟩

/-- 제6조제20호. 정의 선언. -/
def «정의».«연부» : LegalTerm .localTaxAct :=
  ⟨"연부", "제6조제20호", "“연부(年賦)”란 매매계약서상 연부계약 형식을 갖추고 일시에 완납할 수 없는 대금을 2년 이상에 걸쳐 일정액씩 분할하여 지급하는 것을 말한다."⟩

/-- 제23조제1호. 정의 선언. -/
def «정의».«등록» : LegalTerm .localTaxAct :=
  ⟨"등록", "제23조제1호", "“등록”이란 재산권과 그 밖의 권리의 설정ㆍ변경 또는 소멸에 관한 사항을 공부에 등기하거나 등록하는 것을 말한다. 다만, 제2장에 따른 취득을 원인으로 이루어지는 등기 또는 등록은 제외하되, 다음 각 목의 어느 하나에 해당하는 등기나 등록은 포함한다.\n가. 광업권ㆍ어업권 및 양식업권의 취득에 따른 등록\n나. 제15조제2항제4호에 따른 외국인 소유의 취득세 과세대상 물건(차량, 기계장비, 항공기 및 선박만 해당한다)의 연부 취득에 따른 등기 또는 등록\n다. 「지방세기본법」 제38조에 따른 취득세 부과제척기간이 경과한 물건의 등기 또는 등록\n라. 제17조에 해당하는 물건의 등기 또는 등록"⟩

/-- 제23조제2호. 정의 선언. -/
def «정의».«면허» : LegalTerm .localTaxAct :=
  ⟨"면허", "제23조제2호", "“면허”란 각종 법령에 규정된 면허ㆍ허가ㆍ인가ㆍ등록ㆍ지정ㆍ검사ㆍ검열ㆍ심사 등 특정한 영업설비 또는 행위에 대한 권리의 설정, 금지의 해제 또는 신고의 수리(受理) 등 행정청의 행위(법률의 규정에 따라 의제되는 행위를 포함한다)를 말한다. 이 경우 면허의 종별은 사업의 종류 및 규모 등을 고려하여 제1종부터 제5종까지 구분하여 대통령령으로 정한다."⟩

/-- 제34조제4항. 정의 선언. -/
def «정의».«인구» : LegalTerm .localTaxAct :=
  ⟨"인구", "제34조제4항", "제1항부터 제3항까지의 규정에서 “인구”란 매년 1월 1일 현재 「주민등록법」에 따라 등록된 주민의 수를 말하며, 이하 이 법에서 같다."⟩

/-- 제47조제1호. 정의 선언. -/
def «정의».«담배» : LegalTerm .localTaxAct :=
  ⟨"담배", "제47조제1호", "“담배”란 다음 각 목의 어느 하나에 해당하는 것을 말한다.\n가. 「담배사업법」 제2조에 따른 담배\n나. 삭제\n다. 그 밖에 가목과 유사한 것으로서 대통령령으로 정하는 것"⟩

/-- 제47조제2호. 정의 선언. -/
def «정의».«수입» : LegalTerm .localTaxAct :=
  ⟨"수입", "제47조제2호", "“수입” 또는 “수출”이란 「관세법」 제2조에 따른 수입 또는 수출을 말한다."⟩

/-- 제47조제2호. 정의 선언. -/
def «정의».«수출» : LegalTerm .localTaxAct :=
  ⟨"수출", "제47조제2호", "“수입” 또는 “수출”이란 「관세법」 제2조에 따른 수입 또는 수출을 말한다."⟩

/-- 제47조제3호. 정의 선언. -/
def «정의».«보세구역» : LegalTerm .localTaxAct :=
  ⟨"보세구역", "제47조제3호", "“보세구역”이란 「관세법」 제154조에 따른 보세구역을 말한다."⟩

/-- 제47조제4호. 정의 선언. -/
def «정의».«제조자» : LegalTerm .localTaxAct :=
  ⟨"제조자", "제47조제4호", "“제조자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「담배사업법」 제11조에 따른 담배제조업허가를 받아 제1호가목에 따른 담배를 제조하는 자\n나. 제1호다목에 따른 담배를 판매할 목적으로 제조하는 자"⟩

/-- 제47조제5호. 정의 선언. -/
def «정의».«제조장» : LegalTerm .localTaxAct :=
  ⟨"제조장", "제47조제5호", "“제조장”이란 담배를 제조하는 제조자의 공장을 말한다."⟩

/-- 제47조제6호. 정의 선언. -/
def «정의».«수입판매업자» : LegalTerm .localTaxAct :=
  ⟨"수입판매업자", "제47조제6호", "“수입판매업자”란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「담배사업법」 제13조에 따라 담배수입판매업의 등록을 하고 제1호가목에 따른 담배를 수입하여 판매하는 자\n나. 제1호다목에 따른 담배를 수입하여 판매하는 자"⟩

/-- 제47조제7호. 정의 선언. -/
def «정의».«소매인» : LegalTerm .localTaxAct :=
  ⟨"소매인", "제47조제7호", "“소매인”이란 다음 각 목의 어느 하나에 해당하는 자를 말한다.\n가. 「담배사업법」 제16조에 따라 담배소매인의 지정을 받은 자\n나. 제1호다목에 따른 담배를 소비자에게 판매하는 자"⟩

/-- 제74조제1호. 정의 선언. -/
def «정의».«개인분» : LegalTerm .localTaxAct :=
  ⟨"개인분", "제74조제1호", "“개인분”이란 지방자치단체에 주소를 둔 개인에 대하여 부과하는 주민세를 말한다."⟩

/-- 제74조제2호. 정의 선언. -/
def «정의».«사업소분» : LegalTerm .localTaxAct :=
  ⟨"사업소분", "제74조제2호", "“사업소분”이란 지방자치단체에 소재한 사업소 및 그 연면적을 과세표준으로 하여 부과하는 주민세를 말한다."⟩

/-- 제74조제3호. 정의 선언. -/
def «정의».«종업원분» : LegalTerm .localTaxAct :=
  ⟨"종업원분", "제74조제3호", "“종업원분”이란 지방자치단체에 소재한 사업소 종업원의 급여총액을 과세표준으로 하여 부과하는 주민세를 말한다."⟩

/-- 제74조제4호. 정의 선언. -/
def «정의».«사업소» : LegalTerm .localTaxAct :=
  ⟨"사업소", "제74조제4호", "“사업소”란 인적 및 물적 설비를 갖추고 계속하여 사업 또는 사무가 이루어지는 장소를 말한다."⟩

/-- 제74조제5호. 정의 선언. -/
def «정의».«사업주» : LegalTerm .localTaxAct :=
  ⟨"사업주", "제74조제5호", "“사업주”란 지방자치단체에 사업소를 둔 자를 말한다."⟩

/-- 제74조제6호. 정의 선언. -/
def «정의».«사업소 연면적» : LegalTerm .localTaxAct :=
  ⟨"사업소 연면적", "제74조제6호", "“사업소 연면적”이란 대통령령으로 정하는 사업소용 건축물의 연면적을 말한다."⟩

/-- 제74조제7호. 정의 선언. -/
def «정의».«종업원의 급여총액» : LegalTerm .localTaxAct :=
  ⟨"종업원의 급여총액", "제74조제7호", "“종업원의 급여총액”이란 사업소의 종업원에게 지급하는 봉급, 임금, 상여금 및 이에 준하는 성질을 가지는 급여로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제74조제8호. 정의 선언. -/
def «정의».«종업원» : LegalTerm .localTaxAct :=
  ⟨"종업원", "제74조제8호", "“종업원”이란 사업소에 근무하거나 사업소로부터 급여를 지급받는 임직원, 그 밖의 종사자로서 대통령령으로 정하는 사람을 말한다."⟩

/-- 제85조제1항제1호. 정의 선언. -/
def «정의».«개인지방소득» : LegalTerm .localTaxAct :=
  ⟨"개인지방소득", "제85조제1항제1호", "“개인지방소득”이란 「소득세법」 제3조 및 제4조에 따른 거주자 또는 비거주자의 소득을 말한다."⟩

/-- 제85조제1항제2호. 정의 선언. -/
def «정의».«법인지방소득» : LegalTerm .localTaxAct :=
  ⟨"법인지방소득", "제85조제1항제2호", "“법인지방소득”이란 「법인세법」 제4조에 따른 내국법인 또는 외국법인의 소득을 말한다."⟩

/-- 제85조제1항제3호. 정의 선언. -/
def «정의».«거주자» : LegalTerm .localTaxAct :=
  ⟨"거주자", "제85조제1항제3호", "“거주자”란 「소득세법」 제1조의2제1항제1호에 따른 거주자를 말한다."⟩

/-- 제85조제1항제4호. 정의 선언. -/
def «정의».«비거주자» : LegalTerm .localTaxAct :=
  ⟨"비거주자", "제85조제1항제4호", "“비거주자”란 거주자가 아닌 개인을 말한다."⟩

/-- 제85조제1항제5호. 정의 선언. -/
def «정의».«내국법인» : LegalTerm .localTaxAct :=
  ⟨"내국법인", "제85조제1항제5호", "“내국법인”이란 국내에 본점이나 주사무소 또는 사업의 실질적 관리장소를 둔 법인을 말한다."⟩

/-- 제85조제1항제6호. 정의 선언. -/
def «정의».«비영리내국법인» : LegalTerm .localTaxAct :=
  ⟨"비영리내국법인", "제85조제1항제6호", "“비영리내국법인”이란 내국법인 중 다음 각 목의 어느 하나에 해당하는 법인을 말한다.\n가. 「민법」 제32조에 따라 설립된 법인\n나. 「사립학교법」이나 그 밖의 특별법에 따라 설립된 법인으로서 「민법」 제32조에 규정된 목적과 유사한 목적을 가진 법인(대통령령으로 정하는 조합법인 등이 아닌 법인으로서 그 주주(株主)ㆍ사원 또는 출자자(出資者)에게 이익을 배당할 수 있는 법인은 제외한다)\n다. 「국세기본법」 제13조제4항에 따른 법인으로 보는 단체(이하 “법인으로 보는 단체”라 한다)"⟩

/-- 제85조제1항제7호. 정의 선언. -/
def «정의».«외국법인» : LegalTerm .localTaxAct :=
  ⟨"외국법인", "제85조제1항제7호", "“외국법인”이란 외국에 본점 또는 주사무소를 둔 단체(국내에 사업의 실질적 관리장소가 소재하지 아니하는 경우만 해당한다)로서 대통령령으로 정하는 기준에 해당하는 법인을 말한다."⟩

/-- 제85조제1항제8호. 정의 선언. -/
def «정의».«비영리외국법인» : LegalTerm .localTaxAct :=
  ⟨"비영리외국법인", "제85조제1항제8호", "“비영리외국법인”이란 외국법인 중 외국의 정부ㆍ지방자치단체 및 영리를 목적으로 하지 아니하는 법인(법인으로 보는 단체를 포함한다)을 말한다."⟩

/-- 제85조제1항제9호. 정의 선언. -/
def «정의».«사업자» : LegalTerm .localTaxAct :=
  ⟨"사업자", "제85조제1항제9호", "“사업자”란 사업소득이 있는 거주자를 말한다."⟩

/-- 제85조제1항제10호. 정의 선언. -/
def «정의».«사업장» : LegalTerm .localTaxAct :=
  ⟨"사업장", "제85조제1항제10호", "“사업장”이란 인적 설비 또는 물적 설비를 갖추고 사업 또는 사무가 이루어지는 장소를 말한다."⟩

/-- 제85조제1항제11호. 정의 선언. -/
def «정의».«사업연도» : LegalTerm .localTaxAct :=
  ⟨"사업연도", "제85조제1항제11호", "“사업연도”란 법인의 소득을 계산하는 1회계기간을 말한다."⟩

/-- 제85조제1항제12호. 정의 선언. -/
def «정의».«연결납세방식» : LegalTerm .localTaxAct :=
  ⟨"연결납세방식", "제85조제1항제12호", "“연결납세방식”이란 둘 이상의 내국법인을 하나의 과세표준과 세액을 계산하는 단위로 하여 제7절에 따라 법인지방소득세를 신고ㆍ납부하는 방식을 말한다."⟩

/-- 제85조제1항제13호. 정의 선언. -/
def «정의».«연결법인» : LegalTerm .localTaxAct :=
  ⟨"연결법인", "제85조제1항제13호", "“연결법인”이란 연결납세방식을 적용받는 내국법인을 말한다."⟩

/-- 제85조제1항제14호. 정의 선언. -/
def «정의».«연결집단» : LegalTerm .localTaxAct :=
  ⟨"연결집단", "제85조제1항제14호", "“연결집단”이란 연결법인 전체를 말한다."⟩

/-- 제85조제1항제15호. 정의 선언. -/
def «정의».«연결모법인» : LegalTerm .localTaxAct :=
  ⟨"연결모법인", "제85조제1항제15호", "“연결모법인”(連結母法人)이란 연결집단 중 다른 연결법인을 연결지배(「법인세법」에 따른 연결지배를 말한다. 이하 같다)하는 연결법인을 말하고, “연결자법인”(連結子法人)이란 연결모법인의 연결지배를 받는 연결법인을 말한다."⟩

/-- 제85조제1항제16호. 정의 선언. -/
def «정의».«연결사업연도» : LegalTerm .localTaxAct :=
  ⟨"연결사업연도", "제85조제1항제16호", "“연결사업연도”란 연결집단의 소득을 계산하는 1회계기간을 말한다."⟩

/-- 제104조제1호. 정의 선언. -/
def «정의».«토지_제104조제1호» : LegalTerm .localTaxAct :=
  ⟨"토지", "제104조제1호", "“토지”란 「공간정보의 구축 및 관리 등에 관한 법률」에 따라 지적공부의 등록대상이 되는 토지와 그 밖에 사용되고 있는 사실상의 토지를 말한다."⟩

/-- 제104조제2호. 정의 선언. -/
def «정의».«건축물_제104조제2호» : LegalTerm .localTaxAct :=
  ⟨"건축물", "제104조제2호", "“건축물”이란 제6조제4호에 따른 건축물을 말한다."⟩

/-- 제104조제3호. 정의 선언. -/
def «정의».«주택» : LegalTerm .localTaxAct :=
  ⟨"주택", "제104조제3호", "“주택”이란 「주택법」 제2조제1호에 따른 주택을 말한다. 이 경우 토지와 건축물의 범위에서 주택은 제외한다."⟩

/-- 제104조제4호. 정의 선언. -/
def «정의».«항공기_제104조제4호» : LegalTerm .localTaxAct :=
  ⟨"항공기", "제104조제4호", "“항공기”란 제6조제9호에 따른 항공기를 말한다."⟩

/-- 제104조제5호. 정의 선언. -/
def «정의».«선박_제104조제5호» : LegalTerm .localTaxAct :=
  ⟨"선박", "제104조제5호", "“선박”이란 제6조제10호에 따른 선박을 말한다."⟩

/-- 제112조제4항. 정의 선언. -/
def «정의».«미집행» : LegalTerm .localTaxAct :=
  ⟨"미집행", "제112조제4항", "제3항제1호에서 “미집행”이란 「국토의 계획 및 이용에 관한 법률」 제88조에 따른 실시계획의 인가(다른 법률에 따라 의제되는 경우를 포함한다)를 받지 못하거나 그에 상당하는 절차가 진행되지 아니한 경우를 말한다. 다만, 「도시 및 주거환경정비법」 제35조에 따른 조합설립인가를 받은 날부터 3년이 되는 날까지 같은 법 제50조에 따른 사업시행계획인가를 신청(해당 신청을 통하여 같은 법 제57조에 따라 「국토의 계획 및 이용에 관한 법률」 제88조에 따른 실시계획의 인가가 의제되지 아니한 경우는 신청이 없었던 것으로 본다)하지 아니한 경우는 제외한다."⟩

/-- 제124조. 정의 선언. -/
def «정의».«자동차» : LegalTerm .localTaxAct :=
  ⟨"자동차", "제124조", "이 절에서 “자동차”란 「자동차관리법」에 따라 등록되거나 신고된 차량과 「건설기계관리법」에 따라 등록된 건설기계 중 차량과 유사한 것으로서 대통령령으로 정하는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제78조제1항. 주민세 개인분 세율의 조례 위임 한도. -/
abbrev rate (byLocalOrdinance : Prop) (won : Nat) : Prop :=
  byLocalOrdinance ∧ won ≤ 10000

/-- 제123조제2항. 부동산 과세자료분석 전담기구의 설치 등. 해당 자료요청을 받은 자의 이행 의무와 특별한 사유의 예외. -/
abbrev responseRequired (withinScope requestReceived validExcuse complied : Prop) : Prop :=
  withinScope ∧ requestReceived ∧ ¬validExcuse → complied

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제20호. ‘연부(年賦)’의 정의 중 ‘2년 이상’. -/
abbrev bound6i20 (years : Nat) : Prop :=
  years ≥ 2

/-- 제7조제11항제4호. 납세의무자 등 중 ‘3억원 이상’(원 단위). -/
abbrev amount7p11i4 (won : Nat) : Prop :=
  won ≥ 300000000

/-- 제7조제11항제4호. 납세의무자 등 중 ‘100분의 30 이상’. -/
abbrev ratio7p11i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제9조제3항. 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제9조제7항. 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제10조의6제2항. 취득으로 보는 경우의 과세표준 중 각 호의 결합(어느 하나). -/
abbrev anyItem10s6p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제2항. 과밀억제권역 안 취득 등 중과 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제3항. 과밀억제권역 안 취득 등 중과 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조제3항제1호. 과밀억제권역 안 취득 등 중과 중 ‘3년 이내’. -/
abbrev bound13p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제13조제5항. 과밀억제권역 안 취득 등 중과 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p5 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조의2제1항. 법인의 주택 취득 등 중과 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의3. 주택 수의 판단 범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 세율의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제15조제1항제3호. 세율의 특례 중 ‘3년 이내’. -/
abbrev bound15p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제2항. 세율의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제16조제1항. 세율 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조제1항. 세율 적용 중 ‘5년 이내’. -/
abbrev bound16p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제16조제6항. 세율 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 면세점 중 ‘50만원 이하’(원 단위). -/
abbrev amount17p1 (won : Nat) : Prop :=
  won ≤ 500000

/-- 제17조제2항. 면세점 중 ‘1년 이내’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제19조. 통보 등 중 ‘30일 이내’. -/
abbrev bound19 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조제2항. 신고 및 납부 중 ‘60일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제20조제3항. 신고 및 납부 중 ‘60일 이내’. -/
abbrev bound20p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제22조의3제1항. 가족관계등록 전산정보 등의 공동이용 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조의3제2항. 가족관계등록 전산정보 등의 공동이용 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation22s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제24조. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제26조제2항. 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제28조제2항. 세율 중 각 호의 결합(어느 하나). -/
abbrev anyItem28p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제28조제2항. 세율 중 ‘6천원 미만’(원 단위). -/
abbrev amount28p2 (won : Nat) : Prop :=
  won < 6000

/-- 제28조제2항제1호. 세율 중 ‘5년 이내’. -/
abbrev bound28p2i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제2항제2호. 세율 중 ‘5년 이내’. -/
abbrev bound28p2i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제28조제3항. 세율 중 ‘2년 이내’. -/
abbrev bound28p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제2항. 신고 및 납부 중 ‘60일 이내’. -/
abbrev bound30p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제30조제3항. 신고 및 납부 중 ‘60일 이내’. -/
abbrev bound30p3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제34조제4항. 세율 중 ‘매년’의 주기. -/
abbrev annual34p4 (years : Nat) : Prop :=
  years = 1

/-- 제35조제2항. 신고납부 등 중 ‘1년 이하’. -/
abbrev bound35p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제35조제2항. 신고납부 등 중 ‘매년’의 주기. -/
abbrev annual35p2 (years : Nat) : Prop :=
  years = 1

/-- 제35조제3항. 신고납부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem35p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제53조제1항. 미납세 반출 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제54조제1항. 과세면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제56조. 제조장 또는 보세구역에서의 반출로 보는 경우 중 각 호의 결합(어느 하나). -/
abbrev anyItem56 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제57조제1항. 개업ㆍ폐업 등 신고사항 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제57조제2항. 개업ㆍ폐업 등 신고사항 통보 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조. 폐업 시의 재고담배 사용계획서 제출 중 ‘3일 이내’. -/
abbrev bound58 (days : Nat) : Prop :=
  days ≤ 3

/-- 제61조제1항. 부족세액의 추징 및 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p1 (item2 item3 item4 item5 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5

/-- 제61조제2항. 부족세액의 추징 및 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제62조제1항. 수시부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제63조제1항. 세액의 공제 및 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제75조제2항. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제75조제2항. 납세의무자 중 ‘1년 이상’. -/
abbrev bound75p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제76조제3항. 납세지 중 ‘2회 이상’. -/
abbrev bound76p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제77조제1항. 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제79조제2항. 징수방법 등 중 ‘매년’의 주기. -/
abbrev annual79p2 (years : Nat) : Prop :=
  years = 1

/-- 제79조제3항. 징수방법 등 중 ‘매년’의 주기. -/
abbrev annual79p3 (years : Nat) : Prop :=
  years = 1

/-- 제79조의2제1항. 주민세 과세자료의 제공 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation79s2p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제83조제3항. 징수방법과 납기 등 중 ‘매년’의 주기. -/
abbrev annual83p3 (years : Nat) : Prop :=
  years = 1

/-- 제84조의5제1항. 중소기업 고용지원 중 ‘50명 이하’. -/
abbrev bound84s5p1 (people : Nat) : Prop :=
  people ≤ 50

/-- 제84조의5제2항. 중소기업 고용지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem84s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제84조의5제2항제2호. 중소기업 고용지원 중 ‘50명 이하’. -/
abbrev bound84s5p2i2 (people : Nat) : Prop :=
  people ≤ 50

/-- 제84조의5제2항제2호. 중소기업 고용지원 중 ‘1회 이상’. -/
abbrev bound84s5p2i2n2 (times : Nat) : Prop :=
  times ≥ 1

/-- 제92조제1항. 세율 중 ‘5천만원 이하’(원 단위). -/
abbrev amount92p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제92조제1항. 세율 중 ‘5천만원 초과’(원 단위). -/
abbrev amount92p1n2 (won : Nat) : Prop :=
  won > 50000000

/-- 제92조제1항. 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount92p1n3 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제92조제1항. 세율 중 ‘3억원 초과’(원 단위). -/
abbrev amount92p1n4 (won : Nat) : Prop :=
  won > 300000000

/-- 제92조제1항. 세율 중 ‘5억원 이하’(원 단위). -/
abbrev amount92p1n5 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제92조제1항. 세율 중 ‘5억원 초과’(원 단위). -/
abbrev amount92p1n6 (won : Nat) : Prop :=
  won > 500000000

/-- 제92조제1항. 세율 중 ‘10억원 이하’(원 단위). -/
abbrev amount92p1n7 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제92조제1항. 세율 중 ‘10억원 초과’(원 단위). -/
abbrev amount92p1n8 (won : Nat) : Prop :=
  won > 1000000000

/-- 제93조제3항. 세액계산의 순서 및 특례 중 ‘1년 미만’. -/
abbrev bound93p3 (years : Nat) : Prop :=
  years < 1

/-- 제93조제6항. 세액계산의 순서 및 특례 중 ‘2년 미만’. -/
abbrev bound93p6 (years : Nat) : Prop :=
  years < 2

/-- 제93조제7항. 세액계산의 순서 및 특례 중 ‘2개월 이내’. -/
abbrev bound93p7 (months : Nat) : Prop :=
  months ≤ 2

/-- 제93조제11항. 세액계산의 순서 및 특례 중 ‘2천만원 이하’(원 단위). -/
abbrev amount93p11 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제93조제11항. 세액계산의 순서 및 특례 중 ‘2천만원 이하’(원 단위). -/
abbrev amount93p11n2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제93조제12항. 세액계산의 순서 및 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem93p12 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제93조제12항제2호. 세액계산의 순서 및 특례 중 ‘10년 이상’. -/
abbrev bound93p12i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제95조제4항. 과세표준 및 세액의 확정신고와 납부 중 ‘2개월 이내’. -/
abbrev bound95p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제98조제1항. 수시부과결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제101조제5항. 결손금소급공제에 따른 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem101p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제103조의3제1항제2호. 세율 중 ‘1년 이상 2년 미만’. -/
abbrev bound103s3p1i2 (years : Nat) : Prop :=
  years ≥ 1 ∧ years < 2

/-- 제103조의3제1항제3호. 세율 중 ‘1년 미만’. -/
abbrev bound103s3p1i3 (years : Nat) : Prop :=
  years < 1

/-- 제103조의3제1항제8호. 세율 중 ‘5천만원 이하’(원 단위). -/
abbrev amount103s3p1i8 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제103조의3제1항제8호. 세율 중 ‘5천만원 초과’(원 단위). -/
abbrev amount103s3p1i8n2 (won : Nat) : Prop :=
  won > 50000000

/-- 제103조의3제1항제8호. 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount103s3p1i8n3 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제103조의3제1항제8호. 세율 중 ‘3억원 초과’(원 단위). -/
abbrev amount103s3p1i8n4 (won : Nat) : Prop :=
  won > 300000000

/-- 제103조의3제1항제8호. 세율 중 ‘5억원 이하’(원 단위). -/
abbrev amount103s3p1i8n5 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제103조의3제1항제8호. 세율 중 ‘5억원 초과’(원 단위). -/
abbrev amount103s3p1i8n6 (won : Nat) : Prop :=
  won > 500000000

/-- 제103조의3제1항제8호. 세율 중 ‘10억원 이하’(원 단위). -/
abbrev amount103s3p1i8n7 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제103조의3제1항제8호. 세율 중 ‘10억원 초과’(원 단위). -/
abbrev amount103s3p1i8n8 (won : Nat) : Prop :=
  won > 1000000000

/-- 제103조의3제1항제9호. 세율 중 ‘5천만원 이하’(원 단위). -/
abbrev amount103s3p1i9 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제103조의3제1항제9호. 세율 중 ‘5천만원 초과’(원 단위). -/
abbrev amount103s3p1i9n2 (won : Nat) : Prop :=
  won > 50000000

/-- 제103조의3제1항제9호. 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount103s3p1i9n3 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제103조의3제1항제9호. 세율 중 ‘3억원 초과’(원 단위). -/
abbrev amount103s3p1i9n4 (won : Nat) : Prop :=
  won > 300000000

/-- 제103조의3제1항제9호. 세율 중 ‘5억원 이하’(원 단위). -/
abbrev amount103s3p1i9n5 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제103조의3제1항제9호. 세율 중 ‘5억원 초과’(원 단위). -/
abbrev amount103s3p1i9n6 (won : Nat) : Prop :=
  won > 500000000

/-- 제103조의3제1항제9호. 세율 중 ‘10억원 이하’(원 단위). -/
abbrev amount103s3p1i9n7 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제103조의3제1항제9호. 세율 중 ‘10억원 초과’(원 단위). -/
abbrev amount103s3p1i9n8 (won : Nat) : Prop :=
  won > 1000000000

/-- 제103조의3제1항제14호. 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount103s3p1i14 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제103조의3제5항. 세율 중 각 호의 결합(어느 하나). -/
abbrev anyItem103s3p5 (item3 item4 : Prop) : Prop :=
  item3 ∨ item4

/-- 제103조의3제5항. 세율 중 ‘2년 미만’. -/
abbrev bound103s3p5 (years : Nat) : Prop :=
  years < 2

/-- 제103조의3제8항. 세율 중 ‘3억원 이하’(원 단위). -/
abbrev amount103s3p8 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제103조의3제8항. 세율 중 ‘3억원초과’(원 단위). -/
abbrev amount103s3p8n2 (won : Nat) : Prop :=
  won > 300000000

/-- 제103조의3제10항. 세율 중 각 호의 결합(어느 하나). -/
abbrev anyItem103s3p10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제103조의3제10항. 세율 중 ‘2년 미만’. -/
abbrev bound103s3p10 (years : Nat) : Prop :=
  years < 2

/-- 제103조의6제2항. 예정신고 산출세액의 계산 중 ‘2회 이상’. -/
abbrev bound103s6p2 (times : Nat) : Prop :=
  times ≥ 2

/-- 제103조의7제3항. 과세표준 확정신고와 납부 중 ‘2회 이상’. -/
abbrev bound103s7p3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제103조의9제2항. 수정신고ㆍ결정ㆍ경정ㆍ수시부과ㆍ징수ㆍ환급ㆍ환산취득가액 등 중 ‘5년 이내’. -/
abbrev bound103s9p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제103조의14. 특별징수 의무불이행 가산세 중 각 호의 결합(어느 하나). -/
abbrev anyItem103s14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제103조의19제4항. 과세표준 중 ‘15년 이내’. -/
abbrev bound103s19p4 (years : Nat) : Prop :=
  years ≤ 15

/-- 제103조의20제1항제1호. 세율 중 ‘2억원 이하’(원 단위). -/
abbrev amount103s20p1i1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제103조의20제1항제1호. 세율 중 ‘200억원 이하’(원 단위). -/
abbrev amount103s20p1i1n2 (won : Nat) : Prop :=
  won ≤ 20000000000

/-- 제103조의20제1항제1호. 세율 중 ‘200억원 초과’(원 단위). -/
abbrev amount103s20p1i1n3 (won : Nat) : Prop :=
  won > 20000000000

/-- 제103조의20제1항제2호. 세율 중 ‘200억원 이하’(원 단위). -/
abbrev amount103s20p1i2 (won : Nat) : Prop :=
  won ≤ 20000000000

/-- 제103조의21제2항. 세액계산 중 ‘1년 미만’. -/
abbrev bound103s21p2 (years : Nat) : Prop :=
  years < 1

/-- 제103조의25제1항. 결정과 경정 중 각 호의 결합(어느 하나). -/
abbrev anyItem103s25p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제103조의28제5항. 결손금 소급공제에 따른 환급 중 각 호의 결합(어느 하나). -/
abbrev anyItem103s28p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제103조의37제1항. 연결과세표준 및 연결법인지방소득세액의 신고 및 납부 중 ‘5개월 이내’. -/
abbrev bound103s37p1 (months : Nat) : Prop :=
  months ≤ 5

/-- 제103조의37제7항. 연결과세표준 및 연결법인지방소득세액의 신고 및 납부 중 각 호의 결합(어느 하나). -/
abbrev anyItem103s37p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제103조의51제5항. 신고ㆍ납부ㆍ결정ㆍ경정ㆍ징수 및 특례 중 ‘1개월 이내’. -/
abbrev bound103s51p5 (months : Nat) : Prop :=
  months ≤ 1

/-- 제103조의51제6항. 신고ㆍ납부ㆍ결정ㆍ경정ㆍ징수 및 특례 중 ‘4개월 이내’. -/
abbrev bound103s51p6 (months : Nat) : Prop :=
  months ≤ 4

/-- 제103조의60. 소액 징수면제 중 ‘2천원 미만’(원 단위). -/
abbrev amount103s60 (won : Nat) : Prop :=
  won < 2000

/-- 제103조의61제2항. 가산세 적용의 특례 중 ‘1개월 이내’. -/
abbrev bound103s61p2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제103조의62제4항. 법인지방소득세 특별징수세액 정산을 위한 특례 중 ‘2건 이상’. -/
abbrev bound103s62p4 (cases : Nat) : Prop :=
  cases ≥ 2

/-- 제106조제2항제2호. 과세대상의 구분 등 중 ‘100분의 50 이상’. -/
abbrev ratio106p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제106조제2항제2호의2. 과세대상의 구분 등 중 ‘100분의 50 이상’. -/
abbrev ratio106p2i2s2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제107조제2항. 납세의무자 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p2 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제109조제2항. 비과세 중 ‘1년 이상’. -/
abbrev bound109p2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제109조제2항. 비과세 중 ‘1년 이상’. -/
abbrev bound109p2n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제109조제3항제3호. 비과세 중 ‘1년 미만’. -/
abbrev bound109p3i3 (years : Nat) : Prop :=
  years < 1

/-- 제110조제1항. 과세표준 중 각 호의 결합(어느 하나). -/
abbrev anyItem110p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제111조의2제1항. 1세대 1주택에 대한 주택 세율 특례 중 ‘9억원 이하’(원 단위). -/
abbrev amount111s2p1 (won : Nat) : Prop :=
  won ≤ 900000000

/-- 제111조의2제1항. 1세대 1주택에 대한 주택 세율 특례 중 ‘6천만원 이하’(원 단위). -/
abbrev amount111s2p1n2 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제111조의2제1항. 1세대 1주택에 대한 주택 세율 특례 중 ‘6천만원초과’(원 단위). -/
abbrev amount111s2p1n3 (won : Nat) : Prop :=
  won > 60000000

/-- 제111조의2제1항. 1세대 1주택에 대한 주택 세율 특례 중 ‘3억원 이하’(원 단위). -/
abbrev amount111s2p1n4 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제111조의2제1항. 1세대 1주택에 대한 주택 세율 특례 중 ‘3억원초과’(원 단위). -/
abbrev amount111s2p1n5 (won : Nat) : Prop :=
  won > 300000000

/-- 제112조제3항. 재산세 도시지역분 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제113조제3항. 세율적용 중 ‘2명 이상’. -/
abbrev bound113p3 (people : Nat) : Prop :=
  people ≥ 2

/-- 제114조. 과세기준일 중 ‘매년’의 주기. -/
abbrev annual114 (years : Nat) : Prop :=
  years = 1

/-- 제115조제1항제1호. 납기 중 ‘매년’의 주기. -/
abbrev annual115p1i1 (years : Nat) : Prop :=
  years = 1

/-- 제115조제1항제2호. 납기 중 ‘매년’의 주기. -/
abbrev annual115p1i2 (years : Nat) : Prop :=
  years = 1

/-- 제115조제1항제3호. 납기 중 ‘20만원 이하’(원 단위). -/
abbrev amount115p1i3 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제115조제1항제3호. 납기 중 ‘매년’의 주기. -/
abbrev annual115p1i3 (years : Nat) : Prop :=
  years = 1

/-- 제115조제1항제4호. 납기 중 ‘매년’의 주기. -/
abbrev annual115p1i4 (years : Nat) : Prop :=
  years = 1

/-- 제115조제1항제5호. 납기 중 ‘매년’의 주기. -/
abbrev annual115p1i5 (years : Nat) : Prop :=
  years = 1

/-- 제118조. 분할납부 중 ‘3개월 이내’. -/
abbrev bound118 (months : Nat) : Prop :=
  months ≤ 3

/-- 제118조의2제1항. 납부유예 중 각 호의 결합(모두). -/
abbrev allItems118s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제118조의2제1항제2호. 납부유예 중 ‘60세 이상’. -/
abbrev bound118s2p1i2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제118조의2제1항제2호. 납부유예 중 ‘5년 이상’. -/
abbrev bound118s2p1i2n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제118조의2제3항. 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem118s2p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제119조. 소액 징수면제 중 ‘2천원 미만’(원 단위). -/
abbrev amount119 (won : Nat) : Prop :=
  won < 2000

/-- 제119조의2제1항. 신탁재산 수탁자의 물적납세의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem119s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제120조제1항. 신고의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem120p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제120조제1항. 신고의무 중 ‘15일 이내’. -/
abbrev bound120p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제123조제2항. 부동산 과세자료분석 전담기구의 설치 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation123p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제126조. 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem126 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제127조제1항제2호. 과세표준과 세율 중 ‘3년 이상’. -/
abbrev bound127p1i2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제128조제4항. 납기와 징수방법 중 ‘10만원 이하’(원 단위). -/
abbrev amount128p4 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제130조제4항. 수시부과 시의 세액계산 중 ‘2천원 미만’(원 단위). -/
abbrev amount130p4 (won : Nat) : Prop :=
  won < 2000

/-- 제132조. 납세증명서 등의 제시 중 각 호의 결합(어느 하나). -/
abbrev anyItem132 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제137조제2항. 신고납부 등 중 ‘2천원 미만’(원 단위). -/
abbrev amount137p2 (won : Nat) : Prop :=
  won < 2000

/-- 제145조제1항. 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem145p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제146조제3항제1호. 과세표준과 세율 중 ‘600만원 이하’(원 단위). -/
abbrev amount146p3i1 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제146조제3항제1호. 과세표준과 세율 중 ‘600만원초과’(원 단위). -/
abbrev amount146p3i1n2 (won : Nat) : Prop :=
  won > 6000000

/-- 제148조. 소액 징수면제 중 ‘2천원 미만’(원 단위). -/
abbrev amount148 (won : Nat) : Prop :=
  won < 2000

end KoreanLaw.LocalTaxAct
