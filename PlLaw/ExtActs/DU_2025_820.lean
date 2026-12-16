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
def okRefs : List ExtRef := [⟨0, "DU/2010/523"⟩, ⟨9, "DU/1982/214"⟩, ⟨9, "DU/1997/926"⟩, ⟨9, "DU/2000/1099"⟩, ⟨9, "DU/2004/1546"⟩, ⟨9, "DU/2010/1228"⟩, ⟨9, "DU/2012/1529"⟩, ⟨9, "DU/2016/862"⟩, ⟨9, "DU/2024/1221"⟩, ⟨56, "DU/1982/214"⟩, ⟨57, "DU/1995/702"⟩, ⟨60, "DU/1997/602"⟩, ⟨63, "DU/1997/926"⟩, ⟨66, "DU/1997/939"⟩, ⟨67, "DU/1997/943"⟩, ⟨68, "DU/1998/887"⟩, ⟨69, "DU/2000/1099"⟩, ⟨71, "DU/2001/1189"⟩, ⟨72, "DU/2001/1070"⟩, ⟨73, "DU/2004/1546"⟩, ⟨74, "DU/2005/1538"⟩, ⟨75, "DU/2012/855"⟩, ⟨76, "DU/2010/1228"⟩, ⟨79, "DU/2011/1371"⟩, ⟨80, "DU/2012/1529"⟩, ⟨81, "DU/2013/628"⟩, ⟨82, "DU/2015/1844"⟩, ⟨83, "DU/2016/862"⟩, ⟨84, "DU/2016/1947"⟩, ⟨85, "DU/2024/1221"⟩, ⟨110, "DU/2021/1641"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_820
