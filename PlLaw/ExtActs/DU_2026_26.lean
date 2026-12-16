import PlLaw.Ext

/-! DU/2026/26: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_26
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/2073" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨1, "DU/2015/1994"⟩, ⟨1, "DU/2011/1039"⟩, ⟨19, "DU/1950/336"⟩, ⟨20, "DU/1964/296"⟩, ⟨26, "DU/1974/117"⟩, ⟨27, "DU/1982/214"⟩, ⟨30, "DU/1991/75"⟩, ⟨30, "DU/1998/887"⟩, ⟨31, "DU/1991/91"⟩, ⟨32, "DU/1994/36"⟩, ⟨32, "DU/1998/887"⟩, ⟨33, "DU/1994/214"⟩, ⟨33, "DU/1998/887"⟩, ⟨34, "DU/1995/59"⟩, ⟨37, "DU/1997/776"⟩, ⟨37, "DU/1998/887"⟩, ⟨38, "DU/1998/1118"⟩, ⟨53, "DU/1999/636"⟩, ⟨80, "DU/2001/1070"⟩, ⟨87, "DU/2001/1071"⟩, ⟨90, "DU/2002/676"⟩, ⟨91, "DU/2002/1673"⟩, ⟨95, "DU/2002/1674"⟩, ⟨95, "DU/1998/887"⟩, ⟨96, "DU/2003/1268"⟩, ⟨97, "DU/2004/593"⟩, ⟨98, "DU/2004/2135"⟩, ⟨99, "DU/2006/1824"⟩, ⟨99, "DU/1998/887"⟩, ⟨100, "DU/2009/417"⟩, ⟨101, "DU/2008/1505"⟩, ⟨102, "DU/2008/1570"⟩, ⟨103, "DU/2011/1039"⟩, ⟨104, "DU/2015/1994"⟩, ⟨105, "DU/2016/177"⟩, ⟨110, "DU/2016/2073"⟩, ⟨111, "DU/2018/5"⟩, ⟨116, "DU/2018/771"⟩, ⟨122, "DU/2019/1622"⟩, ⟨122, "DU/1998/887"⟩, ⟨123, "DU/2022/655"⟩, ⟨125, "DU/2019/2019"⟩, ⟨141, "DU/1950/336"⟩, ⟨141, "DU/1982/214"⟩, ⟨141, "DU/1991/91"⟩, ⟨141, "DU/1995/59"⟩, ⟨141, "DU/1999/636"⟩, ⟨141, "DU/2002/676"⟩, ⟨141, "DU/2002/1674"⟩, ⟨141, "DU/2009/417"⟩, ⟨141, "DU/2011/1039"⟩, ⟨141, "DU/2018/5"⟩, ⟨141, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_26
