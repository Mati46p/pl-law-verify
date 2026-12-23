import PlLaw.Ext

/-! DU/2000/483: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_483
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/35" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1992/114" => .uchylony
  | "DU/1992/41" => .uchylony
  | "DU/1995/515" => .obowiazujacy
  | "DU/1996/62" => .uchylony
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/685" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/1015" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1216" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/483" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨0, "DU/1997/779"⟩, ⟨0, "DU/1997/1086"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/872"⟩, ⟨0, "DU/1999/1216"⟩, ⟨0, "DU/2000/136"⟩, ⟨10, "DU/1997/272"⟩, ⟨10, "DU/1997/554"⟩, ⟨10, "DU/1997/769"⟩, ⟨10, "DU/1997/934"⟩, ⟨10, "DU/1999/1255"⟩, ⟨12, "DU/1995/515"⟩, ⟨13, "DU/1997/602"⟩, ⟨13, "DU/1997/779"⟩, ⟨13, "DU/1997/1086"⟩, ⟨13, "DU/1998/668"⟩, ⟨13, "DU/1998/872"⟩, ⟨13, "DU/1999/1216"⟩, ⟨13, "DU/2000/136"⟩, ⟨13, "DU/2000/483"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/1996/62"⟩, ⟨10, "DU/1997/685"⟩, ⟨10, "DU/1998/1015"⟩, ⟨10, "DU/1999/483"⟩, ⟨10, "DU/1999/1178"⟩, ⟨10, "DU/1990/344"⟩, ⟨12, "DU/1992/41"⟩, ⟨12, "DU/1992/114"⟩, ⟨12, "DU/1983/35"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_483
