import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 조세특례제한법 -/

namespace KoreanLaw.TaxIncentives

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1항제1호. 정의 선언. -/
def «정의».«내국인» : LegalTerm .taxIncentives :=
  ⟨"내국인", "제2조제1항제1호", "“내국인”이란 「소득세법」에 따른 거주자 및 「법인세법」에 따른 내국법인을 말한다."⟩

/-- 제2조제1항제2호. 정의 선언. -/
def «정의».«과세연도» : LegalTerm .taxIncentives :=
  ⟨"과세연도", "제2조제1항제2호", "“과세연도”란 「소득세법」에 따른 과세기간 또는 「법인세법」에 따른 사업연도를 말한다."⟩

/-- 제2조제1항제3호. 정의 선언. -/
def «정의».«과세표준신고» : LegalTerm .taxIncentives :=
  ⟨"과세표준신고", "제2조제1항제3호", "“과세표준신고”란 「소득세법」 제70조, 제71조, 제74조 및 제110조에 따른 과세표준확정신고 및 「법인세법」 제60조에 따른 과세표준의 신고를 말한다."⟩

/-- 제2조제1항제4호. 정의 선언. -/
def «정의».«익금» : LegalTerm .taxIncentives :=
  ⟨"익금", "제2조제1항제4호", "“익금(益金)”이란 「소득세법」 제24조에 따른 총수입금액 또는 「법인세법」 제14조에 따른 익금을 말한다."⟩

/-- 제2조제1항제5호. 정의 선언. -/
def «정의».«손금» : LegalTerm .taxIncentives :=
  ⟨"손금", "제2조제1항제5호", "“손금(損金)”이란 「소득세법」 제27조에 따른 필요경비 또는 「법인세법」 제14조에 따른 손금을 말한다."⟩

/-- 제2조제1항제6호. 정의 선언. -/
def «정의».«이월과세» : LegalTerm .taxIncentives :=
  ⟨"이월과세", "제2조제1항제6호", "“이월과세(移越課稅)”란 개인이 해당 사업에 사용되는 사업용고정자산 등(이하 이 호에서 “종전사업용고정자산등”이라 한다)을 현물출자(現物出資) 등을 통하여 법인에 양도하는 경우 이를 양도하는 개인에 대해서는 「소득세법」 제94조에 따른 양도소득에 대한 소득세(이하 “양도소득세”라 한다)를 과세하지 아니하고, 그 대신 이를 양수한 법인이 그 사업용고정자산 등을 양도하는 경우 개인이 종전사업용고정자산등을 그 법인에 양도한 날이 속하는 과세기간에 다른 양도자산이 없다고 보아 계산한 같은 법 제104조에 따른 양도소득 산출세액 상당액을 법인세로 납부하는 것을 말한다."⟩

/-- 제2조제1항제7호. 정의 선언. -/
def «정의».«과세이연» : LegalTerm .taxIncentives :=
  ⟨"과세이연", "제2조제1항제7호", "“과세이연(課稅移延)”이란 공장의 이전 등을 위하여 개인이 해당 사업에 사용되는 사업용고정자산 등(이하 이 호에서 “종전사업용고정자산등”이라 한다)을 양도하고 그 양도가액(讓渡價額)으로 다른 사업용고정자산 등(이하 이 호에서 “신사업용고정자산등”이라 한다)을 대체 취득한 경우 종전사업용고정자산등의 양도에 따른 양도차익(讓渡差益) 중 다음의 계산식에 따라 계산한 금액(신사업용고정자산등의 취득가액이 종전사업용고정자산등의 양도가액을 초과하는 경우에는 종전사업용고정자산등의 양도에 따른 양도차익을 한도로 한다. 이하 이 호에서 “과세이연금액”이라 한다)에 대해서는 양도소득세를 과세하지 아니하되, 신사업용고정자산등을 양도할 때 신사업용고정자산등의 취득가액에서 과세이연금액을 뺀 금액을 취득가액으로 보고 양도소득세를 과세하는 것을 말한다.\n종전사업용고정자산등의 양도에 따른 양도차익 × (신사업용고정자산등의 취득가액 / 종전사업용고정자산등의 양도가액)"⟩

/-- 제2조제1항제8호. 정의 선언. -/
def «정의».«조세특례» : LegalTerm .taxIncentives :=
  ⟨"조세특례", "제2조제1항제8호", "“조세특례”란 일정한 요건에 해당하는 경우의 특례세율 적용, 세액감면, 세액공제, 소득공제, 준비금의 손금산입(損金算入) 등의 조세감면과 특정 목적을 위한 익금산입, 손금불산입(損金不算入) 등의 중과세(重課稅)를 말한다."⟩

/-- 제2조제1항제9호. 정의 선언. -/
def «정의».«수도권» : LegalTerm .taxIncentives :=
  ⟨"수도권", "제2조제1항제9호", "“수도권”이란 「수도권정비계획법」 제2조제1호에 따른 수도권을 말한다."⟩

/-- 제2조제1항제10호. 정의 선언. -/
def «정의».«수도권과밀억제권역» : LegalTerm .taxIncentives :=
  ⟨"수도권과밀억제권역", "제2조제1항제10호", "“수도권과밀억제권역”이란 「수도권정비계획법」 제6조제1항제1호에 따른 과밀억제권역을 말한다."⟩

/-- 제2조제1항제10호의2. 정의 선언. -/
def «정의».«인구감소지역» : LegalTerm .taxIncentives :=
  ⟨"인구감소지역", "제2조제1항제10호의2", "“인구감소지역”이란 「지방자치분권 및 균형성장에 관한 특별법」 제2조제12호에 따른 인구감소지역을 말한다."⟩

/-- 제2조제1항제10호의3. 정의 선언. -/
def «정의».«위기지역» : LegalTerm .taxIncentives :=
  ⟨"위기지역", "제2조제1항제10호의3", "“위기지역”이란 다음 각 목의 어느 하나에 해당하는 지역을 말한다.\n가. 「고용정책 기본법」 제32조제1항에 따라 지원할 수 있는 지역으로서 대통령령으로 정하는 지역\n나. 「고용정책 기본법」 제32조의2제2항에 따라 선포된 고용재난지역\n다. 「지역 산업위기 대응 및 지역경제 회복을 위한 특별법」 제10조제1항에 따라 지정된 산업위기대응특별지역"⟩

/-- 제2조제1항제11호. 정의 선언. -/
def «정의».«연구개발» : LegalTerm .taxIncentives :=
  ⟨"연구개발", "제2조제1항제11호", "“연구개발”이란 과학적ㆍ기술적 진전 또는 새로운 서비스 및 서비스전달체계 개발을 위한 체계적이고 창의적인 활동을 말하며, 대통령령으로 정하는 활동을 제외한다."⟩

/-- 제2조제1항제12호. 정의 선언. -/
def «정의».«인력개발» : LegalTerm .taxIncentives :=
  ⟨"인력개발", "제2조제1항제12호", "“인력개발”이란 내국인이 고용하고 있는 임원 또는 사용인을 교육ㆍ훈련시키는 활동을 말한다."⟩

/-- 제7조의2제3항제1호. 정의 선언. -/
def «정의».«구매대금» : LegalTerm .taxIncentives :=
  ⟨"구매대금", "제7조의2제3항제1호", "“구매대금”이란 구매기업이 그 기업의 사업 목적에 맞는 경상적(經常的) 영업활동과 관련하여 판매기업으로부터 재화를 공급받거나 용역을 제공받고 그 대가로 지급하는 금액을 말한다."⟩

/-- 제7조의2제3항제2호. 정의 선언. -/
def «정의».«판매대금» : LegalTerm .taxIncentives :=
  ⟨"판매대금", "제7조의2제3항제2호", "“판매대금”이란 판매기업이 그 기업의 사업 목적에 맞는 경상적 영업활동과 관련하여 구매기업에 재화를 공급하거나 용역을 제공하고 그 대가로 받는 금액을 말한다."⟩

/-- 제7조의2제3항제3호. 정의 선언. -/
def «정의».«환어음» : LegalTerm .taxIncentives :=
  ⟨"환어음", "제7조의2제3항제3호", "“환어음”이란 판매기업이 판매대금을 받기 위하여 구매기업을 지급인으로, 판매대금을 지급금액으로 하여 일람출급식(一覽出給式)으로 발행한 어음으로서 한국은행총재가 기업구매자금대출과 관련하여 정한 조건 및 양식에 따라 발행된 것을 말한다."⟩

/-- 제7조의2제3항제4호. 정의 선언. -/
def «정의».«판매대금추심의뢰서» : LegalTerm .taxIncentives :=
  ⟨"판매대금추심의뢰서", "제7조의2제3항제4호", "“판매대금추심의뢰서”란 판매기업이 판매대금을 받기 위하여 전자적 형태로 작성하여 거래 은행에 전송하는 서류로서 한국은행총재가 기업구매자금대출과 관련하여 정한 조건 및 양식에 따라 작성된 것을 말한다."⟩

/-- 제7조의2제3항제5호. 정의 선언. -/
def «정의».«기업구매전용카드» : LegalTerm .taxIncentives :=
  ⟨"기업구매전용카드", "제7조의2제3항제5호", "“기업구매전용카드”란 구매기업이 구매대금을 지급하기 위하여 「여신전문금융업법」에 따른 신용카드업자로부터 발급받는 신용카드 또는 직불카드로서 일반적인 신용카드 가맹점에서는 사용할 수 없고, 구매기업ㆍ판매기업 및 신용카드업자 간의 계약에 의하여 해당 판매기업에 대한 구매대금의 지급만을 목적으로 발급하는 것을 말한다."⟩

/-- 제7조의2제3항제6호. 정의 선언. -/
def «정의».«외상매출채권 담보대출» : LegalTerm .taxIncentives :=
  ⟨"외상매출채권 담보대출", "제7조의2제3항제6호", "“외상매출채권 담보대출”이란 판매기업이 판매대금을 받기 위하여 구매기업에 대한 외상매출채권을 담보로 금융기관에서 대출을 받고, 구매기업이 구매대금으로 판매기업에 대한 금융기관의 대출금을 상환하는 것으로서 한국은행총재가 정한 조건에 따라 대출이 이루어지는 것을 말한다."⟩

/-- 제7조의2제3항제7호. 정의 선언. -/
def «정의».«구매 론 제도» : LegalTerm .taxIncentives :=
  ⟨"구매 론 제도", "제7조의2제3항제7호", "“구매 론 제도”란 구매기업이 금융기관과 대출한도를 약정하여 대출받은 금액으로 정보처리시스템을 이용하여 판매기업에 구매대금을 결제하고 만기일에 대출금을 금융기관에 상환하는 결제방식을 말한다."⟩

/-- 제7조의2제3항제8호. 정의 선언. -/
def «정의».«네트워크 론 제도» : LegalTerm .taxIncentives :=
  ⟨"네트워크 론 제도", "제7조의2제3항제8호", "“네트워크 론 제도”란 판매기업과 금융기관이 대출한도를 약정한 후 판매기업이 구매기업의 발주서를 근거로 대출받고, 구매기업이 전자결제방식으로 대출금을 금융기관에 상환하는 결제방식을 말한다."⟩

/-- 제29조의8제2항. 정의 선언. -/
def «정의».«경력단절 근로자» : LegalTerm .taxIncentives :=
  ⟨"경력단절 근로자", "제29조의8제2항", "제1항제1호에서 “경력단절 근로자”란 다음 각 호의 요건을 모두 충족하는 근로자를 말한다.\n1. 임금을 목적으로 같은 기업에서 1년 이상 계속하여 근로를 제공(대통령령으로 정하는 바에 따라 근로소득세를 원천징수한 사실이 확인되는 경우로 한정한다)한 후 대통령령으로 정하는 결혼ㆍ임신ㆍ출산ㆍ육아ㆍ자녀교육ㆍ가족돌봄의 사유로 퇴직하였을 것\n2. 제1호에 따른 사유로 퇴직한 날부터 2년 이상 15년 미만의 기간이 지났을 것\n3. 제1항 각 호 외의 부분에 따른 내국인의 최대주주 또는 최대출자자(개인사업자의 경우에는 대표자를 말한다) 또는 그와 대통령령으로 정하는 특수관계인이 아닐 것"⟩

/-- 제91조의18제3항. 정의 선언. -/
def «정의».«개인종합자산관리계좌» : LegalTerm .taxIncentives :=
  ⟨"개인종합자산관리계좌", "제91조의18제3항", "“개인종합자산관리계좌”란 다음 각 호의 요건을 모두 갖춘 계좌를 말한다.\n1. 1명당 1개의 계좌만 보유할 것\n2. 계좌의 명칭이 개인종합자산관리계좌이고 다음 각 목의 어느 하나에 해당하는 계좌일 것\n가. 「자본시장과 금융투자업에 관한 법률」 제8조제3항에 따른 투자중개업자(이하 이 조에서 “투자중개업자”라 한다)와 대통령령으로 정하는 계약을 체결하여 개설한 계좌\n나. 「자본시장과 금융투자업에 관한 법률」 제8조제6항에 따른 투자일임업자(이하 이 조에서 “투자일임업자”라 한다)와 대통령령으로 정하는 계약을 체결하여 개설한 계좌\n다. 「자본시장과 금융투자업에 관한 법률」 제8조제7항에 따른 신탁업자(이하 이 조에서 “신탁업자”라 한다)와 특정금전신탁계약을 체결하여 개설한 신탁계좌\n3. 다음 각 목의 재산으로 운용할 것\n가. 예금ㆍ적금ㆍ예탁금 및 그 밖에 이와 유사한 것으로서 대통령령으로 정하는 금융상품\n나. 「소득세법」 제17조제1항제5호에 따른 집합투자기구의 집합투자증권(「자본시장과 금융투자업에 관한 법률」 제279조제1항에 따른 외국 집합투자증권은 제외한다)\n다. 「소득세법」 제17조제1항제5호의2에 따른 파생결합증권 또는 파생결합사채\n라. 「소득세법」 제17조제1항제9호에 따라 과세되는 증권 또는 증서\n마. 「소득세법」 제88조제3호에 따른 주권상장법인의 주식\n바. 그 밖에 대통령령으로 정하는 재산\n4. 계약기간이 3년 이상일 것\n5. 총납입한도가 1억원(제91조의14에 따른 재형저축 또는 제91조의16에 따른 장기집합투자증권저축에 가입한 거주자는 재형저축 및 장기집합투자증권저축의 계약금액 총액을 뺀 금액으로 한다) 이하이고, 연간 납입한도가 다음의 계산식에 따른 금액일 것\n2천만원 \\times \\left[1 + 가입후경과한연수\\left(경과한연수가4년이상인경우에는4년으로한다\\right)\\right]- 누적납입금액"⟩

/-- 제91조의22제2항. 정의 선언. -/
def «정의».«청년도약계좌» : LegalTerm .taxIncentives :=
  ⟨"청년도약계좌", "제91조의22제2항", "“청년도약계좌”란 다음 각 호의 요건을 모두 갖춘 계좌로서 대통령령으로 정하는 계좌를 말한다.\n1. 1명당 1개의 계좌만 보유할 것\n2. 다음 각 목의 재산으로 운용할 것\n가. 예금ㆍ적금ㆍ예탁금 및 그 밖에 이와 유사한 것으로서 대통령령으로 정하는 금융상품\n나. 「소득세법」 제17조제1항제5호에 따른 집합투자기구의 집합투자증권\n다. 「소득세법」 제17조제1항제5호의2에 따른 파생결합증권 또는 파생결합사채\n라. 「소득세법」 제17조제1항제9호에 따라 과세되는 증권 또는 증서\n마. 「소득세법」 제88조제3호에 따른 주권상장법인의 주식\n바. 그 밖에 대통령령으로 정하는 재산\n3. 납입한도가 연 840만원 이하일 것"⟩

/-- 제91조의25제2항. 정의 선언. -/
def «정의».«청년미래적금» : LegalTerm .taxIncentives :=
  ⟨"청년미래적금", "제91조의25제2항", "“청년미래적금”이란 다음 각 호의 요건을 모두 갖춘 계좌로서 대통령령으로 정하는 계좌를 말한다.\n1. 1명당 1개의 계좌만 보유할 것\n2. 납입한도가 연 600만원 이하일 것\n3. 계약기간이 3년일 것"⟩

/-- 제91조의26제3항. 정의 선언. -/
def «정의».«국내시장복귀계좌» : LegalTerm .taxIncentives :=
  ⟨"국내시장복귀계좌", "제91조의26제3항", "“국내시장복귀계좌”란 다음 각 호의 요건을 모두 갖춘 계좌를 말한다.\n1. 납입한도가 5천만원(「금융실명거래 및 비밀보장에 관한 법률」 제2조제1호 각 목에 따른 모든 금융회사등에 가입한 국내시장복귀계좌의 납입한도 합계액을 말한다) 이내일 것\n2. 다음 각 목의 재산으로 운용할 것\n가. 집합투자재산의 100분의 80 이상을 나목에 따른 주식에 투자하는 「소득세법」 제17조제1항제5호에 따른 집합투자기구(집합투자재산으로 국외상장주식 또는 국외상장주식대체재산을 취득한 집합투자기구는 제외한다)의 「자본시장과 금융투자업에 관한 법률」 제9조제21항에 따른 집합투자증권\n나. 「소득세법」 제88조제3호에 따른 주권상장법인의 주식\n다. 예탁금 및 이와 유사한 것으로서 대통령령으로 정하는 금융상품"⟩

