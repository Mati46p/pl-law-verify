import PlLaw.Ext

/-! DU/2001/1351: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1351
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/512" => .uchylony
  | "DU/1994/1" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/349" => .obowiazujacy
  | "DU/1997/751" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1998/715" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/1316" => .obowiazujacy
  | "DU/2000/270" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/702" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1084" => .obowiazujacy
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1195" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1997/939"⟩, ⟨9, "DU/1998/1118"⟩, ⟨9, "DU/1999/399"⟩, ⟨9, "DU/2000/1027"⟩, ⟨9, "DU/2000/1037"⟩, ⟨9, "DU/2000/1252"⟩, ⟨9, "DU/2000/1316"⟩, ⟨9, "DU/2001/64"⟩, ⟨9, "DU/2001/1084"⟩, ⟨9, "DU/2001/1195"⟩, ⟨10, "DU/1998/669"⟩, ⟨10, "DU/1998/715"⟩, ⟨10, "DU/2000/702"⟩, ⟨10, "DU/2000/1037"⟩, ⟨10, "DU/2000/1099"⟩, ⟨10, "DU/2000/1315"⟩, ⟨10, "DU/2001/1189"⟩, ⟨29, "DU/1995/426"⟩, ⟨29, "DU/1996/189"⟩, ⟨29, "DU/1996/496"⟩, ⟨29, "DU/1996/703"⟩, ⟨29, "DU/1997/349"⟩, ⟨29, "DU/1997/770"⟩, ⟨29, "DU/1997/940"⟩, ⟨29, "DU/1998/756"⟩, ⟨29, "DU/2000/306"⟩, ⟨29, "DU/2000/948"⟩, ⟨29, "DU/2000/1037"⟩, ⟨29, "DU/2000/1193"⟩, ⟨29, "DU/2001/18"⟩, ⟨104, "DU/1960/168"⟩, ⟨106, "DU/2000/1037"⟩, ⟨107, "DU/2000/958"⟩, ⟨107, "DU/2000/1193"⟩, ⟨107, "DU/2001/509"⟩, ⟨107, "DU/2001/1115"⟩, ⟨119, "DU/1998/669"⟩, ⟨119, "DU/1998/715"⟩, ⟨119, "DU/2000/702"⟩, ⟨119, "DU/2000/1037"⟩, ⟨119, "DU/2000/1099"⟩, ⟨119, "DU/2000/1315"⟩, ⟨119, "DU/2001/1189"⟩, ⟨129, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1998/1063"⟩, ⟨9, "DU/1999/95"⟩, ⟨9, "DU/2000/1191"⟩, ⟨9, "DU/2000/1216"⟩, ⟨10, "DU/1997/754"⟩, ⟨10, "DU/1997/945"⟩, ⟨10, "DU/2000/270"⟩, ⟨10, "DU/2000/1191"⟩, ⟨10, "DU/2000/1216"⟩, ⟨29, "DU/1991/512"⟩, ⟨29, "DU/1994/1"⟩, ⟨29, "DU/1996/43"⟩, ⟨29, "DU/1997/153"⟩, ⟨29, "DU/1997/751"⟩, ⟨107, "DU/1999/1178"⟩, ⟨107, "DU/2001/679"⟩, ⟨119, "DU/1997/754"⟩, ⟨119, "DU/1997/945"⟩, ⟨119, "DU/2000/270"⟩, ⟨119, "DU/2000/1191"⟩, ⟨119, "DU/2000/1216"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1351
