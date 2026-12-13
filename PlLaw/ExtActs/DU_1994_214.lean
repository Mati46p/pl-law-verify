import PlLaw.Ext

/-! DU/1994/214: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1994_214
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/436" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1983/210" => .uchylony
  | "DU/1984/149" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1990/540" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/422" => .uchylony
  | "DU/1991/453" => .uchylony
  | "DU/1991/461" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨42, "DU/1960/168"⟩, ⟨163, "DU/1964/296"⟩, ⟨239, "DU/1989/192"⟩, ⟨239, "DU/1992/254"⟩, ⟨242, "DU/1990/179"⟩, ⟨242, "DU/1991/461"⟩, ⟨242, "DU/1992/254"⟩, ⟨245, "DU/1991/461"⟩, ⟨245, "DU/1992/254"⟩, ⟨248, "DU/1990/462"⟩, ⟨248, "DU/1992/254"⟩, ⟨248, "DU/1993/52"⟩, ⟨258, "DU/1991/400"⟩, ⟨258, "DU/1992/86"⟩, ⟨258, "DU/1992/254"⟩, ⟨281, "DU/1990/540"⟩, ⟨290, "DU/1985/85"⟩, ⟨290, "DU/1989/190"⟩, ⟨290, "DU/1990/206"⟩, ⟨290, "DU/1990/540"⟩, ⟨290, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨239, "DU/1984/149"⟩, ⟨239, "DU/1991/422"⟩, ⟨239, "DU/1991/453"⟩, ⟨239, "DU/1959/436"⟩, ⟨242, "DU/1991/422"⟩, ⟨245, "DU/1990/180"⟩, ⟨245, "DU/1991/422"⟩, ⟨248, "DU/1991/422"⟩, ⟨290, "DU/1983/210"⟩, ⟨290, "DU/1985/181"⟩, ⟨290, "DU/1959/70"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1994_214
