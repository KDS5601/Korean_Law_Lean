import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재난 및 안전관리 기본법 -/

namespace KoreanLaw.DisasterSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«재난» : LegalTerm .disasterSafety :=
  ⟨"재난", "제3조제1호", "“재난”이란 국민의 생명ㆍ신체ㆍ재산과 국가에 피해를 주거나 줄 수 있는 것으로서 다음 각 목의 것을 말한다.\n가. 자연재난: 태풍, 홍수, 호우(豪雨), 강풍, 풍랑, 해일(海溢), 대설, 한파, 낙뢰, 가뭄, 폭염, 지진, 황사(黃砂), 조류(藻類) 대발생, 조수(潮水), 화산활동, 「우주개발 진흥법」에 따른 자연우주물체의 추락ㆍ충돌, 그 밖에 이에 준하는 자연현상으로 인하여 발생하는 재해\n나. 사회재난: 화재ㆍ붕괴ㆍ폭발ㆍ교통사고(항공사고 및 해상사고를 포함한다)ㆍ화생방사고ㆍ환경오염사고ㆍ다중운집인파사고 등으로 인하여 발생하는 대통령령으로 정하는 규모 이상의 피해와 국가핵심기반의 마비, 「감염병의 예방 및 관리에 관한 법률」에 따른 감염병 또는 「가축전염병예방법」에 따른 가축전염병의 확산, 「미세먼지 저감 및 관리에 관한 특별법」에 따른 미세먼지, 「우주개발 진흥법」에 따른 인공우주물체의 추락ㆍ충돌 등으로 인한 피해\n다. 삭제"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«해외재난» : LegalTerm .disasterSafety :=
  ⟨"해외재난", "제3조제2호", "“해외재난”이란 대한민국의 영역 밖에서 대한민국 국민의 생명ㆍ신체 및 재산에 피해를 주거나 줄 수 있는 재난으로서 정부차원에서 대처할 필요가 있는 재난을 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«재난관리» : LegalTerm .disasterSafety :=
  ⟨"재난관리", "제3조제3호", "“재난관리”란 재난의 예방ㆍ대비ㆍ대응 및 복구를 위하여 하는 모든 활동을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«안전관리» : LegalTerm .disasterSafety :=
  ⟨"안전관리", "제3조제4호", "“안전관리”란 재난이나 그 밖의 각종 사고로부터 사람의 생명ㆍ신체 및 재산의 안전을 확보하기 위하여 하는 모든 활동을 말한다."⟩

/-- 제3조제4호의2. 정의 선언. -/
def «정의».«안전기준» : LegalTerm .disasterSafety :=
  ⟨"안전기준", "제3조제4호의2", "“안전기준”이란 각종 시설 및 물질 등의 제작, 유지관리 과정에서 안전을 확보할 수 있도록 적용하여야 할 기술적 기준을 체계화한 것을 말하며, 안전기준의 분야, 범위 등에 관하여는 대통령령으로 정한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«재난관리책임기관» : LegalTerm .disasterSafety :=
  ⟨"재난관리책임기관", "제3조제5호", "“재난관리책임기관”이란 재난관리업무를 하는 다음 각 목의 기관을 말한다.\n가. 중앙행정기관 및 지방자치단체(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제10조제2항에 따른 행정시를 포함한다)\n나. 지방행정기관ㆍ공공기관ㆍ공공단체(공공기관 및 공공단체의 지부 등 지방조직을 포함한다) 및 재난관리의 대상이 되는 중요시설의 관리기관 등으로서 대통령령으로 정하는 기관"⟩

