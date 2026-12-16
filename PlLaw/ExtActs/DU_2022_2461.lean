import PlLaw.Ext

/-! DU/2022/2461: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2461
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
  | "DU/1996/395" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | "DU/2012/637" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨1, "DU/1974/117"⟩, ⟨2, "DU/2004/1252"⟩, ⟨5, "DU/2015/693"⟩, ⟨6, "DU/2019/1622"⟩, ⟨20, "DU/1991/24"⟩, ⟨21, "DU/1994/36"⟩, ⟨22, "DU/1994/214"⟩, ⟨23, "DU/1998/1118"⟩, ⟨24, "DU/2002/1673"⟩, ⟨25, "DU/2004/1252"⟩, ⟨26, "DU/2008/1507"⟩, ⟨27, "DU/2008/1656"⟩, ⟨28, "DU/2009/800"⟩, ⟨29, "DU/2012/637"⟩, ⟨30, "DU/2019/303"⟩, ⟨32, "DU/1974/117"⟩, ⟨33, "DU/1982/19"⟩, ⟨34, "DU/1991/75"⟩, ⟨35, "DU/1994/537"⟩, ⟨36, "DU/1996/395"⟩, ⟨37, "DU/1998/1118"⟩, ⟨38, "DU/2015/693"⟩, ⟨39, "DU/2021/2490"⟩, ⟨48, "DU/1982/19"⟩, ⟨49, "DU/1991/75"⟩, ⟨50, "DU/1994/214"⟩, ⟨51, "DU/1994/537"⟩, ⟨52, "DU/1996/395"⟩, ⟨53, "DU/1998/1118"⟩, ⟨54, "DU/2015/693"⟩, ⟨55, "DU/2021/2490"⟩, ⟨56, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2461
