import PlLaw.Ext

/-! DU/2012/1302: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1302
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2009/1220" => .uchylony
  | "DU/2010/1287" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨45, "DU/1989/163"⟩, ⟨52, "DU/1991/444"⟩, ⟨70, "DU/2004/880"⟩, ⟨87, "DU/1989/163"⟩, ⟨115, "DU/1989/163"⟩, ⟨120, "DU/1989/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/2010/1287"⟩, ⟨70, "DU/2009/1220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1302
