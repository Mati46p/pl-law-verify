import PlLaw.Ext

/-! DU/2019/2070: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2070
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2018/1270" => .uchylony
  | "DU/2018/1302" => .uchylony
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2188" => .uchylony
  | "DU/2018/2386" => .uchylony
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1169" => .uchylony
  | "DU/2019/1172" => .uchylony
  | "DU/2019/1438" => .uchylony
  | "DU/2019/1460" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1553" => .obowiazujacy
  | "DU/2019/1694" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/2005" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/300" => .uchylony
  | "DU/2019/676" => .uchylony
  | "DU/2019/679" => .obowiazujacy
  | "DU/2019/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1966/151"⟩, ⟨192, "DU/1964/296"⟩, ⟨209, "DU/2011/887"⟩, ⟨229, "DU/2019/679"⟩, ⟨229, "DU/2019/1694"⟩, ⟨229, "DU/2019/2020"⟩, ⟨229, "DU/1997/557"⟩, ⟨232, "DU/1997/939"⟩, ⟨232, "DU/1966/151"⟩, ⟨232, "DU/1964/296"⟩, ⟨233, "DU/1998/887"⟩, ⟨236, "DU/1998/1118"⟩, ⟨248, "DU/2002/1270"⟩, ⟨249, "DU/2004/622"⟩, ⟨252, "DU/2012/855"⟩, ⟨253, "DU/1966/151"⟩, ⟨253, "DU/1964/296"⟩, ⟨255, "DU/2018/771"⟩, ⟨256, "DU/2018/1668"⟩, ⟨259, "DU/2019/1553"⟩, ⟨308, "DU/1997/926"⟩, ⟨309, "DU/2019/1495"⟩, ⟨309, "DU/2019/1696"⟩, ⟨309, "DU/2019/1818"⟩, ⟨309, "DU/1997/776"⟩, ⟨332, "DU/2019/1051"⟩, ⟨332, "DU/2019/1495"⟩, ⟨332, "DU/2019/2005"⟩, ⟨332, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1438"⟩, ⟨192, "DU/2019/1460"⟩, ⟨229, "DU/2019/676"⟩, ⟨232, "DU/2018/2187"⟩, ⟨233, "DU/2019/300"⟩, ⟨236, "DU/2018/1270"⟩, ⟨248, "DU/2018/1302"⟩, ⟨249, "DU/2019/1169"⟩, ⟨252, "DU/2018/2386"⟩, ⟨308, "DU/2019/900"⟩, ⟨309, "DU/2019/1172"⟩, ⟨332, "DU/2018/2188"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2070
