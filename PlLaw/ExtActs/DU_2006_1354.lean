import PlLaw.Ext

/-! DU/2006/1354: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1354
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1011" => .uchylony
  | "DU/2019/1454" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/1327" => .uchylony
  | "DU/2020/1333" => .uchylony
  | "DU/2020/1444" => .uchylony
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1896" => .uchylony
  | "DU/2020/1910" => .uchylony
  | "DU/2020/2127" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2419" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/611" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/85" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/282" => .obowiazujacy
  | "DU/2021/4" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/471"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2006/1354"⟩, ⟨1, "DU/2020/471"⟩, ⟨9, "DU/2021/11"⟩, ⟨9, "DU/1994/388"⟩, ⟨10, "DU/2020/2127"⟩, ⟨10, "DU/2020/2320"⟩, ⟨10, "DU/2021/11"⟩, ⟨10, "DU/2021/234"⟩, ⟨10, "DU/2021/282"⟩, ⟨10, "DU/1994/414"⟩, ⟨11, "DU/2021/11"⟩, ⟨11, "DU/2001/733"⟩, ⟨16, "DU/2002/1922"⟩, ⟨23, "DU/2003/2255"⟩, ⟨24, "DU/2021/4"⟩, ⟨24, "DU/2020/374"⟩, ⟨24, "DU/2020/695"⟩, ⟨24, "DU/2020/875"⟩, ⟨24, "DU/2020/1086"⟩, ⟨24, "DU/2021/159"⟩, ⟨24, "DU/1991/425"⟩, ⟨24, "DU/2018/1668"⟩, ⟨26, "DU/2020/2320"⟩, ⟨26, "DU/2020/2419"⟩, ⟨26, "DU/1997/939"⟩, ⟨43, "DU/2020/1517"⟩, ⟨43, "DU/1997/553"⟩, ⟨65, "DU/1994/414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1011"⟩, ⟨9, "DU/2020/1910"⟩, ⟨10, "DU/2020/1333"⟩, ⟨11, "DU/2020/611"⟩, ⟨16, "DU/2019/1454"⟩, ⟨23, "DU/2020/111"⟩, ⟨24, "DU/2020/1327"⟩, ⟨24, "DU/2020/85"⟩, ⟨26, "DU/2020/1896"⟩, ⟨43, "DU/2020/1444"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1354