/-- 제3조제5호의2. 정의 선언. -/
def «정의».«재난관리주관기관» : LegalTerm .disasterSafety :=
  ⟨"재난관리주관기관", "제3조제5호의2", "“재난관리주관기관”이란 재난이나 그 밖의 각종 사고에 대하여 그 유형별로 예방ㆍ대비ㆍ대응 및 복구 등의 업무를 주관하여 수행하도록 대통령령으로 정하는 관계 중앙행정기관을 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«긴급구조» : LegalTerm .disasterSafety :=
  ⟨"긴급구조", "제3조제6호", "“긴급구조”란 재난이 발생할 우려가 현저하거나 재난이 발생하였을 때에 국민의 생명ㆍ신체 및 재산을 보호하기 위하여 긴급구조기관과 긴급구조지원기관이 하는 인명구조, 응급처치, 그 밖에 필요한 모든 긴급한 조치를 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«긴급구조기관» : LegalTerm .disasterSafety :=
  ⟨"긴급구조기관", "제3조제7호", "“긴급구조기관”이란 소방청ㆍ소방본부 및 소방서를 말한다. 다만, 해양에서 발생한 재난의 경우에는 해양경찰청ㆍ지방해양경찰청 및 해양경찰서를 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«긴급구조지원기관» : LegalTerm .disasterSafety :=
  ⟨"긴급구조지원기관", "제3조제8호", "“긴급구조지원기관”이란 긴급구조에 필요한 인력ㆍ시설 및 장비, 운영체계 등 긴급구조능력을 보유한 기관이나 단체로서 대통령령으로 정하는 기관과 단체를 말한다."⟩

/-- 제3조제9호. 정의 선언. -/
def «정의».«국가재난관리기준» : LegalTerm .disasterSafety :=
  ⟨"국가재난관리기준", "제3조제9호", "“국가재난관리기준”이란 모든 유형의 재난에 공통적으로 활용할 수 있도록 재난관리의 전 과정을 통일적으로 단순화ㆍ체계화한 것으로서 행정안전부장관이 고시한 것을 말한다."⟩

/-- 제3조제9호의2. 정의 선언. -/
def «정의».«안전문화활동» : LegalTerm .disasterSafety :=
  ⟨"안전문화활동", "제3조제9호의2", "“안전문화활동”이란 안전교육, 안전훈련, 홍보, 사고 예방 신고 장려 등을 통하여 안전에 관한 가치와 인식을 높이고 안전을 생활화하도록 하는 등 재난이나 그 밖의 각종 사고로부터 안전한 사회를 만들어가기 위한 활동을 말한다."⟩

/-- 제3조제9호의3. 정의 선언. -/
def «정의».«안전취약계층» : LegalTerm .disasterSafety :=
  ⟨"안전취약계층", "제3조제9호의3", "“안전취약계층”이란 어린이, 노인, 장애인, 저소득층 등 신체적ㆍ사회적ㆍ경제적 요인으로 인하여 재난에 취약한 사람을 말한다."⟩

/-- 제3조제10호. 정의 선언. -/
def «정의».«재난관리정보» : LegalTerm .disasterSafety :=
  ⟨"재난관리정보", "제3조제10호", "“재난관리정보”란 재난관리를 위하여 필요한 재난상황정보, 동원가능 자원정보, 시설물정보, 지리정보를 말한다."⟩

/-- 제3조제10호의2. 정의 선언. -/
def «정의».«재난안전의무보험» : LegalTerm .disasterSafety :=
  ⟨"재난안전의무보험", "제3조제10호의2", "“재난안전의무보험”이란 재난이나 그 밖의 각종 사고로 사람의 생명ㆍ신체 또는 재산에 피해가 발생한 경우 그 피해를 보상하기 위한 보험 또는 공제(共濟)로서 이 법 또는 다른 법률에 따라 일정한 자에 대하여 가입을 강제하는 보험 또는 공제를 말한다."⟩

/-- 제3조제11호. 정의 선언. -/
def «정의».«재난안전통신망» : LegalTerm .disasterSafety :=
  ⟨"재난안전통신망", "제3조제11호", "“재난안전통신망”이란 재난관리책임기관ㆍ긴급구조기관 및 긴급구조지원기관이 재난 및 안전관리업무에 이용하거나 재난현장에서의 통합지휘에 활용하기 위하여 구축ㆍ운영하는 통신망을 말한다."⟩

