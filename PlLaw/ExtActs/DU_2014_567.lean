import PlLaw.Ext

/-! DU/2014/567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2012/1548" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2012/1548"⟩, ⟨4, "DU/2003/2255"⟩, ⟨5, "DU/2003/2255"⟩, ⟨14, "DU/1991/24"⟩, ⟨22, "DU/2003/2255"⟩, ⟨30, "DU/2019/1818"⟩, ⟨32, "DU/2019/1818"⟩, ⟨42, "DU/2003/2255"⟩, ⟨45, "DU/2003/2255"⟩, ⟨46, "DU/2003/2255"⟩, ⟨47, "DU/2003/2255"⟩, ⟨60, "DU/2004/2135"⟩, ⟨61, "DU/2012/1548"⟩, ⟨63, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_567
