import KoreanLaw.Statutes
import Lean.Elab.Term

/-! 한 본문이나 항의 문장을 실제로 컴파일한 정의의 최상위 논리곱에 연결한다.
어떤 문장이 어느 명제에 해당하는지는 번역자가 원문과 대조해 지정한다. -/

namespace KoreanLaw

structure MappedSentence where
  text : String
  propositions : Array String
  deriving Repr, Inhabited

structure SentenceMap where
  law : Code
  seq : Nat
  citation : String
  definition : String
  sentences : Array MappedSentence
  deriving Repr, Inhabited

namespace SentenceMap
open Lean Meta Elab

/-- 함의의 전제나 결론 안에 있는 논리곱은 나누지 않는다. -/
private partial def parts (e : Expr) : Array Expr :=
  if e.isAppOfArity ``And 2 then parts e.appFn!.appArg! ++ parts e.appArg! else #[e]

syntax sentenceEntry := str " => " num
syntax "sentences% " ident num " [" sentenceEntry,+ "]" : term

elab_rules : term
  | `(sentences% $id:ident $seq:num [$rows:sentenceEntry,*]) => do
    let name ← realizeGlobalConstNoOverloadWithInfo id
    let .defnInfo d ← getConstInfo name | throwErrorAt id "개별 정의가 필요합니다."
    let code := Name.str ``Code name.getPrefix.getString!.decapitalize
    let env ← getEnv
    unless name.getPrefix.getPrefix == `KoreanLaw && env.contains code do
      throwErrorAt id "법령별 모듈의 정의가 필요합니다."
    let some doc ← findSimpleDocString? env name false | throwErrorAt id "근거 조항이 없습니다."
    let citation := (doc.trimAscii.toString.splitOn ".").headD ""
    let ps ← lambdaTelescope d.value fun _ body => do
      unless ← isProp body do throwErrorAt id "명제를 반환하는 정의가 필요합니다."
      (parts body).mapM fun p => do return (← ppExpr p).pretty 200
    let mut sentences := #[]
    let mut i := 0
    for row in rows.getElems do
      let `(sentenceEntry| $s:str => $k:num) := row | throwUnsupportedSyntax
      let j := i + k.getNat
      unless i < j && j ≤ ps.size && s.getString.endsWith "." do
        throwErrorAt row "문장마다 대응하는 명제 수와 원문을 확인하세요."
      sentences := sentences.push (mkApp2 (mkConst ``MappedSentence.mk)
        (toExpr s.getString) (toExpr (ps.extract i j)))
      i := j
    unless sentences.size ≥ 2 && i == ps.size do
      throwErrorAt id "모든 명제를 두 문장 이상에 순서대로 대응시켜야 합니다."
    return mkApp5 (mkConst ``SentenceMap.mk) (mkConst code) (toExpr seq.getNat)
      (toExpr citation) (toExpr name.getString!)
      (← mkArrayLit (mkConst ``MappedSentence) sentences.toList)

/-- 시행본 번호, 문장 원문과 대응하는 명제 수. 근거 조항은 정의의 문서 주석에서 읽는다. -/
def reviewed : Array SentenceMap := #[
  sentences% Constitution.dignity 61603 [
    "모든 국민은 인간으로서의 존엄과 가치를 가지며, 행복을 추구할 권리를 가진다." => 2,
    "국가는 개인이 가지는 불가침의 기본적 인권을 확인하고 이를 보장할 의무를 진다." => 2],
  sentences% Constitution.equality 61603 [
    "모든 국민은 법 앞에 평등하다." => 1,
    "누구든지 성별ㆍ종교 또는 사회적 신분에 의하여 정치적ㆍ경제적ㆍ사회적ㆍ문화적 생활의 모든 영역에 있어서 차별을 받지 아니한다." => 1],
  sentences% Constitution.liberty 61603 [
    "모든 국민은 신체의 자유를 가진다." => 1,
    "누구든지 법률에 의하지 아니하고는 체포ㆍ구속ㆍ압수ㆍ수색 또는 심문을 받지 아니하며, 법률과 적법한 절차에 의하지 아니하고는 처벌ㆍ보안처분 또는 강제노역을 받지 아니한다." => 2],
  sentences% Constitution.home 61603 [
    "모든 국민은 주거의 자유를 침해받지 아니한다." => 1,
    "주거에 대한 압수나 수색을 할 때에는 검사의 신청에 의하여 법관이 발부한 영장을 제시하여야 한다." => 1],
  sentences% InjuryPrevention.plan 259319 [
    "질병관리청장은 제7조에 따른 국가손상관리위원회의 심의를 거쳐 손상관리에 관한 종합계획(이하 “종합계획”이라 한다)을 5년마다 수립하여야 한다." => 2,
    "종합계획 중 대통령령으로 정하는 중요한 사항을 변경하는 경우에도 또한 같다." => 1],
  sentences% RuralCommission.appointedTerm 277059 [
    "제3조제3항제2호에 따른 위원(이하 “위촉위원”이라 한다)의 임기는 2년으로 하며, 연임할 수 있다." => 2,
    "다만, 위원의 사임 등으로 새로 위촉된 위원의 임기는 전임위원 임기의 남은 기간으로 한다." => 1],
  sentences% TerritorialSea.territorialLimit 202628 [
    "대한민국의 영해는 기선(基線)으로부터 측정하여 그 바깥쪽 12해리의 선까지에 이르는 수역(水域)으로 한다." => 1,
    "다만, 대통령령으로 정하는 바에 따라 일정수역의 경우에는 12해리 이내에서 영해의 범위를 따로 정할 수 있다." => 1],
  sentences% AccountingLiability.sharedDamage 276163 [
    "제1항 및 제2항의 경우 그 손해가 2명 이상의 회계관계직원의 행위로 인하여 발생한 경우에는 각자의 행위가 손해발생에 미친 정도에 따라 각각 변상책임을 진다." => 1,
    "이 경우 손해발생에 미친 정도가 분명하지 아니하면 그 정도가 같은 것으로 본다." => 1],
  sentences% Counterterrorism.travelBan 253319 [
    "제1항에 따른 일시 출국금지 기간은 90일로 한다." => 1,
    "다만, 출국금지를 계속할 필요가 있다고 판단할 상당한 이유가 있는 경우에 관계기관의 장은 그 사유를 명시하여 연장을 요청할 수 있다." => 1],
  sentences% MilitarySecrets.forfeiture 290123 [
    "이 법에 따른 죄를 범한 자 또는 그 정을 아는 제3자가 받은 해당 재산이나 이익은 몰수한다." => 1,
    "다만, 몰수가 불가능한 때에는 그 가액을 추징한다." => 1],
  sentences% MilitaryPolice.equipment 290767 [
    "군사경찰은 직무수행 중 군사경찰장비를 사용할 수 있다." => 1,
    "다만, 위해성 군사경찰장비를 사용할 때에는 필요한 안전교육과 안전검사를 받은 후 사용하여야 한다." => 1],
  sentences% SecuritySurveillance.committeeTenure 213847 [
    "위촉된 위원의 임기는 2년으로 한다." => 1,
    "다만, 공무원인 위원은 그 직을 면한 때에는 위원의 자격을 상실한다." => 1],
  sentences% CorruptionAssets.corruptProperty 285909 [
    "부패재산은 몰수할 수 있다." => 1,
    "다만, 다른 법령에 따라 부패재산을 몰수하여야 하는 경우에는 그 법령에 따라 몰수한다." => 1],
  sentences% GamblingCommission.overdueNotice 286445 [
    "위원회는 부담금을 납부하여야 할 자가 납부기한까지 납부하지 아니한 경우에는 납부기한 경과 후 15일 이내에 독촉장을 발부하여야 한다." => 1,
    "이 경우 납부기한은 독촉장의 발부일부터 10일 이내로 한다." => 1],
  sentences% PrivatePrisons.supervision 276277 [
    "법무부장관은 민영교도소등의 업무 및 그와 관련된 교정법인의 업무를 지도ㆍ감독하며, 필요한 경우 지시나 명령을 할 수 있다." => 2,
    "다만, 수용자에 대한 교육과 교화프로그램에 관하여는 그 교정법인의 의견을 최대한 존중하여야 한다." => 1],
  sentences% CorporateRegistration.officerRegistration 265341 [
    "법인의 임원을 등기할 때에는 주민등록번호를 적어야 한다." => 1,
    "다만, 대표권이 없는 임원을 등기할 때에는 주소를 적지 아니한다." => 1],
  sentences% JudgePay.payday 121952 [
    "봉급과 그 밖의 보수는 매월 20일에 지급한다." => 1,
    "다만, 그 날이 공휴일인 경우에는 그 전날에 지급한다." => 1],
  sentences% GreenBuildings.creationCenter 284351 [
    "국토교통부장관은 그린리모델링 대상 건축물의 지원 및 관리를 위하여 그린리모델링 창조센터를 설립하거나 그린리모델링 업무를 전문으로 하는 공공기관을 그린리모델링 창조센터로 지정할 수 있다." => 2,
    "다만, 그린리모델링 창조센터를 설립하고자 하는 경우에는 기획예산처장관과 사전에 협의를 하여야 한다." => 1],
  sentences% PassengerTransport.childFare 284089 [
    "노선 여객자동차운송사업자는 여객이 동반하는 6세 미만인 어린아이 1명은 운임이나 요금을 받지 아니하고 운송하여야 한다." => 1,
    "다만, 어린아이의 좌석을 따로 배정받기를 원하는 경우에는 운임이나 요금을 받고 운송할 수 있다." => 1],
  sentences% MoonlightRail.implementer 284125 [
    "달빛철도 건설사업은 국가, 지방자치단체 또는 「국가철도공단법」에 따라 설립된 국가철도공단(이하 “국가철도공단”이라 한다)이 시행한다." => 1,
    "다만, 「사회기반시설에 대한 민간투자법」에 따라 철도를 건설하는 경우에는 그 법에서 정하는 자가 시행한다." => 1],
  sentences% IndustrialComplexPermits.consultation 276999 [
    "관계 행정기관의 장은 협의를 요청받은 날부터 10일(근무일 기준) 이내에 의견을 회신하여야 한다." => 1,
    "다만, 「군사기지 및 군사시설 보호법」에 따른 협의기간은 15일(근무일 기준) 이내로 한다." => 1],
  sentences% UndergroundSafety.safetyCheck 271251 [
    "시장ㆍ군수ㆍ구청장은 관할 구역에 있는 지하시설물 및 주변 지반에 대하여 연 1회 이상 안전관리 실태를 점검하여야 한다." => 1,
    "다만, 제1항에 따라 통보받은 안전점검 결과를 검토하여 지반침하의 우려가 없다고 판단하는 경우에는 이를 생략할 수 있다." => 1],
  sentences% TaxCollection.debtorDisclosure 290683 [
    "국세청장은 「국세기본법」제81조의13에도 불구하고 체납 발생일부터 1년이 지난 국세의 합계액이 2억원 이상인 경우 체납자의 인적사항 및 체납액 등을 공개할 수 있다." => 1,
    "다만, 체납된 국세와 관련하여 심판청구등이 계속 중이거나 그 밖에 대통령령으로 정하는 경우에는 공개할 수 없다." => 1],
  sentences% SecuritiesTax.basicRate 239245 [
    "증권거래세의 세율은 1만분의 35로 한다." => 1,
    "다만, 2021년 1월 1일부터 2022년 12월 31일까지는 1만분의 43으로 한다." => 1],
  sentences% IndependenceBonds.reporting 276103 [
    "제1항에 따른 신고는 2000년 12월 31일까지 하여야 한다." => 1,
    "다만, 군사분계선 이북지역에 거주하거나 미수교국(未修交國)에 거주함으로 인하여 그 신고기간 내에 신고할 수 없는 자에 대한 신고기간은 따로 대통령령으로 정한다." => 1],
  sentences% NuclearLiability.limitation 231863 [
    "이 법에 따른 원자력손해배상의 청구권은 원자력사고가 발생한 날부터 10년간 행사하지 아니하면 시효로 인하여 소멸한다." => 1,
    "다만, 신체 상해, 질병 발생 및 사망으로 인한 원자력손해배상의 청구권의 경우에는 원자력사고가 발생한 날부터 30년간 행사하지 아니하면 시효로 인하여 소멸한다." => 1],
  sentences% FinancialInstitutions.representatives 276089 [
    "재정경제부장관은 각 국제금융기구의 대한민국의 정위원(正委員)이 되며, 한국은행 총재는 그 대리위원이 된다." => 1,
    "다만, 국제결제은행의 경우에는 한국은행 총재가 정위원이 된다." => 1],
  sentences% SmeWorkforce.leave 268811 [
    "제1항에 따른 휴직 기간은 3년 이내로 한다." => 1,
    "다만, 소속 기관의 장이 필요하다고 인정하면 3년 이내에서 휴직 기간을 연장할 수 있다." => 1,
    "이 경우 대학교원의 휴직 기간은 「교육공무원법」 제11조의3제1항에도 불구하고 임용 기간 중의 남은 기간을 초과할 수 있다." => 1],
  sentences% ShipOfficers.recognition 273685 [
    "승무자격인정의 유효기간은 5년으로 한다." => 1,
    "다만, 해당 체약국 또는 당사국에서 해기사 자격을 잃은 때에는 그 때부터 효력을 잃는다." => 1],
  sentences% TaxiDevelopment.compensation 285965 [
    "2009년 11월 28일 이후에 면허를 받은 개인택시운송사업자는 감차보상의 대상에 포함한다." => 1,
    "다만, 감차보상액 등 구체적인 사항은 감차위원회가 정한다." => 1],
  sentences% Conscription.serviceNotice 286867 [
    "병역의무부과 통지서는 병역의무를 이행하는 날부터 30일 전까지 송달되어야 한다." => 1,
    "다만, 병력동원훈련, 전시근로소집점검 등 대통령령으로 정하는 경우에는 7일 전까지 송달되어야 한다." => 1],
  sentences% ScientistsMutual.pensionSecurity 268723 [
    "퇴직연금급여를 받을 권리는 양도하거나 담보로 제공할 수 없다." => 2,
    "다만, 주택 구입 등 과학기술정보통신부령으로 정하는 사유와 요건을 갖춘 경우에는 담보로 제공할 수 있다." => 1],
  sentences% LocalOfficialsMutual.specialMeeting 257199 [
    "임시회는 이사장이 필요하다고 인정할 때 소집할 수 있다." => 1,
    "다만, 재적 대의원 3분의 1 이상이 소집을 요구할 때에는 14일 이내에 이사장이 소집하여야 한다." => 1],
  sentences% DisqualifiedBenefits.claim 212127 [
    "임용결격공무원 및 당연퇴직공무원은 2008년 9월 30일까지 대통령령이 정하는 바에 따라 퇴직보상금지급을 신청하여야 한다." => 1,
    "다만, 임용결격공무원 또는 당연퇴직공무원이 사망한 경우에는 민법에 의한 상속인이 퇴직보상금지급을 신청할 수 있다." => 1],
  sentences% TeachersMutual.specialMeeting 286297 [
    "임시대의원회는 이사장이 필요하다고 인정할 때에 소집한다." => 1,
    "다만, 대의원 3분의 1 이상의 요구가 있을 때에는 이사장은 2주 내에 대의원회를 소집하여야 한다." => 1],
  sentences% May18Special.retrial 235549 [
    "재심의 청구는 원판결의 법원이 관할한다." => 1,
    "다만, 「군형법」을 적용받지 아니한 자에 대한 원판결의 법원이 군법회의 또는 군사법원인 경우에는 그 심급(審級)에 따른 주소지의 법원이 관할한다." => 1],
  sentences% May18Merit.recommendation 289305 [
    "국가보훈부장관은 제2항에 따른 취업지원 대상자를 추천할 때에는 복수로 하여야 한다." => 1,
    "다만, 추천대상자가 채용예정인원과 같거나 그 보다 적은 경우에는 복수로 추천하지 아니한다." => 1],
  sentences% May18Compensation.decision 289575 [
    "보상심의위원회는 보상금등의 지급 신청을 받은 날부터 90일 이내에 그 지급 여부와 금액을 결정하여야 한다." => 1,
    "다만, 행방불명된 사람의 경우에는 120일 이내로 한다." => 1],
  sentences% DokdoVolunteers.board 248545 [
    "이사장은 이사 중에서 호선(互選)하며, 이사회를 소집하고 그 의장이 된다." => 3,
    "다만, 재적이사 3분의 1 이상이 찬성하여 이사회의 소집을 요구할 때에는 이사장은 지체 없이 이사회를 소집하여야 한다." => 1],
  sentences% DemocracyMemorial.boardMeeting 253951 [
    "이사장은 이사회를 소집하고 그 의장이 된다." => 2,
    "다만, 재적 이사 3분의 1 이상의 찬성으로 이사회의 소집을 요구한 경우 이사장은 지체 없이 이사회를 소집하여야 한다." => 1],
  sentences% BumaRestoration.paymentDecision 241915 [
    "위원회는 보상금등의 지급신청을 받은 날부터 90일 이내에 그 지급 여부와 금액을 결정하여야 한다." => 1,
    "다만, 행방불명된 자의 경우에는 120일 이내로 한다." => 1],
  sentences% FoodDrugSafety.basicPlan 254137 [
    "식품의약품안전처장은 관계 중앙행정기관의 장과 협의를 거쳐 5년마다 규제과학혁신을 위한 기본계획(이하 “기본계획”이라 한다)을 수립하여야 한다." => 3,
    "이 경우 제6조에 따른 식품ㆍ의약품규제과학혁신위원회 및 「국가과학기술자문회의법」에 따른 국가과학기술자문회의의 심의를 거쳐야 한다." => 2],
  sentences% LaboratoryAnimals.change 257731 [
    "제1항에 따른 등록사항을 변경하고자 할 때에는 총리령으로 정하는 바에 따라 변경등록을 하여야 한다." => 1,
    "다만, 총리령으로 정하는 경미한 사항을 변경하려는 경우에는 식품의약품안전처장에게 보고하여야 한다." => 1],
  sentences% FineArts.cancellation 252829 [
    "특별자치시장ㆍ특별자치도지사ㆍ시장ㆍ군수 또는 구청장은 제5항에 따른 폐업신고가 있으면 제1항에 따른 신고사항을 말소하여야 한다." => 1,
    "다만, 대통령령으로 정하는 바에 따라 폐업 사실을 확인한 경우 직권으로 말소할 수 있다." => 1],
  sentences% IncheonUniversity.meeting 276169 [
    "이사장은 필요하다고 인정할 경우에는 이사회를 소집할 수 있다." => 1,
    "다만, 총장 또는 재적이사 3분의 1 이상의 요청이 있거나, 감사가 제13조제4항에 따라 이사회의 소집을 요구하는 경우에는 이사회를 소집하여야 한다." => 1],
  sentences% CulturalExchange.regionalChair 285889 [
    "지역협의회의 위원장은 특별시ㆍ광역시ㆍ특별자치시ㆍ도ㆍ특별자치도(이하 이 조에서 \"시ㆍ도\"라 한다)의 부시장 또는 부지사로 한다." => 1,
    "이 경우 해당 시ㆍ도에 부시장 또는 부지사가 2명 이상인 경우에는 해당 시ㆍ도지사가 지명하는 부시장 또는 부지사로 한다." => 1],
  sentences% UrbanCampus.schoolCouncil 284069 [
    "도시형캠퍼스에 두는 학교운영위원회는 본교와 통합하여 운영한다." => 1,
    "이 경우 본교의 학교운영위원회 위원 중 1명 이상은 도시형캠퍼스의 학부모 또는 교원으로 하여야 한다." => 1],
  sentences% Taekwondo.publicProperty 257313 [
    "제2항에 따라 민간사업자가 공유재산을 대부ㆍ사용ㆍ수익하는 경우 그 기간은 「공유재산 및 물품 관리법」 제21조제1항 및 제31조제1항에도 불구하고 20년 이내로 할 수 있다." => 1,
    "이 경우 그 기간은 갱신할 수 있으며, 갱신기간은 갱신할 때마다 20년을 초과할 수 없다." => 2],
  sentences% UtilityModels.consideration 277207 [
    "제1항 및 제3항에 따라 통상실시권을 허락받은 자는 실용신안권자, 특허권자, 디자인권자 또는 그 전용실시권자에게 대가를 지급하여야 한다." => 1,
    "다만, 자기가 책임질 수 없는 사유로 지급할 수 없는 경우에는 그 대가를 공탁하여야 한다." => 1],
  sentences% Engineers.practice 234749 [
    "기술사가 개업하기 위하여 사무소를 개설하려면 과학기술정보통신부장관에게 등록을 하여야 한다." => 1,
    "이 경우 2명 이상의 기술사가 합동기술사사무소(이하 “합동사무소”라 한다)를 개설할 수 있다." => 1],
  sentences% IndustrialStandards.review 283931 [
    "산업통상부장관은 산업표준을 제정 또는 개정한 날부터 5년마다 그 적부(適否)를 확인하여야 한다." => 2,
    "이 경우 산업통상부장관은 심의회의 심의를 거쳐야 한다." => 1],
  sentences% WeatherIndustry.amendment 270217 [
    "기상사업자는 등록한 사항을 변경하려면 기상청장에게 변경등록을 하여야 한다." => 1,
    "다만, 기후에너지환경부령으로 정하는 경미한 사항을 변경하려는 경우에는 기상청장에게 신고하여야 한다." => 1],
  sentences% Electricity.commencement 289751 [
    "전기사업자는 사업을 시작한 경우에는 지체 없이 그 사실을 허가권자에게 신고하여야 한다." => 1,
    "다만, 발전사업자의 경우에는 최초로 전력거래를 한 날부터 30일 이내에 신고하여야 한다." => 1],
  sentences% ManagementConsultants.registration 290223 [
    "제1항에 따라 등록을 한 지도사는 대통령령으로 정하는 바에 따라 5년마다 등록을 갱신하여야 한다." => 1,
    "다만, 천재지변이나 국외 장기체류 등 대통령령으로 정하는 특별한 사유가 있으면 그 사유가 해소된 날부터 30일 이내에 갱신등록 신청을 할 수 있다." => 1],
  sentences% FarmInformation.linkage 251913 [
    "농촌진흥청장은 농업과학기술정보플랫폼의 구축ㆍ운영을 위하여 필요한 경우 다른 행정기관 또는 공공기관에서 운영하는 정보시스템과 상호 연계할 수 있다." => 1,
    "이 경우 관계 행정기관 또는 공공기관의 장과 사전에 협의하여야 한다." => 1],
  sentences% DefenseProcurement.restrictions 288739 [
    "국방부장관 또는 방위사업청장은 제1항제1호 및 제2호에 따라 입찰참가자격을 제한하는 경우에는 그 제한 사실을 즉시 다른 중앙관서의 장에게 통보하여야 한다." => 1,
    "다만, 입찰참가자격 제한 기간이 2년을 초과하는 경우에는 2년으로 통보한다." => 1],
  sentences% EnvironmentCorporation.change 276811 [
    "공단은 실시계획을 변경하려면 기후에너지환경부장관의 승인을 받아야 한다." => 1,
    "다만, 대통령령으로 정하는 경미한 사항을 변경하는 경우에는 변경 후 지체 없이 그 내용을 기후에너지환경부장관에게 보고하여야 한다." => 1],
  sentences% OdorControl.unreportedFacility 276767 [
    "시ㆍ도지사 또는 대도시의 장은 신고를 하지 아니하고 신고대상시설을 설치하거나 운영하는 자에게 해당 신고대상시설의 사용중지를 명하여야 한다." => 1,
    "다만, 다른 법률에서 그 설치 장소에 해당 신고대상시설을 설치할 수 없도록 금지하고 있는 경우에는 그 신고대상시설의 폐쇄를 명하여야 한다." => 1],
  sentences% HighLevelWaste.duration 286515 [
    "위원회는 이 법 시행일부터 5년간 존속한다." => 1,
    "다만, 정부는 이 기한 이내에 위원회를 「정부조직법」 제2조의 중앙행정기관으로 변경할지 여부에 대하여 검토하여 국회 소관 상임위원회에 보고하여야 한다." => 3],
  sentences% MineSafety.concurrentWork 276465 [
    "광산안전관리직원은 둘 이상의 광산의 광산안전관리직원을 겸할 수 없다." => 1,
    "다만, 특별한 사유로 인하여 산업통상부장관의 승인을 받았을 때에는 겸직할 수 있다." => 1],
  sentences% Antarctic.change 276263 [
    "제1항에 따라 허가를 받은 사항을 변경하고자 하는 때에는 신고를 하여야 한다." => 1,
    "다만, 허가사항 중 대통령령으로 정하는 중요한 사항을 변경하고자 하는 때에는 외교부장관의 허가를 받아야 한다." => 1],
  sentences% UninhabitedIslands.survey 277061 [
    "해양수산부장관은 무인도서의 효율적인 보존ㆍ관리를 위하여 무인도서에 대한 종합적인 실태조사를 10년마다 실시하여야 한다." => 2,
    "다만, 자연재해에 따른 급격한 환경변화 등 해양수산부령으로 정하는 사유가 있는 때에는 수시로 실태조사를 할 수 있다." => 1],
  sentences% VesselTraffic.procedures 267401 [
    "선박교통관제사가 관제업무에 종사하는 경우에는 해양수산부령으로 정하는 절차에 따라 업무수행을 하여야 한다." => 1,
    "다만, 선박교통관제사가 선박이 명백한 사고위험에 처할 우려가 있다고 판단하는 경우에는 관제업무 절차를 따르지 아니할 수 있다." => 1],
  sentences% FireEquipment.certification 286461 [
    "인증기관으로 지정받으려는 자는 행정안전부령으로 정하는 바에 따라 소방청장에게 인증기관의 지정을 신청하여야 한다." => 1,
    "다만, 제6항에 따라 인증기관의 지정이 취소된 후 2년이 지나지 아니한 자는 신청할 수 없다." => 1],
  sentences% OilPipelines.change 283975 [
    "송유관설치자는 제1항 본문에 따라 인가받은 공사계획을 변경하려면 산업통상부장관의 인가를 받아야 한다." => 1,
    "다만, 산업통상부령으로 정하는 경미한 사항을 변경하려는 경우에는 산업통상부장관에게 신고하여야 한다." => 1],
  sentences% CorporalPromotion.promotionDecision 231363 [
    "복무 기관장은 제6조에 따른 신청을 받은 날부터 120일 이내에 특별진급 여부를 결정하여야 한다." => 2,
    "다만, 복무 기관장은 사실조사 등을 위하여 필요한 경우에는 30일의 범위에서 그 기간을 연장할 수 있다." => 1],
  sentences% CourtDistricts.panel 284429 [
    "지방법원의 지원 및 가정법원의 지원에 합의부를 둔다." => 1,
    "다만, 대법원규칙으로 정하는 지원에는 두지 아니한다." => 1],
  sentences% RailCrossings.crossing 195219 [
    "제8조에 따라 비용을 부담한 자는 그 건널목의 유지ㆍ보수 및 관리에 관한 책임을 진다." => 1,
    "다만, 1973년 2월 5일 이전에 설치된 건널목은 철도시설관리자가 관리한다." => 1],
  sentences% ProsecutorPay.salaryDay 290605 [
    "봉급과 그 밖의 보수는 매월 20일에 지급한다." => 1,
    "다만, 그 날이 공휴일인 경우에는 그 전날에 지급한다." => 1],
  sentences% FarmSupplies.objection 284341 [
    "시장ㆍ군수ㆍ구청장은 제1항에 따라 이의신청을 받은 날부터 30일 이내에 이의신청을 한 농업경영체에 이의신청에 대한 결정을 통지하여야 한다." => 2,
    "다만, 부득이한 사정으로 그 기간 내에 결정을 할 수 없을 때에는 30일의 범위에서 그 기간을 연장할 수 있다." => 1],
  sentences% TerrorFinancing.revocation 268619 [
    "금융위원회는 지정금융거래등제한대상자가 대량살상무기확산등과의 관련성이 없어지게 된 때에는 그 지정을 취소하고 이를 고시하여야 한다." => 1,
    "이 경우 지정의 취소에 관하여는 제2항 본문을 준용한다." => 1],
  sentences% MilitaryPersonnel.panel 290773 [
    "보통전공사상심사위원회는 위원장 1명을 포함하여 13명 이상 50명 이내의 위원으로 구성한다." => 3,
    "이 경우 위원 총수의 과반수를 외부전문가로 하여야 한다." => 2],
  sentences% MetroTransport.reminder 280117 [
    "시ㆍ도지사는 납부의무자가 부담금을 납부기한까지 내지 아니하면 납부기한이 지난 후 10일 이내에 독촉장을 발급하여야 한다." => 1,
    "이 경우 납부기한은 독촉장 발급일부터 10일로 한다." => 1],
  sentences% Pilotage.surrender 257781 [
    "해양수산부장관은 제1항에 따라 면허취소나 업무정지처분을 한 경우에는 그 처분의 내용을 해당 도선사에게 통지하여야 한다." => 1,
    "이 경우 통지를 받은 도선사는 30일 이내에 해양수산부장관에게 면허증을 반납하여야 한다." => 1],
  sentences% YeosuExpo.change 250989 [
    "제1항부터 제3항까지의 규정은 계획의 변경에 관하여 준용한다." => 1,
    "다만, 제2항은 대통령령으로 정하는 경미한 사항의 변경에 관하여는 준용하지 아니한다." => 1],
  sentences% PostalAgencies.contract 195378 [
    "위탁계약 기간은 3년으로 하며 갱신할 수 있다." => 2,
    "다만, 필요한 경우에는 3년 이내의 계약기간으로 갱신할 수 있다." => 1],
  sentences% AssistiveDevices.survey 265917 [
    "보건복지부장관은 보조기기 정책수립에 필요한 기초자료로 활용하기 위하여 3년마다 보조기기 실태조사를 실시하여야 한다." => 2,
    "이 경우 실태조사는 「장애인복지법」 제31조에 따른 장애실태조사와 함께 실시할 수 있다." => 1],
  sentences% Temples.boardSelection 260375 [
    "전통사찰보존위원회는 위원장 1명을 포함한 9명 이내의 위원으로 구성한다." => 3,
    "위원장은 위원 중에서 호선하며, 위원은 역사ㆍ전통문화ㆍ전통사찰ㆍ문화유산 등에 관한 학식과 경험이 풍부한 전문가 중에서 시ㆍ도지사가 위촉한다." => 2],
  sentences% RegionalFarmProjects.composition 246837 [
    "위원회는 위원장 및 부위원장 각 1명을 포함하여 9명 이상 15명 이내의 위원으로 구성한다." => 4,
    "이 경우 공무원이 아닌 위원이 전체위원의 과반수가 되어야 한다." => 2],
  sentences% StandardTime.standardTime 113175 [
    "표준시(標準時)는 동경 135도의 자오선(子午線)을 표준자오선으로 하여 정한다." => 1,
    "다만, 대통령령으로 정하는 바에 따라 일광절약시간제(日光節約時間制)를 실시하기 위하여 연중 일정 기간의 시간을 조정할 수 있다." => 1],
  sentences% Pungnap.masterPlan 285675 [
    "국가유산청장은 풍납토성 보존ㆍ관리를 위하여 5년마다 풍납토성 보존ㆍ관리 종합계획(이하 “종합계획”이라 한다)을 수립하여야 한다." => 2,
    "이 경우 국가유산청장은 관계 중앙행정기관의 장, 시ㆍ도지사, 시장ㆍ군수ㆍ구청장과 미리 협의하여야 한다." => 2],
  sentences% SchoolSites.demand 286359 [
    "시ㆍ도지사는 부담금 납부의무자가 납부기한까지 부담금을 내지 아니하면 납부기한이 지난 후 10일 이내에 독촉장을 발급하여야 한다." => 1,
    "이 경우 납부기한은 독촉장 발급일부터 10일로 한다." => 1],
  sentences% UniversityCouncil.tenure 205806 [
    "임원의 임기는 2년으로 한다." => 1,
    "다만, 보궐임원의 임기는 전임자 임기의 남은 기간으로 한다." => 1],
  sentences% AtomicBombSurvivors.examinations 258101 [
    "국가는 등록된 피해자에 대하여 연 1회의 정기검진과 대통령령으로 정하는 정밀검사를 무료로 실시하여야 한다." => 1,
    "다만, 정밀검사는 의사가 필요하다고 인정하는 경우에 한정하여 실시할 수 있다." => 1],
  sentences% CollegeCouncil.tenure 208436 [
    "임원의 임기는 2년으로 한다." => 1,
    "다만, 보궐임원의 임기는 전임자 임기의 남은 기간으로 한다." => 1],
  sentences% PortLabor.representation 183706 [
    "위원회는 위원장을 포함하여 항운노동조합, 항만운송사업자등, 정부 및 항만이용자를 대표하는 10명 이내의 위원으로 구성한다." => 4,
    "이 경우 항운노동조합을 대표하는 위원과 항만운송사업자등을 대표하는 위원은 같은 수로 한다." => 2],
  sentences% OffshoreWind.tenure 284323 [
    "위촉위원의 임기는 2년으로 하되, 연임할 수 있다." => 2,
    "다만, 위원의 사임 등으로 인하여 새로 위촉된 위원의 임기는 전임위원 임기의 남은 기간으로 한다." => 1],
  sentences% GreenShips.plan 268825 [
    "산업통상부장관 및 해양수산부장관은 환경친화적 선박의 개발 및 보급을 촉진하기 위한 기본계획(이하 “기본계획”이라 한다)을 5년마다 공동으로 수립하여야 한다." => 2,
    "이 경우 대통령령으로 정하는 바에 따라 관계 중앙행정기관의 장의 의견을 들어야 한다." => 2],
  sentences% AdministrativeAppeals.correctionRequest 249041 [
    "중앙행정심판위원회는 심판청구를 심리ㆍ재결할 때에 처분 또는 부작위의 근거가 되는 명령 등(대통령령ㆍ총리령ㆍ부령ㆍ훈령ㆍ예규ㆍ고시ㆍ조례ㆍ규칙 등을 말한다. 이하 같다)이 법령에 근거가 없거나 상위 법령에 위배되거나 국민에게 과도한 부담을 주는 등 크게 불합리하면 관계 행정기관에 그 명령 등의 개정ㆍ폐지 등 적절한 시정조치를 요청할 수 있다." => 1,
    "이 경우 중앙행정심판위원회는 시정조치를 요청한 사실을 법제처장에게 통보하여야 한다." => 1]
]

/-- 개정되었거나 같은 조의 다른 항이면 자동 분석 결과를 유지한다. -/
def find? (e : Edition) (citation text : String) : Option SentenceMap :=
  reviewed.find? fun m => m.law == e.code && m.seq == e.seq && m.citation == citation &&
    String.intercalate " " (m.sentences.toList.map (·.text)) == text

end SentenceMap
end KoreanLaw
