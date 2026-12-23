import PlLaw.Ext

/-! DU/2005/684: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_684
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1991/408" => .uchylony
  | "DU/1995/2" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/2002/1287"⟩, ⟨29, "DU/2002/1800"⟩, ⟨37, "DU/2001/627"⟩, ⟨68, "DU/1960/168"⟩, ⟨96, "DU/1964/296"⟩, ⟨108, "DU/1960/168"⟩, ⟨110, "DU/1997/926"⟩, ⟨169, "DU/2004/1291"⟩, ⟨238, "DU/1997/484"⟩, ⟨302, "DU/2002/1679"⟩, ⟨346, "DU/2002/1679"⟩, ⟨393, "DU/1997/484"⟩, ⟨399, "DU/1997/484"⟩, ⟨410, "DU/2004/1291"⟩, ⟨430, "DU/2002/1679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1991/408"⟩, ⟨13, "DU/1991/408"⟩, ⟨14, "DU/1985/170"⟩, ⟨20, "DU/1995/2"⟩, ⟨26, "DU/1995/2"⟩, ⟨36, "DU/1980/6"⟩, ⟨38, "DU/1974/230"⟩, ⟨46, "DU/1995/2"⟩, ⟨101, "DU/1995/2"⟩, ⟨105, "DU/1995/2"⟩, ⟨132, "DU/1995/2"⟩, ⟨141, "DU/1995/2"⟩, ⟨146, "DU/1995/2"⟩, ⟨172, "DU/1995/2"⟩, ⟨177, "DU/1995/2"⟩, ⟨182, "DU/1995/2"⟩, ⟨250, "DU/1995/2"⟩, ⟨252, "DU/1995/2"⟩, ⟨256, "DU/1995/2"⟩, ⟨261, "DU/1995/2"⟩, ⟨396, "DU/1995/2"⟩, ⟨417, "DU/1995/2"⟩, ⟨421, "DU/1995/2"⟩, ⟨432, "DU/1995/2"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_684
