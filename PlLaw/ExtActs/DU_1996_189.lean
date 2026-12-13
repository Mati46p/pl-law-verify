import PlLaw.Ext

/-! DU/1996/189: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_189
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/836" => .uchylony
  | "DU/1950/349" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/297" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/215" => .uchylony
  | "DU/1985/86" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1990/318" => .obowiazujacy
  | "DU/1990/320" => .uchylony
  | "DU/1991/161" => .uchylony
  | "DU/1991/512" => .uchylony
  | "DU/1991/93" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1994/362" => .uchylony
  | "DU/1995/288" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/110" => .obowiazujacy
  | "DU/1996/146" => .uchylony
  | "DU/1996/32" => .obowiazujacy
  | "DU/1996/43" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨140, "DU/1995/426"⟩, ⟨157, "DU/1964/296"⟩, ⟨165, "DU/1960/168"⟩, ⟨169, "DU/1964/297"⟩, ⟨169, "DU/1985/86"⟩, ⟨169, "DU/1990/318"⟩, ⟨170, "DU/1992/78"⟩, ⟨170, "DU/1993/127"⟩, ⟨170, "DU/1995/426"⟩, ⟨170, "DU/1966/151"⟩, ⟨179, "DU/1995/654"⟩, ⟨179, "DU/1996/32"⟩, ⟨179, "DU/1996/110"⟩, ⟨179, "DU/1982/210"⟩, ⟨180, "DU/1989/195"⟩, ⟨180, "DU/1992/368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨140, "DU/1991/512"⟩, ⟨140, "DU/1994/1"⟩, ⟨140, "DU/1996/43"⟩, ⟨156, "DU/1934/836"⟩, ⟨156, "DU/1950/349"⟩, ⟨156, "DU/1990/320"⟩, ⟨156, "DU/1996/43"⟩, ⟨170, "DU/1991/161"⟩, ⟨171, "DU/1967/110"⟩, ⟨171, "DU/1982/215"⟩, ⟨171, "DU/1991/93"⟩, ⟨171, "DU/1994/362"⟩, ⟨171, "DU/1996/146"⟩, ⟨179, "DU/1995/288"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_189
