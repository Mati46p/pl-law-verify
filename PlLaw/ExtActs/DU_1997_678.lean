import PlLaw.Ext

/-! DU/1997/678: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_678
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/110" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1974/282" => .uchylony
  | "DU/1982/215" => .uchylony
  | "DU/1991/93" => .uchylony
  | "DU/1992/18" => .uchylony
  | "DU/1994/362" => .uchylony
  | "DU/1995/163" => .uchylony
  | "DU/1995/17" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/146" => .uchylony
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/647" => .uchylony
  | "DU/1997/153" => .uchylony
  | "DU/1997/255" => .obowiazujacy
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/496" => .uchylony
  | "DU/1997/55" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/433"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/31"⟩, ⟨0, "DU/1997/506"⟩, ⟨45, "DU/1996/189"⟩, ⟨45, "DU/1997/255"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/1967/110"⟩, ⟨45, "DU/1982/215"⟩, ⟨45, "DU/1991/93"⟩, ⟨45, "DU/1994/362"⟩, ⟨45, "DU/1996/146"⟩, ⟨46, "DU/1997/55"⟩, ⟨46, "DU/1997/153"⟩, ⟨46, "DU/1970/134"⟩, ⟨47, "DU/1992/18"⟩, ⟨47, "DU/1995/17"⟩, ⟨47, "DU/1995/163"⟩, ⟨47, "DU/1996/44"⟩, ⟨47, "DU/1996/647"⟩, ⟨47, "DU/1997/496"⟩, ⟨47, "DU/1974/282"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_678