/-- 제3조제12호. 정의 선언. -/
def «정의».«국가핵심기반» : LegalTerm .disasterSafety :=
  ⟨"국가핵심기반", "제3조제12호", "“국가핵심기반”이란 에너지, 정보통신, 교통수송, 보건의료 등 국가경제, 국민의 안전ㆍ건강 및 정부의 핵심기능에 중대한 영향을 미칠 수 있는 시설, 정보기술시스템 및 자산 등을 말한다."⟩

/-- 제3조제13호. 정의 선언. -/
def «정의».«재난안전데이터» : LegalTerm .disasterSafety :=
  ⟨"재난안전데이터", "제3조제13호", "“재난안전데이터”란 정보처리능력을 갖춘 장치를 통하여 생성 또는 처리가 가능한 형태로 존재하는 재난 및 안전관리에 관한 정형 또는 비정형의 모든 자료를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«중앙안전관리위원회» : Institution .disasterSafety :=
  ⟨"중앙안전관리위원회", "제9조제1항", .required, "재난 및 안전관리에 관한 다음 각 호의 사항을 심의하기 위하여 국무총리 소속으로 중앙안전관리위원회(이하 “중앙위원회”라 한다)를 둔다.\n1. 재난 및 안전관리에 관한 중요 정책에 관한 사항\n2. 제22조에 따른 국가안전관리기본계획에 관한 사항\n2의2. 제10조의2에 따른 재난 및 안전관리 사업 관련 중기사업계획서, 투자우선순위 의견 및 예산요구서에 관한 사항\n3. 중앙행정기관의 장이 수립ㆍ시행하는 계획, 점검ㆍ검사, 교육ㆍ훈련, 평가 등 재난 및 안전관리업무의 조정에 관한 사항\n3의2. 안전기준관리에 관한 사항\n4. 제36조에 따른 재난사태의 선포에 관한 사항\n5. 제60조에 따른 특별재난지역의 선포에 관한 사항\n6. 재난이나 그 밖의 각종 사고가 발생하거나 발생할 우려가 있는 경우 이를 수습하기 위한 관계 기관 간 협력에 관한 중요 사항\n6의2. 재난안전의무보험의 관리ㆍ운용 등에 관한 사항\n7. 중앙행정기관의 장이 시행하는 대통령령으로 정하는 재난 및 사고의 예방사업 추진에 관한 사항\n8.「재난안전산업 진흥법」 제5조에 따른 기본계획에 관한 사항\n9. 그 밖에 위원장이 회의에 부치는 사항"⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«안전정책조정위원회» : Institution .disasterSafety :=
  ⟨"안전정책조정위원회", "제10조제1항", .required, "중앙위원회에 상정될 안건을 사전에 검토하고 다음 각 호의 사무를 수행하기 위하여 중앙위원회에 안전정책조정위원회(이하 “조정위원회”라 한다)를 둔다.\n1. 제9조제1항제3호, 제3호의2, 제6호, 제6호의2 및 제7호의 사항에 대한 사전 조정\n2. 제23조에 따른 집행계획의 심의\n3. 제26조에 따른 국가핵심기반의 지정에 관한 사항의 심의\n4. 제71조의2에 따른 재난 및 안전관리기술 종합계획의 심의\n5. 그 밖에 중앙위원회가 위임한 사항"⟩

/-- 제10조제4항. 설치 선언. -/
def «설치».«실무위원회» : Institution .disasterSafety :=
  ⟨"실무위원회", "제10조제4항", .optional, "조정위원회의 업무를 효율적으로 처리하기 위하여 조정위원회에 실무위원회를 둘 수 있다."⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«시ㆍ도 안전관리위원회» : Institution .disasterSafety :=
  ⟨"시ㆍ도 안전관리위원회", "제11조제1항", .required, "지역별 재난 및 안전관리에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 소속으로 시ㆍ도 안전관리위원회(이하 “시ㆍ도위원회”라 한다)를 두고, 시장(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제11조제1항에 따른 행정시장을 포함한다. 이하 같다)ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구 안전관리위원회(이하 “시ㆍ군ㆍ구위원회”라 한다)를 둔다.\n1. 해당 지역에 대한 재난 및 안전관리정책에 관한 사항\n2. 제24조 또는 제25조에 따른 안전관리계획에 관한 사항\n2의2. 제36조에 따른 재난사태의 선포에 관한 사항(시ㆍ군ㆍ구위원회는 제외한다)\n3. 해당 지역을 관할하는 재난관리책임기관(중앙행정기관과 상급 지방자치단체는 제외한다)이 수행하는 재난 및 안전관리업무의 추진에 관한 사항\n4. 재난이나 그 밖의 각종 사고가 발생하거나 발생할 우려가 있는 경우 이를 수습하기 위한 관계 기관 간 협력에 관한 사항\n5. 다른 법령이나 조례에 따라 해당 위원회의 권한에 속하는 사항\n6. 그 밖에 해당 위원회의 위원장이 회의에 부치는 사항"⟩

