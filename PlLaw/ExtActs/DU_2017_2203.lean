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
  | "DU/2011/814" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2023/2005" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2025/1792" => .obowiazujacy
  | "DU/2026/319" => .obowiazujacy
  | "DU/2026/34" => .obowiazujacy
  | "DU/2026/504" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2017/59"⟩, ⟨3, "DU/1991/425"⟩, ⟨4, "DU/1991/425"⟩, ⟨4, "DU/1995/439"⟩, ⟨5, "DU/2017/59"⟩, ⟨6, "DU/2017/59"⟩, ⟨8, "DU/1991/425"⟩, ⟨9, "DU/1991/425"⟩, ⟨11, "DU/2017/59"⟩, ⟨12, "DU/2017/59"⟩, ⟨13, "DU/2017/59"⟩, ⟨14, "DU/2017/59"⟩, ⟨17, "DU/2017/59"⟩, ⟨18, "DU/2017/59"⟩, ⟨19, "DU/2017/59"⟩, ⟨20, "DU/1991/425"⟩, ⟨20, "DU/2017/59"⟩, ⟨21, "DU/2017/59"⟩, ⟨22, "DU/2017/59"⟩, ⟨23, "DU/2017/59"⟩, ⟨25, "DU/1991/425"⟩, ⟨28, "DU/2017/59"⟩, ⟨29, "DU/2017/59"⟩, ⟨30, "DU/2024/1572"⟩, ⟨34, "DU/2017/59"⟩, ⟨35, "DU/2017/59"⟩, ⟨38, "DU/2009/1240"⟩, ⟨41, "DU/2017/59"⟩, ⟨44, "DU/2017/59"⟩, ⟨45, "DU/2017/59"⟩, ⟨46, "DU/2017/59"⟩, ⟨50, "DU/2017/59"⟩, ⟨59, "DU/1992/86"⟩, ⟨60, "DU/2009/1240"⟩, ⟨70, "DU/1994/535"⟩, ⟨78, "DU/2009/1240"⟩, ⟨140, "DU/1991/425"⟩, ⟨185, "DU/2009/1240"⟩, ⟨249, "DU/2003/873"⟩, ⟨351, "DU/1982/19"⟩, ⟨352, "DU/1982/19"⟩, ⟨353, "DU/2011/151"⟩, ⟨359, "DU/1992/86"⟩, ⟨360, "DU/2009/1240"⟩, ⟨361, "DU/1974/141"⟩, ⟨367, "DU/1994/535"⟩, ⟨418, "DU/2009/1240"⟩, ⟨480, "DU/2002/1270"⟩, ⟨486, "DU/2009/1240"⟩, ⟨519, "DU/1998/1118"⟩, ⟨520, "DU/1998/1118"⟩, ⟨529, "DU/2009/1240"⟩, ⟨645, "DU/2009/1240"⟩, ⟨682, "DU/2009/1240"⟩, ⟨685, "DU/2004/1206"⟩, ⟨685, "DU/2006/1658"⟩, ⟨695, "DU/1960/168"⟩, ⟨696, "DU/2009/1240"⟩, ⟨710, "DU/1960/168"⟩, ⟨1013, "DU/2023/2005"⟩, ⟨1014, "DU/2023/2005"⟩, ⟨1022, "DU/2009/1240"⟩, ⟨1023, "DU/2009/1240"⟩, ⟨1030, "DU/2023/2005"⟩, ⟨1031, "DU/2023/2005"⟩, ⟨1039, "DU/1982/19"⟩, ⟨1040, "DU/1982/19"⟩, ⟨1046, "DU/1992/86"⟩, ⟨1047, "DU/2009/1240"⟩, ⟨1048, "DU/1974/141"⟩, ⟨1065, "DU/2002/1270"⟩, ⟨1068, "DU/2009/1240"⟩, ⟨1084, "DU/2025/1792"⟩, ⟨1084, "DU/2026/504"⟩, ⟨1084, "DU/2023/2005"⟩, ⟨1085, "DU/2026/34"⟩, ⟨1089, "DU/1991/425"⟩, ⟨1090, "DU/2017/60"⟩, ⟨1091, "DU/2017/59"⟩, ⟨1092, "DU/2026/319"⟩, ⟨1094, "DU/1982/19"⟩, ⟨1095, "DU/2011/814"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2203
