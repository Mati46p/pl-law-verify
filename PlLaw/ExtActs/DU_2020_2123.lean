import PlLaw.Ext

/-! DU/2020/2123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2016/1206" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2020/1065" => .obowiazujacy
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨72, "DU/1992/86"⟩, ⟨147, "DU/1998/930"⟩, ⟨172, "DU/2020/374"⟩, ⟨185, "DU/1994/591"⟩, ⟨186, "DU/1997/926"⟩, ⟨187, "DU/2006/1353"⟩, ⟨193, "DU/2016/1206"⟩, ⟨199, "DU/2019/1655"⟩, ⟨202, "DU/2020/374"⟩, ⟨203, "DU/2020/1106"⟩, ⟨204, "DU/2020/1065"⟩, ⟨237, "DU/1997/926"⟩, ⟨239, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2123
