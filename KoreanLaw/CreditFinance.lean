import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 여신전문금융업법 -/

namespace KoreanLaw.CreditFinance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«여신전문금융업» : LegalTerm .creditFinance :=
  ⟨"여신전문금융업", "제2조제1호", "“여신전문금융업(與信專門金融業)”이란 신용카드업, 시설대여업, 할부금융업 또는 신기술사업금융업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«신용카드업» : LegalTerm .creditFinance :=
  ⟨"신용카드업", "제2조제2호", "“신용카드업”이란 다음 각 목의 업무 중 나목의 업무를 포함한 둘 이상의 업무를 업(業)으로 하는 것을 말한다.\n가. 신용카드의 발행 및 관리\n나. 신용카드 이용과 관련된 대금(代金)의 결제\n다. 신용카드가맹점의 모집 및 관리"⟩

/-- 제2조제2호의2. 정의 선언. -/
def «정의».«신용카드업자» : LegalTerm .creditFinance :=
  ⟨"신용카드업자", "제2조제2호의2", "“신용카드업자”란 제3조제1항에 따라 신용카드업의 허가를 받거나 등록을 한 자를 말한다. 다만, 제3조제3항제1호의 요건에 해당하는 자가 제13조제1항제2호 및 제3호의 업무를 하는 경우에는 그 업무에 관하여만 신용카드업자로 본다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«신용카드» : LegalTerm .creditFinance :=
  ⟨"신용카드", "제2조제3호", "“신용카드”란 이를 제시함으로써 반복하여 신용카드가맹점에서 다음 각 목을 제외한 사항을 결제할 수 있는 증표(證票)로서 신용카드업자(외국에서 신용카드업에 상당하는 영업을 영위하는 자를 포함한다)가 발행한 것을 말한다.\n가. 금전채무의 상환\n나. 「자본시장과 금융투자업에 관한 법률」 제3조제1항에 따른 금융투자상품 등 대통령령으로 정하는 금융상품\n다. 「게임산업진흥에 관한 법률」 제2조제1호의2에 따른 사행성게임물의 이용 대가 및 이용에 따른 금전의 지급. 다만, 외국인(「해외이주법」 제2조에 따른 해외이주자를 포함한다)이 「관광진흥법」에 따라 허가받은 카지노영업소에서 외국에서 신용카드업에 상당하는 영업을 영위하는 자가 발행한 신용카드로 결제하는 것은 제외한다.\n라. 그 밖에 사행행위 등 건전한 국민생활을 저해하고 선량한 풍속을 해치는 행위로 대통령령으로 정하는 사항의 이용 대가 및 이용에 따른 금전의 지급"⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«신용카드회원» : LegalTerm .creditFinance :=
  ⟨"신용카드회원", "제2조제4호", "“신용카드회원”이란 신용카드업자와의 계약에 따라 그로부터 신용카드를 발급받은 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«신용카드가맹점» : LegalTerm .creditFinance :=
  ⟨"신용카드가맹점", "제2조제5호", "“신용카드가맹점”이란 다음 각 목의 자를 말한다.\n가. 신용카드업자와의 계약에 따라 신용카드회원ㆍ직불카드회원 또는 선불카드소지자(이하 “신용카드회원등”이라 한다)에게 신용카드ㆍ직불(直拂)카드 또는 선불(先拂)카드(이하 “신용카드등”이라 한다)를 사용한 거래에 의하여 물품의 판매 또는 용역의 제공 등을 하는 자\n나. 신용카드업자와의 계약에 따라 신용카드회원등에게 물품의 판매 또는 용역의 제공 등을 하는 자를 위하여 신용카드등에 의한 거래를 대행(代行)하는 자(이하 “결제대행업체”라 한다)"⟩

/-- 제2조제5호의2. 정의 선언. -/
def «정의».«수납대행가맹점» : LegalTerm .creditFinance :=
  ⟨"수납대행가맹점", "제2조제5호의2", "“수납대행가맹점”이란 신용카드업자와의 별도의 계약에 따라 다른 신용카드가맹점을 위하여 신용카드등에 의한 거래에 필요한 행위로서 대통령령으로 정하는 사항을 대행하는 신용카드가맹점을 말한다."⟩

/-- 제2조제5호의3. 정의 선언. -/
def «정의».«가맹점모집인» : LegalTerm .creditFinance :=
  ⟨"가맹점모집인", "제2조제5호의3", "“가맹점모집인”이란 신용카드업자를 위하여 가맹점계약의 체결을 중개 또는 대리하고 부가통신업자를 위하여 신용카드 단말기를 설치하는 자로서 제16조의3에 따라 금융위원회에 등록을 한 자를 말한다."⟩

