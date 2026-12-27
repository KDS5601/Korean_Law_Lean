import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 부동산등기법 -/

namespace KoreanLaw.RealEstateRegistration

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«등기부» : LegalTerm .realEstateRegistration :=
  ⟨"등기부", "제2조제1호", "\"등기부\"란 전산정보처리조직에 의하여 입력ㆍ처리된 등기정보자료를 대법원규칙으로 정하는 바에 따라 편성한 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«등기부부본자료» : LegalTerm .realEstateRegistration :=
  ⟨"등기부부본자료", "제2조제2호", "\"등기부부본자료\"(登記簿副本資料)란 등기부와 동일한 내용으로 보조기억장치에 기록된 자료를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«등기기록» : LegalTerm .realEstateRegistration :=
  ⟨"등기기록", "제2조제3호", "\"등기기록\"이란 1필의 토지 또는 1개의 건물에 관한 등기정보자료를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«등기필정보» : LegalTerm .realEstateRegistration :=
  ⟨"등기필정보", "제2조제4호", "\"등기필정보\"(登記畢情報)란 등기부에 새로운 권리자가 기록되는 경우에 그 권리자를 확인하기 위하여 제11조제1항에 따른 등기관이 작성한 정보를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 등기할 수 있는 권리 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem3
    (item1 : Prop) -- 소유권(所有權)
    (item2 : Prop) -- 지상권(地上權)
    (item3 : Prop) -- 지역권(地役權)
    (item4 : Prop) -- 전세권(傳貰權)
    (item5 : Prop) -- 저당권(抵當權)
    (item6 : Prop) -- 권리질권(權利質權)
    (item7 : Prop) -- 채권담보권(債權擔保權)
    (item8 : Prop) -- 임차권(賃借權)
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제4조제2항. 등기 순서를 정하는 번호. -/
def orderNumber (sameSection : Bool) (rank receipt : Nat) : Nat :=
  if sameSection then rank else receipt

/-- 제5조. 부기등기의 순위 및 같은 주등기 사이의 순서. -/
def supplementaryOrder (samePrincipal : Bool) (principalRank entryOrder : Nat) : Nat :=
  if samePrincipal then entryOrder else principalRank

/-- 제6조제1항. 등기신청 접수 간주 시각. -/
abbrev deemedReceipt (storageTime receiptTime : Nat) : Prop := receiptTime = storageTime

/-- 제6조제2항. 등기를 마친 경우의 효력 발생 시각. -/
abbrev effectiveTime (completed : Prop) (receiptTime effectiveFrom : Nat) : Prop :=
  completed → effectiveFrom = receiptTime

/-- 제10조제1항. 등기사무의 정지 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem10p1
    (item1 : Prop) -- 「재난 및 안전관리 기본법」 제3조제1호의 재난이 발생한 경우
    (item2 : Prop) -- 정전 또는 정보통신망의 장애가 발생한 경우
    (item3 : Prop) -- 그 밖에 제1호 또는 제2호에 준하는 사유가 발생한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제12조제1항. 등기관의 업무처리의 제한의 수치 요건 ‘2명 이상’. -/
abbrev bound12p1 (persons : Nat) : Prop := persons ≥ 2

/-- 제14조제1항. 등기부의 종류. -/
inductive Register where
  | land | building
  deriving Repr, DecidableEq

/-- 제14조제2항. 등기부의 영구보존. -/
def permanentRetention : Bool := true

/-- 제14조제3항. 등기부의 장소 외 이전 사유. -/
abbrev relocation (moved war naturalDisaster comparableEmergency : Prop) : Prop :=
  moved → war ∨ naturalDisaster ∨ comparableEmergency

/-- 제15조제1항. 한 필의 토지 또는 한 개 건물당 등기기록 수의 원칙. -/
def recordsPerProperty : Nat := 1

/-- 제23조제1항. 등기권리자와 등기의무자의 공동신청 원칙. -/
abbrev jointFiling (differentStatutoryRule jointApplication : Prop) : Prop :=
  ¬ differentStatutoryRule → jointApplication

/-- 제23조제2항. 소유권보존등기 및 그 말소의 신청 방식. -/
abbrev soleApplication (preservation cancellationOfPreservation appliedAlone : Prop) : Prop :=
  preservation ∨ cancellationOfPreservation → appliedAlone

