import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 행정절차법 -/

namespace KoreanLaw.AdministrativeProcedure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«행정청» : LegalTerm .administrativeProcedure :=
  ⟨"행정청", "제2조제1호", "“행정청”이란 다음 각 목의 자를 말한다.\n가. 행정에 관한 의사를 결정하여 표시하는 국가 또는 지방자치단체의 기관\n나. 그 밖에 법령 또는 자치법규(이하 “법령등”이라 한다)에 따라 행정권한을 가지고 있거나 위임 또는 위탁받은 공공단체 또는 그 기관이나 사인(私人)"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«처분» : LegalTerm .administrativeProcedure :=
  ⟨"처분", "제2조제2호", "“처분”이란 행정청이 행하는 구체적 사실에 관한 법 집행으로서의 공권력의 행사 또는 그 거부와 그 밖에 이에 준하는 행정작용(行政作用)을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«행정지도» : LegalTerm .administrativeProcedure :=
  ⟨"행정지도", "제2조제3호", "“행정지도”란 행정기관이 그 소관 사무의 범위에서 일정한 행정목적을 실현하기 위하여 특정인에게 일정한 행위를 하거나 하지 아니하도록 지도, 권고, 조언 등을 하는 행정작용을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«당사자등» : LegalTerm .administrativeProcedure :=
  ⟨"당사자등", "제2조제4호", "“당사자등”이란 다음 각 목의 자를 말한다.\n가. 행정청의 처분에 대하여 직접 그 상대가 되는 당사자\n나. 행정청이 직권으로 또는 신청에 따라 행정절차에 참여하게 한 이해관계인"⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«청문» : LegalTerm .administrativeProcedure :=
  ⟨"청문", "제2조제5호", "“청문”이란 행정청이 어떠한 처분을 하기 전에 당사자등의 의견을 직접 듣고 증거를 조사하는 절차를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«공청회» : LegalTerm .administrativeProcedure :=
  ⟨"공청회", "제2조제6호", "“공청회”란 행정청이 공개적인 토론을 통하여 어떠한 행정작용에 대하여 당사자등, 전문지식과 경험을 가진 사람, 그 밖의 일반인으로부터 의견을 널리 수렴하는 절차를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«의견제출» : LegalTerm .administrativeProcedure :=
  ⟨"의견제출", "제2조제7호", "“의견제출”이란 행정청이 어떠한 행정작용을 하기 전에 당사자등이 의견을 제시하는 절차로서 청문이나 공청회에 해당하지 아니하는 절차를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«전자문서» : LegalTerm .administrativeProcedure :=
  ⟨"전자문서", "제2조제8호", "“전자문서”란 컴퓨터 등 정보처리능력을 가진 장치에 의하여 전자적인 형태로 작성되어 송신ㆍ수신 또는 저장된 정보를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«정보통신망» : LegalTerm .administrativeProcedure :=
  ⟨"정보통신망", "제2조제9호", "“정보통신망”이란 전기통신설비를 활용하거나 전기통신설비와 컴퓨터 및 컴퓨터 이용기술을 활용하여 정보를 수집ㆍ가공ㆍ저장ㆍ검색ㆍ송신 또는 수신하는 정보통신체제를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제1조. 행정 참여를 통한 공정성·투명성·신뢰성 확보와 권익 보호. -/
abbrev purpose (participation fairness transparency trust protection : Prop) :=
  participation ∧ fairness ∧ transparency ∧ trust ∧ protection

/-- 제3조제1항·제2항. 열거된 행정절차에 관한 기본 적용 범위. -/
abbrev scope (listedProcedure specialLaw excluded : Prop) :=
  listedProcedure ∧ ¬ specialLaw ∧ ¬ excluded

/-- 제4조제1항. 행정청의 직무상 신의성실. -/
abbrev goodFaith (performingDuty actingInGoodFaith : Prop) := performingDuty → actingInGoodFaith

/-- 제5조. 명확성 및 해석 요청에 대한 응답. -/
abbrev clarity (specific clear : Prop) := specific ∧ clear
abbrev interpretation (unclear requested specialReason comply : Prop) :=
  unclear ∧ requested ∧ ¬ specialReason → comply

/-- 제11조제1항. 당사자등의 공동행위 시 대표자 선정. -/
abbrev representation (jointAction maySelect : Prop) := jointAction → maySelect

/-- 제15조제1항·제2항. 도달의 효력 및 전자문서 도달 의제. -/
abbrev service (specialRule reached effective : Prop) := ¬ specialRule ∧ reached → effective
abbrev electronic (servedElectronically enteredDesignatedSystem deemedReceived : Prop) :=
  servedElectronically ∧ enteredDesignatedSystem → deemedReceived

/-- 제19조제2항. 부득이한 사유로 처리기간 내 처리가 곤란한 경우의 연장 한도. -/
abbrev extension (unavoidableDifficulty : Prop) (priorExtensions original extra : Nat) :=
  unavoidableDifficulty ∧ priorExtensions = 0 ∧ extra ≤ original

/-- 제21조제1항. 사전 통지 대상이 되는 처분의 종류. -/
abbrev priorNoticeTarget (imposesObligation restrictsInterests : Prop) :=
  imposesObligation ∨ restrictsInterests

/-- 제25조. 명백한 잘못의 정정과 통지. -/
abbrev correction (typo miscalculation similarObviousError correctPromptly notify : Prop) :=
  (typo ∨ miscalculation ∨ similarObviousError) → correctPromptly ∧ notify

/-- 제38조. 공청회 개최 사전 통지 일수. -/
def hearingNoticeDays : Nat := 14

/-- 제43조. 특별한 사정이 없을 때 입법예고기간의 하한. -/
abbrev noticePeriod (specialCircumstances : Prop) (localRule : Bool) (days : Nat) :=
  ¬ specialCircumstances → (if localRule then 20 else 40) ≤ days

/-- 제48조. 최소한의 행정지도 및 부당한 강요와 불이익 금지. -/
abbrev guidance (minimum improperCoercion disadvantageForNoncompliance : Prop) :=
  minimum ∧ ¬ improperCoercion ∧ ¬ disadvantageForNoncompliance

end KoreanLaw.AdministrativeProcedure