/-- 제2조제5호의4. 정의 선언. -/
def «정의».«신용카드포인트» : LegalTerm .creditFinance :=
  ⟨"신용카드포인트", "제2조제5호의4", "“신용카드포인트”란 신용카드업자가 신용카드의 이용금액 등에 따라 신용카드회원에게 적립하여 재화를 구매하거나 서비스를 이용할 수 있도록 하는 경제상의 이익을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«직불카드» : LegalTerm .creditFinance :=
  ⟨"직불카드", "제2조제6호", "“직불카드”란 직불카드회원과 신용카드가맹점 간에 전자적(電子的) 또는 자기적(磁氣的) 방법으로 금융거래계좌에 이체(移替)하는 등의 방법으로 결제가 이루어질 수 있도록 신용카드업자가 발행한 증표{자금(資金)을 융통받을 수 있는 증표는 제외한다}를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«직불카드회원» : LegalTerm .creditFinance :=
  ⟨"직불카드회원", "제2조제7호", "“직불카드회원”이란 신용카드업자와의 계약에 따라 그로부터 직불카드를 발급받은 자를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«선불카드» : LegalTerm .creditFinance :=
  ⟨"선불카드", "제2조제8호", "“선불카드”란 신용카드업자가 대금을 미리 받고 이에 해당하는 금액을 기록(전자적 또는 자기적 방법에 따른 기록을 말한다)하여 발행한 증표로서 선불카드소지자가 신용카드가맹점에 제시하여 그 카드에 기록된 금액의 범위에서 결제할 수 있게 한 증표를 말한다."⟩

/-- 제2조제8호의2. 정의 선언. -/
def «정의».«신용카드등부가통신업» : LegalTerm .creditFinance :=
  ⟨"신용카드등부가통신업", "제2조제8호의2", "“신용카드등부가통신업”이란 신용카드업자 및 신용카드가맹점과의 계약에 따라 단말기 설치, 신용카드등의 조회ㆍ승인 및 매출전표 매입ㆍ자금정산 등 신용카드등의 대금결제를 승인ㆍ중계하기 위한 전기통신서비스 제공을 업으로 하는 것을 말한다."⟩

/-- 제2조제8호의3. 정의 선언. -/
def «정의».«부가통신업자» : LegalTerm .creditFinance :=
  ⟨"부가통신업자", "제2조제8호의3", "“부가통신업자”란 신용카드등부가통신업에 대하여 제27조의2에 따라 금융위원회에 등록을 한 자를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«시설대여업» : LegalTerm .creditFinance :=
  ⟨"시설대여업", "제2조제9호", "“시설대여업”이란 시설대여를 업으로 하는 것을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«시설대여» : LegalTerm .creditFinance :=
  ⟨"시설대여", "제2조제10호", "“시설대여”란 대통령령으로 정하는 물건(이하 “특정물건”이라 한다)을 새로 취득하거나 대여받아 거래상대방에게 대통령령으로 정하는 일정 기간 이상 사용하게 하고, 그 사용 기간 동안 일정한 대가를 정기적으로 나누어 지급받으며, 그 사용 기간이 끝난 후의 물건의 처분에 관하여는 당사자 간의 약정(約定)으로 정하는 방식의 금융을 말한다."⟩

/-- 제2조제10호의2. 정의 선언. -/
def «정의».«시설대여업자» : LegalTerm .creditFinance :=
  ⟨"시설대여업자", "제2조제10호의2", "“시설대여업자”란 시설대여업에 대하여 제3조제2항에 따라 금융위원회에 등록한 자를 말한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«연불판매» : LegalTerm .creditFinance :=
  ⟨"연불판매", "제2조제11호", "“연불판매(延拂販賣)”란 특정물건을 새로 취득하여 거래상대방에게 넘겨주고, 그 물건의 대금ㆍ이자 등을 대통령령으로 정하는 일정한 기간 이상 동안 정기적으로 나누어 지급받으며, 그 물건의 소유권 이전 시기와 그 밖의 조건에 관하여는 당사자 간의 약정으로 정하는 방식의 금융을 말한다."⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«할부금융업» : LegalTerm .creditFinance :=
  ⟨"할부금융업", "제2조제12호", "“할부금융업”이란 할부금융을 업으로 하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«할부금융» : LegalTerm .creditFinance :=
  ⟨"할부금융", "제2조제13호", "“할부금융”이란 재화(財貨)와 용역의 매매계약(賣買契約)에 대하여 매도인(賣渡人) 및 매수인(買受人)과 각각 약정을 체결하여 매수인에게 융자한 재화와 용역의 구매자금을 매도인에게 지급하고 매수인으로부터 그 원리금(元利金)을 나누어 상환(償還)받는 방식의 금융을 말한다."⟩

