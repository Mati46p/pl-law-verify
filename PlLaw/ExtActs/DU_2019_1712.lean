import PlLaw.Ext

/-! DU/2019/1712: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1712
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2018/2081" => .uchylony
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1396" => .uchylony
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1524" => .obowiazujacy
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/630"⟩, ⟨0, "DU/2019/1501"⟩, ⟨0, "DU/2019/1589"⟩, ⟨0, "DU/2008/1227"⟩, ⟨91, "DU/2019/1309"⟩, ⟨91, "DU/2019/1524"⟩, ⟨91, "DU/2019/1696"⟩, ⟨91, "DU/1994/414"⟩, ⟨96, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2081"⟩, ⟨91, "DU/2019/1186"⟩, ⟨96, "DU/2019/1396"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1712
