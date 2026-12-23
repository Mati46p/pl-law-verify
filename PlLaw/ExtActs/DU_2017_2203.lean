import PlLaw.Ext

/-! DU/2017/2203: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2203
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2017/59"⟩, ⟨3, "DU/1991/425"⟩, ⟨4, "DU/1991/425"⟩, ⟨5, "DU/1995/439"⟩, ⟨6, "DU/1995/439"⟩, ⟨7, "DU/1995/439"⟩, ⟨8, "DU/2017/59"⟩, ⟨9, "DU/2017/59"⟩, ⟨11, "DU/1991/425"⟩, ⟨12, "DU/1991/425"⟩, ⟨14, "DU/2017/59"⟩, ⟨15, "DU/2017/59"⟩, ⟨16, "DU/2017/59"⟩, ⟨17, "DU/2017/59"⟩, ⟨20, "DU/2017/59"⟩, ⟨21, "DU/2017/59"⟩, ⟨22, "DU/2017/59"⟩, ⟨23, "DU/1991/425"⟩, ⟨24, "DU/2017/59"⟩, ⟨25, "DU/2017/59"⟩, ⟨26, "DU/2017/59"⟩, ⟨27, "DU/2017/59"⟩, ⟨29, "DU/1991/425"⟩, ⟨32, "DU/2017/59"⟩, ⟨33, "DU/2017/59"⟩, ⟨34, "DU/2024/1572"⟩, ⟨38, "DU/2017/59"⟩, ⟨39, "DU/2017/59"⟩, ⟨42, "DU/2009/1240"⟩, ⟨45, "DU/2017/59"⟩, ⟨48, "DU/2017/59"⟩, ⟨49, "DU/2017/59"⟩, ⟨50, "DU/2017/59"⟩, ⟨54, "DU/2017/59"⟩, ⟨63, "DU/1992/86"⟩, ⟨64, "DU/2009/1240"⟩, ⟨74, "DU/1994/535"⟩, ⟨82, "DU/2009/1240"⟩, ⟨167, "DU/1991/425"⟩, ⟨204, "DU/2009/1240"⟩, ⟨264, "DU/2003/873"⟩, ⟨363, "DU/1982/19"⟩, ⟨364, "DU/1982/19"⟩, ⟨366, "DU/2011/151"⟩, ⟨372, "DU/1992/86"⟩, ⟨373, "DU/2009/1240"⟩, ⟨374, "DU/1974/141"⟩, ⟨380, "DU/1994/535"⟩, ⟨429, "DU/2009/1240"⟩, ⟨487, "DU/2002/1270"⟩, ⟨493, "DU/2009/1240"⟩, ⟨525, "DU/1998/1118"⟩, ⟨526, "DU/1998/1118"⟩, ⟨535, "DU/2009/1240"⟩, ⟨646, "DU/2009/1240"⟩, ⟨683, "DU/2009/1240"⟩, ⟨686, "DU/2004/1206"⟩, ⟨686, "DU/2006/1658"⟩, ⟨696, "DU/1960/168"⟩, ⟨697, "DU/2009/1240"⟩, ⟨711, "DU/1960/168"⟩, ⟨1032, "DU/2023/2005"⟩, ⟨1033, "DU/2023/2005"⟩, ⟨1041, "DU/2009/1240"⟩, ⟨1042, "DU/2009/1240"⟩, ⟨1049, "DU/2023/2005"⟩, ⟨1050, "DU/2023/2005"⟩, ⟨1058, "DU/1982/19"⟩, ⟨1059, "DU/1982/19"⟩, ⟨1065, "DU/1992/86"⟩, ⟨1066, "DU/2009/1240"⟩, ⟨1067, "DU/1974/141"⟩, ⟨1083, "DU/2002/1270"⟩, ⟨1086, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2203
