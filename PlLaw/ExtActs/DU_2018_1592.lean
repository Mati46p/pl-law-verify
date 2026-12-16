import PlLaw.Ext

/-! DU/2018/1592: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1592
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2013/21"⟩, ⟨10, "DU/2002/1270"⟩, ⟨61, "DU/1991/400"⟩, ⟨64, "DU/1997/602"⟩, ⟨66, "DU/2013/21"⟩, ⟨69, "DU/2001/627"⟩, ⟨70, "DU/2013/21"⟩, ⟨75, "DU/2013/21"⟩, ⟨77, "DU/2001/1371"⟩, ⟨77, "DU/2013/21"⟩, ⟨78, "DU/2006/1635"⟩, ⟨79, "DU/2007/859"⟩, ⟨82, "DU/2007/859"⟩, ⟨127, "DU/2003/717"⟩, ⟨157, "DU/1991/400"⟩, ⟨157, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1592
