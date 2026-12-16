import PlLaw.Ext

/-! DU/2016/2138: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2138
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/967" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2003/760" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/1474" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨75, "DU/1960/168"⟩, ⟨76, "DU/1964/296"⟩, ⟨83, "DU/1974/117"⟩, ⟨84, "DU/1974/141"⟩, ⟨111, "DU/1991/351"⟩, ⟨112, "DU/1991/444"⟩, ⟨113, "DU/1994/36"⟩, ⟨117, "DU/1995/433"⟩, ⟨118, "DU/1996/56"⟩, ⟨122, "DU/1997/553"⟩, ⟨125, "DU/1997/555"⟩, ⟨133, "DU/1997/557"⟩, ⟨138, "DU/1998/887"⟩, ⟨139, "DU/1999/930"⟩, ⟨142, "DU/1999/1063"⟩, ⟨146, "DU/2003/789"⟩, ⟨167, "DU/2004/2135"⟩, ⟨168, "DU/2006/709"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1967/220"⟩, ⟨88, "DU/1974/282"⟩, ⟨145, "DU/2001/967"⟩, ⟨149, "DU/2003/760"⟩, ⟨152, "DU/2003/1750"⟩, ⟨164, "DU/2004/1001"⟩, ⟨171, "DU/2009/1474"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2138
