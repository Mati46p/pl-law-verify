import PlLaw.Ext

/-! DU/2000/552: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_552
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1995/368" => .uchylony
  | "DU/1997/643" => .uchylony
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1987/123"⟩, ⟨29, "DU/1964/296"⟩, ⟨30, "DU/1981/101"⟩, ⟨31, "DU/1990/95"⟩, ⟨37, "DU/1998/576"⟩, ⟨39, "DU/1998/578"⟩, ⟨40, "DU/1987/123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨32, "DU/1990/344"⟩, ⟨35, "DU/1995/368"⟩, ⟨36, "DU/1997/643"⟩, ⟨38, "DU/1998/577"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_552
