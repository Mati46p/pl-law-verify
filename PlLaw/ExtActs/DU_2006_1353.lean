import PlLaw.Ext

/-! DU/2006/1353: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1353
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/318" => .obowiazujacy
  | "DU/1984/320" => .obowiazujacy
  | "DU/1989/10" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/27" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/792" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1984/318"⟩, ⟨3, "DU/1984/319"⟩, ⟨3, "DU/1984/320"⟩, ⟨3, "DU/1984/321"⟩, ⟨3, "DU/1986/177"⟩, ⟨51, "DU/1998/887"⟩, ⟨52, "DU/1998/930"⟩, ⟨52, "DU/1991/350"⟩, ⟨62, "DU/2004/2135"⟩, ⟨62, "DU/1998/930"⟩, ⟨101, "DU/1989/10"⟩, ⟨102, "DU/1991/350"⟩, ⟨107, "DU/1992/86"⟩, ⟨111, "DU/1995/792"⟩, ⟨112, "DU/1998/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2004/1807"⟩, ⟨52, "DU/2000/176"⟩, ⟨101, "DU/1992/27"⟩, ⟨102, "DU/2000/176"⟩, ⟨107, "DU/2000/654"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1353
