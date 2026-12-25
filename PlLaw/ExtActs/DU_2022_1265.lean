import PlLaw.Ext

/-! DU/2022/1265: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1265
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2105" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨43, "DU/1992/86"⟩, ⟨44, "DU/1997/926"⟩, ⟨47, "DU/1998/887"⟩, ⟨59, "DU/1998/930"⟩, ⟨65, "DU/1999/636"⟩, ⟨66, "DU/2003/873"⟩, ⟨70, "DU/2003/2255"⟩, ⟨71, "DU/2004/2135"⟩, ⟨106, "DU/2017/730"⟩, ⟨109, "DU/2021/2054"⟩, ⟨113, "DU/2021/2105"⟩, ⟨211, "DU/2020/568"⟩, ⟨212, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨67, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1265
