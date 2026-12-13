import PlLaw.Ext

/-! DU/1995/433: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_433
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1976/121" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1989/23" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1991/127" => .uchylony
  | "DU/1991/446" => .uchylony
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/19" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/212" => .obowiazujacy
  | "DU/1993/482" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1993/629" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/118" => .uchylony
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/36" => .obowiazujacy
  | "DU/1994/368" => .uchylony
  | "DU/1994/384" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/509" => .uchylony
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/601" => .uchylony
  | "DU/1994/602" => .uchylony
  | "DU/1994/627" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/25" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨105, "DU/1964/93"⟩, ⟨223, "DU/1964/296"⟩, ⟨468, "DU/1991/464"⟩, ⟨468, "DU/1993/212"⟩, ⟨468, "DU/1994/388"⟩, ⟨469, "DU/1989/443"⟩, ⟨469, "DU/1992/86"⟩, ⟨470, "DU/1993/646"⟩, ⟨470, "DU/1994/163"⟩, ⟨470, "DU/1994/406"⟩, ⟨470, "DU/1994/419"⟩, ⟨470, "DU/1994/547"⟩, ⟨470, "DU/1994/627"⟩, ⟨470, "DU/1995/25"⟩, ⟨470, "DU/1992/86"⟩, ⟨473, "DU/1994/36"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨468, "DU/1991/127"⟩, ⟨468, "DU/1991/446"⟩, ⟨468, "DU/1993/629"⟩, ⟨468, "DU/1994/96"⟩, ⟨468, "DU/1994/118"⟩, ⟨468, "DU/1994/384"⟩, ⟨468, "DU/1994/415"⟩, ⟨468, "DU/1994/601"⟩, ⟨468, "DU/1985/99"⟩, ⟨469, "DU/1989/23"⟩, ⟨469, "DU/1993/50"⟩, ⟨470, "DU/1993/482"⟩, ⟨470, "DU/1994/2"⟩, ⟨470, "DU/1994/368"⟩, ⟨470, "DU/1994/602"⟩, ⟨471, "DU/1994/509"⟩, ⟨473, "DU/1992/19"⟩, ⟨473, "DU/1976/121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_433
