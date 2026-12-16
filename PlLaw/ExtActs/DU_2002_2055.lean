import PlLaw.Ext

/-! DU/2002/2055: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_2055
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1991/149" => .obowiazujacy
  | "DU/1993/202" => .uchylony
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/164" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1998/872" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/1996/561"⟩, ⟨25, "DU/2000/1037"⟩, ⟨29, "DU/2000/1037"⟩, ⟨58, "DU/1981/122"⟩, ⟨61, "DU/1991/149"⟩, ⟨61, "DU/1996/561"⟩, ⟨76, "DU/1994/600"⟩, ⟨77, "DU/1995/433"⟩, ⟨107, "DU/2002/253"⟩, ⟨115, "DU/1997/164"⟩, ⟨116, "DU/1998/872"⟩, ⟨116, "DU/1964/93"⟩, ⟨122, "DU/1981/122"⟩, ⟨122, "DU/2002/253"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1996/493"⟩, ⟨62, "DU/1993/202"⟩, ⟨67, "DU/1994/96"⟩, ⟨103, "DU/1997/754"⟩, ⟨122, "DU/1993/202"⟩, ⟨122, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_2055
