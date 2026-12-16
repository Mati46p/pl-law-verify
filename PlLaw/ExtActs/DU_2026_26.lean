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
def okRefs : List ExtRef := [⟨0, "DU/1998/887"⟩, ⟨3, "DU/1950/336"⟩, ⟨3, "DU/1982/214"⟩, ⟨3, "DU/1991/91"⟩, ⟨3, "DU/1995/59"⟩, ⟨3, "DU/1999/636"⟩, ⟨3, "DU/2002/676"⟩, ⟨3, "DU/2002/1674"⟩, ⟨3, "DU/2004/2135"⟩, ⟨3, "DU/2009/417"⟩, ⟨3, "DU/2011/1039"⟩, ⟨3, "DU/2018/5"⟩, ⟨3, "DU/2022/655"⟩, ⟨15, "DU/1950/336"⟩, ⟨16, "DU/1964/296"⟩, ⟨23, "DU/1974/117"⟩, ⟨24, "DU/1982/214"⟩, ⟨27, "DU/1991/75"⟩, ⟨31, "DU/1991/91"⟩, ⟨32, "DU/1994/36"⟩, ⟨33, "DU/1994/214"⟩, ⟨34, "DU/1995/59"⟩, ⟨37, "DU/1997/776"⟩, ⟨38, "DU/1998/1118"⟩, ⟨49, "DU/1999/636"⟩, ⟨66, "DU/2001/1070"⟩, ⟨75, "DU/2001/1071"⟩, ⟨78, "DU/2002/676"⟩, ⟨79, "DU/2002/1673"⟩, ⟨84, "DU/2002/1674"⟩, ⟨85, "DU/2003/1268"⟩, ⟨86, "DU/2004/593"⟩, ⟨87, "DU/2004/2135"⟩, ⟨88, "DU/2006/1824"⟩, ⟨92, "DU/2009/417"⟩, ⟨93, "DU/2008/1505"⟩, ⟨94, "DU/2008/1570"⟩, ⟨95, "DU/2011/1039"⟩, ⟨96, "DU/2015/1994"⟩, ⟨97, "DU/2016/177"⟩, ⟨107, "DU/2016/2073"⟩, ⟨108, "DU/2018/5"⟩, ⟨113, "DU/2018/771"⟩, ⟨122, "DU/2019/1622"⟩, ⟨123, "DU/2022/655"⟩, ⟨125, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_26
