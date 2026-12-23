import PlLaw.Ext

/-! DU/1990/206: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_206
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/70" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1973/225" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1975/105" => .uchylony
  | "DU/1975/232" => .uchylony
  | "DU/1976/121" => .uchylony
  | "DU/1976/235" => .uchylony
  | "DU/1977/43" => .uchylony
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1983/32" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1989/156" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨62, "DU/1974/117"⟩, ⟨166, "DU/1982/124"⟩, ⟨168, "DU/1982/19"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/267"⟩, ⟨57, "DU/1973/225"⟩, ⟨73, "DU/1975/105"⟩, ⟨77, "DU/1975/232"⟩, ⟨96, "DU/1976/235"⟩, ⟨105, "DU/1983/32"⟩, ⟨121, "DU/1983/99"⟩, ⟨137, "DU/1989/156"⟩, ⟨141, "DU/1972/341"⟩, ⟨155, "DU/1976/121"⟩, ⟨156, "DU/1959/70"⟩, ⟨167, "DU/1986/202"⟩, ⟨170, "DU/1977/43"⟩, ⟨207, "DU/1972/341"⟩, ⟨215, "DU/1959/70"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_206
