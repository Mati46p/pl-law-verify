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
  | "DU/1983/135" => .uchylony
  | "DU/1983/139" => .uchylony
  | "DU/1983/144" => .uchylony
  | "DU/1983/145" => .uchylony
  | "DU/1983/146" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1983/32" => .uchylony
  | "DU/1983/68" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/270" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1989/169" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/250" => .uchylony
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1984/268"⟩, ⟨1, "DU/1989/190"⟩, ⟨1, "DU/1990/206"⟩, ⟨1, "DU/1990/390"⟩, ⟨2, "DU/1989/190"⟩, ⟨2, "DU/1990/206"⟩, ⟨3, "DU/1989/169"⟩, ⟨3, "DU/1989/190"⟩, ⟨3, "DU/1990/206"⟩, ⟨4, "DU/1989/190"⟩, ⟨4, "DU/1990/206"⟩, ⟨5, "DU/1990/206"⟩, ⟨6, "DU/1989/192"⟩, ⟨6, "DU/1990/206"⟩, ⟨7, "DU/1985/85"⟩, ⟨7, "DU/1990/206"⟩, ⟨8, "DU/1990/206"⟩, ⟨9, "DU/1990/198"⟩, ⟨9, "DU/1990/206"⟩, ⟨9, "DU/1974/117"⟩, ⟨10, "DU/1989/192"⟩, ⟨10, "DU/1990/206"⟩, ⟨11, "DU/1985/85"⟩, ⟨11, "DU/1989/190"⟩, ⟨11, "DU/1990/198"⟩, ⟨11, "DU/1990/206"⟩, ⟨12, "DU/1985/85"⟩, ⟨12, "DU/1989/190"⟩, ⟨12, "DU/1990/206"⟩, ⟨16, "DU/1990/206"⟩, ⟨16, "DU/1990/390"⟩, ⟨62, "DU/1985/85"⟩, ⟨62, "DU/1989/190"⟩, ⟨62, "DU/1990/198"⟩, ⟨62, "DU/1990/206"⟩, ⟨69, "DU/1985/85"⟩, ⟨69, "DU/1989/190"⟩, ⟨69, "DU/1990/206"⟩, ⟨76, "DU/1990/206"⟩, ⟨76, "DU/1990/390"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1982/267"⟩, ⟨1, "DU/1986/1"⟩, ⟨1, "DU/1990/58"⟩, ⟨1, "DU/1990/506"⟩, ⟨2, "DU/1983/145"⟩, ⟨2, "DU/1986/202"⟩, ⟨2, "DU/1973/225"⟩, ⟨3, "DU/1983/146"⟩, ⟨3, "DU/1975/232"⟩, ⟨4, "DU/1983/135"⟩, ⟨5, "DU/1989/250"⟩, ⟨5, "DU/1976/235"⟩, ⟨6, "DU/1983/32"⟩, ⟨7, "DU/1983/99"⟩, ⟨8, "DU/1989/156"⟩, ⟨9, "DU/1983/68"⟩, ⟨10, "DU/1983/144"⟩, ⟨10, "DU/1975/105"⟩, ⟨11, "DU/1983/139"⟩, ⟨11, "DU/1984/270"⟩, ⟨11, "DU/1972/341"⟩, ⟨12, "DU/1983/210"⟩, ⟨12, "DU/1985/181"⟩, ⟨12, "DU/1959/70"⟩, ⟨62, "DU/1983/139"⟩, ⟨62, "DU/1984/270"⟩, ⟨62, "DU/1972/341"⟩, ⟨69, "DU/1983/210"⟩, ⟨69, "DU/1985/181"⟩, ⟨69, "DU/1959/70"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_540
