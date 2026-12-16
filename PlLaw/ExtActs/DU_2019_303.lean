import PlLaw.Ext

/-! DU/2019/303: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_303
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1991/350"⟩, ⟨22, "DU/1974/141"⟩, ⟨27, "DU/1982/19"⟩, ⟨36, "DU/1991/350"⟩, ⟨38, "DU/2018/1162"⟩, ⟨38, "DU/1991/350"⟩, ⟨40, "DU/1998/1118"⟩, ⟨42, "DU/1998/1118"⟩, ⟨42, "DU/1994/214"⟩, ⟨42, "DU/1994/36"⟩, ⟨43, "DU/1998/887"⟩, ⟨49, "DU/1991/350"⟩, ⟨87, "DU/1991/350"⟩, ⟨108, "DU/1960/168"⟩, ⟨108, "DU/2002/1270"⟩, ⟨114, "DU/2014/1741"⟩, ⟨119, "DU/1998/1118"⟩, ⟨119, "DU/1994/36"⟩, ⟨140, "DU/1998/1118"⟩, ⟨143, "DU/2009/1240"⟩, ⟨147, "DU/1960/168"⟩, ⟨148, "DU/1964/296"⟩, ⟨157, "DU/2025/620"⟩, ⟨159, "DU/1991/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_303
