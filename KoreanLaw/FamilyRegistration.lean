import KoreanLaw.Core

/-! 가족관계의 등록 등에 관한 법률 -/

namespace KoreanLaw.FamilyRegistration

/-- 제5조제1항. 등록사건에 관한 시·읍·면장의 직무 제한. -/
abbrev disqualified (certificateIssuance personalCase relative : Prop) (degree : Nat) : Prop :=
  ¬ certificateIssuance ∧ (personalCase ∨ (relative ∧ degree ≤ 4))

/-- 제6조제1항. 수수료 등의 귀속 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem6p1
    (item1 : Prop) -- 제12조제2항에 따라 전산정보중앙관리소 소속 공무원이 증명서를 발급하는 경우
    (item1a2 : Prop) -- 제4조의2에 따른 재외국민 가족관계등록사무소에 수수료를 납부하는 경우
    (item2 : Prop) -- 제120조 및 제123조에 따라 가정법원이 과태료를 부과하는 경우
    (item3 : Prop) -- 제124조제3항에 따라 가정법원이 「비송사건절차법」에 따른 과태료 재판을 하는 경우
    : Prop :=
  item1 ∨ item1a2 ∨ item2 ∨ item3

/-- 제9조제1항. 가족관계등록부 작성 방식. -/
abbrev register (electronic classifiedByDomicile individualRecords : Prop) : Prop :=
  electronic ∧ classifiedByDomicile ∧ individualRecords

/-- 제10조제1항. 최초 등록 시 등록기준지 지정과 신고. -/
abbrev firstRegistration (first designated notified : Prop) : Prop :=
  first → designated ∧ notified

/-- 제14조제1항. 증명서의 교부 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem14p1
    (item1 : Prop) -- 국가 또는 지방자치단체가 직무상 필요에 따라 문서로 신청하는 경우
    (item2 : Prop) -- 소송ㆍ비송ㆍ민사집행의 각 절차에서 필요한 경우
    (item3 : Prop) -- 다른 법령에서 본인등에 관한 증명서를 제출하도록 요구하는 경우
    (item4 : Prop) -- 그 밖에 대법원규칙으로 정하는 정당한 이해관계가 있는 사람이 신청하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제14조제2항. 증명서의 교부 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem14p2
    (item1 : Prop) -- 친양자가 성년이 되어 신청하는 경우
    (item2 : Prop) -- 혼인당사자가 「민법」 제809조의 친족관계를 파악하고자 하는 경우
    (item3 : Prop) -- 법원 또는 검사의 사실조회촉탁이 있거나 수사기관이 수사상 필요에 따라 문서로 신청하는 경우
    (item4 : Prop) -- 그 밖에 대법원규칙으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제22조. 신고 후 등록되어 있음이 판명된 때 등의 수치 요건 ‘1개월 이내’. -/
abbrev bound22 (months : Nat) : Prop := months ≤ 1

/-- 제26조제2항. 신고하여야 할 사람이 미성년자 또는 피성년후견인인 경우 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems26p2
    (item1 : Prop) -- 신고하여야 할 미성년자 또는 피성년후견인의 성명ㆍ출생연월일ㆍ주민등록번호 및 등록기준지
    (item2 : Prop) -- 신고하여야 할 사람이 미성년자 또는 피성년후견인이라는 사실
    (item3 : Prop) -- 신고인이 친권자, 미성년후견인 또는 성년후견인이라는 사실
    : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제35조제1항. 외국의 방식에 따른 증서의 등본의 수치 요건 ‘3개월 이내’. -/
abbrev bound35p1 (months : Nat) : Prop := months ≤ 3

/-- 제35조제2항. 외국의 방식에 따른 증서의 등본의 수치 요건 ‘3개월 이내’. -/
abbrev bound35p2 (months : Nat) : Prop := months ≤ 3

/-- 제36조제1항. 외국에서 수리한 서류의 송부의 수치 요건 ‘1개월 이내’. -/
abbrev bound36p1 (months : Nat) : Prop := months ≤ 1

/-- 제44조제1항. 출생신고의 기한. -/
abbrev birthDeadline (monthsSinceBirth : Nat) : Prop := monthsSinceBirth ≤ 1

