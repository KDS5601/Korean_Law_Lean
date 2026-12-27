import KoreanLaw.Priority

/-! 조례안·규칙안·법률행위 검토. 적용 사실은 검토자가 확인한다.
판단에 필요한 사실을 알 수 없을 때에는 결론을 내리지 않고 근거 조문을 제시한다. -/

namespace KoreanLaw.Review

open Consistency

private def atLaw (code : Code) (n : Nat) (p := 0) : Ref := ⟨code, ⟨n, 0⟩, p⟩

/-- 사적 자치에 관한 약정의 효력과 공법상 위임의 문제를 분리한다.
조문 중 검토한 효과만 표시한다. 미분류에서 약정의 허용이나 무효를 추론하지 않는다. -/
inductive Force where
  | unclassified | defaultRule | mandatory | protective
  deriving BEq, Inhabited, Repr

def Force.label : Force → String
  | .unclassified => "미분류"
  | .defaultRule => "임의규정"
  | .mandatory => "강행규정"
  | .protective => "편면적 강행규정"

structure Effect where
  basis : Ref
  force : Force
  scope : String

def reviewed : List Effect := [
  ⟨atLaw .civil 379, .defaultRule, "이자 있는 채권의 법정이율. 다른 법률이나 약정이 없을 때 연 5%를 적용합니다."⟩,
  ⟨atLaw .civil 103, .mandatory, "선량한 풍속이나 사회질서에 위반한 내용은 합의가 있어도 무효입니다."⟩,
  ⟨atLaw .housingLease 10, .protective, "이 법에 위반되고 임차인에게 불리한 약정의 효력을 배제합니다."⟩,
  ⟨atLaw .commercialLease 15, .protective, "적용 범위를 먼저 확인합니다. 위반 약정이 임차인에게 불리한 경우에 한합니다."⟩,
  ⟨atLaw .laborStandards 15 1, .protective, "법정 기준에 못 미치는 부분만 무효입니다. 제2항에 따라 그 부분에는 법정 기준을 적용합니다."⟩
]

def forceAt (r : Ref) : Force :=
  ((reviewed.find? (·.basis == r)).map (·.force)).getD .unclassified

inductive Step where
  | ask (question : String) (sources : List Ref) (yes no : Step)
  | result (heading detail : String) (sources : List Ref)
  deriving Inhabited

/-- 답변을 유보하면 해당 질문에 머문다. -/
def Step.answer (step : Step) (choice : Option Bool) : Step :=
  match step, choice with
  | .ask _ _ yes _, some true => yes
  | .ask _ _ _ no, some false => no
  | _, _ => step

open Step

private def localRef (n : Nat) (p := 0) := atLaw .localAutonomy n p
private def localLimits : Step :=
  ask "시·군·자치구의 안이 적용되는 시·도 조례나 규칙과 충돌하나요?" [localRef 30]
    (result "시·도 규정과 대조" "같은 사무에 적용되는 시·도 조례와 규칙의 범위를 확인하고 충돌하는 문구를 조정하세요." [localRef 30])
    (result "개별 법령 확인" "해당 사무의 개별법과 조례 위임 조항, 특별규정, 시행일을 대조하세요. 법령이 조례에 맡긴 내용을 그 하위 법령이 제한하거나 직접 정할 수 없습니다." [localRef 28 2, localRef 30])

def ordinance : Step :=
  ask "해당 지방자치단체의 사무이고 법령의 범위 안에 있나요?" [atLaw .constitution 117 1, localRef 28 1]
    (ask "주민의 권리를 제한하거나 의무를 부과하거나 벌칙을 정하나요?" [localRef 28 1]
      (ask "그 내용과 범위를 뒷받침하는 법률의 위임이 있나요?" [localRef 28 1]
        localLimits
        (result "법률 위임 근거 필요" "권리 제한·의무 부과·벌칙 문구를 분리하고 해당 조항을 뒷받침하는 법률의 위임을 확인하세요." [localRef 28 1]))
      localLimits)
    (result "제정 권한과 법령 범위 확인" "사무의 귀속과 상위 법령이 허용하는 범위를 먼저 확인하세요." [atLaw .constitution 117 1, localRef 28 1])

def localRule : Step :=
  ask "단체장의 권한에 속하는 사무이며 적용되는 법령과 조례의 범위 안에 있나요?" [localRef 29]
    localLimits
    (result "규칙 제정 범위 확인" "단체장의 소관 사무와 조례가 규칙에 맡긴 한계를 확인하세요." [localRef 29])

