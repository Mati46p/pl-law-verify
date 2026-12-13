import PlLaw.Ext

/-! DU/1991/350: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1991_350
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/41" => .uchylony
  | "DU/1956/201" => .uchylony
  | "DU/1959/69" => .uchylony
  | "DU/1963/309" => .uchylony
  | "DU/1972/339" => .uchylony
  | "DU/1982/267" => .uchylony
  | "DU/1982/55" => .uchylony
  | "DU/1983/188" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1986/1" => .uchylony
  | "DU/1986/192" => .uchylony
  | "DU/1986/225" => .uchylony
  | "DU/1987/77" => .uchylony
  | "DU/1988/1" => .uchylony
  | "DU/1988/254" => .uchylony
  | "DU/1989/12" => .uchylony
  | "DU/1989/147" => .uchylony
  | "DU/1989/190" => .obowiazujacy
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/43" => .uchylony
  | "DU/1989/443" => .obowiazujacy
  | "DU/1989/45" => .uchylony
  | "DU/1989/53" => .uchylony
  | "DU/1990/126" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/206" => .obowiazujacy
  | "DU/1990/343" => .uchylony
  | "DU/1990/390" => .obowiazujacy
  | "DU/1990/506" => .uchylony
  | "DU/1990/58" => .uchylony
  | "DU/1991/155" => .uchylony
  | "DU/1991/201" => .uchylony
  | "DU/1991/216" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/253" => .uchylony
  | "DU/1991/30" => .uchylony
  | "DU/1991/345" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨348, "DU/1989/443"⟩, ⟨349, "DU/1989/192"⟩, ⟨349, "DU/1989/443"⟩, ⟨349, "DU/1990/126"⟩, ⟨352, "DU/1984/268"⟩, ⟨352, "DU/1989/190"⟩, ⟨352, "DU/1990/206"⟩, ⟨352, "DU/1990/390"⟩, ⟨352, "DU/1991/24"⟩, ⟨380, "DU/1989/192"⟩, ⟨380, "DU/1989/443"⟩, ⟨380, "DU/1990/126"⟩, ⟨381, "DU/1984/268"⟩, ⟨381, "DU/1989/192"⟩, ⟨383, "DU/1984/268"⟩, ⟨383, "DU/1989/192"⟩, ⟨383, "DU/1989/443"⟩, ⟨383, "DU/1990/198"⟩, ⟨383, "DU/1991/24"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨348, "DU/1989/147"⟩, ⟨348, "DU/1991/30"⟩, ⟨348, "DU/1991/155"⟩, ⟨348, "DU/1991/253"⟩, ⟨348, "DU/1972/339"⟩, ⟨349, "DU/1987/77"⟩, ⟨349, "DU/1989/12"⟩, ⟨349, "DU/1991/30"⟩, ⟨349, "DU/1982/55"⟩, ⟨352, "DU/1982/267"⟩, ⟨352, "DU/1986/1"⟩, ⟨352, "DU/1990/58"⟩, ⟨352, "DU/1990/506"⟩, ⟨355, "DU/1990/343"⟩, ⟨355, "DU/1986/192"⟩, ⟨356, "DU/1991/216"⟩, ⟨356, "DU/1989/12"⟩, ⟨357, "DU/1991/201"⟩, ⟨379, "DU/1949/41"⟩, ⟨379, "DU/1956/201"⟩, ⟨379, "DU/1959/69"⟩, ⟨379, "DU/1963/309"⟩, ⟨380, "DU/1987/77"⟩, ⟨380, "DU/1989/12"⟩, ⟨380, "DU/1991/30"⟩, ⟨380, "DU/1982/55"⟩, ⟨381, "DU/1983/188"⟩, ⟨381, "DU/1988/254"⟩, ⟨381, "DU/1991/345"⟩, ⟨382, "DU/1989/147"⟩, ⟨382, "DU/1989/43"⟩, ⟨382, "DU/1991/30"⟩, ⟨382, "DU/1991/155"⟩, ⟨382, "DU/1991/253"⟩, ⟨382, "DU/1972/339"⟩, ⟨383, "DU/1986/225"⟩, ⟨383, "DU/1988/1"⟩, ⟨383, "DU/1989/45"⟩, ⟨383, "DU/1989/53"⟩, ⟨384, "DU/1991/253"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1991_350