/-- 제24조제1항. 등기신청의 방법 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem24p1
    (item1 : Prop) -- 방문신청: 신청인 또는 그 대리인(代理人)이 등기소에 출석하여 신청정보 및 첨부정보를 적은 서면을 제출하는 방법. 다만, 대리인이 변호사[법무법인, 법무법인(유한) 및 법무조합을 포함한다. 이하 같다]나 법무사[법무사법인 및 법무사법인(유한)을 포함한다. 이하 같다]인 경우에는 대법원규칙으로 정하는 사무원을 등기소에 출석하게 하여 그 서면을 제출할 수 있다.
    (item2 : Prop) -- 전자신청: 전산정보처리조직을 이용[이동통신단말장치에서 사용되는 애플리케이션(Application)을 통하여 이용하는 경우를 포함한다]하여 신청정보 및 첨부정보를 보내는 방법. 전자신청이 가능한 등기유형에 관한 사항과 전자신청의 방법은 대법원규칙으로 정한다.
    : Prop :=
  item1 ∨ item2

/-- 제29조. 신청의 각하 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem29
    (item1 : Prop) -- 사건이 그 등기소의 관할이 아닌 경우
    (item2 : Prop) -- 사건이 등기할 것이 아닌 경우
    (item3 : Prop) -- 신청할 권한이 없는 자가 신청한 경우
    (item4 : Prop) -- 제24조제1항제1호에 따라 등기를 신청할 때에 당사자나 그 대리인이 출석하지 아니한 경우
    (item5 : Prop) -- 신청정보의 제공이 대법원규칙으로 정한 방식에 맞지 아니한 경우
    (item6 : Prop) -- 신청정보의 부동산 또는 등기의 목적인 권리의 표시가 등기기록과 일치하지 아니한 경우
    (item7 : Prop) -- 신청정보의 등기의무자의 표시가 등기기록과 일치하지 아니한 경우. 다만, 다음 각 목의 어느 하나에 해당하는 경우는 제외한다.
    (item8 : Prop) -- 신청정보와 등기원인을 증명하는 정보가 일치하지 아니한 경우
    (item9 : Prop) -- 등기에 필요한 첨부정보를 제공하지 아니한 경우
    (item10 : Prop) -- 취득세(「지방세법」 제20조의2에 따라 분할납부하는 경우에는 등기하기 이전에 분할납부하여야 할 금액을 말한다), 등록면허세(등록에 대한 등록면허세만 해당한다) 또는 수수료를 내지 아니하거나 등기신청과 관련하여 다른 법률에 따라 부과된 의무를 이행하지 아니한 경우
    (item11 : Prop) -- 신청정보 또는 등기기록의 부동산의 표시가 토지대장ㆍ임야대장 또는 건축물대장과 일치하지 아니한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11

/-- 제32조제1항. 등기의 경정의 수치 요건 ‘2인 이상’. -/
abbrev bound32p1 (persons : Nat) : Prop := persons ≥ 2

/-- 제35조. 변경등기의 신청의 수치 요건 ‘1개월 이내’. -/
abbrev bound35 (months : Nat) : Prop := months ≤ 1

/-- 제36조제2항. 직권에 의한 표시변경등기의 수치 요건 ‘2인 이상’. -/
abbrev bound36p2 (persons : Nat) : Prop := persons ≥ 2

/-- 제39조. 멸실등기의 신청의 수치 요건 ‘1개월 이내’. -/
abbrev bound39 (months : Nat) : Prop := months ≤ 1

/-- 제41조제1항. 변경등기의 신청의 수치 요건 ‘1개월 이내’. -/
abbrev bound41p1 (months : Nat) : Prop := months ≤ 1

/-- 제43조제1항. 멸실등기의 신청의 수치 요건 ‘1개월 이내’. -/
abbrev bound43p1 (months : Nat) : Prop := months ≤ 1

/-- 제43조제2항. 멸실등기의 신청의 수치 요건 ‘1개월 이내’. -/
abbrev bound43p2 (months : Nat) : Prop := months ≤ 1

/-- 제45조제1항. 등기상 이해관계인이 있는 건물의 멸실의 수치 요건 ‘1개월 이내’. -/
abbrev bound45p1 (months : Nat) : Prop := months ≤ 1

/-- 제48조제4항. 등기사항의 수치 요건 ‘2인 이상’. -/
abbrev bound48p4 (persons : Nat) : Prop := persons ≥ 2