/-- 제2조제13호의2. 정의 선언. -/
def «정의».«할부금융업자» : LegalTerm .creditFinance :=
  ⟨"할부금융업자", "제2조제13호의2", "“할부금융업자”란 할부금융업에 대하여 제3조제2항에 따라 금융위원회에 등록한 자를 말한다."⟩

/-- 제2조제14호. 정의 선언. -/
def «정의».«신기술사업금융업» : LegalTerm .creditFinance :=
  ⟨"신기술사업금융업", "제2조제14호", "“신기술사업금융업”이란 제41조제1항 각 호에 따른 업무를 종합적으로 업으로서 하는 것을 말한다."⟩

/-- 제2조제14호의2. 정의 선언. -/
def «정의».«신기술사업자» : LegalTerm .creditFinance :=
  ⟨"신기술사업자", "제2조제14호의2", "“신기술사업자”란 「기술보증기금법」 제2조제1호에 따른 신기술사업자와 기술 및 저작권ㆍ지적재산권 등과 관련된 연구ㆍ개발ㆍ개량ㆍ제품화 또는 이를 응용하여 사업화하는 사업(이하 “신기술사업”이라 한다)을 영위하는 「중소기업기본법」 제2조에 따른 중소기업, 「중견기업 성장촉진 및 경쟁력 강화에 관한 특별법」 제2조제1호에 따른 중견기업 및 「외국환거래법」 제3조제15호에 따른 비거주자를 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 업종을 영위하는 자는 제외한다.\n가. 「통계법」 제22조제1항에 따라 국가데이터처장이 고시하는 한국표준산업분류에 따른 금융 및 보험업. 다만, 동 분류에 따른 금융 및 보험관련 서비스업으로서 대통령령으로 정하는 업종은 제외한다.\n나. 「통계법」 제22조제1항에 따라 국가데이터처장이 고시하는 한국표준산업분류에 따른 부동산업. 다만, 동 분류에 따른 부동산관련 서비스업으로서 대통령령으로 정하는 업종은 제외한다.\n다. 그 밖에 신기술사업과 관련이 적은 업종으로서 대통령령으로 정하는 업종"⟩

/-- 제2조제14호의3. 정의 선언. -/
def «정의».«신기술사업금융업자» : LegalTerm .creditFinance :=
  ⟨"신기술사업금융업자", "제2조제14호의3", "“신기술사업금융업자”란 신기술사업금융업에 대하여 제3조제2항에 따라 금융위원회에 등록한 자를 말한다."⟩

/-- 제2조제14호의4. 정의 선언. -/
def «정의».«신기술사업금융전문회사» : LegalTerm .creditFinance :=
  ⟨"신기술사업금융전문회사", "제2조제14호의4", "“신기술사업금융전문회사”란 신기술사업금융업자로서 신용카드업ㆍ시설대여업ㆍ할부금융업, 그 밖에 대통령령으로 정하는 금융업을 함께 하지 아니하는 자를 말한다."⟩

/-- 제2조제14호의5. 정의 선언. -/
def «정의».«신기술사업투자조합» : LegalTerm .creditFinance :=
  ⟨"신기술사업투자조합", "제2조제14호의5", "“신기술사업투자조합”이란 신기술사업자에게 투자하기 위하여 설립된 조합으로서 다음 각 목의 어느 하나에 해당하는 조합을 말한다.\n가. 신기술사업금융업자가 신기술사업금융업자 외의 자와 공동으로 출자하여 설립한 조합\n나. 신기술사업금융업자가 조합자금을 관리ㆍ운용하는 조합"⟩

/-- 제2조제15호. 정의 선언. -/
def «정의».«여신전문금융회사» : LegalTerm .creditFinance :=
  ⟨"여신전문금융회사", "제2조제15호", "“여신전문금융회사”란 여신전문금융업에 대하여 제3조제1항 또는 제2항에 따라 금융위원회의 허가를 받거나 금융위원회에 등록을 한 자로서 제46조제1항 각 호에 따른 업무를 전업(專業)으로 하는 자를 말한다."⟩

