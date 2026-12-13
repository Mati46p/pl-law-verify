import PlLaw.Ext

/-! DU/2018/62: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_62
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2017/1132" => .obowiazujacy
  | "DU/2017/1221" => .uchylony
  | "DU/2017/1876" => .uchylony
  | "DU/2017/2003" => .uchylony
  | "DU/2017/2065" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2017/2342" => .uchylony
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2017/459" => .uchylony
  | "DU/2017/933" => .obowiazujacy
  | "DU/2018/62" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2491"⟩, ⟨0, "DU/2004/535"⟩, ⟨7, "DU/2017/2201"⟩, ⟨7, "DU/1994/591"⟩, ⟨8, "DU/2017/2361"⟩, ⟨8, "DU/2017/2491"⟩, ⟨13, "DU/2009/1240"⟩, ⟨16, "DU/2017/2486"⟩, ⟨16, "DU/2017/2491"⟩, ⟨16, "DU/2012/855"⟩, ⟨17, "DU/2011/1175"⟩, ⟨25, "DU/2017/933"⟩, ⟨25, "DU/2017/1132"⟩, ⟨25, "DU/1964/93"⟩, ⟨26, "DU/2018/62"⟩, ⟨26, "DU/2011/1175"⟩, ⟨34, "DU/1964/93"⟩, ⟨35, "DU/2011/1175"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1221"⟩, ⟨7, "DU/2017/2342"⟩, ⟨8, "DU/2017/1876"⟩, ⟨13, "DU/2017/2077"⟩, ⟨16, "DU/2017/2065"⟩, ⟨17, "DU/2017/2003"⟩, ⟨25, "DU/2017/459"⟩, ⟨26, "DU/2017/2003"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_62
