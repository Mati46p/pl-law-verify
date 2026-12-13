import PlLaw.Ext

/-! DU/2001/1545: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1545
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/320" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1975/91" => .uchylony
  | "DU/1976/184" => .uchylony
  | "DU/1983/247" => .obowiazujacy
  | "DU/1986/175" => .obowiazujacy
  | "DU/1986/79" => .uchylony
  | "DU/1987/108" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨169, "DU/1983/247"⟩, ⟨250, "DU/1961/320"⟩, ⟨250, "DU/1989/192"⟩, ⟨250, "DU/2000/1268"⟩, ⟨301, "DU/2000/958"⟩, ⟨301, "DU/2000/1193"⟩, ⟨301, "DU/2001/509"⟩, ⟨301, "DU/2001/1115"⟩, ⟨369, "DU/1986/175"⟩, ⟨375, "DU/1964/296"⟩, ⟨691, "DU/1987/108"⟩, ⟨1004, "DU/1964/296"⟩, ⟨1181, "DU/1986/175"⟩, ⟨1181, "DU/1964/296"⟩, ⟨1207, "DU/1964/296"⟩, ⟨1215, "DU/1964/296"⟩, ⟨1231, "DU/1964/296"⟩, ⟨1241, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨250, "DU/1975/91"⟩, ⟨250, "DU/1989/175"⟩, ⟨301, "DU/1999/1178"⟩, ⟨301, "DU/2001/679"⟩, ⟨953, "DU/1976/184"⟩, ⟨968, "DU/1986/79"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1545
