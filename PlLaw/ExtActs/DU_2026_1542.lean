import PlLaw.Ext

/-! DU/2026/1542: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1542
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2003/1956" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/585" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1162" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1162"⟩, ⟨29, "DU/1920/178"⟩, ⟨30, "DU/1991/31"⟩, ⟨32, "DU/2003/1840"⟩, ⟨33, "DU/1991/350"⟩, ⟨45, "DU/1991/464"⟩, ⟨48, "DU/1992/86"⟩, ⟨58, "DU/1996/561"⟩, ⟨65, "DU/1997/741"⟩, ⟨66, "DU/1997/926"⟩, ⟨67, "DU/2003/1956"⟩, ⟨71, "DU/2003/2255"⟩, ⟨72, "DU/2004/2135"⟩, ⟨73, "DU/2006/1658"⟩, ⟨74, "DU/2015/1322"⟩, ⟨75, "DU/2016/585"⟩, ⟨76, "DU/2016/1947"⟩, ⟨79, "DU/2016/2259"⟩, ⟨82, "DU/2017/1529"⟩, ⟨83, "DU/2018/646"⟩, ⟨84, "DU/2018/1089"⟩, ⟨86, "DU/2019/303"⟩, ⟨87, "DU/2019/2019"⟩, ⟨87, "DU/2018/1162"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1542
