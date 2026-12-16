import PlLaw.Ext

/-! DU/1998/375: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_375
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1994/323" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1995/479" => .obowiazujacy
  | "DU/1995/480" => .obowiazujacy
  | "DU/1995/481" => .obowiazujacy
  | "DU/1995/482" => .obowiazujacy
  | "DU/1997/251" => .obowiazujacy
  | "DU/1997/252" => .obowiazujacy
  | "DU/1997/253" => .obowiazujacy
  | "DU/1997/254" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1989/155"⟩, ⟨35, "DU/1989/154"⟩, ⟨36, "DU/1991/287"⟩, ⟨44, "DU/1994/323"⟩, ⟨51, "DU/1994/324"⟩, ⟨57, "DU/1995/479"⟩, ⟨64, "DU/1995/480"⟩, ⟨72, "DU/1995/481"⟩, ⟨79, "DU/1995/482"⟩, ⟨84, "DU/1997/251"⟩, ⟨87, "DU/1997/252"⟩, ⟨88, "DU/1997/253"⟩, ⟨91, "DU/1997/254"⟩, ⟨96, "DU/1989/155"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_375
