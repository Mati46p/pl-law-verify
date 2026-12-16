import PlLaw.Ext

/-! DU/2023/1523: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1523
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2023/1523" => .obowiazujacy
  | "DU/2024/1544" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2016/868"⟩, ⟨19, "DU/2016/868"⟩, ⟨22, "DU/1951/28"⟩, ⟨25, "DU/2001/1371"⟩, ⟨28, "DU/1974/141"⟩, ⟨40, "DU/2001/1371"⟩, ⟨51, "DU/2016/868"⟩, ⟨54, "DU/2016/868"⟩, ⟨57, "DU/2016/868"⟩, ⟨58, "DU/2016/868"⟩, ⟨60, "DU/2016/868"⟩, ⟨61, "DU/2016/868"⟩, ⟨74, "DU/2001/1371"⟩, ⟨82, "DU/2016/868"⟩, ⟨122, "DU/2001/1371"⟩, ⟨123, "DU/2001/1371"⟩, ⟨139, "DU/2016/868"⟩, ⟨144, "DU/2016/868"⟩, ⟨151, "DU/2001/1371"⟩, ⟨154, "DU/2016/868"⟩, ⟨166, "DU/1997/602"⟩, ⟨167, "DU/1997/602"⟩, ⟨168, "DU/1997/602"⟩, ⟨169, "DU/1966/151"⟩, ⟨184, "DU/2016/868"⟩, ⟨185, "DU/2016/868"⟩, ⟨207, "DU/2016/868"⟩, ⟨209, "DU/2016/868"⟩, ⟨211, "DU/2016/868"⟩, ⟨217, "DU/2001/1148"⟩, ⟨231, "DU/2016/868"⟩, ⟨248, "DU/2023/1523"⟩, ⟨254, "DU/2024/1544"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1523
