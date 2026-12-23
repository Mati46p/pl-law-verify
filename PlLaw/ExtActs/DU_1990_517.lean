import PlLaw.Ext

/-! DU/1990/517: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_517
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1978/60" => .uchylony
  | "DU/1979/46" => .uchylony
  | "DU/1982/111" => .uchylony
  | "DU/1984/181" => .uchylony
  | "DU/1984/269" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1987/127" => .uchylony
  | "DU/1987/166" => .uchylony
  | "DU/1987/182" => .uchylony
  | "DU/1988/167" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/134" => .uchylony
  | "DU/1989/159" => .uchylony
  | "DU/1989/170" => .uchylony
  | "DU/1989/31" => .uchylony
  | "DU/1989/32" => .uchylony
  | "DU/1989/54" => .uchylony
  | "DU/1990/257" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨80, "DU/1990/257"⟩, ⟨89, "DU/1989/10"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨65, "DU/1982/111"⟩, ⟨69, "DU/1984/181"⟩, ⟨72, "DU/1985/15"⟩, ⟨73, "DU/1985/99"⟩, ⟨74, "DU/1985/137"⟩, ⟨77, "DU/1985/138"⟩, ⟨81, "DU/1987/127"⟩, ⟨86, "DU/1987/166"⟩, ⟨91, "DU/1978/60"⟩, ⟨92, "DU/1979/46"⟩, ⟨93, "DU/1984/269"⟩, ⟨94, "DU/1987/182"⟩, ⟨95, "DU/1988/167"⟩, ⟨96, "DU/1989/31"⟩, ⟨97, "DU/1989/32"⟩, ⟨98, "DU/1989/54"⟩, ⟨99, "DU/1989/134"⟩, ⟨100, "DU/1989/159"⟩, ⟨101, "DU/1989/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_517
