import PlLaw.Ext

/-! DU/1999/804: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_804
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/16" => .uchylony
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/165" => .uchylony
  | "DU/1996/44" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/31" => .obowiazujacy
  | "DU/1997/495" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/944" => .uchylony
  | "DU/1997/950" => .uchylony
  | "DU/1998/1114" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/500" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1998/204"⟩, ⟨12, "DU/1998/668"⟩, ⟨12, "DU/1998/1118"⟩, ⟨12, "DU/1999/360"⟩, ⟨12, "DU/1991/75"⟩, ⟨22, "DU/1992/174"⟩, ⟨22, "DU/1992/254"⟩, ⟨22, "DU/1996/56"⟩, ⟨22, "DU/1996/496"⟩, ⟨22, "DU/1997/31"⟩, ⟨22, "DU/1997/554"⟩, ⟨22, "DU/1997/770"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/1997/950"⟩, ⟨22, "DU/1992/16"⟩, ⟨22, "DU/1994/165"⟩, ⟨22, "DU/1996/44"⟩, ⟨22, "DU/1997/153"⟩, ⟨22, "DU/1997/495"⟩, ⟨22, "DU/1997/944"⟩, ⟨22, "DU/1998/1114"⟩, ⟨22, "DU/1999/500"⟩, ⟨22, "DU/1967/220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_804
