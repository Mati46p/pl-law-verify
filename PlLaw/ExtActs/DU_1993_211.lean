import PlLaw.Ext

/-! DU/1993/211: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_211
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1926/559" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2007/331" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2013/403" => .obowiazujacy
  | "DU/2017/1132" => .obowiazujacy
  | "DU/2025/794" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨87, "DU/2007/331"⟩, ⟨122, "DU/2010/530"⟩, ⟨125, "DU/2013/403"⟩, ⟨144, "DU/2017/1132"⟩, ⟨194, "DU/1964/93"⟩, ⟨195, "DU/2017/1132"⟩, ⟨196, "DU/1964/93"⟩, ⟨223, "DU/2025/794"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨72, "DU/1999/1178"⟩, ⟨220, "DU/1926/559"⟩, ⟨226, "DU/2004/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_211
