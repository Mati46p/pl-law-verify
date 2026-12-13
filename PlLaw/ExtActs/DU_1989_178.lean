import PlLaw.Ext

/-! DU/1989/178: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_178
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1955/314" => .uchylony
  | "DU/1955/315" => .uchylony
  | "DU/1956/43" => .uchylony
  | "DU/1957/42" => .uchylony
  | "DU/1959/447" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1970/35" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1973/89" => .uchylony
  | "DU/1974/142" => .obowiazujacy
  | "DU/1974/282" => .uchylony
  | "DU/1974/319" => .uchylony
  | "DU/1974/84" => .uchylony
  | "DU/1979/97" => .uchylony
  | "DU/1980/18" => .obowiazujacy
  | "DU/1980/82" => .uchylony
  | "DU/1981/101" => .obowiazujacy
  | "DU/1981/154" => .uchylony
  | "DU/1981/23" => .uchylony
  | "DU/1981/99" => .uchylony
  | "DU/1982/18" => .uchylony
  | "DU/1982/214" => .obowiazujacy
  | "DU/1982/271" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1983/185" => .uchylony
  | "DU/1983/204" => .uchylony
  | "DU/1983/297" => .uchylony
  | "DU/1983/78" => .uchylony
  | "DU/1984/185" => .uchylony
  | "DU/1984/24" => .obowiazujacy
  | "DU/1984/283" => .uchylony
  | "DU/1985/100" => .obowiazujacy
  | "DU/1985/262" => .uchylony
  | "DU/1985/276" => .uchylony
  | "DU/1985/296" => .uchylony
  | "DU/1985/98" => .uchylony
  | "DU/1986/202" => .uchylony
  | "DU/1987/123" => .obowiazujacy
  | "DU/1987/165" => .uchylony
  | "DU/1987/181" => .obowiazujacy
  | "DU/1987/209" => .uchylony
  | "DU/1988/131" => .uchylony
  | "DU/1988/132" => .obowiazujacy
  | "DU/1988/183" => .uchylony
  | "DU/1988/325" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/108" => .uchylony
  | "DU/1989/24" => .uchylony
  | "DU/1989/32" => .uchylony
  | "DU/1989/57" => .uchylony
  | "DU/1989/99" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1980/18"⟩, ⟨3, "DU/1985/100"⟩, ⟨22, "DU/1974/142"⟩, ⟨22, "DU/1989/104"⟩, ⟨66, "DU/1981/101"⟩, ⟨66, "DU/1982/214"⟩, ⟨66, "DU/1987/123"⟩, ⟨72, "DU/1984/24"⟩, ⟨92, "DU/1982/214"⟩, ⟨92, "DU/1984/187"⟩, ⟨92, "DU/1988/132"⟩, ⟨100, "DU/1983/173"⟩, ⟨131, "DU/1987/181"⟩, ⟨136, "DU/1987/123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1955/315"⟩, ⟨0, "DU/1959/447"⟩, ⟨3, "DU/1955/314"⟩, ⟨3, "DU/1956/43"⟩, ⟨3, "DU/1957/42"⟩, ⟨6, "DU/1970/35"⟩, ⟨6, "DU/1973/89"⟩, ⟨6, "DU/1974/319"⟩, ⟨22, "DU/1970/134"⟩, ⟨22, "DU/1972/341"⟩, ⟨22, "DU/1974/282"⟩, ⟨22, "DU/1979/97"⟩, ⟨22, "DU/1983/78"⟩, ⟨27, "DU/1987/165"⟩, ⟨27, "DU/1989/57"⟩, ⟨27, "DU/1989/108"⟩, ⟨27, "DU/1974/84"⟩, ⟨30, "DU/1980/82"⟩, ⟨47, "DU/1985/276"⟩, ⟨47, "DU/1981/23"⟩, ⟨66, "DU/1985/98"⟩, ⟨66, "DU/1985/262"⟩, ⟨72, "DU/1981/99"⟩, ⟨72, "DU/1983/204"⟩, ⟨72, "DU/1987/209"⟩, ⟨82, "DU/1981/154"⟩, ⟨82, "DU/1982/18"⟩, ⟨92, "DU/1989/24"⟩, ⟨97, "DU/1982/271"⟩, ⟨109, "DU/1988/183"⟩, ⟨109, "DU/1983/185"⟩, ⟨120, "DU/1983/297"⟩, ⟨130, "DU/1989/99"⟩, ⟨130, "DU/1984/185"⟩, ⟨131, "DU/1984/283"⟩, ⟨131, "DU/1985/296"⟩, ⟨131, "DU/1986/202"⟩, ⟨131, "DU/1988/131"⟩, ⟨131, "DU/1988/325"⟩, ⟨131, "DU/1989/32"⟩, ⟨136, "DU/1985/98"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_178