/-- 제11조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 안전관리위원회» : Institution .disasterSafety :=
  ⟨"시ㆍ군ㆍ구 안전관리위원회", "제11조제1항", .required, "지역별 재난 및 안전관리에 관한 다음 각 호의 사항을 심의ㆍ조정하기 위하여 특별시장ㆍ광역시장ㆍ특별자치시장ㆍ도지사ㆍ특별자치도지사(이하 “시ㆍ도지사”라 한다) 소속으로 시ㆍ도 안전관리위원회(이하 “시ㆍ도위원회”라 한다)를 두고, 시장(「제주특별자치도 설치 및 국제자유도시 조성을 위한 특별법」 제11조제1항에 따른 행정시장을 포함한다. 이하 같다)ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구 안전관리위원회(이하 “시ㆍ군ㆍ구위원회”라 한다)를 둔다.\n1. 해당 지역에 대한 재난 및 안전관리정책에 관한 사항\n2. 제24조 또는 제25조에 따른 안전관리계획에 관한 사항\n2의2. 제36조에 따른 재난사태의 선포에 관한 사항(시ㆍ군ㆍ구위원회는 제외한다)\n3. 해당 지역을 관할하는 재난관리책임기관(중앙행정기관과 상급 지방자치단체는 제외한다)이 수행하는 재난 및 안전관리업무의 추진에 관한 사항\n4. 재난이나 그 밖의 각종 사고가 발생하거나 발생할 우려가 있는 경우 이를 수습하기 위한 관계 기관 간 협력에 관한 사항\n5. 다른 법령이나 조례에 따라 해당 위원회의 권한에 속하는 사항\n6. 그 밖에 해당 위원회의 위원장이 회의에 부치는 사항"⟩

/-- 제11조제3항. 설치 선언. -/
def «설치».«안전정책실무조정위원회» : Institution .disasterSafety :=
  ⟨"안전정책실무조정위원회", "제11조제3항", .optional, "시ㆍ도위원회와 시ㆍ군ㆍ구위원회(이하 “지역위원회”라 한다)의 회의에 부칠 의안을 검토하고, 재난 및 안전관리에 관한 관계 기관 간의 협의ㆍ조정 등을 위하여 지역위원회에 안전정책실무조정위원회를 둘 수 있다."⟩

/-- 제12조제2항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 재난방송협의회» : Institution .disasterSafety :=
  ⟨"시ㆍ군ㆍ구 재난방송협의회", "제12조제2항", .optional, "지역 차원에서 재난에 대한 예보ㆍ경보ㆍ통지나 응급조치 및 재난방송이 원활히 수행될 수 있도록 시ㆍ도위원회에 시ㆍ도 재난방송협의회를 두어야 하고, 필요한 경우 시ㆍ군ㆍ구위원회에 시ㆍ군ㆍ구 재난방송협의회를 둘 수 있다."⟩

/-- 제12조의2제1항. 설치 선언. -/
def «설치».«중앙안전관리민관협력위원회» : Institution .disasterSafety :=
  ⟨"중앙안전관리민관협력위원회", "제12조의2제1항", .optional, "조정위원회의 위원장은 재난 및 안전관리에 관한 민관 협력관계를 원활히 하기 위하여 중앙안전관리민관협력위원회(이하 “중앙민관협력위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제12조의2제2항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구 안전관리민관협력위원회» : Institution .disasterSafety :=
  ⟨"시ㆍ군ㆍ구 안전관리민관협력위원회", "제12조의2제2항", .optional, "지역위원회의 위원장은 재난 및 안전관리에 관한 지역 차원의 민관 협력관계를 원활히 하기 위하여 시ㆍ도 또는 시ㆍ군ㆍ구 안전관리민관협력위원회(이하 이 조에서 “지역민관협력위원회”라 한다)를 구성ㆍ운영할 수 있다."⟩

