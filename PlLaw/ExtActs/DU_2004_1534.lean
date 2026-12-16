import PlLaw.Ext

/-! DU/2004/1534: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1534
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/155" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1995/480" => .obowiazujacy
  | "DU/1998/375" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2000/319" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2003/2217" => .uchylony
  | "DU/2004/623" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1271"⟩, ⟨0, "DU/2004/623"⟩, ⟨0, "DU/1989/155"⟩, ⟨17, "DU/1991/287"⟩, ⟨18, "DU/1994/324"⟩, ⟨18, "DU/1998/375"⟩, ⟨18, "DU/1998/668"⟩, ⟨18, "DU/2004/623"⟩, ⟨19, "DU/1995/480"⟩, ⟨21, "DU/1989/155"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/319"⟩, ⟨0, "DU/2003/2217"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1534
