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
  | "DU/1985/262" => .uchylony
  | "DU/1985/66" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1987/127" => .uchylony
  | "DU/1987/166" => .uchylony
  | "DU/1987/179" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1987/182" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/167" => .uchylony
  | "DU/1988/168" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/10" => .obowiazujacy
  | "DU/1989/134" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/159" => .uchylony
  | "DU/1989/170" => .uchylony
  | "DU/1989/192" => .obowiazujacy
  | "DU/1989/24" => .uchylony
  | "DU/1989/31" => .uchylony
  | "DU/1989/32" => .uchylony
  | "DU/1989/33" => .uchylony
  | "DU/1989/389" => .uchylony
  | "DU/1989/54" => .uchylony
  | "DU/1989/74" => .uchylony
  | "DU/1990/121" => .obowiazujacy
  | "DU/1990/138" => .uchylony
  | "DU/1990/152" => .uchylony
  | "DU/1990/257" => .obowiazujacy
  | "DU/1990/306" => .obowiazujacy
  | "DU/1990/34" => .uchylony
  | "DU/1990/464" => .uchylony
  | "DU/1990/88" => .uchylony
  | "DU/1990/90" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨65, "DU/1988/132"⟩, ⟨69, "DU/1988/132"⟩, ⟨69, "DU/1989/192"⟩, ⟨72, "DU/1987/180"⟩, ⟨72, "DU/1989/192"⟩, ⟨73, "DU/1989/154"⟩, ⟨74, "DU/1990/306"⟩, ⟨77, "DU/1990/121"⟩, ⟨80, "DU/1990/257"⟩, ⟨81, "DU/1989/192"⟩, ⟨89, "DU/1989/10"⟩, ⟨92, "DU/1988/132"⟩, ⟨93, "DU/1988/132"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨65, "DU/1982/111"⟩, ⟨65, "DU/1989/33"⟩, ⟨69, "DU/1984/181"⟩, ⟨69, "DU/1988/324"⟩, ⟨69, "DU/1989/33"⟩, ⟨72, "DU/1985/15"⟩, ⟨72, "DU/1985/66"⟩, ⟨73, "DU/1989/74"⟩, ⟨73, "DU/1990/90"⟩, ⟨73, "DU/1990/464"⟩, ⟨73, "DU/1985/99"⟩, ⟨74, "DU/1990/138"⟩, ⟨74, "DU/1985/137"⟩, ⟨77, "DU/1985/138"⟩, ⟨77, "DU/1989/24"⟩, ⟨81, "DU/1987/127"⟩, ⟨81, "DU/1989/33"⟩, ⟨86, "DU/1987/166"⟩, ⟨86, "DU/1989/33"⟩, ⟨89, "DU/1990/152"⟩, ⟨91, "DU/1978/60"⟩, ⟨91, "DU/1985/262"⟩, ⟨91, "DU/1987/179"⟩, ⟨92, "DU/1979/46"⟩, ⟨93, "DU/1984/269"⟩, ⟨94, "DU/1987/182"⟩, ⟨94, "DU/1988/168"⟩, ⟨95, "DU/1988/167"⟩, ⟨96, "DU/1989/31"⟩, ⟨96, "DU/1989/389"⟩, ⟨97, "DU/1989/32"⟩, ⟨97, "DU/1989/159"⟩, ⟨98, "DU/1989/54"⟩, ⟨98, "DU/1990/34"⟩, ⟨99, "DU/1989/134"⟩, ⟨99, "DU/1989/389"⟩, ⟨100, "DU/1989/159"⟩, ⟨100, "DU/1990/88"⟩, ⟨101, "DU/1989/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_517