/-- 제44조제4항. 출생신고의 기재사항 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem44p4
    (item1 : Prop) -- 분만에 직접 관여한 자가 모의 출산사실을 증명할 수 있는 자료 등을 첨부하여 작성한 출생사실을 증명하는 서면
    (item2 : Prop) -- 국내 또는 외국의 권한 있는 기관에서 발행한 출생사실을 증명하는 서면
    (item3 : Prop) -- 모의 출산사실을 증명할 수 있는 「119구조ㆍ구급에 관한 법률」 제22조에 따른 구조ㆍ구급활동상황일지
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제44조의2제1항. 출생증명서가 없는 경우의 출생신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound44a2p1 (months : Nat) : Prop := months ≤ 1

/-- 제44조의3제2항. 출생사실의 통보의 수치 요건 ‘14일 이내’. -/
abbrev bound44a3p2 (days : Nat) : Prop := days ≤ 14

/-- 제44조의4제2항. 출생신고의 확인ㆍ최고 및 직권 출생 기록의 수치 요건 ‘7일 이내’. -/
abbrev bound44a4p2 (days : Nat) : Prop := days ≤ 7

/-- 제44조의4제3항. 출생신고의 확인ㆍ최고 및 직권 출생 기록 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem44a4p3
    (item1 : Prop) -- 제46조제1항 및 제2항에 따른 신고의무자가 제2항의 최고기간 내에 출생신고를 하지 아니한 경우
    (item2 : Prop) -- 제46조제1항 및 제2항에 따른 신고의무자를 특정할 수 없는 등의 이유로 제2항에 따라 신고의무자에게 최고할 수 없는 경우
    : Prop :=
  item1 ∨ item2

/-- 제46조제1항. 혼인 중 출생자의 신고의무자. -/
abbrev birthInMarriage (father mother : Prop) : Prop := father ∨ mother

/-- 제46조제2항. 혼인 외 출생자의 신고의무자에 관한 원칙. -/
abbrev birthOutsideMarriage (reportedByMother : Prop) : Prop := reportedByMother

/-- 제46조제3항. 신고의무자 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem46p3
    (item1 : Prop) -- 동거하는 친족
    (item2 : Prop) -- 분만에 관여한 의사ㆍ조산사 또는 그 밖의 사람
    : Prop :=
  item1 ∨ item2

/-- 제49조제1항. 항해 중의 출생의 수치 요건 ‘24시간 이내’. -/
abbrev bound49p1 (hours : Nat) : Prop := hours ≤ 24

/-- 제52조제1항. 기아의 수치 요건 ‘24시간 이내’. -/
abbrev bound52p1 (hours : Nat) : Prop := hours ≤ 24

/-- 제53조제1항. 부모가 기아를 찾은 때의 수치 요건 ‘1개월 이내’. -/
abbrev bound53p1 (months : Nat) : Prop := months ≤ 1

/-- 제57조제4항. 친생자출생의 신고에 의한 인지 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem57p4
    (item1 : Prop) -- 출생자가 제3자로부터 「민법」 제844조의 친생자 추정을 받고 있음이 밝혀진 경우
    (item2 : Prop) -- 그 밖에 대법원규칙으로 정하는 사유에 해당하는 경우
    : Prop :=
  item1 ∨ item2

/-- 제57조제4항. 친생자출생의 신고에 의한 인지의 수치 요건 ‘1개월 이내’. -/
abbrev bound57p4 (months : Nat) : Prop := months ≤ 1

/-- 제58조제1항. 재판에 의한 인지의 수치 요건 ‘1개월 이내’. -/
abbrev bound58p1 (months : Nat) : Prop := months ≤ 1

/-- 제59조. 유언에 의한 인지의 수치 요건 ‘1개월 이내’. -/
abbrev bound59 (months : Nat) : Prop := months ≤ 1

/-- 제60조. 인지된 태아의 사산의 수치 요건 ‘1개월 이내’. -/
abbrev bound60 (months : Nat) : Prop := months ≤ 1

/-- 제62조제1항. 입양의 신고의 수치 요건 ‘13세 미만’. -/
abbrev bound62p1 (age : Nat) : Prop := age < 13

