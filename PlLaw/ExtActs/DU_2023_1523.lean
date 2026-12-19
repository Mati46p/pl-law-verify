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
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/879" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/1480" => .obowiazujacy
  | "DU/2023/1523" => .obowiazujacy
  | "DU/2024/1544" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨6, "DU/2001/1371"⟩, ⟨12, "DU/2023/1523"⟩, ⟨24, "DU/2023/1523"⟩, ⟨37, "DU/2004/879"⟩, ⟨38, "DU/1998/887"⟩, ⟨41, "DU/1974/141"⟩, ⟨44, "DU/1974/141"⟩, ⟨45, "DU/1998/887"⟩, ⟨46, "DU/1998/887"⟩, ⟨48, "DU/2017/708"⟩, ⟨55, "DU/1991/350"⟩, ⟨59, "DU/1991/350"⟩, ⟨62, "DU/1974/141"⟩, ⟨64, "DU/2002/1679"⟩, ⟨68, "DU/2007/589"⟩, ⟨72, "DU/2016/868"⟩, ⟨75, "DU/2017/708"⟩, ⟨80, "DU/2001/1371"⟩, ⟨81, "DU/2018/1480"⟩, ⟨86, "DU/2024/1544"⟩, ⟨87, "DU/2023/1523"⟩, ⟨96, "DU/2016/868"⟩, ⟨107, "DU/2016/868"⟩, ⟨110, "DU/1951/28"⟩, ⟨113, "DU/2001/1371"⟩, ⟨116, "DU/1974/141"⟩, ⟨128, "DU/2001/1371"⟩, ⟨139, "DU/2016/868"⟩, ⟨142, "DU/2016/868"⟩, ⟨145, "DU/2016/868"⟩, ⟨146, "DU/2016/868"⟩, ⟨148, "DU/2016/868"⟩, ⟨149, "DU/2016/868"⟩, ⟨162, "DU/2001/1371"⟩, ⟨170, "DU/2016/868"⟩, ⟨210, "DU/2001/1371"⟩, ⟨211, "DU/2001/1371"⟩, ⟨227, "DU/2016/868"⟩, ⟨232, "DU/2016/868"⟩, ⟨239, "DU/2001/1371"⟩, ⟨242, "DU/2016/868"⟩, ⟨254, "DU/1997/602"⟩, ⟨255, "DU/1997/602"⟩, ⟨256, "DU/1997/602"⟩, ⟨257, "DU/1966/151"⟩, ⟨272, "DU/2016/868"⟩, ⟨273, "DU/2016/868"⟩, ⟨295, "DU/2016/868"⟩, ⟨297, "DU/2016/868"⟩, ⟨299, "DU/2016/868"⟩, ⟨305, "DU/2001/1148"⟩, ⟨319, "DU/2016/868"⟩, ⟨336, "DU/2023/1523"⟩, ⟨342, "DU/2024/1544"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1523
