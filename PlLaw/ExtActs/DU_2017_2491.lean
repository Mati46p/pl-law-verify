import PlLaw.Ext

/-! DU/2017/2491: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2491
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/1822" => .uchylony
  | "DU/2016/1896" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/1127" => .uchylony
  | "DU/2017/1201" => .uchylony
  | "DU/2017/1221" => .uchylony
  | "DU/2017/1475" => .obowiazujacy
  | "DU/2017/1768" => .uchylony
  | "DU/2017/1876" => .uchylony
  | "DU/2017/1937" => .uchylony
  | "DU/2017/1954" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/2065" => .uchylony
  | "DU/2017/2344" => .uchylony
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2017/869" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨5, "DU/2017/1475"⟩, ⟨5, "DU/2017/1954"⟩, ⟨5, "DU/1966/151"⟩, ⟨6, "DU/1995/702"⟩, ⟨9, "DU/1997/926"⟩, ⟨21, "DU/2017/2361"⟩, ⟨21, "DU/1997/939"⟩, ⟨31, "DU/2017/1089"⟩, ⟨31, "DU/2000/1099"⟩, ⟨32, "DU/2003/535"⟩, ⟨33, "DU/2004/535"⟩, ⟨40, "DU/2004/1546"⟩, ⟨41, "DU/2017/2486"⟩, ⟨41, "DU/2005/1538"⟩, ⟨42, "DU/2017/2486"⟩, ⟨42, "DU/2012/855"⟩, ⟨48, "DU/2016/996"⟩, ⟨49, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1822"⟩, ⟨5, "DU/2017/1201"⟩, ⟨6, "DU/2017/869"⟩, ⟨9, "DU/2017/201"⟩, ⟨21, "DU/2017/1876"⟩, ⟨31, "DU/2017/1127"⟩, ⟨32, "DU/2017/2344"⟩, ⟨33, "DU/2017/1221"⟩, ⟨40, "DU/2016/1896"⟩, ⟨41, "DU/2017/1768"⟩, ⟨42, "DU/2017/2065"⟩, ⟨48, "DU/2017/1937"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2491
