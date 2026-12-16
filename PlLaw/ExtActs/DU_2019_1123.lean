import PlLaw.Ext

/-! DU/2019/1123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2025/1843" => .obowiazujacy
  | "DU/2025/303" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2011/13"⟩, ⟨9, "DU/2011/13"⟩, ⟨10, "DU/2011/13"⟩, ⟨11, "DU/2011/13"⟩, ⟨12, "DU/2011/13"⟩, ⟨21, "DU/2001/627"⟩, ⟨21, "DU/2006/1199"⟩, ⟨22, "DU/1994/627"⟩, ⟨23, "DU/2001/1371"⟩, ⟨23, "DU/2011/1367"⟩, ⟨23, "DU/1997/602"⟩, ⟨23, "DU/1997/724"⟩, ⟨23, "DU/2001/636"⟩, ⟨23, "DU/2018/1480"⟩, ⟨23, "DU/2017/708"⟩, ⟨33, "DU/2009/1240"⟩, ⟨86, "DU/2024/1572"⟩, ⟨87, "DU/2006/1844"⟩, ⟨172, "DU/1997/926"⟩, ⟨177, "DU/2011/13"⟩, ⟨180, "DU/2011/1092"⟩, ⟨230, "DU/2006/1844"⟩, ⟨272, "DU/2006/61"⟩, ⟨272, "DU/1994/627"⟩, ⟨273, "DU/1994/627"⟩, ⟨275, "DU/2000/1321"⟩, ⟨275, "DU/2006/61"⟩, ⟨278, "DU/2001/627"⟩, ⟨279, "DU/2001/627"⟩, ⟨281, "DU/2001/1371"⟩, ⟨281, "DU/2001/1148"⟩, ⟨310, "DU/2025/303"⟩, ⟨312, "DU/2019/1556"⟩, ⟨313, "DU/2025/1843"⟩, ⟨314, "DU/2023/1720"⟩, ⟨315, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨229, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1123