/-- 제67조제1항. 친양자의 입양신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound67p1 (months : Nat) : Prop := months ≤ 1

/-- 제69조제1항. 친양자의 파양신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound69p1 (months : Nat) : Prop := months ≤ 1

/-- 제72조. 재판에 의한 혼인의 수치 요건 ‘1개월 이내’. -/
abbrev bound72 (months : Nat) : Prop := months ≤ 1

/-- 제75조제2항. 협의상 이혼의 확인의 수치 요건 ‘3개월 이내’. -/
abbrev bound75p2 (months : Nat) : Prop := months ≤ 3

/-- 제79조제1항. 친권자 지정 및 변경 신고 등의 수치 요건 ‘1개월 이내’. -/
abbrev bound79p1 (months : Nat) : Prop := months ≤ 1

/-- 제80조제1항. 미성년후견 개시신고의 기재사항의 수치 요건 ‘1개월 이내’. -/
abbrev bound80p1 (months : Nat) : Prop := months ≤ 1

/-- 제80조제2항. 미성년후견 개시신고의 기재사항 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems80p2
    (item1 : Prop) -- 미성년자와 미성년후견인의 성명ㆍ출생연월일ㆍ주민등록번호 및 등록기준지(당사자가 외국인인 때에는 그 성명ㆍ출생연월일ㆍ국적 및 외국인등록번호)
    (item2 : Prop) -- 미성년후견 개시의 원인 및 연월일
    (item3 : Prop) -- 미성년후견인이 취임한 연월일
    : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제81조제1항. 미성년후견인 경질신고 등의 수치 요건 ‘1개월 이내’. -/
abbrev bound81p1 (months : Nat) : Prop := months ≤ 1

/-- 제83조제1항. 미성년후견 종료신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound83p1 (months : Nat) : Prop := months ≤ 1

/-- 제83조제2항. 미성년후견 종료신고 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems83p2
    (item1 : Prop) -- 미성년자와 미성년후견인의 성명ㆍ등록기준지 및 주민등록번호(당사자가 외국인인 때에는 그 성명ㆍ국적 및 외국인등록번호)
    (item2 : Prop) -- 미성년후견 종료의 원인 및 연월일
    : Prop :=
  item1 ∧ item2

/-- 제83조의2제1항. 미성년후견감독 개시신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound83a2p1 (months : Nat) : Prop := months ≤ 1

/-- 제83조의2제2항. 미성년후견감독 개시신고 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems83a2p2
    (item1 : Prop) -- 미성년후견감독인, 미성년후견인 및 미성년자의 성명ㆍ출생연월일ㆍ주민등록번호 및 등록기준지(당사자가 외국인인 때에는 그 성명ㆍ출생연월일ㆍ국적 및 외국인등록번호)
    (item2 : Prop) -- 미성년후견감독 개시의 원인 및 연월일
    (item3 : Prop) -- 미성년후견감독인이 취임한 연월일
    : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제83조의3제1항. 미성년후견감독인의 경질신고 등의 수치 요건 ‘1개월 이내’. -/
abbrev bound83a3p1 (months : Nat) : Prop := months ≤ 1

/-- 제83조의5제1항. 미성년후견감독 종료신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound83a5p1 (months : Nat) : Prop := months ≤ 1

/-- 제83조의5제2항. 미성년후견감독 종료신고 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems83a5p2
    (item1 : Prop) -- 미성년후견감독인, 미성년후견인 및 미성년자의 성명ㆍ출생연월일ㆍ주민등록번호 및 등록기준지(당사자가 외국인인 경우에는 그 성명ㆍ출생연월일ㆍ국적 및 외국인등록번호)
    (item2 : Prop) -- 미성년후견감독 종료의 원인 및 연월일
    : Prop :=
  item1 ∧ item2

/-- 제84조제1항. 사망신고의 신고인·기간 및 첨부서류. -/
abbrev deathReport (authorized medicalCertificate examinationCertificate : Prop) (monthsSinceKnowledge : Nat) : Prop :=
  authorized ∧ monthsSinceKnowledge ≤ 1 ∧ (medicalCertificate ∨ examinationCertificate)

