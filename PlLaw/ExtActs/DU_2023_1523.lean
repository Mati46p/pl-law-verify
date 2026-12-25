import PlLaw.Ext

/-! DU/2023/1523: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1523
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2004/879" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2023/1523" => .obowiazujacy
  | "DU/2024/1544" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨6, "DU/2001/1371"⟩, ⟨12, "DU/2023/1523"⟩, ⟨21, "DU/2023/1523"⟩, ⟨34, "DU/2004/879"⟩, ⟨35, "DU/1998/887"⟩, ⟨38, "DU/1974/141"⟩, ⟨41, "DU/2007/589"⟩, ⟨45, "DU/2016/868"⟩, ⟨48, "DU/2017/708"⟩, ⟨53, "DU/2001/1371"⟩, ⟨54, "DU/2018/1480"⟩, ⟨59, "DU/2024/1544"⟩, ⟨60, "DU/2023/1523"⟩, ⟨69, "DU/2016/868"⟩, ⟨80, "DU/2016/868"⟩, ⟨83, "DU/1951/28"⟩, ⟨86, "DU/2001/1371"⟩, ⟨89, "DU/1974/141"⟩, ⟨101, "DU/2001/1371"⟩, ⟨112, "DU/2016/868"⟩, ⟨115, "DU/2016/868"⟩, ⟨118, "DU/2016/868"⟩, ⟨119, "DU/2016/868"⟩, ⟨121, "DU/2016/868"⟩, ⟨122, "DU/2016/868"⟩, ⟨135, "DU/2001/1371"⟩, ⟨143, "DU/2016/868"⟩, ⟨183, "DU/2001/1371"⟩, ⟨184, "DU/2001/1371"⟩, ⟨200, "DU/2016/868"⟩, ⟨205, "DU/2016/868"⟩, ⟨212, "DU/2001/1371"⟩, ⟨215, "DU/2016/868"⟩, ⟨227, "DU/1997/602"⟩, ⟨228, "DU/1997/602"⟩, ⟨229, "DU/1997/602"⟩, ⟨230, "DU/1966/151"⟩, ⟨245, "DU/2016/868"⟩, ⟨246, "DU/2016/868"⟩, ⟨268, "DU/2016/868"⟩, ⟨270, "DU/2016/868"⟩, ⟨272, "DU/2016/868"⟩, ⟨278, "DU/2001/1148"⟩, ⟨292, "DU/2016/868"⟩, ⟨311, "DU/2023/1523"⟩, ⟨317, "DU/2024/1544"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1523