/-- 제14조제1항. 설치 선언. -/
def «설치».«중앙재난안전대책본부» : Institution .disasterSafety :=
  ⟨"중앙재난안전대책본부", "제14조제1항", .required, "대통령령으로 정하는 대규모 재난(이하 “대규모재난”이라 한다)의 대응ㆍ복구(이하 “수습”이라 한다) 등에 관한 사항을 총괄ㆍ조정하고 필요한 조치를 하기 위하여 행정안전부에 중앙재난안전대책본부(이하 “중앙대책본부”라 한다)를 둔다."⟩

/-- 제14조의2제3항. 설치 선언. -/
def «설치».«중앙합동재난피해자지원센터» : Institution .disasterSafety :=
  ⟨"중앙합동재난피해자지원센터", "제14조의2제3항", .optional, "중앙대책본부장은 대규모재난으로 인한 피해자와 그 가족을 지원하기 위하여 관계 재난관리책임기관 및 재난 피해에 대한 지원을 실시하는 기관으로서 대통령령으로 정하는 기관(이하 “지원실시기관”이라 한다) 등이 참여하는 중앙합동재난피해자지원센터를 설치ㆍ운영할 수 있다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«시ㆍ도재난안전대책본부» : Institution .disasterSafety :=
  ⟨"시ㆍ도재난안전대책본부", "제16조제1항", .required, "해당 관할 구역에서 재난의 수습 등에 관한 사항을 총괄ㆍ조정하고 필요한 조치를 하기 위하여 시ㆍ도지사는 시ㆍ도재난안전대책본부(이하 “시ㆍ도대책본부”라 한다)를 두고, 시장ㆍ군수ㆍ구청장은 시ㆍ군ㆍ구재난안전대책본부(이하 “시ㆍ군ㆍ구대책본부”라 한다)를 둔다."⟩

/-- 제16조제1항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구재난안전대책본부» : Institution .disasterSafety :=
  ⟨"시ㆍ군ㆍ구재난안전대책본부", "제16조제1항", .required, "해당 관할 구역에서 재난의 수습 등에 관한 사항을 총괄ㆍ조정하고 필요한 조치를 하기 위하여 시ㆍ도지사는 시ㆍ도재난안전대책본부(이하 “시ㆍ도대책본부”라 한다)를 두고, 시장ㆍ군수ㆍ구청장은 시ㆍ군ㆍ구재난안전대책본부(이하 “시ㆍ군ㆍ구대책본부”라 한다)를 둔다."⟩

/-- 제16조제3항. 설치 선언. -/
def «설치».«통합지원본부» : Institution .disasterSafety :=
  ⟨"통합지원본부", "제16조제3항", .optional, "시ㆍ군ㆍ구대책본부의 장은 재난현장의 총괄ㆍ조정 및 지원을 위하여 재난현장 통합지원본부(이하 “통합지원본부”라 한다)를 설치ㆍ운영할 수 있다. 이 경우 통합지원본부의 장은 긴급구조에 대해서는 제52조에 따른 시ㆍ군ㆍ구긴급구조통제단장의 현장지휘에 협력하여야 한다."⟩

/-- 제17조의3제1항. 설치 선언. -/
def «설치».«대책지원본부» : Institution .disasterSafety :=
  ⟨"대책지원본부", "제17조의3제1항", .optional, "행정안전부장관은 수습본부 또는 지역대책본부의 재난상황의 관리와 재난 수습 등을 효율적으로 지원하기 위하여 필요한 경우에는 대책지원본부를 둘 수 있다."⟩

