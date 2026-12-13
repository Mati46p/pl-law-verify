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
  | "DU/1995/479" => .obowiazujacy
  | "DU/1995/480" => .obowiazujacy
  | "DU/1995/481" => .obowiazujacy
  | "DU/1995/482" => .obowiazujacy
  | "DU/1996/2" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/251" => .obowiazujacy
  | "DU/1997/252" => .obowiazujacy
  | "DU/1997/253" => .obowiazujacy
  | "DU/1997/254" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/375" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/319" => .uchylony
  | "DU/2001/802" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/968" => .uchylony
  | "DU/2003/2217" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2004/257" => .uchylony
  | "DU/2004/622" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2004/622"⟩, ⟨3, "DU/1964/296"⟩, ⟨4, "DU/1966/151"⟩, ⟨9, "DU/2002/1271"⟩, ⟨9, "DU/1989/155"⟩, ⟨10, "DU/1989/154"⟩, ⟨11, "DU/1991/287"⟩, ⟨12, "DU/1994/323"⟩, ⟨12, "DU/1998/375"⟩, ⟨12, "DU/1998/668"⟩, ⟨12, "DU/1998/756"⟩, ⟨13, "DU/1994/324"⟩, ⟨13, "DU/1998/375"⟩, ⟨13, "DU/1998/668"⟩, ⟨14, "DU/1995/479"⟩, ⟨14, "DU/1998/375"⟩, ⟨14, "DU/1998/668"⟩, ⟨14, "DU/1998/756"⟩, ⟨15, "DU/1995/480"⟩, ⟨15, "DU/1998/375"⟩, ⟨15, "DU/1998/668"⟩, ⟨15, "DU/1998/756"⟩, ⟨16, "DU/1995/481"⟩, ⟨16, "DU/1998/375"⟩, ⟨16, "DU/1998/668"⟩, ⟨16, "DU/1998/756"⟩, ⟨17, "DU/1995/482"⟩, ⟨17, "DU/1998/375"⟩, ⟨17, "DU/1998/668"⟩, ⟨17, "DU/1998/756"⟩, ⟨19, "DU/1997/251"⟩, ⟨19, "DU/1998/375"⟩, ⟨19, "DU/1998/668"⟩, ⟨20, "DU/1997/252"⟩, ⟨20, "DU/1998/375"⟩, ⟨20, "DU/1998/668"⟩, ⟨20, "DU/1998/756"⟩, ⟨21, "DU/1997/253"⟩, ⟨21, "DU/1998/375"⟩, ⟨21, "DU/1998/668"⟩, ⟨21, "DU/1998/756"⟩, ⟨22, "DU/1997/254"⟩, ⟨22, "DU/1998/375"⟩, ⟨22, "DU/1998/668"⟩, ⟨22, "DU/1998/756"⟩, ⟨23, "DU/1997/926"⟩, ⟨30, "DU/1997/939"⟩, ⟨47, "DU/1999/930"⟩, ⟨57, "DU/1999/931"⟩, ⟨60, "DU/2004/622"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2002/968"⟩, ⟨9, "DU/2000/319"⟩, ⟨9, "DU/2003/2217"⟩, ⟨18, "DU/1996/2"⟩, ⟨30, "DU/2002/665"⟩, ⟨31, "DU/1999/802"⟩, ⟨35, "DU/1997/117"⟩, ⟨38, "DU/1997/117"⟩, ⟨58, "DU/2003/424"⟩, ⟨59, "DU/2004/257"⟩, ⟨60, "DU/1997/117"⟩, ⟨71, "DU/2001/802"⟩, ⟨71, "DU/1997/117"⟩, ⟨81, "DU/1997/117"⟩, ⟨85, "DU/1997/117"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_623