/-- 제99조의5제2항. 정의 선언. -/
def «정의».«해당 거주자의 징수가 곤란한 체납액» : LegalTerm .taxIncentives :=
  ⟨"해당 거주자의 징수가 곤란한 체납액", "제99조의5제2항", "제1항에서 “해당 거주자의 징수가 곤란한 체납액”이란 다음 각 호의 어느 하나에 해당하는 체납액을 말한다.\n1. 2017년 6월 30일 현재 결손처분된 해당 거주자의 체납액\n2. 2017년 6월 30일 현재 체납처분 중지된 해당 거주자의 체납액\n3. 2017년 6월 30일 현재 재산이 없어 해당 거주자의 체납액을 징수할 수 없는 경우 그 체납액\n4. 2017년 6월 30일 현재 체납처분이 종결되고 해당 거주자의 체납액에 충당된 배분금액이 그 체납액에 미치지 못하는 경우 배분금액을 충당하고 남은 체납액\n5. 2017년 6월 30일 현재 총재산가액이 체납처분비에 충당하고 남을 여지가 없어 해당 거주자의 체납액을 징수할 수 없는 경우 그 체납액\n6. 그 밖에 징수가 곤란하다고 인정되는 경우로서 대통령령으로 정하는 체납액"⟩

/-- 제99조의10제2항. 정의 선언. -/
def «정의».«체납액 징수특례» : LegalTerm .taxIncentives :=
  ⟨"체납액 징수특례", "제99조의10제2항", "제1항에서 “체납액 징수특례”란 다음 각 호의 것을 말한다.\n1. 징수곤란 체납액에 대한 「국세기본법」 제47조의4제1항제1호 및 제3호에 따른 납부지연가산세(신청일 이후의 납부지연가산세를 포함한다. 이하 이 조에서 같다)의 납부의무 면제\n2. 징수곤란 체납액에 대한 분납 허가"⟩

/-- 제99조의10제9항. 정의 선언. -/
def «정의».«징수곤란 체납액» : LegalTerm .taxIncentives :=
  ⟨"징수곤란 체납액", "제99조의10제9항", "제1항에서 “징수곤란 체납액”이란 다음 각 호의 어느 하나에 해당하는 체납액을 말한다. 이 경우 거주자가 기준일 후에 취득한 재산으로서 체납액을 관할하는 세무서장이 신청일 전에 발견한 재산의 가액 및 거주자가 기준일부터 신청일까지 납부한 금액은 징수곤란 체납액에서 차감한다.\n1. 기준일 현재 재산이 없어 해당 거주자의 체납액을 징수할 수 없는 경우 그 체납액\n2. 기준일 현재 강제징수가 종결되고 해당 거주자의 체납액에 충당된 배분금액이 그 체납액에 미치지 못하는 경우 배분금액을 충당하고 남은 체납액\n3. 기준일 현재 총재산가액이 강제징수비에 충당하고 남을 여지가 없어 해당 거주자의 체납액을 징수할 수 없는 경우 그 체납액\n4. 그 밖에 징수가 곤란하다고 인정되는 경우로서 대통령령으로 정하는 체납액"⟩

/-- 제100조의14제1호. 정의 선언. -/
def «정의».«동업기업» : LegalTerm .taxIncentives :=
  ⟨"동업기업", "제100조의14제1호", "“동업기업”이란 2명 이상이 금전이나 그 밖의 재산 또는 노무 등을 출자하여 공동사업을 경영하면서 발생한 이익 또는 손실을 배분받기 위하여 설립한 단체를 말한다."⟩

/-- 제100조의14제2호. 정의 선언. -/
def «정의».«동업자» : LegalTerm .taxIncentives :=
  ⟨"동업자", "제100조의14제2호", "“동업자”란 동업기업의 출자자인 거주자, 비거주자, 내국법인 및 외국법인을 말한다."⟩

/-- 제100조의14제3호. 정의 선언. -/
def «정의».«배분» : LegalTerm .taxIncentives :=
  ⟨"배분", "제100조의14제3호", "“배분”이란 동업기업의 소득금액 또는 결손금 등을 각 과세연도의 종료일에 자산의 실제 분배 여부와 관계없이 동업자의 소득금액 또는 결손금 등으로 귀속시키는 것을 말한다."⟩

/-- 제100조의14제4호. 정의 선언. -/
def «정의».«동업자군별 동업기업 소득금액 또는 결손금» : LegalTerm .taxIncentives :=
  ⟨"동업자군별 동업기업 소득금액 또는 결손금", "제100조의14제4호", "“동업자군(群)별 동업기업 소득금액 또는 결손금”이란 동업자를 거주자, 비거주자, 내국법인 및 외국법인의 네 개의 군(이하 “동업자군”이라 한다)으로 구분하여 각 군별로 동업기업을 각각 하나의 거주자, 비거주자, 내국법인 또는 외국법인으로 보아 「소득세법」 또는 「법인세법」에 따라 계산한 해당 과세연도의 소득금액 또는 결손금을 말한다."⟩

/-- 제100조의14제5호. 정의 선언. -/
def «정의».«동업자군별 손익배분비율» : LegalTerm .taxIncentives :=
  ⟨"동업자군별 손익배분비율", "제100조의14제5호", "“동업자군별 손익배분비율”이란 동업자군별로 해당 군에 속하는 동업자들의 손익배분비율을 합한 비율을 말한다."⟩

/-- 제100조의14제6호. 정의 선언. -/
def «정의».«동업자군별 배분대상 소득금액 또는 결손금» : LegalTerm .taxIncentives :=
  ⟨"동업자군별 배분대상 소득금액 또는 결손금", "제100조의14제6호", "“동업자군별 배분대상 소득금액 또는 결손금”이란 동업자군별 동업기업 소득금액 또는 결손금에 동업자군별 손익배분비율을 곱하여 계산한 금액을 말한다."⟩

/-- 제100조의14제7호. 정의 선언. -/
def «정의».«지분가액» : LegalTerm .taxIncentives :=
  ⟨"지분가액", "제100조의14제7호", "“지분가액”이란 동업자가 보유하는 동업기업 지분의 세무상 장부가액으로서 동업기업 지분의 양도 또는 동업기업 자산의 분배시 과세소득의 계산 등의 기초가 되는 가액을 말한다."⟩

/-- 제100조의14제8호. 정의 선언. -/
def «정의».«분배» : LegalTerm .taxIncentives :=
  ⟨"분배", "제100조의14제8호", "“분배”란 동업기업의 자산이 동업자에게 실제로 이전되는 것을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제100조의16제5항. 동업기업 전환법인의 신고기한부터 준청산소득 법인세 연간 균분액 이상 납부. -/
abbrev payment (total paid years : Nat) : Prop :=
  years = 3 ∧ total ≤ 3 * paid

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조의2. 중소기업 정보화 지원사업에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem5s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제5조의2제1호. 중소기업 정보화 지원사업에 대한 과세특례 중 ‘2년 이상’. -/
abbrev bound5s2i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제5조의2제2호. 중소기업 정보화 지원사업에 대한 과세특례 중 ‘2년 이상’. -/
abbrev bound5s2i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제6조제1항. 창업중소기업 등에 대한 세액감면 중 ‘4년 이내’. -/
abbrev bound6p1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제6조제2항. 창업중소기업 등에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound6p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제6조제2항. 창업중소기업 등에 대한 세액감면 중 ‘4년 이내’. -/
abbrev bound6p2n2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제6조제4항. 창업중소기업 등에 대한 세액감면 중 ‘4년 이내’. -/
abbrev bound6p4 (years : Nat) : Prop :=
  years ≤ 4

/-- 제6조제5항. 창업중소기업 등에 대한 세액감면 중 ‘2년 이내’. -/
abbrev bound6p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조제5항. 창업중소기업 등에 대한 세액감면 중 ‘2년 이내’. -/
abbrev bound6p5n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제6조제6항. 창업중소기업 등에 대한 세액감면 중 ‘4년 이내’. -/
abbrev bound6p6 (years : Nat) : Prop :=
  years ≤ 4

/-- 제6조제6항. 창업중소기업 등에 대한 세액감면 중 ‘1년 미만’. -/
abbrev bound6p6n2 (years : Nat) : Prop :=
  years < 1

/-- 제6조제7항제2호. 창업중소기업 등에 대한 세액감면 중 ‘100분의 1 미만’. -/
abbrev ratio6p7i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 1 * base

/-- 제6조제10항. 창업중소기업 등에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem6p10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제7조제2항. 중소기업에 대한 특별세액감면 중 각 호의 결합(모두). -/
abbrev allItems7p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제7조제2항제1호. 중소기업에 대한 특별세액감면 중 ‘10년 이상’. -/
abbrev bound7p2i1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제7조제2항제2호. 중소기업에 대한 특별세액감면 중 ‘1억원 이하’(원 단위). -/
abbrev amount7p2i2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제7조의2제1항. 기업의 어음제도개선을 위한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem7s2p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제7조의2제1항제2호. 기업의 어음제도개선을 위한 세액공제 중 ‘60일 이내’. -/
abbrev bound7s2p1i2 (days : Nat) : Prop :=
  days ≤ 60

/-- 제7조의2제1항제3호. 기업의 어음제도개선을 위한 세액공제 중 ‘60일 이내’. -/
abbrev bound7s2p1i3 (days : Nat) : Prop :=
  days ≤ 60

/-- 제7조의2제1항제4호. 기업의 어음제도개선을 위한 세액공제 중 ‘60일 이내’. -/
abbrev bound7s2p1i4 (days : Nat) : Prop :=
  days ≤ 60

/-- 제7조의2제1항제5호. 기업의 어음제도개선을 위한 세액공제 중 ‘60일 이내’. -/
abbrev bound7s2p1i5 (days : Nat) : Prop :=
  days ≤ 60

/-- 제7조의2제2항제1호. 기업의 어음제도개선을 위한 세액공제 중 ‘30일 이내’. -/
abbrev bound7s2p2i1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조의2제2항제1호. 기업의 어음제도개선을 위한 세액공제 중 ‘30일 이내’. -/
abbrev bound7s2p2i1n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제7조의2제2항제2호. 기업의 어음제도개선을 위한 세액공제 중 ‘30일 초과 60일 이내’. -/
abbrev bound7s2p2i2 (days : Nat) : Prop :=
  days > 30 ∧ days ≤ 60

/-- 제7조의4제2항제1호. 상생결제 지급금액에 대한 세액공제 중 ‘15일 이내’. -/
abbrev bound7s4p2i1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조의4제2항제1호. 상생결제 지급금액에 대한 세액공제 중 ‘15일 이내’. -/
abbrev bound7s4p2i1n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제7조의4제2항제2호. 상생결제 지급금액에 대한 세액공제 중 ‘15일 초과 30일 이내’. -/
abbrev bound7s4p2i2 (days : Nat) : Prop :=
  days > 15 ∧ days ≤ 30

/-- 제7조의4제2항제2호. 상생결제 지급금액에 대한 세액공제 중 ‘15일 초과 30일 이내’. -/
abbrev bound7s4p2i2n2 (days : Nat) : Prop :=
  days > 15 ∧ days ≤ 30

/-- 제7조의4제2항제3호. 상생결제 지급금액에 대한 세액공제 중 ‘30일 초과 60일 이내’. -/
abbrev bound7s4p2i3 (days : Nat) : Prop :=
  days > 30 ∧ days ≤ 60

/-- 제7조의4제2항제3호. 상생결제 지급금액에 대한 세액공제 중 ‘30일 초과 60일 이내’. -/
abbrev bound7s4p2i3n2 (days : Nat) : Prop :=
  days > 30 ∧ days ≤ 60

/-- 제8조의3제1항. 상생협력을 위한 기금 출연 등에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조의3제8항. 상생협력을 위한 기금 출연 등에 대한 세액공제 중 ‘5년 이내’. -/
abbrev bound8s3p8 (years : Nat) : Prop :=
  years ≤ 5

/-- 제12조의2제1항. 연구개발특구에 입주하는 첨단기술기업 등에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의2제2항. 연구개발특구에 입주하는 첨단기술기업 등에 대한 법인세 등의 감면 중 ‘3년 이내’. -/
abbrev bound12s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조의2제2항. 연구개발특구에 입주하는 첨단기술기업 등에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound12s2p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제12조의2제7항. 연구개발특구에 입주하는 첨단기술기업 등에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s2p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의3제1항. 기술혁신형 합병에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems12s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제12조의3제1항제1호. 기술혁신형 합병에 대한 세액공제 중 ‘1년 이상’. -/
abbrev bound12s3p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조의3제1항제2호. 기술혁신형 합병에 대한 세액공제 중 ‘100분의 130 이상’. -/
abbrev ratio12s3p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 130 * base

/-- 제12조의3제2항. 기술혁신형 합병에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s3p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제12조의3제2항. 기술혁신형 합병에 대한 세액공제 중 ‘3년 이내’. -/
abbrev bound12s3p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제12조의4제1항. 기술혁신형 주식취득에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems12s4p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제12조의4제1항제1호. 기술혁신형 주식취득에 대한 세액공제 중 ‘1년 이상’. -/
abbrev bound12s4p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제12조의4제2항. 기술혁신형 주식취득에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem12s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조의4제2항. 기술혁신형 주식취득에 대한 세액공제 중 ‘5년 이내’. -/
abbrev bound12s4p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조제1항. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제13조제2항. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제13조제2항제2호. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 ‘7년 이내’. -/
abbrev bound13p2i2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제13조제2항제3호. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 ‘7년 이내’. -/
abbrev bound13p2i3 (years : Nat) : Prop :=
  years ≤ 7

/-- 제13조제2항제4호. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 ‘7년 이내’. -/
abbrev bound13p2i4 (years : Nat) : Prop :=
  years ≤ 7

/-- 제13조제2항제5호. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 ‘6개월 이내’. -/
abbrev bound13p2i5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조제3항. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem13p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제13조제3항제1호. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 ‘2년 이내’. -/
abbrev bound13p3i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제3항제2호. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 ‘2년 이내’. -/
abbrev bound13p3i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제3항제3호. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 ‘2년 이내’. -/
abbrev bound13p3i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제13조제3항제4호. 벤처투자회사 등의 주식양도차익 등에 대한 비과세 중 ‘6개월 이내’. -/
abbrev bound13p3i4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제13조의2제1항. 내국법인의 벤처기업 등에의 출자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제4항. 내국법인의 벤처기업 등에의 출자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제13조의2제4항제2호. 내국법인의 벤처기업 등에의 출자에 대한 과세특례 중 ‘7년 이내’. -/
abbrev bound13s2p4i2 (years : Nat) : Prop :=
  years ≤ 7

/-- 제13조의2제5항. 내국법인의 벤처기업 등에의 출자에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound13s2p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조의3제1항. 내국법인의 소재ㆍ부품ㆍ장비전문기업 등에의 출자ㆍ인수에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems13s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제13조의3제2항. 내국법인의 소재ㆍ부품ㆍ장비전문기업 등에의 출자ㆍ인수에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의3제2항제1호. 내국법인의 소재ㆍ부품ㆍ장비전문기업 등에의 출자ㆍ인수에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound13s3p2i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조의3제2항제3호. 내국법인의 소재ㆍ부품ㆍ장비전문기업 등에의 출자ㆍ인수에 대한 과세특례 중 ‘4년 이내’. -/
abbrev bound13s3p2i3 (years : Nat) : Prop :=
  years ≤ 4

