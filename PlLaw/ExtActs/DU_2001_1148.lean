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
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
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
  | "DU/2025/1661" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨53, "DU/1998/1117"⟩, ⟨84, "DU/2002/1679"⟩, ⟨84, "DU/2003/1608"⟩, ⟨84, "DU/2013/1650"⟩, ⟨84, "DU/2016/868"⟩, ⟨84, "DU/2018/305"⟩, ⟨84, "DU/2025/620"⟩, ⟨84, "DU/2025/621"⟩, ⟨84, "DU/2025/1661"⟩, ⟨84, "DU/1974/141"⟩, ⟨107, "DU/2015/1255"⟩, ⟨264, "DU/2019/1123"⟩, ⟨278, "DU/1971/114"⟩, ⟨278, "DU/1990/179"⟩, ⟨446, "DU/1971/114"⟩, ⟨448, "DU/1971/114"⟩, ⟨449, "DU/1971/114"⟩, ⟨496, "DU/1971/114"⟩, ⟨499, "DU/2001/1371"⟩, ⟨500, "DU/2009/504"⟩, ⟨501, "DU/2017/708"⟩, ⟨502, "DU/1985/60"⟩, ⟨503, "DU/1971/114"⟩, ⟨504, "DU/2017/1566"⟩, ⟨506, "DU/2025/621"⟩, ⟨507, "DU/2013/1650"⟩, ⟨508, "DU/1971/114"⟩, ⟨509, "DU/1974/141"⟩, ⟨510, "DU/2003/1608"⟩, ⟨511, "DU/2002/1679"⟩, ⟨512, "DU/2018/305"⟩, ⟨513, "DU/1971/114"⟩, ⟨515, "DU/1994/414"⟩, ⟨516, "DU/1971/114"⟩, ⟨517, "DU/1971/114"⟩, ⟨518, "DU/1971/114"⟩, ⟨548, "DU/2019/1123"⟩, ⟨570, "DU/1971/114"⟩, ⟨580, "DU/2011/1175"⟩, ⟨606, "DU/2001/1070"⟩, ⟨620, "DU/2001/1070"⟩, ⟨652, "DU/1971/114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1148
