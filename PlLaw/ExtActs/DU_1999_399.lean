import PlLaw.Ext

/-! DU/1999/399: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_399
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1989/21" => .uchylony
  | "DU/1989/22" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/119" => .uchylony
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/538" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/723" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/1998/685" => .uchylony
  | "DU/1999/95" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/654"⟩, ⟨0, "DU/1997/484"⟩, ⟨0, "DU/1997/554"⟩, ⟨0, "DU/1997/940"⟩, ⟨32, "DU/1997/938"⟩, ⟨39, "DU/1995/654"⟩, ⟨39, "DU/1996/32"⟩, ⟨39, "DU/1996/110"⟩, ⟨39, "DU/1996/189"⟩, ⟨39, "DU/1997/183"⟩, ⟨39, "DU/1997/723"⟩, ⟨39, "DU/1997/769"⟩, ⟨39, "DU/1982/210"⟩, ⟨40, "DU/1997/939"⟩, ⟨40, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1995/18"⟩, ⟨0, "DU/1997/119"⟩, ⟨0, "DU/1997/538"⟩, ⟨0, "DU/1998/685"⟩, ⟨0, "DU/1998/1121"⟩, ⟨4, "DU/1989/21"⟩, ⟨32, "DU/1989/22"⟩, ⟨38, "DU/1989/21"⟩, ⟨39, "DU/1995/288"⟩, ⟨40, "DU/1998/1063"⟩, ⟨40, "DU/1999/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_399
