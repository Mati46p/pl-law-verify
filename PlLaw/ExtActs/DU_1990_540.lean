import PlLaw.Ext

/-! DU/1990/540: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_540
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/70" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1973/225" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1975/105" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1982/267" => .uchylony
  | "DU/1983/32" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1990/206" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1974/117"⟩, ⟨16, "DU/1990/206"⟩, ⟨76, "DU/1990/206"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1982/267"⟩, ⟨2, "DU/1973/225"⟩, ⟨3, "DU/1975/232"⟩, ⟨5, "DU/1976/235"⟩, ⟨6, "DU/1983/32"⟩, ⟨7, "DU/1983/99"⟩, ⟨8, "DU/1989/156"⟩, ⟨10, "DU/1975/105"⟩, ⟨11, "DU/1972/341"⟩, ⟨12, "DU/1959/70"⟩, ⟨62, "DU/1972/341"⟩, ⟨69, "DU/1959/70"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_540