/-- 제50조제1항. 등기필정보 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem50p1
    (item1 : Prop) -- 등기권리자가 등기필정보의 통지를 원하지 아니하는 경우
    (item2 : Prop) -- 국가 또는 지방자치단체가 등기권리자인 경우
    (item3 : Prop) -- 제1호 및 제2호에서 규정한 경우 외에 대법원규칙으로 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조제1항. 직권에 의한 등기의 말소의 수치 요건 ‘1개월 이내’. -/
abbrev bound58p1 (months : Nat) : Prop := months ≤ 1

/-- 제65조. 소유권보존등기의 신청인 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem65
    (item1 : Prop) -- 토지대장, 임야대장 또는 건축물대장에 최초의 소유자로 등록되어 있는 자 또는 그 상속인, 그 밖의 포괄승계인
    (item2 : Prop) -- 확정판결에 의하여 자기의 소유권을 증명하는 자
    (item3 : Prop) -- 수용(收用)으로 인하여 소유권을 취득하였음을 증명하는 자
    (item4 : Prop) -- 특별자치도지사, 시장, 군수 또는 구청장(자치구의 구청장을 말한다)의 확인에 의하여 자기의 소유권을 증명하는 자(건물의 경우로 한정한다)
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제66조제3항. 미등기부동산의 처분제한의 등기와 직권보존의 수치 요건 ‘1개월 이내’. -/
abbrev bound66p3 (months : Nat) : Prop := months ≤ 1

/-- 제83조. 수탁자의 임무 종료에 의한 등기 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem83
    (item1 : Prop) -- 「신탁법」 제12조제1항 각 호의 어느 하나에 해당하여 수탁자의 임무가 종료된 경우
    (item2 : Prop) -- 「신탁법」 제16조제1항에 따라 수탁자를 해임한 경우
    (item3 : Prop) -- 「신탁법」 제16조제3항에 따라 법원이 수탁자를 해임한 경우
    (item4 : Prop) -- 「공익신탁법」 제27조에 따라 법무부장관이 직권으로 공익신탁의 수탁자를 해임한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제84조의2. 신탁재산에 관한 등기신청의 특례 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem84a2
    (item1 : Prop) -- 「신탁법」 제3조제1항제3호에 따라 신탁을 설정하는 경우
    (item2 : Prop) -- 「신탁법」 제34조제2항 각 호의 어느 하나에 해당하여 다음 각 목의 어느 하나의 행위를 하는 것이 허용된 경우
    (item3 : Prop) -- 「신탁법」 제90조 또는 제94조에 따라 수탁자가 신탁을 합병, 분할 또는 분할합병하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제1항. 촉탁에 의한 신탁변경등기 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem85p1
    (item1 : Prop) -- 수탁자 해임의 재판
    (item2 : Prop) -- 신탁관리인의 선임 또는 해임의 재판
    (item3 : Prop) -- 신탁 변경의 재판
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조제2항. 촉탁에 의한 신탁변경등기 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem85p2
    (item1 : Prop) -- 수탁자를 직권으로 해임한 경우
    (item2 : Prop) -- 신탁관리인을 직권으로 선임하거나 해임한 경우
    (item3 : Prop) -- 신탁내용의 변경을 명한 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제85조의2. 직권에 의한 신탁변경등기 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem85a2
    (item1 : Prop) -- 수탁자의 변경으로 인한 이전등기
    (item2 : Prop) -- 여러 명의 수탁자 중 1인의 임무 종료로 인한 변경등기
    (item3 : Prop) -- 수탁자인 등기명의인의 성명 및 주소(법인인 경우에는 그 명칭 및 사무소 소재지를 말한다)에 관한 변경등기 또는 경정등기
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제103조제2항. 등기관의 조치의 수치 요건 ‘3일 이내’. -/
abbrev bound103p2 (days : Nat) : Prop := days ≤ 3

/-- 제103조제3항. 등기관의 조치의 수치 요건 ‘3일 이내’. -/
abbrev bound103p3 (days : Nat) : Prop := days ≤ 3

/-- 제111조. 벌칙 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem111
    (item1 : Prop) -- 제110조제2항을 위반하여 등기필정보의 작성이나 관리에 관한 비밀을 누설한 사람
    (item2 : Prop) -- 제110조제3항을 위반하여 등기필정보를 취득한 사람 또는 그 사정을 알면서 등기필정보를 제공한 사람
    (item3 : Prop) -- 부정하게 취득한 등기필정보를 제2호의 목적으로 보관한 사람
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제111조. 벌칙의 수치 요건 ‘2년 이하’. -/
abbrev bound111 (years : Nat) : Prop := years ≤ 2

end KoreanLaw.RealEstateRegistration
