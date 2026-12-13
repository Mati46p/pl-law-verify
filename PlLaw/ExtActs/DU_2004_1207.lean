import PlLaw.Ext

/-! DU/2004/1207: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1207
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/623" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/448" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/870" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2004/870"⟩, ⟨5, "DU/2004/959"⟩, ⟨6, "DU/2002/1178"⟩, ⟨7, "DU/1997/934"⟩, ⟨8, "DU/1997/934"⟩, ⟨10, "DU/2004/1205"⟩, ⟨14, "DU/1964/93"⟩, ⟨17, "DU/1998/887"⟩, ⟨19, "DU/2004/1205"⟩, ⟨24, "DU/1995/702"⟩, ⟨102, "DU/1974/141"⟩, ⟨285, "DU/1960/168"⟩, ⟨313, "DU/2003/535"⟩, ⟨365, "DU/1964/93"⟩, ⟨371, "DU/1998/887"⟩, ⟨384, "DU/1964/93"⟩, ⟨393, "DU/1991/350"⟩, ⟨398, "DU/2004/959"⟩, ⟨399, "DU/1996/561"⟩, ⟨400, "DU/1997/934"⟩, ⟨405, "DU/2000/306"⟩, ⟨421, "DU/2002/253"⟩, ⟨421, "DU/2002/1178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2003/1151"⟩, ⟨6, "DU/2002/448"⟩, ⟨6, "DU/2003/1151"⟩, ⟨6, "DU/1997/933"⟩, ⟨102, "DU/1998/94"⟩, ⟨285, "DU/2000/1071"⟩, ⟨393, "DU/2000/176"⟩, ⟨398, "DU/2004/177"⟩, ⟨399, "DU/2002/1397"⟩, ⟨421, "DU/2001/623"⟩, ⟨421, "DU/1997/932"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1207
