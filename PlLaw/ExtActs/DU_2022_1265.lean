import PlLaw.Ext

/-! DU/2022/1265: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1265
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨6, "DU/1992/86"⟩, ⟨6, "DU/1997/776"⟩, ⟨7, "DU/1997/926"⟩, ⟨10, "DU/1998/887"⟩, ⟨22, "DU/1998/930"⟩, ⟨24, "DU/2004/2135"⟩, ⟨34, "DU/1999/636"⟩, ⟨34, "DU/2003/2255"⟩, ⟨35, "DU/2003/873"⟩, ⟨39, "DU/2003/2255"⟩, ⟨40, "DU/2004/2135"⟩, ⟨44, "DU/1991/350"⟩, ⟨62, "DU/1998/887"⟩, ⟨62, "DU/1991/350"⟩, ⟨75, "DU/2017/730"⟩, ⟨78, "DU/2021/2054"⟩, ⟨82, "DU/2021/2105"⟩, ⟨173, "DU/2020/568"⟩, ⟨174, "DU/2009/1240"⟩, ⟨189, "DU/1992/86"⟩, ⟨189, "DU/1998/930"⟩, ⟨189, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨36, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1265
