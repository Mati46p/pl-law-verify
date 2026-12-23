import PlLaw.Ext

/-! DU/2006/1121: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1121
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1995/436" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2023/326" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨2, "DU/1997/939"⟩, ⟨2, "DU/2018/649"⟩, ⟨4, "DU/2003/535"⟩, ⟨7, "DU/1997/769"⟩, ⟨7, "DU/2023/326"⟩, ⟨11, "DU/2015/978"⟩, ⟨36, "DU/2000/1037"⟩, ⟨37, "DU/2018/649"⟩, ⟨38, "DU/2018/649"⟩, ⟨40, "DU/2018/647"⟩, ⟨41, "DU/1997/769"⟩, ⟨50, "DU/1964/93"⟩, ⟨58, "DU/1974/141"⟩, ⟨61, "DU/1974/141"⟩, ⟨62, "DU/1974/141"⟩, ⟨63, "DU/1974/141"⟩, ⟨80, "DU/1998/887"⟩, ⟨97, "DU/2003/844"⟩, ⟨103, "DU/2003/535"⟩, ⟨120, "DU/2018/649"⟩, ⟨124, "DU/2018/649"⟩, ⟨130, "DU/2018/649"⟩, ⟨133, "DU/1960/168"⟩, ⟨148, "DU/1974/141"⟩, ⟨155, "DU/1998/887"⟩, ⟨182, "DU/2015/978"⟩, ⟨183, "DU/2015/978"⟩, ⟨184, "DU/2004/1291"⟩, ⟨187, "DU/2015/978"⟩, ⟨219, "DU/2005/1398"⟩, ⟨220, "DU/2009/1240"⟩, ⟨229, "DU/1998/887"⟩, ⟨276, "DU/1966/151"⟩, ⟨283, "DU/2002/1287"⟩, ⟨287, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/1999/1178"⟩, ⟨307, "DU/1994/1"⟩, ⟨308, "DU/1995/436"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1121