/-- 제13조의3제4항. 내국법인의 소재ㆍ부품ㆍ장비전문기업 등에의 출자ㆍ인수에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound13s3p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제13조의4제1항. 벤처투자회사 등의 소재ㆍ부품ㆍ장비전문기업 주식양도차익 등에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제13조의4제2항. 벤처투자회사 등의 소재ㆍ부품ㆍ장비전문기업 주식양도차익 등에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem13s4p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제1항. 창업기업 등에의 출자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p1 (item1 item2 item2s2 item2s3 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제14조제1항제8호. 창업기업 등에의 출자에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound14p1i8 (years : Nat) : Prop :=
  years ≤ 3

/-- 제14조제4항. 창업기업 등에의 출자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p4 (item1 item1s2 item1s3 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item2 ∨ item3 ∨ item4

/-- 제15조제1항. 벤처기업 출자자의 제2차 납세의무 면제 중 각 호의 결합(모두). -/
abbrev allItems15p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제15조제1항제1호. 벤처기업 출자자의 제2차 납세의무 면제 중 ‘100분의 5 이상’. -/
abbrev ratio15p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 5 * base

/-- 제15조제2항. 벤처기업 출자자의 제2차 납세의무 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제2항제1호. 벤처기업 출자자의 제2차 납세의무 면제 중 ‘3년 이내’. -/
abbrev bound15p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제15조제2항제3호. 벤처기업 출자자의 제2차 납세의무 면제 중 ‘3년 이내’. -/
abbrev bound15p2i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제1항. 벤처투자조합 출자 등에 대한 소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제16조제1항. 벤처투자조합 출자 등에 대한 소득공제 중 ‘3천만원 이하’(원 단위). -/
abbrev amount16p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제16조제1항. 벤처투자조합 출자 등에 대한 소득공제 중 ‘5천만원 이하’(원 단위). -/
abbrev amount16p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제16조제1항제3호. 벤처투자조합 출자 등에 대한 소득공제 중 ‘3년 이내’. -/
abbrev bound16p1i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제16조제1항제6호. 벤처투자조합 출자 등에 대한 소득공제 중 ‘7년 이내’. -/
abbrev bound16p1i6 (years : Nat) : Prop :=
  years ≤ 7

/-- 제16조제2항. 벤처투자조합 출자 등에 대한 소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제1항. 벤처기업 주식매수선택권 행사이익 비과세 특례 중 ‘2억원 이내’(원 단위). -/
abbrev amount16s2p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제16조의4제1항제2호. 벤처기업 주식매수선택권 행사이익에 대한 과세특례 중 ‘5억원 이하’(원 단위). -/
abbrev amount16s4p1i2 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제16조의4제5항. 벤처기업 주식매수선택권 행사이익에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제18조의2제2항. 외국인근로자에 대한 과세특례 중 ‘20년 이내’. -/
abbrev bound18s2p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제18조의2제2항. 외국인근로자에 대한 과세특례 중 ‘20년 이내’. -/
abbrev bound18s2p2n2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제18조의3제1항. 내국인 우수 인력의 국내복귀에 대한 소득세 감면 중 ‘5년 이상’. -/
abbrev bound18s3p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제21조제1항. 국제금융거래에 따른 이자소득 등에 대한 법인세 등의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제21조의2제1항. 비거주자등의 정기외화예금에 대한 이자소득세 비과세 중 ‘1년 이상’. -/
abbrev bound21s2p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조제3항. 통합투자세액공제 중 ‘5년 이내’. -/
abbrev bound24p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제8항. 고용창출투자세액공제 중 ‘60세 이상’. -/
abbrev bound26p8 (age : Nat) : Prop :=
  age ≥ 60

/-- 제26조제8항. 고용창출투자세액공제 중 ‘60세 이상’. -/
abbrev bound26p8n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제26조의2제1항. 특정사회기반시설 집합투자기구 투자자에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems26s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조의2제1항. 특정사회기반시설 집합투자기구 투자자에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound26s2p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조의2제1항제2호. 특정사회기반시설 집합투자기구 투자자에 대한 과세특례 중 ‘100분의 50 이상’. -/
abbrev ratio26s2p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제26조의2제2항. 특정사회기반시설 집합투자기구 투자자에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems26s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제26조의2제2항제2호. 특정사회기반시설 집합투자기구 투자자에 대한 과세특례 중 ‘2억원 이하’(원 단위). -/
abbrev amount26s2p2i2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제27조제1항. 투융자집합투자기구 투자자에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제27조제1항제3호. 투융자집합투자기구 투자자에 대한 과세특례 중 ‘1억원 이하’(원 단위). -/
abbrev amount27p1i3 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제28조제1항. 서비스업 감가상각비의 손금산입특례 중 각 호의 결합(모두). -/
abbrev allItems28p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제29조. 사회기반시설채권의 이자소득에 대한 분리과세 중 ‘7년 이상’. -/
abbrev bound29 (years : Nat) : Prop :=
  years ≥ 7

/-- 제29조의2제1항. 산업수요맞춤형고등학교등 졸업자를 병역 이행 후 복직시킨 기업에 대한 세액공제 중 ‘1년 이내’. -/
abbrev bound29s2p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제29조의2제1항. 산업수요맞춤형고등학교등 졸업자를 병역 이행 후 복직시킨 기업에 대한 세액공제 중 ‘2년 이내’. -/
abbrev bound29s2p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제29조의3제1항. 경력단절 여성 고용 기업 등에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems29s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제29조의3제1항. 경력단절 여성 고용 기업 등에 대한 세액공제 중 ‘1년 이상’. -/
abbrev bound29s3p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의3제1항제1호. 경력단절 여성 고용 기업 등에 대한 세액공제 중 ‘1년 이상’. -/
abbrev bound29s3p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의3제1항제2호. 경력단절 여성 고용 기업 등에 대한 세액공제 중 ‘2년 이상 15년 미만’. -/
abbrev bound29s3p1i2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years < 15

/-- 제29조의3제2항. 경력단절 여성 고용 기업 등에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems29s3p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제29조의3제2항제1호. 경력단절 여성 고용 기업 등에 대한 세액공제 중 ‘1년 이상’. -/
abbrev bound29s3p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의3제2항제2호. 경력단절 여성 고용 기업 등에 대한 세액공제 중 ‘6개월 이상’. -/
abbrev bound29s3p2i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제29조의4제1항. 근로소득을 증대시킨 기업에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems29s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제29조의4제3항. 근로소득을 증대시킨 기업에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems29s4p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제29조의4제5항. 근로소득을 증대시킨 기업에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems29s4p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제29조의6제1항. 중소기업 청년근로자 및 핵심인력 성과보상기금 수령액에 대한 소득세 감면 등 중 ‘3년 이상’. -/
abbrev bound29s6p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제29조의6제1항. 중소기업 청년근로자 및 핵심인력 성과보상기금 수령액에 대한 소득세 감면 등 중 ‘3년 이상’. -/
abbrev bound29s6p1n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제29조의7제1항제1호. 고용을 증대시킨 기업에 대한 세액공제 중 ‘60세 이상’. -/
abbrev bound29s7p1i1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제29조의8제1항제1호. 통합고용세액공제 중 ‘60세 이상’. -/
abbrev bound29s8p1i1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제29조의8제2항. 통합고용세액공제 중 각 호의 결합(모두). -/
abbrev allItems29s8p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제29조의8제2항제1호. 통합고용세액공제 중 ‘1년 이상’. -/
abbrev bound29s8p2i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의8제2항제2호. 통합고용세액공제 중 ‘2년 이상 15년 미만’. -/
abbrev bound29s8p2i2 (years : Nat) : Prop :=
  years ≥ 2 ∧ years < 15

/-- 제29조의8제5항. 통합고용세액공제 중 각 호의 결합(모두). -/
abbrev allItems29s8p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제29조의8제5항제1호. 통합고용세액공제 중 ‘1년 이상’. -/
abbrev bound29s8p5i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제29조의8제5항제2호. 통합고용세액공제 중 ‘6개월 이상’. -/
abbrev bound29s8p5i2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제30조제1항. 중소기업 취업자에 대한 소득세 감면 중 ‘60세 이상’. -/
abbrev bound30p1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제30조제1항. 중소기업 취업자에 대한 소득세 감면 중 ‘60세 이상’. -/
abbrev bound30p1n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제30조제1항. 중소기업 취업자에 대한 소득세 감면 중 ‘1년 이내’. -/
abbrev bound30p1n3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제30조의3제1항. 고용유지중소기업 등에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems30s3p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제30조의5제1항. 창업자금에 대한 증여세 과세특례 중 ‘18세 이상’. -/
abbrev bound30s5p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제30조의5제1항. 창업자금에 대한 증여세 과세특례 중 ‘60세 이상’. -/
abbrev bound30s5p1n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제30조의5제1항. 창업자금에 대한 증여세 과세특례 중 ‘10명 이상’. -/
abbrev bound30s5p1n3 (people : Nat) : Prop :=
  people ≥ 10

/-- 제30조의5제1항. 창업자금에 대한 증여세 과세특례 중 ‘2회 이상’. -/
abbrev bound30s5p1n4 (times : Nat) : Prop :=
  times ≥ 2

/-- 제30조의5제2항. 창업자금에 대한 증여세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s5p2 (item1 item1s2 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4

/-- 제30조의5제2항. 창업자금에 대한 증여세 과세특례 중 ‘2년 이내’. -/
abbrev bound30s5p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조의5제2항제1호의2. 창업자금에 대한 증여세 과세특례 중 ‘100분의 50 미만’. -/
abbrev ratio30s5p2i1s2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제30조의5제6항. 창업자금에 대한 증여세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s5p6 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제30조의5제6항제5호. 창업자금에 대한 증여세 과세특례 중 ‘10년 이내’. -/
abbrev bound30s5p6i5 (years : Nat) : Prop :=
  years ≤ 10

/-- 제30조의5제6항제6호. 창업자금에 대한 증여세 과세특례 중 ‘10년 이내’. -/
abbrev bound30s5p6i6 (years : Nat) : Prop :=
  years ≤ 10

/-- 제30조의5제6항제7호. 창업자금에 대한 증여세 과세특례 중 ‘5년 이내’. -/
abbrev bound30s5p6i7 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조의5제7항. 창업자금에 대한 증여세 과세특례 중 ‘3개월 이내’. -/
abbrev bound30s5p7 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조의6제1항. 가업의 승계에 대한 증여세 과세특례 중 ‘18세 이상’. -/
abbrev bound30s6p1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제30조의6제1항. 가업의 승계에 대한 증여세 과세특례 중 ‘60세 이상’. -/
abbrev bound30s6p1n2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제30조의6제1항. 가업의 승계에 대한 증여세 과세특례 중 ‘10년 이상’. -/
abbrev bound30s6p1n3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제30조의6제1항제1호. 가업의 승계에 대한 증여세 과세특례 중 ‘10년 이상 20년 미만’. -/
abbrev bound30s6p1i1 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 20

/-- 제30조의6제1항제2호. 가업의 승계에 대한 증여세 과세특례 중 ‘20년 이상 30년 미만’. -/
abbrev bound30s6p1i2 (years : Nat) : Prop :=
  years ≥ 20 ∧ years < 30

/-- 제30조의6제1항제3호. 가업의 승계에 대한 증여세 과세특례 중 ‘30년 이상’. -/
abbrev bound30s6p1i3 (years : Nat) : Prop :=
  years ≥ 30

/-- 제30조의6제2항. 가업의 승계에 대한 증여세 과세특례 중 ‘2인 이상’. -/
abbrev bound30s6p2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제30조의6제3항. 가업의 승계에 대한 증여세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s6p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의6제3항. 가업의 승계에 대한 증여세 과세특례 중 ‘5년 이내’. -/
abbrev bound30s6p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조의6제4항. 가업의 승계에 대한 증여세 과세특례 중 ‘10년 이내’. -/
abbrev bound30s6p4 (years : Nat) : Prop :=
  years ≤ 10

/-- 제30조의6제4항. 가업의 승계에 대한 증여세 과세특례 중 ‘5년 이내’. -/
abbrev bound30s6p4n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조의6제8항. 가업의 승계에 대한 증여세 과세특례 중 ‘3개월 이내’. -/
abbrev bound30s6p8 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조의7제1항. 가업승계 시 증여세의 납부유예 중 각 호의 결합(모두). -/
abbrev allItems30s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제30조의7제1항제1호. 가업승계 시 증여세의 납부유예 중 ‘60세 이상’. -/
abbrev bound30s7p1i1 (age : Nat) : Prop :=
  age ≥ 60

/-- 제30조의7제3항. 가업승계 시 증여세의 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s7p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제30조의7제4항. 가업승계 시 증여세의 납부유예 중 ‘3개월 이내’. -/
abbrev bound30s7p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제30조의7제5항. 가업승계 시 증여세의 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s7p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조의7제6항. 가업승계 시 증여세의 납부유예 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s7p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제7항. 중소기업 간의 통합에 대한 양도소득세의 이월과세 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem31p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제31조제7항. 중소기업 간의 통합에 대한 양도소득세의 이월과세 등 중 ‘5년 이내’. -/
abbrev bound31p7 (years : Nat) : Prop :=
  years ≤ 5

/-- 제31조제7항. 중소기업 간의 통합에 대한 양도소득세의 이월과세 등 중 ‘2개월 이내’. -/
abbrev bound31p7n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제31조제7항제2호. 중소기업 간의 통합에 대한 양도소득세의 이월과세 등 중 ‘100분의 50 이상’. -/
abbrev ratio31p7i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제32조제5항. 법인전환에 대한 양도소득세의 이월과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제5항. 법인전환에 대한 양도소득세의 이월과세 중 ‘5년 이내’. -/
abbrev bound32p5 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제5항. 법인전환에 대한 양도소득세의 이월과세 중 ‘2개월 이내’. -/
abbrev bound32p5n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제32조제5항제2호. 법인전환에 대한 양도소득세의 이월과세 중 ‘100분의 50 이상’. -/
abbrev ratio32p5i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제33조제1항. 사업전환 통상변화대응지원기업에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound33p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제3항. 사업전환 통상변화대응지원기업에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound33p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제33조제3항제2호. 사업전환 통상변화대응지원기업에 대한 과세특례 중 ‘2개월 이내’. -/
abbrev bound33p3i2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제33조제4항. 사업전환 통상변화대응지원기업에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem33p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조제4항제1호. 사업전환 통상변화대응지원기업에 대한 과세특례 중 ‘3개월 이내’. -/
abbrev bound33p4i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조제4항제2호. 사업전환 통상변화대응지원기업에 대한 과세특례 중 ‘6개월 이내’. -/
abbrev bound33p4i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제34조제2항. 내국법인의 금융채무 상환을 위한 자산매각에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조제2항제2호. 내국법인의 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound34p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제2항제3호. 내국법인의 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound34p2i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제34조제3항. 내국법인의 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual34p3 (years : Nat) : Prop :=
  years = 1

/-- 제34조의2제1항. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의2제1항제1호. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘3개월 이내’. -/
abbrev bound34s2p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제34조의2제1항제2호. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘3개월 이내’. -/
abbrev bound34s2p1i2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제34조의2제1항제3호. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound34s2p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조의2제1항제3호. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘2년 이내’. -/
abbrev bound34s2p1i3n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제34조의2제2항. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem34s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제34조의2제2항제2호. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound34s2p2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조의2제2항제3호. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound34s2p2i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제34조의2제3항. 내국법인의 피출자법인 금융채무 상환을 위한 자산매각에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual34s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제38조제1항. 주식의 포괄적 교환ㆍ이전에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제38조제1항제1호. 주식의 포괄적 교환ㆍ이전에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound38p1i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제38조제1항제2호. 주식의 포괄적 교환ㆍ이전에 대한 과세특례 중 ‘100분의 80 이상’. -/
abbrev ratio38p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제38조제1항제2호. 주식의 포괄적 교환ㆍ이전에 대한 과세특례 중 ‘100분의 80 이상’. -/
abbrev ratio38p1i2n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제38조제2항. 주식의 포괄적 교환ㆍ이전에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제38조제2항. 주식의 포괄적 교환ㆍ이전에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound38p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제38조제2항. 주식의 포괄적 교환ㆍ이전에 대한 과세특례 중 ‘1개월 이내’. -/
abbrev bound38p2n2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제38조의2제1항. 주식의 현물출자 등에 의한 지주회사의 설립 등에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems38s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제38조의2제2항. 주식의 현물출자 등에 의한 지주회사의 설립 등에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems38s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제38조의2제2항제2호. 주식의 현물출자 등에 의한 지주회사의 설립 등에 대한 과세특례 중 ‘2년 이내’. -/
abbrev bound38s2p2i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제38조의2제3항. 주식의 현물출자 등에 의한 지주회사의 설립 등에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조의2제3항. 주식의 현물출자 등에 의한 지주회사의 설립 등에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound38s2p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제38조의3제1항. 내국법인의 외국자회사 주식 등의 현물출자에 대한 과세특례 중 ‘5년 이상’. -/
abbrev bound38s3p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제38조의3제1항. 내국법인의 외국자회사 주식 등의 현물출자에 대한 과세특례 중 ‘100분의 20 이상’. -/
abbrev ratio38s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제38조의3제2항제2호. 내국법인의 외국자회사 주식 등의 현물출자에 대한 과세특례 중 ‘1개월 이내’. -/
abbrev bound38s3p2i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제38조의4제1항. 내국법인의 현물출자에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems38s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제38조의4제1항. 내국법인의 현물출자에 대한 과세특례 중 ‘5년 이상’. -/
abbrev bound38s4p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제38조의4제1항. 내국법인의 현물출자에 대한 과세특례 중 ‘100분의 20 이상’. -/
abbrev ratio38s4p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 20 * base

/-- 제38조의4제1항제2호. 내국법인의 현물출자에 대한 과세특례 중 ‘100분의 80 이상’. -/
abbrev ratio38s4p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제38조의4제3항. 내국법인의 현물출자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s4p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 채무의 인수ㆍ변제에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제3항. 채무의 인수ㆍ변제에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제3항제1호. 채무의 인수ㆍ변제에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound39p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제3항제2호. 채무의 인수ㆍ변제에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound39p3i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제39조제6항. 채무의 인수ㆍ변제에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual39p6 (years : Nat) : Prop :=
  years = 1

/-- 제40조제1항. 주주등의 자산양도에 관한 법인세 등 과세특례 중 각 호의 결합(모두). -/
abbrev allItems40p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제40조제1항제2호. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘31일 이내’. -/
abbrev bound40p1i2 (days : Nat) : Prop :=
  days ≤ 31

/-- 제40조제1항제2호. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘31일 이내’. -/
abbrev bound40p1i2n2 (days : Nat) : Prop :=
  days ≤ 31

/-- 제40조제4항. 주주등의 자산양도에 관한 법인세 등 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem40p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제40조제4항제2호. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘3년 이내’. -/
abbrev bound40p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조제4항제3호. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘3년 이내’. -/
abbrev bound40p4i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제40조제7항. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘매년’의 주기. -/
abbrev annual40p7 (years : Nat) : Prop :=
  years = 1

/-- 제43조제1항. 구조조정대상 부동산 취득자에 대한 양도소득세의 감면 등 중 ‘5년 이내’. -/
abbrev bound43p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제44조제1항. 재무구조개선계획 등에 따른 기업의 채무면제익에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem44p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제46조제1항. 기업 간 주식등의 교환에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제3항. 기업 간 주식등의 교환에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem46p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조제3항제1호. 기업 간 주식등의 교환에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound46p3i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제46조제3항제2호. 기업 간 주식등의 교환에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound46p3i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제46조제5항. 기업 간 주식등의 교환에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual46p5 (years : Nat) : Prop :=
  years = 1

/-- 제46조의2제1항. 벤처기업의 전략적 제휴를 위한 주식교환 등에 대한 과세특례 중 ‘100분의 10 이상’. -/
abbrev ratio46s2p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제46조의2제1항제3호. 벤처기업의 전략적 제휴를 위한 주식교환 등에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound46s2p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조의3제1항. 물류기업의 전략적 제휴를 위한 주식교환 등에 대한 과세특례 중 ‘100분의 10 이상’. -/
abbrev ratio46s3p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제46조의3제1항제3호. 물류기업의 전략적 제휴를 위한 주식교환 등에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound46s3p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조의4제1항. 자가물류시설의 양도차익에 대한 법인세 과세특례 중 ‘1년 이상’. -/
abbrev bound46s4p1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조의4제2항. 자가물류시설의 양도차익에 대한 법인세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem46s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제46조의4제2항. 자가물류시설의 양도차익에 대한 법인세 과세특례 중 ‘3년 이내’. -/
abbrev bound46s4p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제46조의4제2항제1호. 자가물류시설의 양도차익에 대한 법인세 과세특례 중 ‘100분의 70 이상’. -/
abbrev ratio46s4p2i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 70 * base

/-- 제46조의5. 물류사업 분할에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems46s5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제46조의5제1호. 물류사업 분할에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound46s5i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조의6. 물류법인의 합병 시 이월결손금의 승계에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems46s6 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제46조의6제3호. 물류법인의 합병 시 이월결손금의 승계에 대한 과세특례 중 ‘100분의 3 이상’. -/
abbrev ratio46s6i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 3 * base

/-- 제46조의7제1항. 전략적 제휴를 위한 비상장 주식교환등에 대한 과세특례 중 ‘100분의 10이상’. -/
abbrev ratio46s7p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제46조의7제1항. 전략적 제휴를 위한 비상장 주식교환등에 대한 과세특례 중 ‘100분의 10 이상’. -/
abbrev ratio46s7p1n2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제46조의7제1항제3호. 전략적 제휴를 위한 비상장 주식교환등에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound46s7p1i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제46조의8제1항. 주식매각 후 벤처기업등 재투자에 대한 과세특례 중 ‘7년 이내’. -/
abbrev bound46s8p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제46조의8제1항. 주식매각 후 벤처기업등 재투자에 대한 과세특례 중 ‘100분의 50 이상’. -/
abbrev ratio46s8p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제46조의8제1항제3호. 주식매각 후 벤처기업등 재투자에 대한 과세특례 중 ‘3년 이상’. -/
abbrev bound46s8p1i3 (years : Nat) : Prop :=
  years ≥ 3

/-- 제47조의3. 벤처기업의 합병 시 이월결손금의 승계에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound47s3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제47조의4제1항. 합병에 따른 중복자산의 양도에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound47s4p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제47조의4제2항. 합병에 따른 중복자산의 양도에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound47s4p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제48조제5항. 구조개선적립금에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem48p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조의2제4항. 자기관리 부동산투자회사 등에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound55s2p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제55조의2제5항. 자기관리 부동산투자회사 등에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem55s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 고향사랑 기부금에 대한 세액공제 등 중 ‘10만원 이하’(원 단위). -/
abbrev amount58p1 (won : Nat) : Prop :=
  won ≤ 100000

/-- 제58조제1항제2호. 고향사랑 기부금에 대한 세액공제 등 중 ‘20만원 이하’(원 단위). -/
abbrev amount58p1i2 (won : Nat) : Prop :=
  won ≤ 200000

/-- 제58조제1항제3호. 고향사랑 기부금에 대한 세액공제 등 중 ‘2천만원 이하’(원 단위). -/
abbrev amount58p1i3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제60조제2항. 공장의 대도시 밖 이전에 대한 법인세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem60p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제61조제5항. 법인 본사를 수도권과밀억제권역 밖으로 이전하는 데 따른 양도차익에 대한 법인세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem61p5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조제4항. 공공기관이 혁신도시 등으로 이전하는 경우 법인세 등 감면 중 ‘2년 이내’. -/
abbrev bound62p4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제62조제4항. 공공기관이 혁신도시 등으로 이전하는 경우 법인세 등 감면 중 ‘2년 이내’. -/
abbrev bound62p4n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제62조제7항. 공공기관이 혁신도시 등으로 이전하는 경우 법인세 등 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem62p7 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제62조제7항제1호. 공공기관이 혁신도시 등으로 이전하는 경우 법인세 등 감면 중 ‘3년 이내’. -/
abbrev bound62p7i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조제2항. 수도권 밖으로 공장을 이전하는 기업에 대한 세액감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제63조제2항제1호. 수도권 밖으로 공장을 이전하는 기업에 대한 세액감면 등 중 ‘3년 이내’. -/
abbrev bound63p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조의2제2항. 수도권 밖으로 본사를 이전하는 법인에 대한 세액감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem63s2p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제63조의2제2항제1호. 수도권 밖으로 본사를 이전하는 법인에 대한 세액감면 등 중 ‘3년 이내’. -/
abbrev bound63s2p2i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제63조의2제5항. 수도권 밖으로 본사를 이전하는 법인에 대한 세액감면 등 중 ‘2년 이상’. -/
abbrev bound63s2p5 (years : Nat) : Prop :=
  years ≥ 2

/-- 제64조제1항. 농공단지 입주기업 등에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제64조제2항. 농공단지 입주기업 등에 대한 세액감면 중 ‘5년 이내’. -/
abbrev bound64p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제64조제7항. 농공단지 입주기업 등에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem64p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제7항. 영농조합법인 등에 대한 법인세의 면제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem66p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제66조제9항. 영농조합법인 등에 대한 법인세의 면제 등 중 ‘3년 이내’. -/
abbrev bound66p9 (years : Nat) : Prop :=
  years ≤ 3

/-- 제66조제9항. 영농조합법인 등에 대한 법인세의 면제 등 중 ‘2개월 이내’. -/
abbrev bound66p9n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제66조제9항. 영농조합법인 등에 대한 법인세의 면제 등 중 ‘100분의 50 이상’. -/
abbrev ratio66p9 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제66조제10항. 영농조합법인 등에 대한 법인세의 면제 등 중 ‘100분의 50 이상’. -/
abbrev ratio66p10 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제67조제5항. 영어조합법인 등에 대한 법인세의 면제 등 중 ‘3년 이내’. -/
abbrev bound67p5 (years : Nat) : Prop :=
  years ≤ 3

/-- 제68조제1항. 농업회사법인에 대한 법인세의 면제 등 중 ‘4년 이내’. -/
abbrev bound68p1 (years : Nat) : Prop :=
  years ≤ 4

/-- 제69조제1항. 자경농지에 대한 양도소득세의 감면 중 ‘8년 이상’. -/
abbrev bound69p1 (years : Nat) : Prop :=
  years ≥ 8

/-- 제69조제1항. 자경농지에 대한 양도소득세의 감면 중 ‘3년 이상’. -/
abbrev bound69p1n2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제69조제2항. 자경농지에 대한 양도소득세의 감면 중 ‘3년 이내’. -/
abbrev bound69p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제69조의2제1항. 축사용지에 대한 양도소득세의 감면 중 ‘8년 이상’. -/
abbrev bound69s2p1 (years : Nat) : Prop :=
  years ≥ 8

/-- 제69조의2제2항. 축사용지에 대한 양도소득세의 감면 중 ‘5년 이내’. -/
abbrev bound69s2p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제69조의3제1항. 어업용 토지등에 대한 양도소득세의 감면 중 ‘8년 이상’. -/
abbrev bound69s3p1 (years : Nat) : Prop :=
  years ≥ 8

/-- 제69조의4제1항. 자경산지에 대한 양도소득세의 감면 중 ‘10년 이상’. -/
abbrev bound69s4p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제69조의4제1항. 자경산지에 대한 양도소득세의 감면 중 ‘10년 이상 20년 미만’. -/
abbrev bound69s4p1n2 (years : Nat) : Prop :=
  years ≥ 10 ∧ years < 20

/-- 제69조의4제1항. 자경산지에 대한 양도소득세의 감면 중 ‘20년 이상 30년 미만’. -/
abbrev bound69s4p1n3 (years : Nat) : Prop :=
  years ≥ 20 ∧ years < 30

/-- 제69조의4제1항. 자경산지에 대한 양도소득세의 감면 중 ‘30년 이상 40년 미만’. -/
abbrev bound69s4p1n4 (years : Nat) : Prop :=
  years ≥ 30 ∧ years < 40

/-- 제69조의4제1항. 자경산지에 대한 양도소득세의 감면 중 ‘40년 이상 50년 미만’. -/
abbrev bound69s4p1n5 (years : Nat) : Prop :=
  years ≥ 40 ∧ years < 50

/-- 제69조의4제1항. 자경산지에 대한 양도소득세의 감면 중 ‘50년 이상’. -/
abbrev bound69s4p1n6 (years : Nat) : Prop :=
  years ≥ 50

/-- 제70조제4항. 농지대토에 대한 양도소득세 감면 중 ‘2개월 이내’. -/
abbrev bound70p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제70조의2제5항. 경영회생 지원을 위한 농지 매매 등에 대한 양도소득세 과세특례 중 각 호의 결합(모두). -/
abbrev allItems70s2p5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제71조제1항. 영농자녀등이 증여받는 농지 등에 대한 증여세의 감면 중 각 호의 결합(모두). -/
abbrev allItems71p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제71조제2항. 영농자녀등이 증여받는 농지 등에 대한 증여세의 감면 중 ‘5년 이내’. -/
abbrev bound71p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제71조제4항. 영농자녀등이 증여받는 농지 등에 대한 증여세의 감면 중 ‘3개월 이내’. -/
abbrev bound71p4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제71조제7항. 영농자녀등이 증여받는 농지 등에 대한 증여세의 감면 중 ‘10년 이내’. -/
abbrev bound71p7 (years : Nat) : Prop :=
  years ≤ 10

/-- 제72조제1항. 조합법인 등에 대한 법인세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem72p1 (item1 item2 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제74조제1항. 고유목적사업준비금의 손금산입특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem74p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9

/-- 제74조제1항제8호. 고유목적사업준비금의 손금산입특례 중 ‘100분의 80 이상’. -/
abbrev ratio74p1i8 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 80 * base

/-- 제75조제4항. 기부장려금 중 ‘4개월 이내’. -/
abbrev bound75p4 (months : Nat) : Prop :=
  months ≤ 4

/-- 제75조제8항. 기부장려금 중 각 호의 결합(어느 하나). -/
abbrev anyItem75p8 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제77조제1항. 공익사업용 토지 등에 대한 양도소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제77조제1항. 공익사업용 토지 등에 대한 양도소득세의 감면 중 ‘3년 이상’. -/
abbrev bound77p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제77조제1항. 공익사업용 토지 등에 대한 양도소득세의 감면 중 ‘5년 이상’. -/
abbrev bound77p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제77조제2항. 공익사업용 토지 등에 대한 양도소득세의 감면 중 ‘2년 이상’. -/
abbrev bound77p2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제77조제2항. 공익사업용 토지 등에 대한 양도소득세의 감면 중 ‘5년 이내’. -/
abbrev bound77p2n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제77조제3항. 공익사업용 토지 등에 대한 양도소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem77p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제3항제1호. 공익사업용 토지 등에 대한 양도소득세의 감면 중 ‘3년 이내’. -/
abbrev bound77p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제77조제4항. 공익사업용 토지 등에 대한 양도소득세의 감면 중 ‘5년 이상’. -/
abbrev bound77p4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제77조제4항. 공익사업용 토지 등에 대한 양도소득세의 감면 중 ‘5년 이상’. -/
abbrev bound77p4n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제77조의2제3항. 대토보상에 대한 양도소득세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem77s2p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제83조제1항. 박물관 등의 이전에 대한 양도소득세의 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem83p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제83조제1항. 박물관 등의 이전에 대한 양도소득세의 과세특례 중 ‘3년 이상’. -/
abbrev bound83p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제83조제2항. 박물관 등의 이전에 대한 양도소득세의 과세특례 중 ‘3년 이내’. -/
abbrev bound83p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조의2제2항. 행정중심복합도시ㆍ혁신도시 개발예정지구 내 공장의 지방 이전에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound85s2p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조의2제4항. 행정중심복합도시ㆍ혁신도시 개발예정지구 내 공장의 지방 이전에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조의2제4항제1호. 행정중심복합도시ㆍ혁신도시 개발예정지구 내 공장의 지방 이전에 대한 과세특례 중 ‘3개월 이내’. -/
abbrev bound85s2p4i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제85조의2제4항제2호. 행정중심복합도시ㆍ혁신도시 개발예정지구 내 공장의 지방 이전에 대한 과세특례 중 ‘6개월 이내’. -/
abbrev bound85s2p4i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제85조의3제1항. 기업도시개발사업구역 등 안에 소재하는 토지의 현물출자 등에 대한 법인세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조의5제1항. 어린이집용 토지 등의 양도차익에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound85s5p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제85조의5제2항. 어린이집용 토지 등의 양도차익에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound85s5p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조의5제3항. 어린이집용 토지 등의 양도차익에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s5p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조의5제3항제1호. 어린이집용 토지 등의 양도차익에 대한 과세특례 중 ‘3개월 이내’. -/
abbrev bound85s5p3i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제85조의5제3항제2호. 어린이집용 토지 등의 양도차익에 대한 과세특례 중 ‘6개월 이내’. -/
abbrev bound85s5p3i2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제85조의6제1항. 사회적기업 및 장애인 표준사업장에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound85s6p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제85조의6제1항. 사회적기업 및 장애인 표준사업장에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound85s6p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제85조의6제2항. 사회적기업 및 장애인 표준사업장에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound85s6p2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제85조의6제2항. 사회적기업 및 장애인 표준사업장에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound85s6p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제85조의6제2항. 사회적기업 및 장애인 표준사업장에 대한 법인세 등의 감면 중 ‘5년 이내’. -/
abbrev bound85s6p2n3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제85조의6제4항. 사회적기업 및 장애인 표준사업장에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s6p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제85조의6제5항. 사회적기업 및 장애인 표준사업장에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem85s6p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조의7제1항. 공익사업을 위한 수용등에 따른 공장 이전에 대한 과세특례 중 ‘2년 이상’. -/
abbrev bound85s7p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제85조의7제1항. 공익사업을 위한 수용등에 따른 공장 이전에 대한 과세특례 중 ‘2년 미만’. -/
abbrev bound85s7p1n2 (years : Nat) : Prop :=
  years < 2

/-- 제85조의7제1항. 공익사업을 위한 수용등에 따른 공장 이전에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound85s7p1n3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제85조의7제1항. 공익사업을 위한 수용등에 따른 공장 이전에 대한 과세특례 중 ‘5년 이상’. -/
abbrev bound85s7p1n4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제85조의7제2항. 공익사업을 위한 수용등에 따른 공장 이전에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound85s7p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조의8제1항. 중소기업의 공장이전에 대한 과세특례 중 ‘2년 이상’. -/
abbrev bound85s8p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제85조의8제1항. 중소기업의 공장이전에 대한 과세특례 중 ‘2년 이상’. -/
abbrev bound85s8p1n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제85조의8제2항. 중소기업의 공장이전에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound85s8p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조의9제1항. 공익사업을 위한 수용 등에 따른 물류시설 이전에 대한 과세특례 중 ‘5년 이상’. -/
abbrev bound85s9p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제85조의9제2항. 공익사업을 위한 수용 등에 따른 물류시설 이전에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound85s9p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조의10제1항. 국가에 양도하는 산지에 대한 양도소득세의 감면 중 ‘2년 이상’. -/
abbrev bound85s10p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제86조의3제1항. 소기업ㆍ소상공인 공제부금에 대한 소득공제 등 중 ‘8천만원 이하’(원 단위). -/
abbrev amount86s3p1 (won : Nat) : Prop :=
  won ≤ 80000000

/-- 제86조의3제1항제1호. 소기업ㆍ소상공인 공제부금에 대한 소득공제 등 중 ‘4천만원 이하’(원 단위). -/
abbrev amount86s3p1i1 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제86조의3제1항제2호. 소기업ㆍ소상공인 공제부금에 대한 소득공제 등 중 ‘4천만원 초과’(원 단위). -/
abbrev amount86s3p1i2 (won : Nat) : Prop :=
  won > 40000000

/-- 제86조의3제1항제2호. 소기업ㆍ소상공인 공제부금에 대한 소득공제 등 중 ‘6천만원 이하’(원 단위). -/
abbrev amount86s3p1i2n2 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제86조의3제1항제3호. 소기업ㆍ소상공인 공제부금에 대한 소득공제 등 중 ‘6천만원 초과’(원 단위). -/
abbrev amount86s3p1i3 (won : Nat) : Prop :=
  won > 60000000

/-- 제86조의3제1항제3호. 소기업ㆍ소상공인 공제부금에 대한 소득공제 등 중 ‘1억원 이하’(원 단위). -/
abbrev amount86s3p1i3n2 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제86조의3제1항제4호. 소기업ㆍ소상공인 공제부금에 대한 소득공제 등 중 ‘1억원 초과’(원 단위). -/
abbrev amount86s3p1i4 (won : Nat) : Prop :=
  won > 100000000

/-- 제86조의4. 연금계좌세액공제 등 중 ‘50세 이상’. -/
abbrev bound86s4 (age : Nat) : Prop :=
  age ≥ 50

/-- 제86조의4. 연금계좌세액공제 등 중 ‘600만원 이내’(원 단위). -/
abbrev amount86s4 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제86조의4. 연금계좌세액공제 등 중 ‘1억원 초과’(원 단위). -/
abbrev amount86s4n2 (won : Nat) : Prop :=
  won > 100000000

/-- 제86조의4. 연금계좌세액공제 등 중 ‘300만원 이내’(원 단위). -/
abbrev amount86s4n3 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제87조제1항. 주택청약종합저축 등에 대한 소득공제 등 중 각 호의 결합(모두). -/
abbrev allItems87p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제87조제1항제1호. 주택청약종합저축 등에 대한 소득공제 등 중 ‘18세 이상’. -/
abbrev bound87p1i1 (age : Nat) : Prop :=
  age ≥ 18

/-- 제87조제2항. 주택청약종합저축 등에 대한 소득공제 등 중 ‘7천만원 이하’(원 단위). -/
abbrev amount87p2 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제87조제3항. 주택청약종합저축 등에 대한 소득공제 등 중 각 호의 결합(모두). -/
abbrev allItems87p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제87조제3항제2호. 주택청약종합저축 등에 대한 소득공제 등 중 ‘2년 이상’. -/
abbrev bound87p3i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제87조제4항제2호. 주택청약종합저축 등에 대한 소득공제 등 중 ‘2년 이내’. -/
abbrev bound87p4i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제87조제7항. 주택청약종합저축 등에 대한 소득공제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제87조제7항제1호. 주택청약종합저축 등에 대한 소득공제 등 중 ‘5년 이내’. -/
abbrev bound87p7i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제87조제9항제2호. 주택청약종합저축 등에 대한 소득공제 등 중 ‘3억원 이하’(원 단위). -/
abbrev amount87p9i2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제87조제9항제2호. 주택청약종합저축 등에 대한 소득공제 등 중 ‘3억원 이하’(원 단위). -/
abbrev amount87p9i2n2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제87조의2. 농어가목돈마련저축에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem87s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제87조의5제2항. 선박투자회사의 주주에 대한 과세특례 중 ‘5천만원 이하’(원 단위). -/
abbrev amount87s5p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제87조의5제2항. 선박투자회사의 주주에 대한 과세특례 중 ‘2억원 이하’(원 단위). -/
abbrev amount87s5p2n2 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제87조의6제1항. 부동산집합투자기구등 집합투자증권의 배당소득에 대한 과세특례 중 ‘2억원 이하’(원 단위). -/
abbrev amount87s6p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제87조의6제1항. 부동산집합투자기구등 집합투자증권의 배당소득에 대한 과세특례 중 ‘5천만원 이하’(원 단위). -/
abbrev amount87s6p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제87조의6제1항. 부동산집합투자기구등 집합투자증권의 배당소득에 대한 과세특례 중 ‘100분의 50 이상’. -/
abbrev ratio87s6p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제87조의7제1항. 공모부동산집합투자기구의 집합투자증권의 배당소득에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound87s7p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제88조의2제1항. 비과세종합저축에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem88s2p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제88조의4제9항. 우리사주조합원 등에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound88s4p9 (years : Nat) : Prop :=
  years ≤ 1

/-- 제88조의4제10항. 우리사주조합원 등에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound88s4p10 (years : Nat) : Prop :=
  years ≥ 1

/-- 제88조의4제14항제1호. 우리사주조합원 등에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound88s4p14i1 (years : Nat) : Prop :=
  years ≥ 1

/-- 제88조의4제14항제2호. 우리사주조합원 등에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound88s4p14i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제88조의5제1항. 조합 등 출자금 등에 대한 과세특례 중 ‘2천만원 이하’(원 단위). -/
abbrev amount88s5p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제89조제1항. 세금우대종합저축에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems89p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제89조제1항제2호. 세금우대종합저축에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound89p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제89조제7항. 세금우대종합저축에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound89p7 (years : Nat) : Prop :=
  years ≤ 1

/-- 제89조의2제1항. 세금우대저축자료의 제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem89s2p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제89조의3제1항. 조합등예탁금에 대한 저율과세 등 중 ‘19세 이상’. -/
abbrev bound89s3p1 (age : Nat) : Prop :=
  age ≥ 19

/-- 제89조의3제1항. 조합등예탁금에 대한 저율과세 등 중 ‘3천만원 이하’(원 단위). -/
abbrev amount89s3p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제90조의2제1항. 세금우대자료 미제출 가산세 중 ‘15일 이내’. -/
abbrev bound90s2p1 (days : Nat) : Prop :=
  days ≤ 15

/-- 제91조의6제1항. 해외자원개발투자회사 등의 주식의 배당소득에 대한 과세특례 중 ‘2억원 이하’(원 단위). -/
abbrev amount91s6p1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제91조의6제1항. 해외자원개발투자회사 등의 주식의 배당소득에 대한 과세특례 중 ‘5천만원 이하’(원 단위). -/
abbrev amount91s6p1n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제91조의12제2항. 재외동포전용 투자신탁등에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound91s12p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제91조의14제1항. 재형저축에 대한 비과세 중 각 호의 결합(모두). -/
abbrev allItems91s14p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제91조의14제1항제4호. 재형저축에 대한 비과세 중 ‘300만원 이내’(원 단위). -/
abbrev amount91s14p1i4 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제91조의14제2항. 재형저축에 대한 비과세 중 ‘3년 이내’. -/
abbrev bound91s14p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제91조의15제3항. 고위험고수익채권투자신탁에 대한 과세특례 중 ‘1년 이상’. -/
abbrev bound91s15p3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제91조의15제4항. 고위험고수익채권투자신탁에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound91s15p4 (years : Nat) : Prop :=
  years ≤ 1

/-- 제91조의16제1항. 장기집합투자증권저축에 대한 소득공제 중 각 호의 결합(모두). -/
abbrev allItems91s16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제91조의16제1항제1호. 장기집합투자증권저축에 대한 소득공제 중 ‘5천만원 이하’(원 단위). -/
abbrev amount91s16p1i1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제91조의16제1항제2호. 장기집합투자증권저축에 대한 소득공제 중 ‘100분의 40 이상’. -/
abbrev ratio91s16p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제91조의16제1항제3호. 장기집합투자증권저축에 대한 소득공제 중 ‘10년 이상’. -/
abbrev bound91s16p1i3 (years : Nat) : Prop :=
  years ≥ 10

/-- 제91조의16제1항제3호. 장기집합투자증권저축에 대한 소득공제 중 ‘10년 미만’. -/
abbrev bound91s16p1i3n2 (years : Nat) : Prop :=
  years < 10

/-- 제91조의16제1항제4호. 장기집합투자증권저축에 대한 소득공제 중 ‘600만원 이내’(원 단위). -/
abbrev amount91s16p1i4 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제91조의16제2항. 장기집합투자증권저축에 대한 소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s16p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조의16제4항. 장기집합투자증권저축에 대한 소득공제 중 ‘10년 미만’. -/
abbrev bound91s16p4 (years : Nat) : Prop :=
  years < 10

/-- 제91조의16제5항. 장기집합투자증권저축에 대한 소득공제 중 ‘5년 미만’. -/
abbrev bound91s16p5 (years : Nat) : Prop :=
  years < 5

/-- 제91조의17제1항. 해외주식투자전용집합투자기구에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems91s17p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제91조의17제1항. 해외주식투자전용집합투자기구에 대한 과세특례 중 ‘100분의 60 이상’. -/
abbrev ratio91s17p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 60 * base

/-- 제91조의18제1항. 개인종합자산관리계좌에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s18p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조의18제1항제1호. 개인종합자산관리계좌에 대한 과세특례 중 ‘19세 이상’. -/
abbrev bound91s18p1i1 (age : Nat) : Prop :=
  age ≥ 19

/-- 제91조의18제1항제2호. 개인종합자산관리계좌에 대한 과세특례 중 ‘15세 이상’. -/
abbrev bound91s18p1i2 (age : Nat) : Prop :=
  age ≥ 15

/-- 제91조의18제3항. 개인종합자산관리계좌에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems91s18p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제91조의18제3항제4호. 개인종합자산관리계좌에 대한 과세특례 중 ‘3년 이상’. -/
abbrev bound91s18p3i4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제91조의18제3항제5호. 개인종합자산관리계좌에 대한 과세특례 중 ‘4년이상’. -/
abbrev bound91s18p3i5 (years : Nat) : Prop :=
  years ≥ 4

/-- 제91조의20제2항. 청년형 장기집합투자증권저축에 대한 소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s20p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제91조의20제5항. 청년형 장기집합투자증권저축에 대한 소득공제 중 ‘3년 미만’. -/
abbrev bound91s20p5 (years : Nat) : Prop :=
  years < 3

/-- 제91조의21제1항. 청년희망적금에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s21p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조의21제2항. 청년희망적금에 대한 비과세 중 각 호의 결합(모두). -/
abbrev allItems91s21p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제91조의22제1항. 청년도약계좌에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제91조의22제2항. 청년도약계좌에 대한 비과세 중 각 호의 결합(모두). -/
abbrev allItems91s22p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제91조의22제2항제3호. 청년도약계좌에 대한 비과세 중 ‘840만원 이하’(원 단위). -/
abbrev amount91s22p2i3 (won : Nat) : Prop :=
  won ≤ 8400000

/-- 제91조의22제5항. 청년도약계좌에 대한 비과세 중 각 호의 결합(모두). -/
abbrev allItems91s22p5 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제91조의22제5항제2호. 청년도약계좌에 대한 비과세 중 ‘30일 이내’. -/
abbrev bound91s22p5i2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제91조의22제5항제2호. 청년도약계좌에 대한 비과세 중 ‘100분의 60 이상’. -/
abbrev ratio91s22p5i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 60 * base

/-- 제91조의23제1항. 개인투자용국채에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems91s23p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제91조의25제1항. 청년미래적금에 대한 비과세 중 각 호의 결합(어느 하나). -/
abbrev anyItem91s25p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제91조의25제2항. 청년미래적금에 대한 비과세 중 각 호의 결합(모두). -/
abbrev allItems91s25p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제91조의25제2항제2호. 청년미래적금에 대한 비과세 중 ‘600만원 이하’(원 단위). -/
abbrev amount91s25p2i2 (won : Nat) : Prop :=
  won ≤ 6000000

/-- 제91조의26제1항. 국내시장복귀계좌를 통한 투자에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems91s26p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제91조의26제1항제2호. 국내시장복귀계좌를 통한 투자에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound91s26p1i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제91조의26제3항. 국내시장복귀계좌를 통한 투자에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems91s26p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제91조의26제4항. 국내시장복귀계좌를 통한 투자에 대한 과세특례 중 ‘2개월 이내’. -/
abbrev bound91s26p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제91조의28제1항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘3년 이상’. -/
abbrev bound91s28p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제91조의28제1항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound91s28p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제91조의28제2항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘3년 이상’. -/
abbrev bound91s28p2 (years : Nat) : Prop :=
  years ≥ 3

/-- 제91조의28제2항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘3천만원 이하’(원 단위). -/
abbrev amount91s28p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제91조의28제2항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘5천만원 이하’(원 단위). -/
abbrev amount91s28p2n2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제91조의28제2항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘5천만원 초과’(원 단위). -/
abbrev amount91s28p2n3 (won : Nat) : Prop :=
  won > 50000000

/-- 제91조의28제2항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘7천만원 이하’(원 단위). -/
abbrev amount91s28p2n4 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제91조의28제2항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘7천만원 초과’(원 단위). -/
abbrev amount91s28p2n5 (won : Nat) : Prop :=
  won > 70000000

/-- 제91조의28제3항. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems91s28p3 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제91조의28제3항제1호. 국민참여형 국민성장집합투자증권저축에 대한 과세특례 중 ‘2억원 이하’(원 단위). -/
abbrev amount91s28p3i1 (won : Nat) : Prop :=
  won ≤ 200000000

/-- 제95조의2제1항. 월세액에 대한 세액공제 중 ‘8천만원 이하’(원 단위). -/
abbrev amount95s2p1 (won : Nat) : Prop :=
  won ≤ 80000000

/-- 제95조의2제2항. 월세액에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems95s2p2 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제96조의2제1항. 상가건물 장기 임대사업자에 대한 세액감면 중 각 호의 결합(모두). -/
abbrev allItems96s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제96조의2제1항. 상가건물 장기 임대사업자에 대한 세액감면 중 ‘1년 미만’. -/
abbrev bound96s2p1 (years : Nat) : Prop :=
  years < 1

/-- 제97조제1항. 장기임대주택에 대한 양도소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem97p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조제1항. 장기임대주택에 대한 양도소득세의 감면 중 ‘2배 이내’. -/
abbrev bound97p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제97조제1항. 장기임대주택에 대한 양도소득세의 감면 중 ‘5년 이상’. -/
abbrev bound97p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제97조제1항. 장기임대주택에 대한 양도소득세의 감면 중 ‘5년 이상’. -/
abbrev bound97p1n3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제97조제1항. 장기임대주택에 대한 양도소득세의 감면 중 ‘5년 이상’. -/
abbrev bound97p1n4 (years : Nat) : Prop :=
  years ≥ 5

/-- 제97조제1항. 장기임대주택에 대한 양도소득세의 감면 중 ‘10년 이상’. -/
abbrev bound97p1n5 (years : Nat) : Prop :=
  years ≥ 10

/-- 제97조의2제1항. 신축임대주택에 대한 양도소득세의 감면 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem97s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조의2제1항. 신축임대주택에 대한 양도소득세의 감면 특례 중 ‘2배 이내’. -/
abbrev bound97s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제97조의2제1항. 신축임대주택에 대한 양도소득세의 감면 특례 중 ‘5년 이상’. -/
abbrev bound97s2p1n2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제97조의3제1항. 장기일반민간임대주택 등에 대한 양도소득세의 과세특례 중 각 호의 결합(모두). -/
abbrev allItems97s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제97조의4제1항. 장기임대주택에 대한 양도소득세의 과세특례 중 ‘6년 이상’. -/
abbrev bound97s4p1 (years : Nat) : Prop :=
  years ≥ 6

/-- 제97조의4제1항. 장기임대주택에 대한 양도소득세의 과세특례 중 ‘6년 이상 7년 미만’. -/
abbrev bound97s4p1n2 (years : Nat) : Prop :=
  years ≥ 6 ∧ years < 7

/-- 제97조의4제1항. 장기임대주택에 대한 양도소득세의 과세특례 중 ‘7년 이상 8년 미만’. -/
abbrev bound97s4p1n3 (years : Nat) : Prop :=
  years ≥ 7 ∧ years < 8

/-- 제97조의4제1항. 장기임대주택에 대한 양도소득세의 과세특례 중 ‘8년 이상 9년 미만’. -/
abbrev bound97s4p1n4 (years : Nat) : Prop :=
  years ≥ 8 ∧ years < 9

/-- 제97조의4제1항. 장기임대주택에 대한 양도소득세의 과세특례 중 ‘9년 이상 10년 미만’. -/
abbrev bound97s4p1n5 (years : Nat) : Prop :=
  years ≥ 9 ∧ years < 10

/-- 제97조의4제1항. 장기임대주택에 대한 양도소득세의 과세특례 중 ‘10년 이상’. -/
abbrev bound97s4p1n6 (years : Nat) : Prop :=
  years ≥ 10

/-- 제97조의5제1항. 장기일반민간임대주택등에 대한 양도소득세 감면 중 각 호의 결합(모두). -/
abbrev allItems97s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제97조의5제1항제1호. 장기일반민간임대주택등에 대한 양도소득세 감면 중 ‘3개월 이내’. -/
abbrev bound97s5p1i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제97조의5제1항제2호. 장기일반민간임대주택등에 대한 양도소득세 감면 중 ‘10년 이상’. -/
abbrev bound97s5p1i2 (years : Nat) : Prop :=
  years ≥ 10

/-- 제97조의6제1항. 임대주택 부동산투자회사의 현물출자자에 대한 과세특례 등 중 각 호의 결합(모두). -/
abbrev allItems97s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제97조의6제1항제1호. 임대주택 부동산투자회사의 현물출자자에 대한 과세특례 등 중 ‘1년 이내’. -/
abbrev bound97s6p1i1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제97조의6제2항. 임대주택 부동산투자회사의 현물출자자에 대한 과세특례 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem97s6p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제97조의6제2항. 임대주택 부동산투자회사의 현물출자자에 대한 과세특례 등 중 ‘2개월 이내’. -/
abbrev bound97s6p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제97조의6제2항. 임대주택 부동산투자회사의 현물출자자에 대한 과세특례 등 중 ‘3개월 이내’. -/
abbrev bound97s6p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제97조의6제2항. 임대주택 부동산투자회사의 현물출자자에 대한 과세특례 등 중 ‘6개월 이내’. -/
abbrev bound97s6p2n3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제97조의7제3항제1호. 임대사업자에게 양도한 토지에 대한 과세특례 중 ‘100분의 50 이상’. -/
abbrev ratio97s7p3i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제97조의7제3항제2호. 임대사업자에게 양도한 토지에 대한 과세특례 중 ‘100분의 50 이상’. -/
abbrev ratio97s7p3i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제97조의8제1항. 공모부동산투자회사의 현물출자자에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound97s8p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제97조의8제2항. 공모부동산투자회사의 현물출자자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem97s8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제97조의9제1항. 프로젝트 부동산투자회사의 현물출자자에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound97s9p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제97조의9제2항. 프로젝트 부동산투자회사의 현물출자자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem97s9p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제97조의9제2항. 프로젝트 부동산투자회사의 현물출자자에 대한 과세특례 중 ‘2개월 이내’. -/
abbrev bound97s9p2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제97조의9제2항. 프로젝트 부동산투자회사의 현물출자자에 대한 과세특례 중 ‘3개월 이내’. -/
abbrev bound97s9p2n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제97조의9제2항. 프로젝트 부동산투자회사의 현물출자자에 대한 과세특례 중 ‘6개월 이내’. -/
abbrev bound97s9p2n3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제97조의9제2항제3호. 프로젝트 부동산투자회사의 현물출자자에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound97s9p2i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제97조의9제2항제3호. 프로젝트 부동산투자회사의 현물출자자에 대한 과세특례 중 ‘100분의 30 이상’. -/
abbrev ratio97s9p2i3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제97조의9제3항. 프로젝트 부동산투자회사의 현물출자자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem97s9p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제97조의10제3항. 공공매입임대주택 건설을 목적으로 양도한 토지에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound97s10p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제98조제1항. 미분양주택에 대한 과세특례 중 ‘5년 이상’. -/
abbrev bound98p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제98조제3항. 미분양주택에 대한 과세특례 중 ‘5년 이상’. -/
abbrev bound98p3 (years : Nat) : Prop :=
  years ≥ 5

/-- 제98조의3제1항. 미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound98s3p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조의5제1항. 수도권 밖의 지역에 있는 미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound98s5p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조의5제1항제1호. 수도권 밖의 지역에 있는 미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘100분의 10 이하’. -/
abbrev ratio98s5p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 10 * base

/-- 제98조의5제1항제2호. 수도권 밖의 지역에 있는 미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘100분의 20 이하’. -/
abbrev ratio98s5p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≤ 20 * base

/-- 제98조의6제1항. 준공후미분양주택의 취득자에 대한 양도소득세의 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem98s6p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제98조의6제1항. 준공후미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound98s6p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조의6제1항제1호. 준공후미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘2년 이상’. -/
abbrev bound98s6p1i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제98조의6제1항제2호. 준공후미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘5년 이상’. -/
abbrev bound98s6p1i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제98조의7제1항. 미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound98s7p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제98조의7제1항. 미분양주택의 취득자에 대한 양도소득세의 과세특례 중 ‘9억원 이하’(원 단위). -/
abbrev amount98s7p1 (won : Nat) : Prop :=
  won ≤ 900000000

/-- 제98조의8제1항. 준공후미분양주택의 취득자에 대한 양도소득세 과세특례 중 ‘5년 이상’. -/
abbrev bound98s8p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제98조의8제1항. 준공후미분양주택의 취득자에 대한 양도소득세 과세특례 중 ‘6억원 이하’(원 단위). -/
abbrev amount98s8p1 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제98조의9제1항. 수도권 밖의 지역에 있는 준공후미분양주택 취득자에 대한 양도소득세 및 종합부동산세 과세특례 중 각 호의 결합(모두). -/
abbrev allItems98s9p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제99조제1항. 신축주택의 취득자에 대한 양도소득세의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조제1항. 신축주택의 취득자에 대한 양도소득세의 감면 중 ‘2배 이내’. -/
abbrev bound99p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제99조제1항. 신축주택의 취득자에 대한 양도소득세의 감면 중 ‘5년 이내’. -/
abbrev bound99p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의2제1항. 신축주택 등 취득자에 대한 양도소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound99s2p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의2제1항. 신축주택 등 취득자에 대한 양도소득세의 과세특례 중 ‘6억원 이하’(원 단위). -/
abbrev amount99s2p1 (won : Nat) : Prop :=
  won ≤ 600000000

/-- 제99조의3제1항. 신축주택의 취득자에 대한 양도소득세의 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s3p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조의3제1항. 신축주택의 취득자에 대한 양도소득세의 과세특례 중 ‘2배 이내’. -/
abbrev bound99s3p1 (multiple : Nat) : Prop :=
  multiple ≤ 2

/-- 제99조의3제1항. 신축주택의 취득자에 대한 양도소득세의 과세특례 중 ‘5년 이내’. -/
abbrev bound99s3p1n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의4제1항. 농어촌주택등 취득자에 대한 양도소득세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조의4제1항. 농어촌주택등 취득자에 대한 양도소득세 과세특례 중 ‘3년 이상’. -/
abbrev bound99s4p1 (years : Nat) : Prop :=
  years ≥ 3

/-- 제99조의4제4항. 농어촌주택등 취득자에 대한 양도소득세 과세특례 중 ‘3년 이상’. -/
abbrev bound99s4p4 (years : Nat) : Prop :=
  years ≥ 3

/-- 제99조의4제6항. 농어촌주택등 취득자에 대한 양도소득세 과세특례 중 ‘3년 이상’. -/
abbrev bound99s4p6 (years : Nat) : Prop :=
  years ≥ 3

/-- 제99조의4제6항. 농어촌주택등 취득자에 대한 양도소득세 과세특례 중 ‘2개월 이내’. -/
abbrev bound99s4p6n2 (months : Nat) : Prop :=
  months ≤ 2

/-- 제99조의5제1항. 영세개인사업자의 체납액 납부의무 소멸특례 중 각 호의 결합(모두). -/
abbrev allItems99s5p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제99조의5제1항제1호. 영세개인사업자의 체납액 납부의무 소멸특례 중 ‘1년 미만’. -/
abbrev bound99s5p1i1 (years : Nat) : Prop :=
  years < 1

/-- 제99조의5제1항제3호. 영세개인사업자의 체납액 납부의무 소멸특례 중 ‘5년 이내’. -/
abbrev bound99s5p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의5제2항. 영세개인사업자의 체납액 납부의무 소멸특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s5p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제99조의5제4항. 영세개인사업자의 체납액 납부의무 소멸특례 중 ‘2개월 이내’. -/
abbrev bound99s5p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제99조의5제6항. 영세개인사업자의 체납액 납부의무 소멸특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s5p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조의5제6항제1호. 영세개인사업자의 체납액 납부의무 소멸특례 중 ‘1개월 이내’. -/
abbrev bound99s5p6i1 (months : Nat) : Prop :=
  months ≤ 1

/-- 제99조의5제6항제2호. 영세개인사업자의 체납액 납부의무 소멸특례 중 ‘1개월 이내’. -/
abbrev bound99s5p6i2 (months : Nat) : Prop :=
  months ≤ 1

/-- 제99조의6제1항. 재기중소기업인의 체납액 등에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems99s6p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제99조의6제1항제1호. 재기중소기업인의 체납액 등에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound99s6p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의6제1항제3호. 재기중소기업인의 체납액 등에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound99s6p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의6제3항. 재기중소기업인의 체납액 등에 대한 과세특례 중 ‘2개월 이내’. -/
abbrev bound99s6p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제99조의6제4항. 재기중소기업인의 체납액 등에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s6p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조의6제4항제1호. 재기중소기업인의 체납액 등에 대한 과세특례 중 ‘3회 이상’. -/
abbrev bound99s6p4i1 (times : Nat) : Prop :=
  times ≥ 3

/-- 제99조의7제1항제2호. 목돈 안드는 전세에 대한 과세특례 중 ‘6천만원 이하’(원 단위). -/
abbrev amount99s7p1i2 (won : Nat) : Prop :=
  won ≤ 60000000

/-- 제99조의7제1항제4호. 목돈 안드는 전세에 대한 과세특례 중 ‘3개월 이내’. -/
abbrev bound99s7p1i4 (months : Nat) : Prop :=
  months ≤ 3

/-- 제99조의8제1항. 재기중소기업인에 대한 납부고지의 유예 등의 특례 중 각 호의 결합(모두). -/
abbrev allItems99s8p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제99조의8제1항제1호. 재기중소기업인에 대한 납부고지의 유예 등의 특례 중 ‘5년 이내’. -/
abbrev bound99s8p1i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의8제1항제3호. 재기중소기업인에 대한 납부고지의 유예 등의 특례 중 ‘5년 이내’. -/
abbrev bound99s8p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의8제2항. 재기중소기업인에 대한 납부고지의 유예 등의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s8p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조의9제2항. 위기지역 창업기업에 대한 법인세 등의 감면 중 ‘5년 이내’. -/
abbrev bound99s9p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의9제2항. 위기지역 창업기업에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound99s9p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제99조의9제8항. 위기지역 창업기업에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s9p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조의10제1항. 영세개인사업자의 체납액 징수특례 중 각 호의 결합(모두). -/
abbrev allItems99s10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제99조의10제1항제1호. 영세개인사업자의 체납액 징수특례 중 ‘15억원 미만’(원 단위). -/
abbrev amount99s10p1i1 (won : Nat) : Prop :=
  won < 1500000000

/-- 제99조의10제1항제3호. 영세개인사업자의 체납액 징수특례 중 ‘5년 이내’. -/
abbrev bound99s10p1i3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의10제1항제5호. 영세개인사업자의 체납액 징수특례 중 ‘8천만원 이하’(원 단위). -/
abbrev amount99s10p1i5 (won : Nat) : Prop :=
  won ≤ 80000000

/-- 제99조의10제3항. 영세개인사업자의 체납액 징수특례 중 ‘5년 이내’. -/
abbrev bound99s10p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의10제4항. 영세개인사업자의 체납액 징수특례 중 ‘2개월 이내’. -/
abbrev bound99s10p4 (months : Nat) : Prop :=
  months ≤ 2

/-- 제99조의10제9항. 영세개인사업자의 체납액 징수특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s10p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제99조의12제1항. 선결제 금액에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems99s12p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제99조의12제1항제2호. 선결제 금액에 대한 세액공제 중 ‘100만원 이상’(원 단위). -/
abbrev amount99s12p1i2 (won : Nat) : Prop :=
  won ≥ 1000000

/-- 제99조의14제1항. 연금계좌 납입에 대한 양도소득세의 과세특례 중 각 호의 결합(모두). -/
abbrev allItems99s14p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제99조의14제1항. 연금계좌 납입에 대한 양도소득세의 과세특례 중 ‘6개월 이내’. -/
abbrev bound99s14p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제99조의15제1항. 생계형체납자의 체납액 납부의무 소멸특례 중 각 호의 결합(모두). -/
abbrev allItems99s15p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6

/-- 제99조의15제1항제3호. 생계형체납자의 체납액 납부의무 소멸특례 중 ‘1년 미만’. -/
abbrev bound99s15p1i3 (years : Nat) : Prop :=
  years < 1

/-- 제99조의15제1항제4호. 생계형체납자의 체납액 납부의무 소멸특례 중 ‘5년 이내’. -/
abbrev bound99s15p1i4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제99조의15제2항. 생계형체납자의 체납액 납부의무 소멸특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem99s15p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제99조의15제4항. 생계형체납자의 체납액 납부의무 소멸특례 중 ‘6개월 이내’. -/
abbrev bound99s15p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제100조의3제1항. 근로장려금의 신청자격 중 각 호의 결합(모두). -/
abbrev allItems100s3p1 (item2 item4 : Prop) : Prop :=
  item2 ∧ item4

/-- 제100조의3제2항. 근로장려금의 신청자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s3p2 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제100조의3제5항제3호. 근로장려금의 신청자격 중 ‘3백만원 이상’(원 단위). -/
abbrev amount100s3p5i3 (won : Nat) : Prop :=
  won ≥ 3000000

/-- 제100조의4제1항. 부양자녀의 요건과 판정시기 중 각 호의 결합(모두). -/
abbrev allItems100s4p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제100조의4제1항제3호. 부양자녀의 요건과 판정시기 중 ‘100만원 이하’(원 단위). -/
abbrev amount100s4p1i3 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제100조의4제4항. 부양자녀의 요건과 판정시기 중 ‘18세 미만’. -/
abbrev bound100s4p4 (age : Nat) : Prop :=
  age < 18

/-- 제100조의4제4항. 부양자녀의 요건과 판정시기 중 ‘18세 미만’. -/
abbrev bound100s4p4n2 (age : Nat) : Prop :=
  age < 18

/-- 제100조의5제1항제1호. 근로장려금의 산정 중 ‘400만원 미만’(원 단위). -/
abbrev amount100s5p1i1 (won : Nat) : Prop :=
  won < 4000000

/-- 제100조의5제1항제1호. 근로장려금의 산정 중 ‘400만원 이상’(원 단위). -/
abbrev amount100s5p1i1n2 (won : Nat) : Prop :=
  won ≥ 4000000

/-- 제100조의5제1항제1호. 근로장려금의 산정 중 ‘900만원 미만’(원 단위). -/
abbrev amount100s5p1i1n3 (won : Nat) : Prop :=
  won < 9000000

/-- 제100조의5제1항제1호. 근로장려금의 산정 중 ‘900만원 이상’(원 단위). -/
abbrev amount100s5p1i1n4 (won : Nat) : Prop :=
  won ≥ 9000000

/-- 제100조의5제1항제2호. 근로장려금의 산정 중 ‘700만원 미만’(원 단위). -/
abbrev amount100s5p1i2 (won : Nat) : Prop :=
  won < 7000000

/-- 제100조의5제1항제2호. 근로장려금의 산정 중 ‘700만원 이상’(원 단위). -/
abbrev amount100s5p1i2n2 (won : Nat) : Prop :=
  won ≥ 7000000

/-- 제100조의5제1항제3호. 근로장려금의 산정 중 ‘800만원 미만’(원 단위). -/
abbrev amount100s5p1i3 (won : Nat) : Prop :=
  won < 8000000

/-- 제100조의5제1항제3호. 근로장려금의 산정 중 ‘800만원 이상’(원 단위). -/
abbrev amount100s5p1i3n2 (won : Nat) : Prop :=
  won ≥ 8000000

/-- 제100조의6제6항. 근로장려금의 신청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s6p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제100조의6제8항. 근로장려금의 신청 등 중 ‘6개월 이내’. -/
abbrev bound100s6p8 (months : Nat) : Prop :=
  months ≤ 6

/-- 제100조의7제1항. 근로장려금의 결정 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제100조의7제1항. 근로장려금의 결정 중 ‘3개월 이내’. -/
abbrev bound100s7p1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제100조의7제1항. 근로장려금의 결정 중 ‘3개월 이내’. -/
abbrev bound100s7p1n2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제100조의7제3항. 근로장려금의 결정 중 ‘10만원 미만’(원 단위). -/
abbrev amount100s7p3 (won : Nat) : Prop :=
  won < 100000

/-- 제100조의7제3항. 근로장려금의 결정 중 ‘3만원 미만’(원 단위). -/
abbrev amount100s7p3n2 (won : Nat) : Prop :=
  won < 30000

/-- 제100조의8제5항. 근로장려금의 환급 및 정산 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s8p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제100조의9제1항. 근로장려금 환급의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제100조의11. 신청자 등에 대한 확인ㆍ조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s11 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제100조의14제1호. ‘동업기업’의 정의 중 ‘2명 이상’. -/
abbrev bound100s14i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제100조의15제1항. 적용범위 중 각 호의 결합(어느 하나). -/
abbrev anyItem100s15p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제100조의17제2항. 동업기업과세특례의 적용 및 포기신청 중 ‘4년 이내’. -/
abbrev bound100s17p2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제100조의18제1항. 동업기업 소득금액 등의 계산 및 배분 중 ‘15년 이내’. -/
abbrev bound100s18p1 (years : Nat) : Prop :=
  years ≤ 15

/-- 제100조의18제2항. 동업기업 소득금액 등의 계산 및 배분 중 ‘15년 이내’. -/
abbrev bound100s18p2 (years : Nat) : Prop :=
  years ≤ 15

/-- 제100조의28제1항. 자녀장려금의 신청자격 중 각 호의 결합(모두). -/
abbrev allItems100s28p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item4

/-- 제100조의28제1항제2호. 자녀장려금의 신청자격 중 ‘7천만원 미만’(원 단위). -/
abbrev amount100s28p1i2 (won : Nat) : Prop :=
  won < 70000000

/-- 제100조의29제1항제1호. 자녀장려금의 산정 중 ‘7천만원 미만’(원 단위). -/
abbrev amount100s29p1i1 (won : Nat) : Prop :=
  won < 70000000

/-- 제100조의29제1항제2호. 자녀장려금의 산정 중 ‘7천만원 미만’(원 단위). -/
abbrev amount100s29p1i2 (won : Nat) : Prop :=
  won < 70000000

/-- 제100조의31제2항. 자녀장려금 관련 사항의 준용 등 중 ‘3만원 미만’(원 단위). -/
abbrev amount100s31p2 (won : Nat) : Prop :=
  won < 30000

/-- 제102조제1항. 산림개발소득에 대한 세액감면 중 ‘10년 이상’. -/
abbrev bound102p1 (years : Nat) : Prop :=
  years ≥ 10

/-- 제104조의2제1항. 어업협정에 따른 어업인에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의3제4항. 자본확충목적회사에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의7제2항. 정비사업조합에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s7p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의8제5항. 전자신고 등에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s8p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조의9제4항. 여수세계박람회 참가준비금의 손금산입 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s9p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조의12제4항. 신용회복목적회사에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s12p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의14제1항. 제3자물류비용에 대한 세액공제 중 각 호의 결합(모두). -/
abbrev allItems104s14p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제104조의14제1항제1호. 제3자물류비용에 대한 세액공제 중 ‘100분의 30 이상’. -/
abbrev ratio104s14p1i1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 30 * base

/-- 제104조의14제2항. 제3자물류비용에 대한 세액공제 중 ‘100분의 30 미만’. -/
abbrev ratio104s14p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 30 * base

/-- 제104조의15제1항. 해외자원개발투자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s15p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조의15제2항. 해외자원개발투자에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s15p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의16제1항. 대학 재정 건전화를 위한 과세특례 중 ‘1년 이내’. -/
abbrev bound104s16p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제104조의16제2항. 대학 재정 건전화를 위한 과세특례 중 ‘1년 이내’. -/
abbrev bound104s16p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제104조의16제4항. 대학 재정 건전화를 위한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s16p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의16제6항. 대학 재정 건전화를 위한 과세특례 중 ‘100분의 50 이상’. -/
abbrev ratio104s16p6 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 50 * base

/-- 제104조의19제1항. 주택건설사업자가 취득한 토지에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s19p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제104조의19제1항. 주택건설사업자가 취득한 토지에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound104s19p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제104조의19제3항. 주택건설사업자가 취득한 토지에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound104s19p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제104조의19제3항. 주택건설사업자가 취득한 토지에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound104s19p3n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제104조의20제1항. 산업단지 개발사업 시행에 따른 양도소득세 과세특례 중 ‘2년 이상’. -/
abbrev bound104s20p1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제104조의20제1항. 산업단지 개발사업 시행에 따른 양도소득세 과세특례 중 ‘1억원 이하’(원 단위). -/
abbrev amount104s20p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제104조의20제2항제1호. 산업단지 개발사업 시행에 따른 양도소득세 과세특례 중 ‘2년 이상’. -/
abbrev bound104s20p2i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제104조의22제1항. 기업의 운동경기부 등 설치ㆍ운영에 대한 과세특례 중 ‘2년 이내’. -/
abbrev bound104s22p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제104조의22제2항. 기업의 운동경기부 등 설치ㆍ운영에 대한 과세특례 중 ‘4년 이내’. -/
abbrev bound104s22p2 (years : Nat) : Prop :=
  years ≤ 4

/-- 제104조의22제3항. 기업의 운동경기부 등 설치ㆍ운영에 대한 과세특례 중 ‘2년 이내’. -/
abbrev bound104s22p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제104조의24제1항. 해외진출기업의 국내복귀에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s24p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의24제1항제1호. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘2년 이상’. -/
abbrev bound104s24p1i1 (years : Nat) : Prop :=
  years ≥ 2

/-- 제104조의24제1항제2호. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘2년 이상’. -/
abbrev bound104s24p1i2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제104조의24제2항. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘6년 이내’. -/
abbrev bound104s24p2 (years : Nat) : Prop :=
  years ≤ 6

/-- 제104조의24제2항. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound104s24p2n2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제104조의24제4항. 해외진출기업의 국내복귀에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s24p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제104조의24제4항제1호. 해외진출기업의 국내복귀에 대한 세액감면 중 ‘3년 이내’. -/
abbrev bound104s24p4i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제104조의24제6항. 해외진출기업의 국내복귀에 대한 세액감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s24p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제104조의27제1항. 고배당기업 주식 배당소득에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems104s27p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제104조의27제2항. 고배당기업 주식 배당소득에 대한 과세특례 중 ‘2천만원 이하’(원 단위). -/
abbrev amount104s27p2 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제104조의27제2항. 고배당기업 주식 배당소득에 대한 과세특례 중 ‘3억원 이하’(원 단위). -/
abbrev amount104s27p2n2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제104조의27제2항. 고배당기업 주식 배당소득에 대한 과세특례 중 ‘3억원 초과’(원 단위). -/
abbrev amount104s27p2n3 (won : Nat) : Prop :=
  won > 300000000

/-- 제104조의27제2항. 고배당기업 주식 배당소득에 대한 과세특례 중 ‘50억원 이하’(원 단위). -/
abbrev amount104s27p2n4 (won : Nat) : Prop :=
  won ≤ 5000000000

/-- 제104조의27제2항. 고배당기업 주식 배당소득에 대한 과세특례 중 ‘50억원 초과’(원 단위). -/
abbrev amount104s27p2n5 (won : Nat) : Prop :=
  won > 5000000000

/-- 제104조의27제4항. 고배당기업 주식 배당소득에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual104s27p4 (years : Nat) : Prop :=
  years = 1

/-- 제104조의28제1항. 2018 평창 동계올림픽대회 및 동계패럴림픽대회에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s28p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제104조의28제2항. 2018 평창 동계올림픽대회 및 동계패럴림픽대회에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s28p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제104조의30제1항. 우수 선화주기업 인증을 받은 화주 기업에 대한 세액공제 중 ‘100분의 40 이상’. -/
abbrev ratio104s30p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 40 * base

/-- 제104조의30제1항제2호. 우수 선화주기업 인증을 받은 화주 기업에 대한 세액공제 중 ‘100분의 25 이상’. -/
abbrev ratio104s30p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 25 * base

/-- 제104조의31제1항. 프로젝트금융투자회사에 대한 소득공제 중 각 호의 결합(모두). -/
abbrev allItems104s31p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8

/-- 제104조의31제1항. 프로젝트금융투자회사에 대한 소득공제 중 ‘100분의 90 이상’. -/
abbrev ratio104s31p1 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제104조의31제1항제3호. 프로젝트금융투자회사에 대한 소득공제 중 ‘2년 이상’. -/
abbrev bound104s31p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제104조의31제3항. 프로젝트금융투자회사에 대한 소득공제 중 ‘5년 이내’. -/
abbrev bound104s31p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제104조의31제3항. 프로젝트금융투자회사에 대한 소득공제 중 ‘100분의 90 이상’. -/
abbrev ratio104s31p3 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제104조의31제4항. 프로젝트금융투자회사에 대한 소득공제 중 ‘5년 이내’. -/
abbrev bound104s31p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제104조의31제4항. 프로젝트금융투자회사에 대한 소득공제 중 ‘100분의 90 이상’. -/
abbrev ratio104s31p4 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 90 * base

/-- 제104조의33제1항. 해외건설자회사에 지급한 대여금등에 대한 손금산입 특례 중 각 호의 결합(모두). -/
abbrev allItems104s33p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제104조의33제3항. 해외건설자회사에 지급한 대여금등에 대한 손금산입 특례 중 ‘매년’의 주기. -/
abbrev annual104s33p3 (years : Nat) : Prop :=
  years = 1

/-- 제104조의33제4항. 해외건설자회사에 지급한 대여금등에 대한 손금산입 특례 중 각 호의 결합(모두). -/
abbrev allItems104s33p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제104조의33제4항제2호. 해외건설자회사에 지급한 대여금등에 대한 손금산입 특례 중 ‘5년 이상’. -/
abbrev bound104s33p4i2 (years : Nat) : Prop :=
  years ≥ 5

/-- 제104조의33제7항. 해외건설자회사에 지급한 대여금등에 대한 손금산입 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem104s33p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조제1항. 부가가치세 영세율의 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p1 (item1 item2 item3 item3s2 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6

/-- 제105조제2항. 부가가치세 영세율의 적용 중 각 호의 결합(어느 하나). -/
abbrev anyItem105p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조의2제3항. 농업ㆍ임업ㆍ어업용 기자재에 대한 부가가치세의 환급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem105s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제105조의2제4항. 농업ㆍ임업ㆍ어업용 기자재에 대한 부가가치세의 환급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem105s2p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조의2제5항. 농업ㆍ임업ㆍ어업용 기자재에 대한 부가가치세의 환급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem105s2p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제105조의2제7항. 농업ㆍ임업ㆍ어업용 기자재에 대한 부가가치세의 환급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem105s2p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조의2제7항제1호. 농업ㆍ임업ㆍ어업용 기자재에 대한 부가가치세의 환급에 관한 특례 중 ‘2년 이내’. -/
abbrev bound105s2p7i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제105조의2제7항제1호. 농업ㆍ임업ㆍ어업용 기자재에 대한 부가가치세의 환급에 관한 특례 중 ‘3회 이상’. -/
abbrev bound105s2p7i1n2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제105조의2제7항제2호. 농업ㆍ임업ㆍ어업용 기자재에 대한 부가가치세의 환급에 관한 특례 중 ‘200만원 이상’(원 단위). -/
abbrev amount105s2p7i2 (won : Nat) : Prop :=
  won ≥ 2000000

/-- 제105조의3제4항. 운송사업용 자동차에 대한 부가가치세의 환급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem105s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제105조의3제5항. 운송사업용 자동차에 대한 부가가치세의 환급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem105s3p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조제1항. 부가가치세의 면제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p1 (item1 item2 item3 item4 item4s2 item4s3 item4s4 item4s5 item5 item6 item7 item7s2 item8 item8s2 item8s3 item9 item9s2 item9s3 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item4s3 ∨ item4s4 ∨ item4s5 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8 ∨ item8s2 ∨ item8s3 ∨ item9 ∨ item9s2 ∨ item9s3 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제106조제2항. 부가가치세의 면제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106p2 (item1 item3 item4 item9 item22 : Prop) : Prop :=
  item1 ∨ item3 ∨ item4 ∨ item9 ∨ item22

/-- 제106조의2제1항. 농업ㆍ임업ㆍ어업용 및 연안여객선박용 석유류에 대한 부가가치세 등의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조의2제3항. 농업ㆍ임업ㆍ어업용 및 연안여객선박용 석유류에 대한 부가가치세 등의 감면 등 중 ‘30일 이내’. -/
abbrev bound106s2p3 (days : Nat) : Prop :=
  days ≤ 30

/-- 제106조의2제10항. 농업ㆍ임업ㆍ어업용 및 연안여객선박용 석유류에 대한 부가가치세 등의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s2p10 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제106조의2제13항. 농업ㆍ임업ㆍ어업용 및 연안여객선박용 석유류에 대한 부가가치세 등의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s2p13 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조의2제21항. 농업ㆍ임업ㆍ어업용 및 연안여객선박용 석유류에 대한 부가가치세 등의 감면 등 중 ‘3배 이하’. -/
abbrev bound106s2p21 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제106조의3제1항. 금지금에 대한 부가가치세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제106조의3제3항. 금지금에 대한 부가가치세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s3p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조의3제4항. 금지금에 대한 부가가치세 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s3p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제106조의4제1항. 금 관련 제품에 대한 부가가치세 매입자 납부 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제106조의7제5항. 일반택시 운송사업자의 부가가치세 납부세액 경감 중 ‘10일 이내’. -/
abbrev bound106s7p5 (days : Nat) : Prop :=
  days ≤ 10

/-- 제106조의7제6항. 일반택시 운송사업자의 부가가치세 납부세액 경감 중 ‘3개월 이내’. -/
abbrev bound106s7p6 (months : Nat) : Prop :=
  months ≤ 3

/-- 제106조의9제1항. 스크랩등에 대한 부가가치세 매입자 납부특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem106s9p1 (item1 item3 : Prop) : Prop :=
  item1 ∨ item3

/-- 제107조제6항. 외국사업자 등에 대한 간접세의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p6 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제107조제9항. 외국사업자 등에 대한 간접세의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem107p9 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제107조의2제1항. 외국인 관광객에 대한 부가가치세의 특례 중 ‘30일 이하’. -/
abbrev bound107s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제107조의3제3항. 외국인관광객 미용성형 의료용역에 대한 부가가치세환급 특례 중 ‘3개월 이내’. -/
abbrev bound107s3p3 (months : Nat) : Prop :=
  months ≤ 3

/-- 제108조제3항. 재활용폐자원 등에 대한 부가가치세 매입세액 공제특례 중 ‘1년 이내’. -/
abbrev bound108p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제108조의2제1항. 스크랩등사업자의 스크랩등에 대한 부가가치세 매입세액 공제특례 중 ‘25일 이내’. -/
abbrev bound108s2p1 (days : Nat) : Prop :=
  days ≤ 25

/-- 제108조의4제1항. 소규모 개인사업자에 대한 부가가치세 감면 중 각 호의 결합(모두). -/
abbrev allItems108s4p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제108조의4제1항제2호. 소규모 개인사업자에 대한 부가가치세 감면 중 ‘6개월 미만’. -/
abbrev bound108s4p1i2 (months : Nat) : Prop :=
  months < 6

/-- 제108조의4제1항제2호. 소규모 개인사업자에 대한 부가가치세 감면 중 ‘1개월 미만’. -/
abbrev bound108s4p1i2n2 (months : Nat) : Prop :=
  months < 1

/-- 제108조의4제1항제2호. 소규모 개인사업자에 대한 부가가치세 감면 중 ‘4천만원 이하’(원 단위). -/
abbrev amount108s4p1i2 (won : Nat) : Prop :=
  won ≤ 40000000

/-- 제108조의5제1항. 간이과세자에 대한 부가가치세 납부의무의 면제 특례 중 각 호의 결합(모두). -/
abbrev allItems108s5p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제108조의5제1항제2호. 간이과세자에 대한 부가가치세 납부의무의 면제 특례 중 ‘3천만원 이상’(원 단위). -/
abbrev amount108s5p1i2 (won : Nat) : Prop :=
  won ≥ 30000000

/-- 제109조제2항제1호. 환경친화적 자동차에 대한 개별소비세 감면 중 ‘70만원 이하’(원 단위). -/
abbrev amount109p2i1 (won : Nat) : Prop :=
  won ≤ 700000

/-- 제109조제5항제1호. 환경친화적 자동차에 대한 개별소비세 감면 중 ‘300만원 이하’(원 단위). -/
abbrev amount109p5i1 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제109조제8항제1호. 환경친화적 자동차에 대한 개별소비세 감면 중 ‘400만원 이하’(원 단위). -/
abbrev amount109p8i1 (won : Nat) : Prop :=
  won ≤ 4000000

/-- 제109조의2제1항. 노후자동차 교체에 대한 개별소비세 감면 중 ‘2개월 이내’. -/
abbrev bound109s2p1 (months : Nat) : Prop :=
  months ≤ 2

/-- 제109조의4제2항. 자동차에 대한 개별소비세 감면 중 각 호의 결합(모두). -/
abbrev allItems109s4p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제111조제1항. 석유류에 대한 개별소비세의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem111p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제111조의2제10항. 자동차 연료에 대한 개별소비세의 환급에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem111s2p10 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제111조의2제11항. 자동차 연료에 대한 개별소비세의 환급에 관한 특례 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation111s2p11 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제111조의3제8항. 택시연료에 대한 개별소비세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem111s3p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제111조의3제9항. 택시연료에 대한 개별소비세 등의 감면 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation111s3p9 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제111조의4제3항. 외교관용 등 자동차 연료에 대한 개별소비세 등의 환급 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem111s4p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제111조의4제5항. 외교관용 등 자동차 연료에 대한 개별소비세 등의 환급 특례 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation111s4p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제113조의2제2항. 면세유등의 공급에 대한 통합관리 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation113s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제115조제1항. 주세의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem115p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제115조의2. 저도수 특정주류에 대한 주세 감면 중 각 호의 결합(모두). -/
abbrev allItems115s2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제116조제1항. 인지세의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem116p1 (item5 item6 item7 item9 item11 item19 item31 : Prop) : Prop :=
  item5 ∨ item6 ∨ item7 ∨ item9 ∨ item11 ∨ item19 ∨ item31

/-- 제116조제1항제19호. 인지세의 면제 중 ‘2년 이내’. -/
abbrev bound116p1i19 (years : Nat) : Prop :=
  years ≤ 2

/-- 제117조제1항. 증권거래세의 면제 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p1 (item1 item2 item2s2 item2s4 item2s5 item3 item4 item5 item7 item7s2 item7s3 item8 item9 item14 item16 item19 item19s2 item19s3 item21 item22 item23 item24 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s4 ∨ item2s5 ∨ item3 ∨ item4 ∨ item5 ∨ item7 ∨ item7s2 ∨ item7s3 ∨ item8 ∨ item9 ∨ item14 ∨ item16 ∨ item19 ∨ item19s2 ∨ item19s3 ∨ item21 ∨ item22 ∨ item23 ∨ item24

/-- 제117조제1항제2호의4. 증권거래세의 면제 중 ‘2년 이내’. -/
abbrev bound117p1i2s4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제117조제1항제4호. 증권거래세의 면제 중 ‘2년 이내’. -/
abbrev bound117p1i4 (years : Nat) : Prop :=
  years ≤ 2

/-- 제118조제1항. 관세의 경감 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p1 (item3 item17 item22 item23 : Prop) : Prop :=
  item3 ∨ item17 ∨ item22 ∨ item23

/-- 제118조의2제1항. 해외진출기업의 국내복귀에 대한 관세감면 중 각 호의 결합(모두). -/
abbrev allItems118s2p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제118조의2제3항. 해외진출기업의 국내복귀에 대한 관세감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem118s2p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제118조의2제3항제3호. 해외진출기업의 국내복귀에 대한 관세감면 중 ‘3년 이내’. -/
abbrev bound118s2p3i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의2제1항. 외국인투자에 대한 조세 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s2p1 (item1 item2 item2s2 item2s3 item2s4 item2s5 item2s6 item2s7 item2s8 item2s9 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item2s4 ∨ item2s5 ∨ item2s6 ∨ item2s7 ∨ item2s8 ∨ item2s9 ∨ item3

/-- 제121조의2제11항. 외국인투자에 대한 조세 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s2p11 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제121조의2제11항. 외국인투자에 대한 조세 감면 중 ‘100분의 5 미만’. -/
abbrev ratio121s2p11 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 5 * base

/-- 제121조의2제12항제1호. 외국인투자에 대한 조세 감면 중 ‘3년 이내’. -/
abbrev bound121s2p12i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의2제12항제1호. 외국인투자에 대한 조세 감면 중 ‘2년 이내’. -/
abbrev bound121s2p12i1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의2제13항. 외국인투자에 대한 조세 감면 중 ‘3년 이내’. -/
abbrev bound121s2p13 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의5제1항. 외국인투자에 대한 감면세액의 추징 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s5p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제121조의5제2항. 외국인투자에 대한 감면세액의 추징 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제121조의5제3항. 외국인투자에 대한 감면세액의 추징 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s5p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제121조의5제5항. 외국인투자에 대한 감면세액의 추징 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s5p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제121조의8제1항. 제주첨단과학기술단지 입주기업에 대한 법인세 등의 감면 중 ‘3년 이내’. -/
abbrev bound121s8p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의8제1항. 제주첨단과학기술단지 입주기업에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound121s8p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의8제6항. 제주첨단과학기술단지 입주기업에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s8p6 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의9제1항. 제주투자진흥지구 또는 제주자유무역지역 입주기업에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s9p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제121조의9제2항. 제주투자진흥지구 또는 제주자유무역지역 입주기업에 대한 법인세 등의 감면 중 ‘3년 이내’. -/
abbrev bound121s9p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의9제2항. 제주투자진흥지구 또는 제주자유무역지역 입주기업에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound121s9p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의12제1항. 제주투자진흥지구 또는 제주자유무역지역 입주기업에 대한 감면세액의 추징 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s12p1 (item1 item2 item3 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item6

/-- 제121조의12제1항제6호. 제주투자진흥지구 또는 제주자유무역지역 입주기업에 대한 감면세액의 추징 중 ‘2년 이내’. -/
abbrev bound121s12p1i6 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의17제1항. 기업도시개발구역 등의 창업기업 등에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s17p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10

/-- 제121조의17제2항. 기업도시개발구역 등의 창업기업 등에 대한 법인세 등의 감면 중 ‘3년 이내’. -/
abbrev bound121s17p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의17제2항. 기업도시개발구역 등의 창업기업 등에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound121s17p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의19제1항. 감면세액의 추징 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s19p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12

/-- 제121조의19제1항제3호. 감면세액의 추징 등 중 ‘2년 이내’. -/
abbrev bound121s19p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의20제2항. 아시아문화중심도시 투자진흥지구 입주기업 등에 대한 법인세 등의 감면 등 중 ‘3년 이내’. -/
abbrev bound121s20p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의20제2항. 아시아문화중심도시 투자진흥지구 입주기업 등에 대한 법인세 등의 감면 등 중 ‘2년 이내’. -/
abbrev bound121s20p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의20제8항. 아시아문화중심도시 투자진흥지구 입주기업 등에 대한 법인세 등의 감면 등 중 ‘2년 이내’. -/
abbrev bound121s20p8 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의20제10항. 아시아문화중심도시 투자진흥지구 입주기업 등에 대한 법인세 등의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s20p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의21제2항. 금융중심지 창업기업 등에 대한 법인세 등의 감면 등 중 ‘3년 이내’. -/
abbrev bound121s21p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의21제2항. 금융중심지 창업기업 등에 대한 법인세 등의 감면 등 중 ‘2년 이내’. -/
abbrev bound121s21p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의21제8항. 금융중심지 창업기업 등에 대한 법인세 등의 감면 등 중 ‘2년 이내’. -/
abbrev bound121s21p8 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의21제10항. 금융중심지 창업기업 등에 대한 법인세 등의 감면 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s21p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의22제1항. 첨단의료복합단지 및 국가식품클러스터 입주기업에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s22p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의22제2항. 첨단의료복합단지 및 국가식품클러스터 입주기업에 대한 법인세 등의 감면 중 ‘3년 이내’. -/
abbrev bound121s22p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의22제2항. 첨단의료복합단지 및 국가식품클러스터 입주기업에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound121s22p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의22제7항. 첨단의료복합단지 및 국가식품클러스터 입주기업에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s22p7 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의23제10항. 농업협동조합중앙회의 분할 등에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s23p10 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의25제8항. 수산업협동조합중앙회의 분할 등에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s25p8 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제121조의26제1항. 내국법인의 금융채무 상환 및 투자를 위한 자산매각에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s26p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의26제2항. 내국법인의 금융채무 상환 및 투자를 위한 자산매각에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s26p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제121조의26제2항제3호. 내국법인의 금융채무 상환 및 투자를 위한 자산매각에 대한 과세특례 중 ‘4년 이내’. -/
abbrev bound121s26p2i3 (years : Nat) : Prop :=
  years ≤ 4

/-- 제121조의26제2항제4호. 내국법인의 금융채무 상환 및 투자를 위한 자산매각에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound121s26p2i4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의26제4항. 내국법인의 금융채무 상환 및 투자를 위한 자산매각에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual121s26p4 (years : Nat) : Prop :=
  years = 1

/-- 제121조의27제3항. 채무의 인수ㆍ변제에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s27p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제121조의27제3항제1호. 채무의 인수ㆍ변제에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound121s27p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의27제3항제2호. 채무의 인수ㆍ변제에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound121s27p3i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의27제6항. 채무의 인수ㆍ변제에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual121s27p6 (years : Nat) : Prop :=
  years = 1

/-- 제121조의28제1항. 주주등의 자산양도에 관한 법인세 등 과세특례 중 각 호의 결합(모두). -/
abbrev allItems121s28p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제121조의28제1항제2호. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘31일 이내’. -/
abbrev bound121s28p1i2 (days : Nat) : Prop :=
  days ≤ 31

/-- 제121조의28제1항제2호. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘31일 이내’. -/
abbrev bound121s28p1i2n2 (days : Nat) : Prop :=
  days ≤ 31

/-- 제121조의28제4항. 주주등의 자산양도에 관한 법인세 등 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s28p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제121조의28제4항제2호. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘3년 이내’. -/
abbrev bound121s28p4i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의28제4항제3호. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘3년 이내’. -/
abbrev bound121s28p4i3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의28제6항. 주주등의 자산양도에 관한 법인세 등 과세특례 중 ‘매년’의 주기. -/
abbrev annual121s28p6 (years : Nat) : Prop :=
  years = 1

/-- 제121조의29제2항. 사업재편계획에 따른 기업의 채무면제익에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s29p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의29제4항. 사업재편계획에 따른 기업의 채무면제익에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual121s29p4 (years : Nat) : Prop :=
  years = 1

/-- 제121조의30제1항. 기업 간 주식등의 교환에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의30제3항. 기업 간 주식등의 교환에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s30p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제121조의30제3항. 기업 간 주식등의 교환에 대한 과세특례 중 ‘2개월 이내’. -/
abbrev bound121s30p3 (months : Nat) : Prop :=
  months ≤ 2

/-- 제121조의30제3항제1호. 기업 간 주식등의 교환에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound121s30p3i1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제121조의30제3항제2호. 기업 간 주식등의 교환에 대한 과세특례 중 ‘5년 이내’. -/
abbrev bound121s30p3i2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제121조의30제5항. 기업 간 주식등의 교환에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual121s30p5 (years : Nat) : Prop :=
  years = 1

/-- 제121조의31제1항. 합병에 따른 중복자산의 양도에 대한 과세특례 중 ‘1년 이내’. -/
abbrev bound121s31p1 (years : Nat) : Prop :=
  years ≤ 1

/-- 제121조의31제2항. 합병에 따른 중복자산의 양도에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s31p2 (item2 item3 : Prop) : Prop :=
  item2 ∨ item3

/-- 제121조의31제2항제2호. 합병에 따른 중복자산의 양도에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound121s31p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의31제3항. 합병에 따른 중복자산의 양도에 대한 과세특례 중 ‘매년’의 주기. -/
abbrev annual121s31p3 (years : Nat) : Prop :=
  years = 1

/-- 제121조의33제2항. 기회발전특구의 창업기업 등에 대한 법인세 등의 감면 중 ‘5년 이내’. -/
abbrev bound121s33p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제121조의33제2항. 기회발전특구의 창업기업 등에 대한 법인세 등의 감면 중 ‘2년 이내’. -/
abbrev bound121s33p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의33제8항. 기회발전특구의 창업기업 등에 대한 법인세 등의 감면 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s33p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의34제2항. 기회발전특구로 이전하는 기업에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제121조의34제2항제1호. 기회발전특구로 이전하는 기업에 대한 과세특례 중 ‘2년 이내’. -/
abbrev bound121s34p2i1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제121조의34제2항제2호. 기회발전특구로 이전하는 기업에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound121s34p2i2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의34제3항. 기회발전특구로 이전하는 기업에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem121s34p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제121조의34제3항제1호. 기회발전특구로 이전하는 기업에 대한 과세특례 중 ‘3년 이내’. -/
abbrev bound121s34p3i1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제121조의35제1항. 기회발전특구집합투자기구 투자자에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems121s35p1 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제121조의35제1항. 기회발전특구집합투자기구 투자자에 대한 과세특례 중 ‘10년 이내’. -/
abbrev bound121s35p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제121조의35제1항제2호. 기회발전특구집합투자기구 투자자에 대한 과세특례 중 ‘100분의 60 이상’. -/
abbrev ratio121s35p1i2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 60 * base

/-- 제121조의35제2항. 기회발전특구집합투자기구 투자자에 대한 과세특례 중 각 호의 결합(모두). -/
abbrev allItems121s35p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제121조의35제2항제2호. 기회발전특구집합투자기구 투자자에 대한 과세특례 중 ‘3억원 이하’(원 단위). -/
abbrev amount121s35p2i2 (won : Nat) : Prop :=
  won ≤ 300000000

/-- 제122조의3제1항. 성실사업자에 대한 의료비 등 공제 중 각 호의 결합(모두). -/
abbrev allItems122s3p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∧ item3 ∧ item4

/-- 제122조의3제1항제3호. 성실사업자에 대한 의료비 등 공제 중 ‘2년 이상’. -/
abbrev bound122s3p1i3 (years : Nat) : Prop :=
  years ≥ 2

/-- 제122조의3제3항. 성실사업자에 대한 의료비 등 공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount122s3p3 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제122조의4제1항. 금사업자와 스크랩등사업자의 수입금액의 증가 등에 대한 세액공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem122s4p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제126조의2제1항. 신용카드 등 사용금액에 대한 소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem126s2p1 (item1 item2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item4

/-- 제126조의2제2항제4호. 신용카드 등 사용금액에 대한 소득공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount126s2p2i4 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제126조의2제2항제5호. 신용카드 등 사용금액에 대한 소득공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount126s2p2i5 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제126조의2제4항. 신용카드 등 사용금액에 대한 소득공제 중 각 호의 결합(어느 하나). -/
abbrev anyItem126s2p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제126조의2제10항. 신용카드 등 사용금액에 대한 소득공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount126s2p10 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제126조의2제10항제1호. 신용카드 등 사용금액에 대한 소득공제 중 ‘2명 이상’. -/
abbrev bound126s2p10i1 (people : Nat) : Prop :=
  people ≥ 2

/-- 제126조의2제10항제1호. 신용카드 등 사용금액에 대한 소득공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount126s2p10i1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제126조의2제10항제2호. 신용카드 등 사용금액에 대한 소득공제 중 ‘2명 이상’. -/
abbrev bound126s2p10i2 (people : Nat) : Prop :=
  people ≥ 2

/-- 제126조의2제11항제1호. 신용카드 등 사용금액에 대한 소득공제 중 ‘7천만원 이하’(원 단위). -/
abbrev amount126s2p11i1 (won : Nat) : Prop :=
  won ≤ 70000000

/-- 제126조의3제2항. 현금영수증사업자 및 현금영수증가맹점에 대한 과세특례 중 ‘5천원 미만’(원 단위). -/
abbrev amount126s3p2 (won : Nat) : Prop :=
  won < 5000

/-- 제126조의6제2항. 성실신고 확인비용에 대한 세액공제 중 ‘100분의 10 이상’. -/
abbrev ratio126s6p2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part ≥ 10 * base

/-- 제126조의7제1항. 금 현물시장에서 거래되는 금지금에 대한 과세특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem126s7p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제128조제4항. 추계과세 시 등의 감면배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem128p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제129조의2제1항. 저축지원을 위한 조세특례의 제한 중 ‘1회 이상’. -/
abbrev bound129s2p1 (times : Nat) : Prop :=
  times ≥ 1

/-- 제132조제1항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p1 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제132조제1항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 ‘3년 이내’. -/
abbrev bound132p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제132조제1항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 ‘2년 이내’. -/
abbrev bound132p1n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제132조제1항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 ‘100억원 초과’(원 단위). -/
abbrev amount132p1 (won : Nat) : Prop :=
  won > 10000000000

/-- 제132조제1항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 ‘100억원 이하’(원 단위). -/
abbrev amount132p1n2 (won : Nat) : Prop :=
  won ≤ 10000000000

/-- 제132조제2항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 각 호의 결합(어느 하나). -/
abbrev anyItem132p2 (item2 item3 item4 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4

/-- 제132조제2항. 최저한세액에 미달하는 세액에 대한 감면 등의 배제 중 ‘3천만원 이하’(원 단위). -/
abbrev amount132p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제132조의2제1항. 소득세 소득공제 등의 종합한도 중 각 호의 결합(어느 하나). -/
abbrev anyItem132s2p1 (item2 item3 item4 item5 item6 item7 item7s2 item9 : Prop) : Prop :=
  item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item9

/-- 제133조제3항. 양도소득세 및 증여세 감면의 종합한도 중 ‘1년 이내’. -/
abbrev bound133p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제133조제3항. 양도소득세 및 증여세 감면의 종합한도 중 ‘2년 이내’. -/
abbrev bound133p3n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제136조제4항. 기업업무추진비의 손금불산입 특례 중 ‘100억원 이하’(원 단위). -/
abbrev amount136p4 (won : Nat) : Prop :=
  won ≤ 10000000000

/-- 제136조제4항. 기업업무추진비의 손금불산입 특례 중 ‘100억원 초과’(원 단위). -/
abbrev amount136p4n2 (won : Nat) : Prop :=
  won > 10000000000

/-- 제136조제4항. 기업업무추진비의 손금불산입 특례 중 ‘500억원 이하’(원 단위). -/
abbrev amount136p4n3 (won : Nat) : Prop :=
  won ≤ 50000000000

/-- 제136조제4항. 기업업무추진비의 손금불산입 특례 중 ‘500억원 초과’(원 단위). -/
abbrev amount136p4n4 (won : Nat) : Prop :=
  won > 50000000000

/-- 제136조제6항. 기업업무추진비의 손금불산입 특례 중 각 호의 결합(모두). -/
abbrev allItems136p6 (item1 item2 : Prop) : Prop :=
  item1 ∧ item2

/-- 제141조. 부동산실권리자 명의등기에 대한 조세부과의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem141 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제141조. 부동산실권리자 명의등기에 대한 조세부과의 특례 중 ‘5천만원 이하’(원 단위). -/
abbrev amount141 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제142조제1항. 조세특례의 사전ㆍ사후관리 중 ‘매년’의 주기. -/
abbrev annual142p1 (years : Nat) : Prop :=
  years = 1

/-- 제142조제2항. 조세특례의 사전ㆍ사후관리 중 ‘매년’의 주기. -/
abbrev annual142p2 (years : Nat) : Prop :=
  years = 1

/-- 제142조제3항. 조세특례의 사전ㆍ사후관리 중 ‘매년’의 주기. -/
abbrev annual142p3 (years : Nat) : Prop :=
  years = 1

/-- 제142조제6항. 조세특례의 사전ㆍ사후관리 중 ‘300억원 이상’(원 단위). -/
abbrev amount142p6 (won : Nat) : Prop :=
  won ≥ 30000000000

/-- 제144조제1항. 세액공제액의 이월공제 중 ‘10년 이내’. -/
abbrev bound144p1 (years : Nat) : Prop :=
  years ≤ 10

/-- 제144조제3항. 세액공제액의 이월공제 중 ‘5년 이내’. -/
abbrev bound144p3 (years : Nat) : Prop :=
  years ≤ 5

/-- 제144조제3항제2호. 세액공제액의 이월공제 중 ‘60세 이상’. -/
abbrev bound144p3i2 (age : Nat) : Prop :=
  age ≥ 60

/-- 제144조제3항제3호. 세액공제액의 이월공제 중 ‘60세 이상’. -/
abbrev bound144p3i3 (age : Nat) : Prop :=
  age ≥ 60

end KoreanLaw.TaxIncentives
