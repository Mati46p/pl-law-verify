import PlLaw.Ext

/-! DU/2003/1268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/414" => .uchylony
  | "DU/1998/651" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2003/148" => .uchylony
  | "DU/2003/391" => .uchylony
  | "DU/2003/514" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/874" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1998/1118"⟩, ⟨24, "DU/1964/93"⟩, ⟨37, "DU/1998/887"⟩, ⟨39, "DU/1991/350"⟩, ⟨66, "DU/1960/168"⟩, ⟨67, "DU/1966/151"⟩, ⟨89, "DU/1991/350"⟩, ⟨98, "DU/2003/844"⟩, ⟨98, "DU/2003/1143"⟩, ⟨98, "DU/2003/1176"⟩, ⟨101, "DU/1998/887"⟩, ⟨106, "DU/1998/930"⟩, ⟨107, "DU/1998/1118"⟩, ⟨134, "DU/2003/594"⟩, ⟨134, "DU/2003/874"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨39, "DU/2000/176"⟩, ⟨67, "DU/2002/968"⟩, ⟨74, "DU/1998/414"⟩, ⟨74, "DU/1990/506"⟩, ⟨89, "DU/2000/176"⟩, ⟨95, "DU/1998/651"⟩, ⟨98, "DU/2003/514"⟩, ⟨98, "DU/1995/1"⟩, ⟨112, "DU/2003/391"⟩, ⟨134, "DU/2003/148"⟩, ⟨134, "DU/2003/391"⟩, ⟨134, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1268
