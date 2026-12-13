import PlLaw.Ext

/-! DU/2000/1158: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1158
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/194" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/148" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1997/183" => .obowiazujacy
  | "DU/1997/272" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/933" => .uchylony
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1997/945" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/669" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1127" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2000/700" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2000/958"⟩, ⟨63, "DU/1974/141"⟩, ⟨75, "DU/2000/306"⟩, ⟨86, "DU/1989/92"⟩, ⟨86, "DU/1997/769"⟩, ⟨87, "DU/1989/194"⟩, ⟨87, "DU/1997/769"⟩, ⟨88, "DU/1989/195"⟩, ⟨88, "DU/1992/368"⟩, ⟨88, "DU/1996/189"⟩, ⟨88, "DU/1997/769"⟩, ⟨88, "DU/1997/934"⟩, ⟨88, "DU/2000/983"⟩, ⟨89, "DU/1991/235"⟩, ⟨89, "DU/1996/148"⟩, ⟨89, "DU/1997/769"⟩, ⟨89, "DU/2000/700"⟩, ⟨89, "DU/2000/1127"⟩, ⟨99, "DU/1999/360"⟩, ⟨99, "DU/1999/778"⟩, ⟨99, "DU/1999/1255"⟩, ⟨99, "DU/2000/69"⟩, ⟨99, "DU/2000/136"⟩, ⟨99, "DU/2000/1041"⟩, ⟨100, "DU/2000/1041"⟩, ⟨118, "DU/1994/591"⟩, ⟨118, "DU/1997/183"⟩, ⟨118, "DU/1997/272"⟩, ⟨118, "DU/1997/554"⟩, ⟨118, "DU/1997/939"⟩, ⟨118, "DU/1998/382"⟩, ⟨118, "DU/1998/668"⟩, ⟨118, "DU/1998/669"⟩, ⟨118, "DU/1999/75"⟩, ⟨118, "DU/1999/931"⟩, ⟨118, "DU/2000/703"⟩, ⟨118, "DU/2000/1037"⟩, ⟨133, "DU/1974/141"⟩, ⟨136, "DU/1964/93"⟩, ⟨144, "DU/2000/136"⟩, ⟨144, "DU/2000/718"⟩, ⟨144, "DU/2000/816"⟩, ⟨144, "DU/1997/943"⟩, ⟨145, "DU/2000/1041"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1999/1178"⟩, ⟨99, "DU/1998/1014"⟩, ⟨99, "DU/1999/485"⟩, ⟨99, "DU/2000/550"⟩, ⟨100, "DU/2000/550"⟩, ⟨118, "DU/1997/754"⟩, ⟨118, "DU/1997/933"⟩, ⟨118, "DU/1997/945"⟩, ⟨118, "DU/1998/1014"⟩, ⟨144, "DU/1999/928"⟩, ⟨144, "DU/2000/489"⟩, ⟨144, "DU/2000/550"⟩, ⟨144, "DU/2000/852"⟩, ⟨145, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1158
