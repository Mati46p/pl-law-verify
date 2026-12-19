import PlLaw.Ext

/-! DU/2004/623: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_623
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1994/323" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/479" => .obowiazujacy
  | "DU/1995/481" => .obowiazujacy
  | "DU/1995/482" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/251" => .obowiazujacy
  | "DU/1997/253" => .obowiazujacy
  | "DU/1997/254" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/2003/424" => .uchylony
  | "DU/2004/257" => .uchylony
  | "DU/2004/622" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/622"⟩, ⟨1, "DU/1964/296"⟩, ⟨2, "DU/1966/151"⟩, ⟨3, "DU/1994/627"⟩, ⟨7, "DU/1989/155"⟩, ⟨8, "DU/1989/154"⟩, ⟨9, "DU/1991/287"⟩, ⟨10, "DU/1994/323"⟩, ⟨11, "DU/1994/324"⟩, ⟨12, "DU/1995/479"⟩, ⟨14, "DU/1995/481"⟩, ⟨15, "DU/1995/482"⟩, ⟨17, "DU/1997/251"⟩, ⟨19, "DU/1997/253"⟩, ⟨20, "DU/1997/254"⟩, ⟨21, "DU/1997/926"⟩, ⟨28, "DU/1997/939"⟩, ⟨46, "DU/1999/930"⟩, ⟨55, "DU/1999/930"⟩, ⟨273, "DU/1999/930"⟩, ⟨282, "DU/1999/930"⟩, ⟨285, "DU/2004/622"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1997/117"⟩, ⟨16, "DU/1996/2"⟩, ⟨28, "DU/1997/117"⟩, ⟨29, "DU/1999/802"⟩, ⟨36, "DU/1997/117"⟩, ⟨73, "DU/1997/117"⟩, ⟨283, "DU/2003/424"⟩, ⟨284, "DU/2004/257"⟩, ⟨285, "DU/1997/117"⟩, ⟨295, "DU/1997/117"⟩, ⟨305, "DU/1997/117"⟩, ⟨309, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_623