/-- 제34조의5제5항. 설치 선언. -/
def «설치».«매뉴얼협의회» : Institution .disasterSafety :=
  ⟨"매뉴얼협의회", "제34조의5제5항", .optional, "행정안전부장관은 재난유형별 위기관리 매뉴얼의 표준화 및 실효성 제고를 위하여 대통령령으로 정하는 위기관리 매뉴얼협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제66조의11제6항. 설치 선언. -/
def «설치».«지역안전협의회» : Institution .disasterSafety :=
  ⟨"지역안전협의회", "제66조의11제6항", .optional, "제1항 또는 제3항에 따른 지역축제의 안전관리를 위하여 필요한 경우 중앙행정기관의 장 또는 지방자치단체의 장은 대통령령으로 정하는 바에 따라 관할 경찰관서, 소방관서 및 그 밖에 관계 기관ㆍ단체 등이 참여하는 지역안전협의회를 구성ㆍ운영할 수 있다."⟩

/-- 제74조의4제4항. 설치 선언. -/
def «설치».«재난안전데이터센터» : Institution .disasterSafety :=
  ⟨"재난안전데이터센터", "제74조의4제4항", .optional, "행정안전부장관은 재난안전데이터의 수집등 및 관련 전문인력의 양성, 재난안전데이터통합관리시스템의 구축ㆍ운영 등을 위하여 재난안전데이터센터를 설치ㆍ운영할 수 있다."⟩

/-- 제74조의5제1항. 설치 선언. -/
def «설치».«영상정보처리기기 통합관제센터» : Institution .disasterSafety :=
  ⟨"영상정보처리기기 통합관제센터", "제74조의5제1항", .optional, "지방자치단체의 장은 재난이나 그 밖의 각종 사고의 예방ㆍ대비ㆍ대응을 위하여 영상정보처리기기 통합관제센터(이하 “통합관제센터”라 한다)를 설치ㆍ운영할 수 있다. 이 경우 통합관제센터는 통합관제의 목적에 필요한 범위에서 최소한의 개인정보만을 처리하여야 하며, 그 목적 외의 용도로 활용하여서는 아니 된다."⟩

/-- 제75조의3제4항. 설치 선언. -/
def «설치».«공인재난관리사자격심의위원회» : Institution .disasterSafety :=
  ⟨"공인재난관리사자격심의위원회", "제75조의3제4항", .optional, "공인재난관리사 자격의 취득과 관련된 다음 각 호의 사항을 심의하기 위하여 행정안전부에 공인재난관리사자격심의위원회를 둘 수 있다.\n1. 공인재난관리사 자격시험 과목 등 시험에 관한 사항\n2. 공인재난관리사 자격시험 선발 인원의 결정에 관한 사항\n3. 공인재난관리사 자격시험의 일부면제 대상자의 요건에 관한 사항\n4. 그 밖에 공인재난관리사 자격의 취득과 관련한 주요 사항"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제22조제8항. 국가안전관리기본계획 변경의 중앙위원회 심의 생략 요건. -/
abbrev omitCentralReview (planChange minorByDecree : Prop) : Prop :=
  planChange ∧ minorByDecree

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제10조의2제1항. 재난 및 안전관리 사업예산의 사전협의 등 중 ‘매년’의 주기. -/
abbrev annual10s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조의2제2항. 재난 및 안전관리 사업예산의 사전협의 등 중 ‘매년’의 주기. -/
abbrev annual10s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제10조의2제3항. 재난 및 안전관리 사업예산의 사전협의 등 중 ‘매년’의 주기. -/
abbrev annual10s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제10조의3제1항. 재난 및 안전관리 사업에 대한 평가 중 ‘매년’의 주기. -/
abbrev annual10s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제10조의3제2항. 재난 및 안전관리 사업에 대한 평가 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의4제2항. 지방자치단체의 재난 및 안전관리 사업예산의 사전검토 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의4제3항. 지방자치단체의 재난 및 안전관리 사업예산의 사전검토 등 중 ‘2개월 이내’. -/
abbrev bound10s4p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제10조의4제4항. 지방자치단체의 재난 및 안전관리 사업예산의 사전검토 등 중 ‘2개월 이내’. -/
abbrev bound10s4p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제12조의3제2항. 중앙민관협력위원회의 기능 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의3제2항제2호. 중앙민관협력위원회의 기능 등 중 ‘4분의 1 이상’. -/
abbrev ratio12s3p2i2 (part base : Nat) : Prop :=
  0 < base ∧ 4 * part ≥ 1 * base