private def basisCheck : Step :=
  ask "국민의 권리를 제한하거나 의무를 부과하거나 국민생활에 중요한 영향을 주나요?" [atLaw .administrative 8]
    (ask "그 행정작용에 법률상 근거가 있나요?" [atLaw .administrative 8]
      (result "위임 범위와 예외 확인" "근거 조항의 주체·대상·조건·한도와 특별규정을 대조하세요. 법령이 조례에 맡긴 사항도 구별하세요." [atLaw .administrative 5 1, localRef 28 2])
      (result "법률상 근거 필요" "해당하는 법률 근거를 확인하고, 근거가 없는 제한·의무는 재검토하세요." [atLaw .administrative 8]))
    (result "법률 위반 여부 확인" "개별 법률과 시행일을 대조하세요. 별도 근거가 필요한 사안인지도 확인하세요." [atLaw .administrative 8])

def executive : Step :=
  ask "국민에게 직접 적용할 법규명령으로 제정하나요?" [atLaw .constitution 75, atLaw .constitution 95]
    (ask "대통령령이면 구체적 위임이나 법률 집행상 필요가, 총리령·부령이면 소관 사무에 대한 위임이나 직권이 있나요?" [atLaw .constitution 75, atLaw .constitution 95]
      basisCheck
      (result "발령 권한 확인" "법령 형식과 소관 기관을 먼저 대조하세요. 집행이나 직권을 이유로 새 권리 제한을 만들 수 있는지는 별도 문제입니다." [atLaw .constitution 75, atLaw .constitution 95, atLaw .administrative 8]))
    (ask "훈령·예규·고시 등으로 국민의 권리·의무를 직접 정하려 하나요?" [atLaw .administrative 8]
      (result "대외적 효력과 법령의 위임 확인" "내부 기준만으로 국민을 구속한다고 전제하지 마세요. 구체적인 법령의 위임과 그 범위, 법령을 보충하는 성격을 검토하세요." [atLaw .administrative 8])
      basisCheck)

def contract : Step :=
  ask "약정의 내용이 선량한 풍속이나 그 밖의 사회질서에 위배되나요?" [atLaw .civil 103]
    (result "반사회질서 법률행위 검토" "이 요건이 성립하면 민법 제103조의 무효 사유에 해당합니다." [atLaw .civil 103])
    (ask "이 약정에 적용되는 개별법의 강행규정이나 보호 규정이 있나요?" [atLaw .civil 105]
      (result "보호 대상과 무효 범위 확인" "해당 법률의 적용 범위와 불이익 요건을 확인하세요. 임차인에게 불리한 약정과 근로조건 기준 미달 부분은 각각 효력 판단이 다릅니다." [atLaw .housingLease 10, atLaw .commercialLease 15, atLaw .laborStandards 15 1, atLaw .laborStandards 15 2])
      (ask "대상 규정이 임의규정이고 당사자가 그와 다른 의사를 표시했나요?" [atLaw .civil 105]
        (result "당사자 의사 우선 검토" "민법 제105조 요건을 충족하면 당사자의 의사에 따릅니다. 이율 약정이라면 별도 최고이율도 확인하세요." [atLaw .civil 105, atLaw .civil 379])
        (result "약정과 보충 규정 확인" "임의규정인지 불분명하면 판단을 보류하세요. 다른 약정이 없으면 해당 사안에 적용되는 법정 기준을 찾으세요." [atLaw .civil 105])))

def housing : Step :=
  ask "주거용 건물의 전부 또는 일부를 빌리며 일시사용이 명백한 경우에 해당하지 않나요?" [atLaw .housingLease 2, atLaw .housingLease 11]
    (ask "2년보다 짧은 기간을 약정했나요?" [atLaw .housingLease 4 1]
      (ask "임차인 본인이 그 짧은 약정기간의 유효함을 주장하나요?" [atLaw .housingLease 4 1]
        (result "임차인의 단기 약정 주장" "임차인은 약정한 단기 기간이 유효하다고 주장할 수 있습니다. 보증금 반환 전의 존속 규정도 확인하세요." [atLaw .housingLease 4 1, atLaw .housingLease 4 2])
        (result "2년 보호기간 검토" "이 법이 적용되면 원칙적으로 2년으로 봅니다. 임대인이 짧은 기간만으로 종료를 주장하는 경우 제10조도 대조하세요." [atLaw .housingLease 4 1, atLaw .housingLease 10]))
      (result "기간 약정 유무 확인" "기간을 정하지 않은 경우에도 2년으로 봅니다. 2년 이상의 약정은 이 조항으로 단축하지 않습니다." [atLaw .housingLease 4 1]))
    (result "적용 범위부터 확인" "주거용 여부와 일시사용 목적을 확인하세요. 제11조에 해당하면 이 법을 적용하지 않습니다." [atLaw .housingLease 2, atLaw .housingLease 11])

def guides : List (String × Step) := [
  ("조례안", ordinance), ("지자체 규칙안", localRule), ("행정부 규정안", executive),
  ("계약·약정", contract), ("주택 임대차기간", housing)]

end KoreanLaw.Review
