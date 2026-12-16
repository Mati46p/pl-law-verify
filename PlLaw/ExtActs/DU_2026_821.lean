import PlLaw.Ext

/-! DU/2026/821: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_821
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/2002/1184" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2026/821" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2018/1668"⟩, ⟨11, "DU/1999/1063"⟩, ⟨14, "DU/1990/179"⟩, ⟨15, "DU/1990/462"⟩, ⟨16, "DU/1991/400"⟩, ⟨17, "DU/2018/138"⟩, ⟨29, "DU/2018/1668"⟩, ⟨31, "DU/2011/654"⟩, ⟨32, "DU/2011/654"⟩, ⟨39, "DU/2018/1668"⟩, ⟨41, "DU/2002/1184"⟩, ⟨47, "DU/1974/141"⟩, ⟨58, "DU/2018/1668"⟩, ⟨59, "DU/1990/179"⟩, ⟨66, "DU/1990/462"⟩, ⟨84, "DU/1991/400"⟩, ⟨84, "DU/2002/1679"⟩, ⟨85, "DU/2002/1184"⟩, ⟨88, "DU/2018/138"⟩, ⟨95, "DU/2018/1668"⟩, ⟨106, "DU/2026/821"⟩, ⟨122, "DU/1990/179"⟩, ⟨122, "DU/2018/138"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_821
