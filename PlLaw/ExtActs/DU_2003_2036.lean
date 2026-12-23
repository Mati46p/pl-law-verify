import PlLaw.Ext

/-! DU/2003/2036: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_2036
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1993/154" => .obowiazujacy
  | "DU/1995/1" => .uchylony
  | "DU/1996/283" => .uchylony
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/500" => .uchylony
  | "DU/2001/298" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/451" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨202, "DU/1974/117"⟩, ⟨206, "DU/1990/179"⟩, ⟨207, "DU/1990/462"⟩, ⟨215, "DU/1993/154"⟩, ⟨224, "DU/1996/56"⟩, ⟨226, "DU/1997/602"⟩, ⟨233, "DU/1999/1063"⟩, ⟨240, "DU/2002/1112"⟩, ⟨243, "DU/2003/451"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1967/220"⟩, ⟨218, "DU/1995/1"⟩, ⟨225, "DU/1996/283"⟩, ⟨232, "DU/1999/500"⟩, ⟨234, "DU/2001/298"⟩, ⟨235, "DU/2001/679"⟩, ⟨250, "DU/1967/220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_2036
