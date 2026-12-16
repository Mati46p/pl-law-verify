import PlLaw.Ext

/-! DU/2025/820: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_820
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/523"⟩, ⟨59, "DU/1982/214"⟩, ⟨60, "DU/1995/702"⟩, ⟨63, "DU/1997/602"⟩, ⟨66, "DU/1997/926"⟩, ⟨69, "DU/1997/939"⟩, ⟨70, "DU/1997/943"⟩, ⟨71, "DU/1998/887"⟩, ⟨72, "DU/2000/1099"⟩, ⟨73, "DU/2001/1189"⟩, ⟨74, "DU/2001/1070"⟩, ⟨75, "DU/2004/1546"⟩, ⟨76, "DU/2005/1538"⟩, ⟨77, "DU/2012/855"⟩, ⟨78, "DU/2010/1228"⟩, ⟨81, "DU/2011/1371"⟩, ⟨82, "DU/2012/1529"⟩, ⟨83, "DU/2013/628"⟩, ⟨84, "DU/2015/1844"⟩, ⟨85, "DU/2016/862"⟩, ⟨86, "DU/2016/1947"⟩, ⟨87, "DU/2024/1221"⟩, ⟨111, "DU/2021/1641"⟩, ⟨131, "DU/1982/214"⟩, ⟨131, "DU/1997/926"⟩, ⟨131, "DU/2000/1099"⟩, ⟨131, "DU/2004/1546"⟩, ⟨131, "DU/2010/1228"⟩, ⟨131, "DU/2012/1529"⟩, ⟨131, "DU/2016/862"⟩, ⟨131, "DU/2024/1221"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_820
