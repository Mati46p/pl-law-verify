import PlLaw.Ext

/-! DU/2011/1192: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1192
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2007/1676" => .uchylony
  | "DU/2008/39" => .uchylony
  | "DU/2009/157" => .obowiazujacy
  | "DU/2011/639" => .uchylony
  | "DU/2011/659" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨178, "DU/1997/753"⟩, ⟨179, "DU/2011/659"⟩, ⟨179, "DU/1998/1125"⟩, ⟨190, "DU/2002/1269"⟩, ⟨194, "DU/2009/157"⟩, ⟨212, "DU/2011/714"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨159, "DU/2008/39"⟩, ⟨159, "DU/1985/138"⟩, ⟨178, "DU/2007/1676"⟩, ⟨179, "DU/2011/639"⟩, ⟨193, "DU/2002/2052"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1192
