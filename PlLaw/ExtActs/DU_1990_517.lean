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
  | "DU/1985/138" => .uchylony
  | "DU/1985/15" => .uchylony
  | "DU/1987/127" => .uchylony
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
def okRefs : List ExtRef := [⟨82, "DU/1990/257"⟩, ⟨91, "DU/1989/10"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨65, "DU/1982/111"⟩, ⟨69, "DU/1984/181"⟩, ⟨72, "DU/1985/15"⟩, ⟨78, "DU/1985/138"⟩, ⟨83, "DU/1987/127"⟩, ⟨93, "DU/1978/60"⟩, ⟨94, "DU/1979/46"⟩, ⟨95, "DU/1984/269"⟩, ⟨97, "DU/1988/167"⟩, ⟨98, "DU/1989/31"⟩, ⟨99, "DU/1989/32"⟩, ⟨100, "DU/1989/54"⟩, ⟨101, "DU/1989/134"⟩, ⟨102, "DU/1989/159"⟩, ⟨103, "DU/1989/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_517
