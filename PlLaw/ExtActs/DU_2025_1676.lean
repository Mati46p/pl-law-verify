import PlLaw.Ext

/-! DU/2025/1676: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1676
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2015/541" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2021/1997" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨36, "DU/1971/114"⟩, ⟨37, "DU/2001/1371"⟩, ⟨44, "DU/2011/151"⟩, ⟨49, "DU/2011/151"⟩, ⟨129, "DU/2002/1679"⟩, ⟨133, "DU/2015/541"⟩, ⟨138, "DU/2018/957"⟩, ⟨143, "DU/2021/1997"⟩, ⟨144, "DU/2021/2328"⟩, ⟨159, "DU/1997/557"⟩, ⟨167, "DU/1971/114"⟩, ⟨167, "DU/2018/957"⟩, ⟨167, "DU/2021/2328"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1676
