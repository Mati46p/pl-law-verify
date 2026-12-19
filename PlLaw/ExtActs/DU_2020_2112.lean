import PlLaw.Ext

/-! DU/2020/2112: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2112
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1971/114"⟩, ⟨4, "DU/1985/49"⟩, ⟨5, "DU/1990/179"⟩, ⟨9, "DU/1990/462"⟩, ⟨13, "DU/1991/400"⟩, ⟨17, "DU/1997/152"⟩, ⟨21, "DU/1997/779"⟩, ⟨24, "DU/1999/636"⟩, ⟨25, "DU/2001/1148"⟩, ⟨26, "DU/2001/1381"⟩, ⟨31, "DU/2004/2135"⟩, ⟨40, "DU/2006/710"⟩, ⟨44, "DU/2006/1410"⟩, ⟨65, "DU/2008/1570"⟩, ⟨71, "DU/1971/114"⟩, ⟨86, "DU/2009/1708"⟩, ⟨91, "DU/2010/523"⟩, ⟨95, "DU/2011/654"⟩, ⟨99, "DU/2018/138"⟩, ⟨103, "DU/2020/374"⟩, ⟨108, "DU/1974/141"⟩, ⟨111, "DU/1998/887"⟩, ⟨111, "DU/1999/636"⟩, ⟨112, "DU/2020/1291"⟩, ⟨117, "DU/2008/1570"⟩, ⟨123, "DU/1997/553"⟩, ⟨123, "DU/1997/152"⟩, ⟨123, "DU/1950/336"⟩, ⟨123, "DU/2011/1039"⟩, ⟨123, "DU/2006/1410"⟩, ⟨123, "DU/2008/1570"⟩, ⟨131, "DU/2020/374"⟩, ⟨137, "DU/1971/114"⟩, ⟨137, "DU/1991/400"⟩, ⟨137, "DU/2001/1148"⟩, ⟨137, "DU/2004/2135"⟩, ⟨137, "DU/2006/1410"⟩, ⟨137, "DU/2010/523"⟩, ⟨137, "DU/2020/1291"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨27, "DU/2003/1750"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2112
