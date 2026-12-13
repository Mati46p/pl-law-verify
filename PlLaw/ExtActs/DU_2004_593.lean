import PlLaw.Ext

/-! DU/2004/593: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_593
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1995/1" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/414" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/170" => .uchylony
  | "DU/1999/885" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/238" => .obowiazujacy
  | "DU/2001/1194" => .obowiazujacy
  | "DU/2001/1349" => .obowiazujacy
  | "DU/2001/1792" => .obowiazujacy
  | "DU/2001/748" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/973" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/389" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2003/79" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/353" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨111, "DU/1960/168"⟩, ⟨685, "DU/1964/93"⟩, ⟨1130, "DU/1960/168"⟩, ⟨1140, "DU/1997/926"⟩, ⟨1143, "DU/1998/887"⟩, ⟨1150, "DU/1998/1118"⟩, ⟨1154, "DU/2000/136"⟩, ⟨1169, "DU/2003/873"⟩, ⟨1170, "DU/2003/2255"⟩, ⟨1170, "DU/2004/305"⟩, ⟨1251, "DU/1998/668"⟩, ⟨1251, "DU/1998/756"⟩, ⟨1251, "DU/1998/1118"⟩, ⟨1251, "DU/1999/1001"⟩, ⟨1251, "DU/2000/136"⟩, ⟨1251, "DU/2000/238"⟩, ⟨1251, "DU/2001/748"⟩, ⟨1251, "DU/2001/961"⟩, ⟨1251, "DU/2001/1194"⟩, ⟨1251, "DU/2001/1349"⟩, ⟨1251, "DU/2001/1792"⟩, ⟨1251, "DU/2003/79"⟩, ⟨1251, "DU/2003/389"⟩, ⟨1251, "DU/2003/1143"⟩, ⟨1251, "DU/2003/1176"⟩, ⟨1251, "DU/2003/1268"⟩, ⟨1251, "DU/2003/1304"⟩, ⟨1251, "DU/2003/2255"⟩, ⟨1251, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨111, "DU/2000/1071"⟩, ⟨1136, "DU/1998/414"⟩, ⟨1136, "DU/1990/506"⟩, ⟨1139, "DU/2003/514"⟩, ⟨1139, "DU/1995/1"⟩, ⟨1150, "DU/2004/353"⟩, ⟨1155, "DU/2003/391"⟩, ⟨1219, "DU/1998/414"⟩, ⟨1219, "DU/1990/506"⟩, ⟨1226, "DU/2003/1966"⟩, ⟨1234, "DU/1990/506"⟩, ⟨1240, "DU/1990/506"⟩, ⟨1244, "DU/2003/1966"⟩, ⟨1250, "DU/1990/506"⟩, ⟨1251, "DU/1998/414"⟩, ⟨1251, "DU/1999/170"⟩, ⟨1251, "DU/1999/885"⟩, ⟨1251, "DU/2001/973"⟩, ⟨1251, "DU/2003/1966"⟩, ⟨1251, "DU/1990/506"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_593
