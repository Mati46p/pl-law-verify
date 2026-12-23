import PlLaw.Ext

/-! DU/2003/2020: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2020
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/49" => .obowiazujacy
  | "DU/1995/446" => .uchylony
  | "DU/1997/369" => .uchylony
  | "DU/2001/1350" => .uchylony
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/634" => .uchylony
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨69, "DU/1985/49"⟩, ⟨79, "DU/2001/44"⟩, ⟨80, "DU/2002/1145"⟩, ⟨84, "DU/2002/1360"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/634"⟩, ⟨72, "DU/1995/446"⟩, ⟨73, "DU/1997/369"⟩, ⟨78, "DU/2001/1350"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2020