/-- 제14조제4항. 중앙재난안전대책본부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제15조제4항. 중앙대책본부장의 권한 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation15p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제3항. 지역대책본부장의 권한 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation17p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제22조제1항. 국가안전관리기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle22p1 (years : Nat) : Prop :=
  years = 5

/-- 제22조제3항. 국가안전관리기본계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle22p3 (years : Nat) : Prop :=
  years = 5

/-- 제22조의2. 국가안전관리기본계획의 내용 중 각 호의 결합(모두). -/
abbrev allItems22s2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제23조제1항. 집행계획 중 ‘매년’의 주기. -/
abbrev annual23p1 (years : Nat) : Prop :=
  years = 1

/-- 제23조제3항. 집행계획 중 ‘매년’의 주기. -/
abbrev annual23p3 (years : Nat) : Prop :=
  years = 1

/-- 제24조제1항. 시ㆍ도안전관리계획의 수립 중 ‘매년’의 주기. -/
abbrev annual24p1 (years : Nat) : Prop :=
  years = 1

/-- 제24조제2항. 시ㆍ도안전관리계획의 수립 중 ‘매년’의 주기. -/
abbrev annual24p2 (years : Nat) : Prop :=
  years = 1

/-- 제24조제3항. 시ㆍ도안전관리계획의 수립 중 ‘매년’의 주기. -/
abbrev annual24p3 (years : Nat) : Prop :=
  years = 1

/-- 제25조제1항. 시ㆍ군ㆍ구안전관리계획의 수립 중 ‘매년’의 주기. -/
abbrev annual25p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조제2항. 시ㆍ군ㆍ구안전관리계획의 수립 중 ‘매년’의 주기. -/
abbrev annual25p2 (years : Nat) : Prop :=
  years = 1

/-- 제25조제3항. 시ㆍ군ㆍ구안전관리계획의 수립 중 ‘매년’의 주기. -/
abbrev annual25p3 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제1항. 집행계획 등 추진실적의 제출 및 보고 중 ‘매년’의 주기. -/
abbrev annual25s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제2항. 집행계획 등 추진실적의 제출 및 보고 중 ‘매년’의 주기. -/
abbrev annual25s2p2 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제3항. 집행계획 등 추진실적의 제출 및 보고 중 ‘매년’의 주기. -/
abbrev annual25s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제4항. 집행계획 등 추진실적의 제출 및 보고 중 ‘매년’의 주기. -/
abbrev annual25s2p4 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제5항. 집행계획 등 추진실적의 제출 및 보고 중 ‘매년’의 주기. -/
abbrev annual25s2p5 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제6항. 집행계획 등 추진실적의 제출 및 보고 중 ‘매년’의 주기. -/
abbrev annual25s2p6 (years : Nat) : Prop :=
  years = 1

/-- 제25조의2제7항. 집행계획 등 추진실적의 제출 및 보고 중 ‘매년’의 주기. -/
abbrev annual25s2p7 (years : Nat) : Prop :=
  years = 1

/-- 제32조의3제1항. 집중 안전점검 기간 운영 등 중 ‘매년’의 주기. -/
abbrev annual32s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제33조의2제3항. 재난관리체계 등에 대한 평가 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem33s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조의3제1항. 재난관리 실태 공시 등 중 ‘1회 이상’. -/
abbrev bound33s3p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제33조의3제1항. 재난관리 실태 공시 등 중 ‘매년’의 주기. -/
abbrev annual33s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제34조의9제1항. 재난대비훈련 기본계획 수립 중 ‘매년’의 주기. -/
abbrev annual34s9p1 (years : Nat) : Prop :=
  years = 1

/-- 제35조제1항. 재난대비훈련 실시 중 ‘매년’의 주기. -/
abbrev annual35p1 (years : Nat) : Prop :=
  years = 1

