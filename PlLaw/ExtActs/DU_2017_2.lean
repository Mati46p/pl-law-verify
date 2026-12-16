import PlLaw.Ext

/-! DU/2017/2: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨3, "DU/1974/117"⟩, ⟨4, "DU/1991/24"⟩, ⟨10, "DU/2004/1252"⟩, ⟨24, "DU/1991/24"⟩, ⟨25, "DU/1994/36"⟩, ⟨26, "DU/1994/214"⟩, ⟨27, "DU/1998/1118"⟩, ⟨28, "DU/2002/1673"⟩, ⟨29, "DU/2004/1252"⟩, ⟨30, "DU/2008/1507"⟩, ⟨31, "DU/2008/1656"⟩, ⟨32, "DU/2009/800"⟩, ⟨33, "DU/2012/637"⟩, ⟨35, "DU/1982/19"⟩, ⟨36, "DU/1991/75"⟩, ⟨37, "DU/1994/537"⟩, ⟨39, "DU/1998/1118"⟩, ⟨40, "DU/2015/693"⟩, ⟨55, "DU/1982/19"⟩, ⟨56, "DU/1991/75"⟩, ⟨57, "DU/1994/537"⟩, ⟨59, "DU/1998/1118"⟩, ⟨63, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2
