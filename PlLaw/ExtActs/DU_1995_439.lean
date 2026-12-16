import PlLaw.Ext

/-! DU/1995/439: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_439
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/58" => .uchylony
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/603" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/361" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1792" => .obowiazujacy
  | "DU/2026/507" => .obowiazujacy
  | "DU/2026/548" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨21, "DU/2018/646"⟩, ⟨22, "DU/2005/565"⟩, ⟨107, "DU/2015/1240"⟩, ⟨166, "DU/2001/1198"⟩, ⟨168, "DU/1997/938"⟩, ⟨168, "DU/2002/1178"⟩, ⟨175, "DU/1997/938"⟩, ⟨177, "DU/2009/1240"⟩, ⟨215, "DU/1964/93"⟩, ⟨390, "DU/2024/1221"⟩, ⟨437, "DU/2009/1240"⟩, ⟨498, "DU/2017/59"⟩, ⟨499, "DU/2018/646"⟩, ⟨511, "DU/2018/646"⟩, ⟨528, "DU/2018/647"⟩, ⟨530, "DU/2017/59"⟩, ⟨563, "DU/2002/1204"⟩, ⟨567, "DU/2018/1668"⟩, ⟨587, "DU/1989/163"⟩, ⟨588, "DU/1989/163"⟩, ⟨592, "DU/1998/578"⟩, ⟨592, "DU/1998/603"⟩, ⟨592, "DU/2002/361"⟩, ⟨594, "DU/2002/361"⟩, ⟨595, "DU/1990/95"⟩, ⟨596, "DU/1998/578"⟩, ⟨597, "DU/1998/603"⟩, ⟨599, "DU/2003/1612"⟩, ⟨605, "DU/1989/163"⟩, ⟨616, "DU/1989/163"⟩, ⟨625, "DU/1989/163"⟩, ⟨632, "DU/1989/163"⟩, ⟨674, "DU/2021/1641"⟩, ⟨732, "DU/2025/1792"⟩, ⟨740, "DU/2026/548"⟩, ⟨756, "DU/2026/507"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨705, "DU/1982/58"⟩, ⟨730, "DU/1982/58"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_439
