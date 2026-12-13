import PlLaw.Ext

/-! DU/2018/1722: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1722
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2017/1405" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2180" => .obowiazujacy
  | "DU/2018/1445" => .uchylony
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/1588" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/433" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/799" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/1566"⟩, ⟨0, "DU/2017/2180"⟩, ⟨0, "DU/2018/650"⟩, ⟨0, "DU/2018/710"⟩, ⟨0, "DU/2018/1479"⟩, ⟨0, "DU/2018/1669"⟩, ⟨58, "DU/2018/1588"⟩, ⟨58, "DU/2018/1669"⟩, ⟨58, "DU/2018/1693"⟩, ⟨58, "DU/1991/31"⟩, ⟨59, "DU/2001/627"⟩, ⟨68, "DU/2008/1227"⟩, ⟨69, "DU/2010/963"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨58, "DU/2018/1445"⟩, ⟨59, "DU/2018/799"⟩, ⟨68, "DU/2017/1405"⟩, ⟨69, "DU/2018/433"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1722
