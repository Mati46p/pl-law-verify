import PlLaw.Ext

/-! DU/2001/1148: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1148
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2016/868" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/305" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2024/1544" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨52, "DU/1998/1117"⟩, ⟨83, "DU/2003/1608"⟩, ⟨83, "DU/2013/1650"⟩, ⟨83, "DU/2016/868"⟩, ⟨83, "DU/2002/1679"⟩, ⟨83, "DU/2018/305"⟩, ⟨83, "DU/2025/620"⟩, ⟨83, "DU/2025/621"⟩, ⟨83, "DU/1974/141"⟩, ⟨106, "DU/2015/1255"⟩, ⟨258, "DU/2019/1123"⟩, ⟨272, "DU/1971/114"⟩, ⟨272, "DU/1990/179"⟩, ⟨440, "DU/1971/114"⟩, ⟨442, "DU/1971/114"⟩, ⟨443, "DU/1971/114"⟩, ⟨490, "DU/1971/114"⟩, ⟨492, "DU/2001/1371"⟩, ⟨495, "DU/2009/504"⟩, ⟨496, "DU/2017/708"⟩, ⟨497, "DU/1985/60"⟩, ⟨498, "DU/1971/114"⟩, ⟨499, "DU/2017/1566"⟩, ⟨500, "DU/2025/621"⟩, ⟨501, "DU/2013/1650"⟩, ⟨503, "DU/1974/141"⟩, ⟨504, "DU/2003/1608"⟩, ⟨505, "DU/2002/1679"⟩, ⟨506, "DU/2018/305"⟩, ⟨507, "DU/1971/114"⟩, ⟨509, "DU/1994/414"⟩, ⟨510, "DU/1971/114"⟩, ⟨511, "DU/1971/114"⟩, ⟨541, "DU/2019/1123"⟩, ⟨564, "DU/1971/114"⟩, ⟨574, "DU/2011/1175"⟩, ⟨643, "DU/1971/114"⟩, ⟨669, "DU/2025/620"⟩, ⟨671, "DU/2020/2320"⟩, ⟨674, "DU/1971/114"⟩, ⟨676, "DU/1997/943"⟩, ⟨677, "DU/2024/1544"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1148
