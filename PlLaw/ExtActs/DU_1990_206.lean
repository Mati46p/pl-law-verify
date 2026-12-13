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
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1983/135" => .uchylony
  | "DU/1983/139" => .uchylony
  | "DU/1983/144" => .uchylony
  | "DU/1983/145" => .uchylony
  | "DU/1983/146" => .uchylony
  | "DU/1983/210" => .uchylony
  | "DU/1983/32" => .uchylony
  | "DU/1983/33" => .obowiazujacy
  | "DU/1983/68" => .uchylony
  | "DU/1983/99" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/270" => .uchylony
  | "DU/1985/181" => .uchylony
  | "DU/1985/85" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1989/137" => .uchylony
  | "DU/1989/156" => .uchylony
  | "DU/1989/169" => .obowiazujacy
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/208" => .uchylony
  | "DU/1989/24" => .uchylony
  | "DU/1989/250" => .uchylony
  | "DU/1989/291" => .uchylony
  | "DU/1989/309" => .uchylony
  | "DU/1989/362" => .uchylony
  | "DU/1989/441" => .uchylony
  | "DU/1990/17" => .uchylony
  | "DU/1990/197" => .obowiazujacy
  | "DU/1990/52" => .uchylony
  | "DU/1990/58" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1984/268"⟩, ⟨0, "DU/1989/190"⟩, ⟨46, "DU/1989/190"⟩, ⟨51, "DU/1974/117"⟩, ⟨62, "DU/1989/192"⟩, ⟨66, "DU/1989/169"⟩, ⟨66, "DU/1989/190"⟩, ⟨73, "DU/1989/190"⟩, ⟨94, "DU/1989/192"⟩, ⟨110, "DU/1985/85"⟩, ⟨130, "DU/1985/85"⟩, ⟨130, "DU/1989/190"⟩, ⟨145, "DU/1985/85"⟩, ⟨145, "DU/1989/190"⟩, ⟨155, "DU/1982/124"⟩, ⟨155, "DU/1982/187"⟩, ⟨155, "DU/1983/33"⟩, ⟨161, "DU/1982/19"⟩, ⟨161, "DU/1982/187"⟩, ⟨161, "DU/1982/214"⟩, ⟨161, "DU/1983/33"⟩, ⟨161, "DU/1988/132"⟩, ⟨161, "DU/1989/192"⟩, ⟨161, "DU/1990/197"⟩, ⟨193, "DU/1985/85"⟩, ⟨193, "DU/1989/190"⟩, ⟨201, "DU/1985/85"⟩, ⟨201, "DU/1989/190"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1982/267"⟩, ⟨0, "DU/1986/1"⟩, ⟨0, "DU/1990/58"⟩, ⟨46, "DU/1983/145"⟩, ⟨46, "DU/1986/202"⟩, ⟨46, "DU/1973/225"⟩, ⟨51, "DU/1983/68"⟩, ⟨62, "DU/1983/144"⟩, ⟨62, "DU/1975/105"⟩, ⟨66, "DU/1983/146"⟩, ⟨66, "DU/1975/232"⟩, ⟨73, "DU/1983/135"⟩, ⟨85, "DU/1989/250"⟩, ⟨85, "DU/1976/235"⟩, ⟨94, "DU/1983/32"⟩, ⟨110, "DU/1983/99"⟩, ⟨126, "DU/1989/156"⟩, ⟨130, "DU/1983/139"⟩, ⟨130, "DU/1984/270"⟩, ⟨130, "DU/1972/341"⟩, ⟨144, "DU/1989/309"⟩, ⟨144, "DU/1976/121"⟩, ⟨145, "DU/1983/210"⟩, ⟨145, "DU/1985/181"⟩, ⟨145, "DU/1959/70"⟩, ⟨155, "DU/1986/202"⟩, ⟨158, "DU/1989/137"⟩, ⟨158, "DU/1989/441"⟩, ⟨158, "DU/1986/202"⟩, ⟨161, "DU/1989/24"⟩, ⟨163, "DU/1977/43"⟩, ⟨163, "DU/1982/267"⟩, ⟨184, "DU/1989/208"⟩, ⟨184, "DU/1989/291"⟩, ⟨184, "DU/1990/17"⟩, ⟨184, "DU/1989/362"⟩, ⟨186, "DU/1990/52"⟩, ⟨193, "DU/1983/139"⟩, ⟨193, "DU/1984/270"⟩, ⟨193, "DU/1972/341"⟩, ⟨197, "DU/1990/52"⟩, ⟨198, "DU/1989/208"⟩, ⟨198, "DU/1989/291"⟩, ⟨198, "DU/1990/17"⟩, ⟨198, "DU/1989/362"⟩, ⟨201, "DU/1983/210"⟩, ⟨201, "DU/1985/181"⟩, ⟨201, "DU/1959/70"⟩, ⟨203, "DU/1990/52"⟩, ⟨204, "DU/1989/208"⟩, ⟨204, "DU/1989/291"⟩, ⟨204, "DU/1990/17"⟩, ⟨204, "DU/1989/362"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_206
