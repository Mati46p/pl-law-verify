import PlLaw.Ext

/-! DU/2000/787: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_787
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1995/640" => .obowiazujacy
  | "DU/1996/402" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/860" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/214"⟩, ⟨0, "DU/1984/187"⟩, ⟨0, "DU/1988/132"⟩, ⟨0, "DU/1989/178"⟩, ⟨0, "DU/1990/121"⟩, ⟨0, "DU/1991/234"⟩, ⟨0, "DU/1991/400"⟩, ⟨0, "DU/1991/425"⟩, ⟨0, "DU/1992/254"⟩, ⟨0, "DU/1992/451"⟩, ⟨0, "DU/1994/704"⟩, ⟨0, "DU/1995/640"⟩, ⟨0, "DU/1996/496"⟩, ⟨0, "DU/1997/604"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/860"⟩, ⟨0, "DU/1998/1016"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/1999/778"⟩, ⟨0, "DU/2000/69"⟩, ⟨16, "DU/1982/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1989/24"⟩, ⟨0, "DU/1996/402"⟩, ⟨0, "DU/1997/882"⟩, ⟨0, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_787
