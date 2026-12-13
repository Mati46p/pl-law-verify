import PlLaw.Ext

/-! DU/2004/1492: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1492
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/191" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2000/1086" => .uchylony
  | "DU/2000/543" => .uchylony
  | "DU/2000/679" => .uchylony
  | "DU/2000/903" => .uchylony
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/42" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/41" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/741"⟩, ⟨276, "DU/1989/163"⟩, ⟨290, "DU/1990/191"⟩, ⟨291, "DU/1991/444"⟩, ⟨292, "DU/1994/388"⟩, ⟨295, "DU/1995/654"⟩, ⟨302, "DU/2001/42"⟩, ⟨303, "DU/2001/24"⟩, ⟨303, "DU/2001/1118"⟩, ⟨304, "DU/2002/253"⟩, ⟨321, "DU/2003/717"⟩, ⟨321, "DU/2004/41"⟩, ⟨340, "DU/2003/1152"⟩, ⟨340, "DU/2004/225"⟩, ⟨340, "DU/2004/959"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2000/543"⟩, ⟨276, "DU/2000/1086"⟩, ⟨291, "DU/2000/679"⟩, ⟨292, "DU/2000/903"⟩, ⟨295, "DU/2000/1070"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1492
