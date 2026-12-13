import PlLaw.Ext

/-! DU/2002/110: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_110
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1087" => .uchylony
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1643" => .uchylony
  | "DU/2001/474" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/2" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/2000/136"⟩, ⟨29, "DU/2000/580"⟩, ⟨29, "DU/2001/474"⟩, ⟨29, "DU/2001/509"⟩, ⟨48, "DU/1964/93"⟩, ⟨118, "DU/2000/958"⟩, ⟨118, "DU/2000/1193"⟩, ⟨118, "DU/2001/509"⟩, ⟨118, "DU/2001/1115"⟩, ⟨118, "DU/2002/2"⟩, ⟨204, "DU/2000/958"⟩, ⟨204, "DU/2000/1193"⟩, ⟨204, "DU/2001/509"⟩, ⟨204, "DU/2001/1115"⟩, ⟨204, "DU/2002/2"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨29, "DU/1997/883"⟩, ⟨29, "DU/2000/1216"⟩, ⟨29, "DU/2001/1087"⟩, ⟨118, "DU/1999/1178"⟩, ⟨118, "DU/2001/679"⟩, ⟨118, "DU/2001/1643"⟩, ⟨204, "DU/1999/1178"⟩, ⟨204, "DU/2001/679"⟩, ⟨204, "DU/2001/1643"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_110
