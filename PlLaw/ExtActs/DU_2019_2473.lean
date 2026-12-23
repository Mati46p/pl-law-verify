import PlLaw.Ext

/-! DU/2019/2473: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2473
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1172" => .uchylony
  | "DU/2019/1373" => .uchylony
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1440" => .uchylony
  | "DU/2019/1455" => .uchylony
  | "DU/2019/1482" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1507" => .uchylony
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1690" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/300" => .uchylony
  | "DU/2019/865" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2192"⟩, ⟨0, "DU/2019/1622"⟩, ⟨0, "DU/2019/1696"⟩, ⟨11, "DU/1991/350"⟩, ⟨16, "DU/1992/86"⟩, ⟨21, "DU/2019/1495"⟩, ⟨21, "DU/2019/1696"⟩, ⟨21, "DU/2019/1818"⟩, ⟨21, "DU/1997/776"⟩, ⟨22, "DU/1998/887"⟩, ⟨36, "DU/2019/1622"⟩, ⟨36, "DU/2019/1818"⟩, ⟨36, "DU/2003/1268"⟩, ⟨37, "DU/2019/1622"⟩, ⟨37, "DU/2019/1690"⟩, ⟨37, "DU/2019/1818"⟩, ⟨37, "DU/2004/593"⟩, ⟨38, "DU/2019/1622"⟩, ⟨38, "DU/2019/1818"⟩, ⟨39, "DU/2004/2135"⟩, ⟨44, "DU/2019/1495"⟩, ⟨44, "DU/2019/2020"⟩, ⟨44, "DU/2005/114"⟩, ⟨45, "DU/2019/1696"⟩, ⟨46, "DU/2019/1622"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨11, "DU/2019/1387"⟩, ⟨16, "DU/2019/865"⟩, ⟨21, "DU/2019/1172"⟩, ⟨22, "DU/2019/300"⟩, ⟨36, "DU/2019/1455"⟩, ⟨37, "DU/2019/1507"⟩, ⟨38, "DU/2019/1482"⟩, ⟨38, "DU/2004/1001"⟩, ⟨39, "DU/2019/1373"⟩, ⟨44, "DU/2019/1440"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2473
