import PlLaw.Ext

/-! DU/2000/985: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_985
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/473" => .uchylony
  | "DU/1997/604" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2011/112"⟩, ⟨23, "DU/1990/95"⟩, ⟨24, "DU/1998/578"⟩, ⟨25, "DU/1998/576"⟩, ⟨169, "DU/1984/24"⟩, ⟨170, "DU/1964/93"⟩, ⟨197, "DU/1997/604"⟩, ⟨235, "DU/2011/112"⟩, ⟨236, "DU/2011/112"⟩, ⟨305, "DU/2024/1907"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨303, "DU/1991/473"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_985
