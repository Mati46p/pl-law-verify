import PlLaw.Ext

/-! DU/2000/1252: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1252
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1994/369" => .uchylony
  | "DU/1994/592" => .uchylony
  | "DU/1995/18" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/654" => .obowiazujacy
  | "DU/1995/704" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/511" => .obowiazujacy
  | "DU/1997/723" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/399" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/874" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1216" => .uchylony
  | "DU/2000/131" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/693" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/992" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1997/939"⟩, ⟨5, "DU/1998/1118"⟩, ⟨5, "DU/1999/399"⟩, ⟨5, "DU/2000/1027"⟩, ⟨5, "DU/2000/1037"⟩, ⟨7, "DU/1995/654"⟩, ⟨7, "DU/1996/32"⟩, ⟨7, "DU/1996/110"⟩, ⟨7, "DU/1996/189"⟩, ⟨7, "DU/1997/183"⟩, ⟨7, "DU/1997/723"⟩, ⟨7, "DU/1997/769"⟩, ⟨7, "DU/1999/399"⟩, ⟨7, "DU/1999/636"⟩, ⟨7, "DU/1999/874"⟩, ⟨7, "DU/1999/1151"⟩, ⟨7, "DU/1982/210"⟩, ⟨51, "DU/1996/475"⟩, ⟨51, "DU/2000/1037"⟩, ⟨117, "DU/2000/958"⟩, ⟨130, "DU/1997/938"⟩, ⟨130, "DU/2000/648"⟩, ⟨130, "DU/2000/718"⟩, ⟨131, "DU/1997/939"⟩, ⟨131, "DU/1998/1118"⟩, ⟨131, "DU/1999/399"⟩, ⟨131, "DU/2000/1027"⟩, ⟨131, "DU/2000/1037"⟩, ⟨139, "DU/1995/704"⟩, ⟨139, "DU/1996/496"⟩, ⟨139, "DU/1997/770"⟩, ⟨139, "DU/1997/939"⟩, ⟨161, "DU/1964/93"⟩, ⟨186, "DU/1997/484"⟩, ⟨186, "DU/1997/511"⟩, ⟨186, "DU/2000/693"⟩, ⟨186, "DU/2000/958"⟩, ⟨192, "DU/1995/704"⟩, ⟨192, "DU/1996/496"⟩, ⟨192, "DU/1997/770"⟩, ⟨192, "DU/1997/939"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1998/1063"⟩, ⟨5, "DU/1999/95"⟩, ⟨5, "DU/2000/1191"⟩, ⟨5, "DU/2000/1216"⟩, ⟨7, "DU/1995/288"⟩, ⟨51, "DU/1994/592"⟩, ⟨51, "DU/2000/992"⟩, ⟨117, "DU/2000/131"⟩, ⟨117, "DU/1995/18"⟩, ⟨130, "DU/1998/1063"⟩, ⟨131, "DU/1998/1063"⟩, ⟨131, "DU/1999/95"⟩, ⟨131, "DU/2000/1191"⟩, ⟨131, "DU/2000/1216"⟩, ⟨139, "DU/1994/369"⟩, ⟨186, "DU/2000/550"⟩, ⟨192, "DU/1994/369"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1252
