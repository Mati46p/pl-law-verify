import PlLaw.Ext

/-! DU/1995/25: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_25
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/111" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/472" => .uchylony
  | "DU/1992/85" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/416" => .uchylony
  | "DU/1993/482" => .uchylony
  | "DU/1993/486" => .uchylony
  | "DU/1993/50" => .uchylony
  | "DU/1993/646" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/368" => .uchylony
  | "DU/1994/406" => .obowiazujacy
  | "DU/1994/419" => .obowiazujacy
  | "DU/1994/547" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/602" => .uchylony
  | "DU/1994/626" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/646"⟩, ⟨0, "DU/1994/163"⟩, ⟨0, "DU/1994/419"⟩, ⟨0, "DU/1994/547"⟩, ⟨0, "DU/1994/626"⟩, ⟨0, "DU/1991/350"⟩, ⟨103, "DU/1993/646"⟩, ⟨103, "DU/1994/163"⟩, ⟨103, "DU/1994/406"⟩, ⟨103, "DU/1994/419"⟩, ⟨103, "DU/1994/547"⟩, ⟨103, "DU/1994/627"⟩, ⟨103, "DU/1992/86"⟩, ⟨144, "DU/1993/646"⟩, ⟨145, "DU/1994/419"⟩, ⟨148, "DU/1991/350"⟩, ⟨148, "DU/1992/85"⟩, ⟨148, "DU/1993/127"⟩, ⟨153, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1993/416"⟩, ⟨0, "DU/1994/602"⟩, ⟨103, "DU/1993/482"⟩, ⟨103, "DU/1994/2"⟩, ⟨103, "DU/1994/368"⟩, ⟨103, "DU/1994/602"⟩, ⟨144, "DU/1993/486"⟩, ⟨144, "DU/1980/111"⟩, ⟨148, "DU/1991/201"⟩, ⟨148, "DU/1991/472"⟩, ⟨148, "DU/1993/50"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_25
