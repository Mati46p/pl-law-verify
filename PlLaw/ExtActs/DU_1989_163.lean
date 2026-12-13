import PlLaw.Ext

/-! DU/1989/163: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_163
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1946/298" => .uchylony
  | "DU/1946/382" => .uchylony
  | "DU/1948/160" => .uchylony
  | "DU/1951/341" => .uchylony
  | "DU/1955/32" => .uchylony
  | "DU/1956/115" => .uchylony
  | "DU/1956/51" => .uchylony
  | "DU/1959/168" => .uchylony
  | "DU/1962/48" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1974/229" => .uchylony
  | "DU/1974/230" => .uchylony
  | "DU/1977/162" => .uchylony
  | "DU/1978/12" => .uchylony
  | "DU/1980/6" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1983/200" => .uchylony
  | "DU/1983/201" => .uchylony
  | "DU/1984/186" => .uchylony
  | "DU/1985/262" => .uchylony
  | "DU/1985/99" => .uchylony
  | "DU/1987/173" => .uchylony
  | "DU/1987/180" => .obowiazujacy
  | "DU/1988/170" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1989/139" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/55" => .obowiazujacy
  | "DU/1989/74" => .uchylony
  | "DU/1989/92" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨34, "DU/1989/154"⟩, ⟨266, "DU/1989/92"⟩, ⟨275, "DU/1987/180"⟩, ⟨280, "DU/1982/214"⟩, ⟨281, "DU/1982/80"⟩, ⟨281, "DU/1989/55"⟩, ⟨288, "DU/1987/180"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨34, "DU/1989/74"⟩, ⟨34, "DU/1985/99"⟩, ⟨270, "DU/1955/32"⟩, ⟨274, "DU/1951/341"⟩, ⟨275, "DU/1978/12"⟩, ⟨275, "DU/1984/186"⟩, ⟨275, "DU/1988/324"⟩, ⟨276, "DU/1956/51"⟩, ⟨276, "DU/1959/168"⟩, ⟨276, "DU/1969/95"⟩, ⟨276, "DU/1977/162"⟩, ⟨277, "DU/1962/48"⟩, ⟨278, "DU/1974/229"⟩, ⟨279, "DU/1974/230"⟩, ⟨279, "DU/1980/6"⟩, ⟨279, "DU/1983/201"⟩, ⟨279, "DU/1989/139"⟩, ⟨282, "DU/1985/262"⟩, ⟨283, "DU/1987/173"⟩, ⟨285, "DU/1946/298"⟩, ⟨285, "DU/1946/382"⟩, ⟨286, "DU/1948/160"⟩, ⟨287, "DU/1955/32"⟩, ⟨288, "DU/1956/115"⟩, ⟨288, "DU/1983/200"⟩, ⟨288, "DU/1988/170"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_163