/-- 제2조제16호. 정의 선언. -/
def «정의».«겸영여신업자» : LegalTerm .creditFinance :=
  ⟨"겸영여신업자", "제2조제16호", "“겸영여신업자(兼營與信業者)”란 여신전문금융업에 대하여 제3조제3항 단서에 따라 금융위원회의 허가를 받거나 금융위원회에 등록을 한 자로서 여신전문금융회사가 아닌 자를 말한다."⟩

/-- 제2조제17호. 정의 선언. -/
def «정의».«대주주» : LegalTerm .creditFinance :=
  ⟨"대주주", "제2조제17호", "“대주주”란 「금융회사의 지배구조에 관한 법률」 제2조제6호에 따른 주주를 말한다."⟩

/-- 제2조제18호. 정의 선언. -/
def «정의».«신용공여» : LegalTerm .creditFinance :=
  ⟨"신용공여", "제2조제18호", "“신용공여”란 대출, 지급보증 또는 자금 지원적 성격의 유가증권의 매입, 그 밖에 금융거래상의 신용위험이 따르는 여신전문금융회사의 직접적ㆍ간접적 거래로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제19호. 정의 선언. -/
def «정의».«자기자본» : LegalTerm .creditFinance :=
  ⟨"자기자본", "제2조제19호", "“자기자본”이란 납입자본금ㆍ자본잉여금 및 이익잉여금 등의 합계액으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제2조제20호. 정의 선언. -/
def «정의».«총자산» : LegalTerm .creditFinance :=
  ⟨"총자산", "제2조제20호", "“총자산”이란 유동자산 및 비유동자산 등의 합계액으로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제14조의3제4항. 설치 선언. -/
def «설치».«모집인운영협의회» : Institution .creditFinance :=
  ⟨"모집인운영협의회", "제14조의3제4항", .optional, "여신전문금융업협회는 모집인의 등록ㆍ관리, 건전한 모집질서 유지 및 신용카드회원등의 보호 등을 위하여 모집인운영협의회를 둘 수 있다."⟩

/-- 제62조제1항. 설치 선언. -/
def «설치».«여신전문금융업협회» : Institution .creditFinance :=
  ⟨"여신전문금융업협회", "제62조제1항", .optional, "여신전문금융회사등은 여신전문금융업의 건전한 발전을 도모하기 위하여 여신전문금융업협회(이하 “협회”라 한다)를 설립할 수 있다."⟩

/-- 제67조제1항. 설치 선언. -/
def «설치».«기부금관리재단» : Institution .creditFinance :=
  ⟨"기부금관리재단", "제67조제1항", .optional, "협회는 소멸시효가 완성된 선불카드의 사용잔액(이하 “선불카드 미사용잔액”이라 한다) 및 신용카드포인트 등 기부금을 통한 사회 공헌 사업의 효율적인 관리 및 운용 등을 위하여 기부금관리재단(이하 “재단”이라 한다)을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 신용카드업 허가 또는 제3항제2호 해당자의 등록. -/
abbrev cardBusiness (licensed eligibleForRegistration registered : Prop) : Prop :=
  licensed ∨ (eligibleForRegistration ∧ registered)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 자본금 중 ‘20억원 이상’(원 단위). -/
abbrev amount5p2 (won : Nat) : Prop :=
  won ≥ 2000000000

/-- 제6조제1항. 허가ㆍ등록의 요건 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제11조. 허가 등의 공고 중 각 호의 결합(어느 하나). -/
abbrev anyItem11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제5항. 신용카드ㆍ직불카드의 발급 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의2제1항. 신용카드회원의 모집 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조의3제2항. 모집인의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제14조의4제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조의4제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s4p2 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제14조의5제2항. 모집질서 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem14s5p2 (item1 item4 item5 : Prop) : Prop :=
  item1 ∨ item4 ∨ item5

/-- 제16조의2제1항. 가맹점의 모집 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의3제2항. 가맹점모집인의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s3p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조의4제1항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제16조의4제1항. 등록의 취소 등 중 ‘6개월 이내’. -/
abbrev bound16s4p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의4제2항. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제1항. 가맹점에 대한 책임 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조의3제4항. 가맹점수수료율의 차별금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제19조제5항. 가맹점의 준수사항 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조의2제2항. 신용카드등부가통신업의 등록 등 중 ‘20억원 이상’(원 단위). -/
abbrev amount27s2p2 (won : Nat) : Prop :=
  won ≥ 2000000000

/-- 제27조의2제2항. 신용카드등부가통신업의 등록 등 중 ‘10억원 이상’(원 단위). -/
abbrev amount27s2p2n2 (won : Nat) : Prop :=
  won ≥ 1000000000

