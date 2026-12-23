import PlLaw.Ext

/-! DU/2010/619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2018/1668"⟩, ⟨11, "DU/2018/1668"⟩, ⟨136, "DU/1960/168"⟩, ⟨152, "DU/2016/2259"⟩, ⟨244, "DU/2010/618"⟩, ⟨263, "DU/2018/1668"⟩, ⟨268, "DU/2016/2259"⟩, ⟨298, "DU/2018/1668"⟩, ⟨301, "DU/2018/1668"⟩, ⟨302, "DU/2018/1668"⟩, ⟨310, "DU/2018/1668"⟩, ⟨321, "DU/2016/2259"⟩, ⟨326, "DU/2018/1668"⟩, ⟨338, "DU/2016/64"⟩, ⟨359, "DU/2010/618"⟩, ⟨371, "DU/2018/1668"⟩, ⟨386, "DU/2018/1668"⟩, ⟨445, "DU/2010/618"⟩, ⟨446, "DU/2010/618"⟩, ⟨448, "DU/2010/618"⟩, ⟨493, "DU/1991/464"⟩, ⟨495, "DU/1997/741"⟩, ⟨507, "DU/1974/141"⟩, ⟨528, "DU/2018/1668"⟩, ⟨642, "DU/2018/1668"⟩, ⟨651, "DU/2018/1668"⟩, ⟨656, "DU/2025/621"⟩, ⟨659, "DU/1994/83"⟩, ⟨665, "DU/1982/214"⟩, ⟨709, "DU/1994/83"⟩, ⟨709, "DU/2003/1300"⟩, ⟨727, "DU/2018/1668"⟩, ⟨736, "DU/1998/1118"⟩, ⟨739, "DU/1994/83"⟩, ⟨764, "DU/1974/141"⟩, ⟨817, "DU/1964/296"⟩, ⟨835, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_619