/-- 제90조제3항. 등록불명자 등의 사망의 수치 요건 ‘10일 이내’. -/
abbrev bound90p3 (days : Nat) : Prop := days ≤ 10

/-- 제92조제1항. 실종선고의 신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound92p1 (months : Nat) : Prop := months ≤ 1

/-- 제96조제1항. 국적취득자의 성과 본의 창설 신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound96p1 (months : Nat) : Prop := months ≤ 1

/-- 제97조제1항. 국적상실신고의 기재사항의 수치 요건 ‘1개월 이내’. -/
abbrev bound97p1 (months : Nat) : Prop := months ≤ 1

/-- 제97조제2항. 국적상실신고의 기재사항 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems97p2
    (item1 : Prop) -- 국적상실자의 성명ㆍ주민등록번호 및 등록기준지
    (item2 : Prop) -- 국적상실의 원인 및 연월일
    (item3 : Prop) -- 새로 외국국적을 취득한 때에는 그 국적
    : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제98조제1항. 국적선택 등의 통보 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem98p1
    (item1 : Prop) -- 「국적법」 제13조에 따라 복수국적자로부터 대한민국의 국적을 선택한다는 신고를 수리한 때
    (item2 : Prop) -- 「국적법」 제14조제1항에 따라 국적이탈신고를 수리한 때
    (item3 : Prop) -- 「국적법」 제20조에 따라 대한민국 국민으로 판정한 때
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제99조제1항. 개명신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound99p1 (months : Nat) : Prop := months ≤ 1

/-- 제100조제1항. 성ㆍ본 변경신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound100p1 (months : Nat) : Prop := months ≤ 1

/-- 제101조제1항. 가족관계 등록 창설신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound101p1 (months : Nat) : Prop := months ≤ 1

/-- 제103조제1항. 판결에 의한 등록창설의 신고의 수치 요건 ‘1개월 이내’. -/
abbrev bound103p1 (months : Nat) : Prop := months ≤ 1

/-- 제106조. 정정신청의 의무의 수치 요건 ‘1개월 이내’. -/
abbrev bound106 (months : Nat) : Prop := months ≤ 1

/-- 제107조. 판결에 의한 등록부의 정정의 수치 요건 ‘1개월 이내’. -/
abbrev bound107 (months : Nat) : Prop := months ≤ 1

/-- 제117조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem117
    (item1 : Prop) -- 제11조제6항을 위반한 사람
    (item2 : Prop) -- 제13조제2항을 위반한 사람
    (item3 : Prop) -- 제14조제1항ㆍ제2항ㆍ제7항, 제14조의2 및 제14조의3을 위반하여 거짓이나 그 밖의 부정한 방법으로 다른 사람의 등록부등의 기록사항을 열람하거나 증명서를 교부받은 사람
    (item3a2 : Prop) -- 제42조를 위반하여 거짓이나 그 밖의 부정한 방법으로 다른 사람의 신고서류를 열람하거나 신고서류에 기재되어 있는 사항에 관한 증명서를 교부받은 사람
    (item4 : Prop) -- 이 법에 따른 등록사무처리의 권한에 관한 승인절차 없이 전산정보처리조직에 가족관계 등록정보를 입력ㆍ변경하여 정보처리를 하거나 기술적 수단을 이용하여 가족관계 등록정보를 알아낸 사람
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3a2 ∨ item4

/-- 제117조. 벌칙의 수치 요건 ‘3년 이하’. -/
abbrev bound117 (years : Nat) : Prop := years ≤ 3

/-- 제118조제1항. 벌칙의 수치 요건 ‘1년 이하’. -/
abbrev bound118p1 (years : Nat) : Prop := years ≤ 1

/-- 제120조. 과태료 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem120
    (item1 : Prop) -- 제115조제2항에 따른 명령을 위반한 때
    (item2 : Prop) -- 제116조에 따른 명령을 위반한 때
    : Prop :=
  item1 ∨ item2

/-- 제124조제2항. 과태료 부과ㆍ징수의 수치 요건 ‘30일 이내’. -/
abbrev bound124p2 (days : Nat) : Prop := days ≤ 30

end KoreanLaw.FamilyRegistration
