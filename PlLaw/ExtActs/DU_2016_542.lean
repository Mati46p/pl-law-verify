import PlLaw.Ext

/-! DU/2016/542: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_542
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/1700" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2002/1007"⟩, ⟨17, "DU/2006/1700"⟩, ⟨22, "DU/2011/1367"⟩, ⟨22, "DU/2002/1112"⟩, ⟨209, "DU/2002/1204"⟩, ⟨262, "DU/2001/636"⟩, ⟨363, "DU/1974/141"⟩, ⟨373, "DU/2000/306"⟩, ⟨418, "DU/1974/141"⟩, ⟨427, "DU/1974/141"⟩, ⟨544, "DU/2018/646"⟩, ⟨545, "DU/1960/168"⟩, ⟨546, "DU/1997/926"⟩, ⟨598, "DU/1997/926"⟩, ⟨831, "DU/1974/141"⟩, ⟨896, "DU/2016/542"⟩, ⟨897, "DU/2025/179"⟩, ⟨900, "DU/2024/1089"⟩, ⟨903, "DU/2002/1360"⟩, ⟨904, "DU/2003/789"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_542
