import PlLaw.Ext

/-! DU/2026/507: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_507
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/97" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/647"⟩, ⟨165, "DU/1964/93"⟩, ⟨166, "DU/1995/439"⟩, ⟨171, "DU/1995/702"⟩, ⟨184, "DU/1998/887"⟩, ⟨187, "DU/2004/535"⟩, ⟨190, "DU/2018/646"⟩, ⟨191, "DU/2018/649"⟩, ⟨192, "DU/2018/1629"⟩, ⟨201, "DU/2020/2320"⟩, ⟨204, "DU/2025/620"⟩, ⟨211, "DU/2018/646"⟩, ⟨214, "DU/2012/1529"⟩, ⟨215, "DU/2012/1529"⟩, ⟨217, "DU/2012/1529"⟩, ⟨218, "DU/2012/1529"⟩, ⟨220, "DU/2005/565"⟩, ⟨223, "DU/2009/97"⟩, ⟨232, "DU/1960/168"⟩, ⟨240, "DU/1995/439"⟩, ⟨254, "DU/2018/649"⟩, ⟨256, "DU/2009/97"⟩, ⟨274, "DU/1964/93"⟩, ⟨274, "DU/1998/887"⟩, ⟨274, "DU/2018/1629"⟩, ⟨274, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_507
