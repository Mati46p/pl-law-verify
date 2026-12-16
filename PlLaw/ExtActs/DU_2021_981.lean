import PlLaw.Ext

/-! DU/2021/981: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_981
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1845" => .uchylony
  | "DU/2020/2255" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/725" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/974" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨1, "DU/2001/1381"⟩, ⟨4, "DU/2008/1570"⟩, ⟨8, "DU/2020/1517"⟩, ⟨8, "DU/2019/53"⟩, ⟨9, "DU/2020/875"⟩, ⟨9, "DU/2020/1086"⟩, ⟨9, "DU/2020/2255"⟩, ⟨9, "DU/2020/2320"⟩, ⟨9, "DU/2021/159"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/1842"⟩, ⟨1, "DU/2021/974"⟩, ⟨4, "DU/2020/1845"⟩, ⟨8, "DU/2020/725"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_981
