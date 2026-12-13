import PlLaw.Ext

/-! DU/2003/789: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_789
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/591" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/934" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1643" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨144, "DU/1960/168"⟩, ⟨147, "DU/1964/296"⟩, ⟨205, "DU/2002/1679"⟩, ⟨371, "DU/2000/958"⟩, ⟨371, "DU/2000/1193"⟩, ⟨371, "DU/2001/509"⟩, ⟨371, "DU/2001/1115"⟩, ⟨371, "DU/2002/2"⟩, ⟨371, "DU/2002/1112"⟩, ⟨542, "DU/2000/958"⟩, ⟨542, "DU/2000/1193"⟩, ⟨542, "DU/2001/509"⟩, ⟨542, "DU/2001/1115"⟩, ⟨542, "DU/2002/2"⟩, ⟨542, "DU/2002/1112"⟩, ⟨567, "DU/1998/668"⟩, ⟨567, "DU/2000/948"⟩, ⟨567, "DU/2000/1268"⟩, ⟨567, "DU/2000/1314"⟩, ⟨567, "DU/2001/1800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨371, "DU/1999/1178"⟩, ⟨371, "DU/2001/679"⟩, ⟨371, "DU/2001/1643"⟩, ⟨371, "DU/2002/995"⟩, ⟨542, "DU/1999/1178"⟩, ⟨542, "DU/2001/679"⟩, ⟨542, "DU/2001/1643"⟩, ⟨542, "DU/2002/995"⟩, ⟨567, "DU/1997/591"⟩, ⟨567, "DU/1999/934"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_789