/-- 제27조의2제3항. 신용카드등부가통신업의 등록 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s2p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조의3제1항. 신용카드등부가통신업 등록의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조의3제1항제4호. 신용카드등부가통신업 등록의 취소 중 ‘1년 이상’. -/
abbrev bound27s3p1i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제27조의5제2항. 영세한 중소신용카드가맹점 대상 부가통신업자 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s5p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제2항. 거래조건의 주지 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조제1항. 신기술사업투자조합 중 각 호의 결합(모두). -/
abbrev allItems44p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제46조의2제2항. 부수업무의 신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제49조제1항. 부동산의 취득제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제2항. 부동산의 취득제한 중 ‘100분의 100 이상’. -/
abbrev ratio49p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 100 * base

/-- 제49조제4항. 부동산의 취득제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제50조의2제5항. 자금지원 관련 금지행위 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem50s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제50조의10제3항. 광고의 자율심의 중 ‘1개월 이내’. -/
abbrev bound50s10p3 (months : Nat) : Prop :=
  months ≤ 1

/-- 제53조제4항. 감독 중 각 호의 결합(어느 하나). -/
abbrev anyItem53p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제53조의3제1항. 건전경영의 지도 중 각 호의 결합(어느 하나). -/
abbrev anyItem53s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제54조제2항. 업무보고서 등의 제출 중 각 호의 결합(어느 하나). -/
abbrev anyItem54p2 (item1 item3 item4 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4

/-- 제54조제2항제4호. 업무보고서 등의 제출 중 ‘100분의 1 이상’. -/
abbrev ratio54p2i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 1 * base

/-- 제54조의3제1항. 약관의 개정 등 중 ‘10일 이내’. -/
abbrev bound54s3p1 (days : Nat) : Prop :=
  days ≤ 10

/-- 제54조의4제3항. 안전성확보의무 중 ‘매년’의 주기. -/
abbrev annual54s4p3 (years : Nat) : Prop :=
  years = 1

/-- 제57조제1항. 허가ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제57조제2항. 허가ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p2 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제57조제2항제4호. 허가ㆍ등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound57p2i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제57조제3항. 허가ㆍ등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem57p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제57조제3항제4호. 허가ㆍ등록의 취소 등 중 ‘1년 이내’. -/
abbrev bound57p3i4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제57조제3항제4호. 허가ㆍ등록의 취소 등 중 ‘1년 이상’. -/
abbrev bound57p3i4n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제58조제1항. 과징금 중 ‘3억원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제58조제2항. 과징금 중 ‘1억원 이하’(원 단위). -/
abbrev amount58p2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제58조제3항. 과징금 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제58조제3항. 과징금 중 ‘2억원 이하’(원 단위). -/
abbrev amount58p3 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제58조제4항제1호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio58p4i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제58조제4항제2호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio58p4i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제58조제4항제3호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio58p4i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제58조제4항제4호. 과징금 중 ‘100분의 30 이하’. -/
abbrev ratio58p4i4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 30 * base

/-- 제58조의2제1항. 이의신청 중 ‘30일 이내’. -/
abbrev bound58s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제58조의2제2항. 이의신청 중 ‘60일 이내’. -/
abbrev bound58s2p2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제65조. 정관 중 각 호의 결합(모두). -/
abbrev allItems65 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제70조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item9s2 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item9s2 ∨ item10

/-- 제70조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound70p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제70조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount70p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제70조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound70p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제70조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount70p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제70조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p3 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제70조제3항. 벌칙 중 ‘3년 이하’. -/
abbrev bound70p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제70조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount70p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제70조제4항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p4 (item2s2 item3 item3s2 item4 item5 item6 item7 : Prop) : Prop :=
  item2s2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제70조제4항. 벌칙 중 ‘1년 이하’. -/
abbrev bound70p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제70조제4항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount70p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제70조제5항. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount70p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제70조제7항. 벌칙 중 ‘3년 이하’. -/
abbrev bound70p7 (years : Nat) : Prop :=
  years ≤ 3

/-- 제70조제7항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount70p7 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제71조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare71 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제72조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item3 item4 item4s2 item5 item5s2 item5s3 item6 item7 item10 item10s3 item10s4 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item5s2 ∨ item5s3 ∨ item6 ∨ item7 ∨ item10 ∨ item10s3 ∨ item10s4 ∨ item11 ∨ item12 ∨ item13

/-- 제72조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount72p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제72조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount72p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제72조제3항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount72p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제72조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount72p4 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.CreditFinance
