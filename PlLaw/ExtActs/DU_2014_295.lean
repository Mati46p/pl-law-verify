import PlLaw.Ext

/-! DU/2014/295: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_295
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1991/351"⟩, ⟨35, "DU/1990/179"⟩, ⟨35, "DU/1990/462"⟩, ⟨36, "DU/1991/400"⟩, ⟨44, "DU/2007/590"⟩, ⟨81, "DU/2013/628"⟩, ⟨84, "DU/2013/628"⟩, ⟨88, "DU/1990/179"⟩, ⟨89, "DU/1990/462"⟩, ⟨90, "DU/2018/138"⟩, ⟨91, "DU/1997/602"⟩, ⟨101, "DU/1991/400"⟩, ⟨112, "DU/1994/627"⟩, ⟨112, "DU/1985/60"⟩, ⟨114, "DU/1997/602"⟩, ⟨115, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_295