/-- 제38조의2제4항. 재난 예보ㆍ경보체계 구축ㆍ운영 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조의2제9항. 재난 예보ㆍ경보체계 구축ㆍ운영 등 중 각 호의 결합(모두). -/
abbrev allItems38s2p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제38조의2제10항. 재난 예보ㆍ경보체계 구축ㆍ운영 등 중 ‘매년’의 주기. -/
abbrev annual38s2p10 (years : Nat) : Prop :=
  years = 1

/-- 제42조제3항. 강제대피조치 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation42p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제54조의2제3항. 긴급구조 관련 특수번호 전화서비스의 통합ㆍ연계 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation54s2p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제55조제5항. 재난대비능력 보강 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation55p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제58조의2제1항. 실태조사 중 ‘매년’의 주기. -/
abbrev annual58s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제58조의2제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation58s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제59조의2제2항. 재난복구계획에 따라 시행하는 사업의 관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation59s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제66조제1항. 재난지역에 대한 국고보조 등의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조의3제1항. 복구비등의 반환 중 각 호의 결합(어느 하나). -/
abbrev anyItem66s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제66조의7제1항. 국민안전의 날 등 중 ‘매년’의 주기. -/
abbrev annual66s7p1 (years : Nat) : Prop :=
  years = 1

/-- 제66조의11제4항. 지역축제 개최 시 안전관리조치 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation66s11p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제66조의11제5항. 지역축제 개최 시 안전관리조치 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation66s11p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제67조제1항. 재난관리기금의 적립 중 ‘매년’의 주기. -/
abbrev annual67p1 (years : Nat) : Prop :=
  years = 1

/-- 제67조제2항. 재난관리기금의 적립 중 ‘매년’의 주기. -/
abbrev annual67p2 (years : Nat) : Prop :=
  years = 1

/-- 제68조제2항. 재난관리기금의 운용 등 중 ‘매년’의 주기. -/
abbrev annual68p2 (years : Nat) : Prop :=
  years = 1

/-- 제69조제2항. 재난원인조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem69p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조제2항. 재난상황의 기록 관리 중 ‘매년’의 주기. -/
abbrev annual70p2 (years : Nat) : Prop :=
  years = 1

/-- 제71조제3항. 재난 및 안전관리에 필요한 과학기술의 진흥 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem71p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제71조의2제1항. 재난 및 안전관리기술개발 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle71s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제74조의3제1항. 정보 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제74조의3제2항. 정보 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74s3p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제74조의3제7항. 정보 제공 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74s3p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제74조의4제3항. 재난안전데이터의 수집 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation74s4p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제75조의3제2항. 공인재난관리사 자격증 교부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제75조의3제6항. 공인재난관리사 자격증 교부 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem75s3p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제76조의3제1항. 재난안전의무보험의 평가 및 개선권고 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76s3p1 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제76조의4제2항. 재난안전의무보험 종합정보시스템의 구축ㆍ운영 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제76조의5제4항. 재난취약시설 보험ㆍ공제의 가입 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation76s5p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제78조의2제2항. 벌칙 적용 시의 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제78조의3. 벌칙 중 ‘3년 이하’. -/
abbrev bound78s3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제78조의3. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount78s3 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제78조의4. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem78s4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제78조의4. 벌칙 중 ‘2년 이하’. -/
abbrev bound78s4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제78조의4. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount78s4 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제79조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem79 (item2 item4 item5 item6 item6s2 item7 : Prop) : Prop :=
  item2 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7

/-- 제79조. 벌칙 중 ‘1년 이하’. -/
abbrev bound79 (years : Nat) : Prop :=
  years ≤ 1

/-- 제79조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount79 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제80조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem80 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제80조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount80 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제81조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare81 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제82조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p1 (item1 item1s2 item1s3 item2 item3 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3

/-- 제82조제1항. 과태료 중 ‘200만원 이하’(원 단위). -/
abbrev amount82p1 (won : Nat) : Prop :=
  won ≤ 2000000

/-- 제82조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem82p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제82조제2항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount82p2 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.DisasterSafety
