import PlLaw.Ext

/-! DU/2000/1037: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1037
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1964/93"⟩, ⟨40, "DU/2020/2320"⟩, ⟨55, "DU/2001/1070"⟩, ⟨66, "DU/1994/591"⟩, ⟨90, "DU/1997/553"⟩, ⟨175, "DU/1964/296"⟩, ⟨183, "DU/2006/1119"⟩, ⟨214, "DU/1964/93"⟩, ⟨1093, "DU/1964/296"⟩, ⟨1247, "DU/1964/296"⟩, ⟨1378, "DU/2005/1538"⟩, ⟨1403, "DU/1966/151"⟩, ⟨1403, "DU/1964/296"⟩, ⟨1858, "DU/1964/296"⟩, ⟨1940, "DU/1994/591"⟩, ⟨2023, "DU/2005/1538"⟩, ⟨2045, "DU/2005/1538"⟩, ⟨2048, "DU/1966/151"⟩, ⟨2048, "DU/1964/296"⟩, ⟨2062, "DU/2005/1538"⟩, ⟨2066, "DU/2005/1538"⟩, ⟨2090, "DU/2005/1538"⟩, ⟨2095, "DU/2005/1538"⟩, ⟨2096, "DU/2005/1538"⟩, ⟨2101, "DU/2005/1538"⟩, ⟨2102, "DU/2005/1538"⟩, ⟨2104, "DU/2005/1538"⟩, ⟨2106, "DU/2005/1538"⟩, ⟨2166, "DU/2005/1538"⟩, ⟨2493, "DU/2005/1539"⟩, ⟨2554, "DU/2012/1529"⟩, ⟨2594, "DU/2005/1538"⟩, ⟨2604, "DU/2005/1538"⟩, ⟨2606, "DU/2005/1538"⟩, ⟨2618, "DU/2005/1538"⟩, ⟨2653, "DU/2005/1538"⟩, ⟨2740, "DU/1964/296"⟩, ⟨2946, "DU/2015/238"⟩, ⟨2951, "DU/2015/238"⟩, ⟨2971, "DU/2005/1538"⟩, ⟨2972, "DU/2005/1538"⟩, ⟨3251, "DU/1994/591"⟩, ⟨3253, "DU/1994/591"⟩, ⟨3329, "DU/2005/1538"⟩, ⟨3340, "DU/1997/926"⟩, ⟨3590, "DU/1994/591"⟩, ⟨3597, "DU/1994/591"⟩, ⟨3664, "DU/2005/1538"⟩, ⟨3682, "DU/1997/926"⟩, ⟨3743, "DU/2018/646"⟩, ⟨3827, "DU/2005/1538"⟩, ⟨3930, "DU/2005/1538"⟩, ⟨3945, "DU/1997/926"⟩, ⟨4023, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1037
