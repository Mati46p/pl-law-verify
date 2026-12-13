import PlLaw.Ext

/-! DU/1971/115: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1971_115
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/417" => .uchylony
  | "DU/1932/572" => .uchylony
  | "DU/1933/162" => .uchylony
  | "DU/1933/454" => .uchylony
  | "DU/1934/850" => .uchylony
  | "DU/1935/455" => .uchylony
  | "DU/1937/224" => .uchylony
  | "DU/1951/454" => .uchylony
  | "DU/1952/301" => .uchylony
  | "DU/1955/151" => .uchylony
  | "DU/1956/31" => .uchylony
  | "DU/1956/52" => .uchylony
  | "DU/1957/171" => .uchylony
  | "DU/1958/136" => .uchylony
  | "DU/1958/152" => .uchylony
  | "DU/1958/224" => .uchylony
  | "DU/1959/167" => .uchylony
  | "DU/1959/434" => .uchylony
  | "DU/1959/59" => .uchylony
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/120" => .uchylony
  | "DU/1960/166" => .uchylony
  | "DU/1960/311" => .uchylony
  | "DU/1960/72" => .uchylony
  | "DU/1961/113" => .uchylony
  | "DU/1961/160" => .uchylony
  | "DU/1961/164" => .uchylony
  | "DU/1961/295" => .uchylony
  | "DU/1961/38" => .uchylony
  | "DU/1961/43" => .uchylony
  | "DU/1961/46" => .uchylony
  | "DU/1961/48" => .uchylony
  | "DU/1962/153" => .uchylony
  | "DU/1962/158" => .uchylony
  | "DU/1962/227" => .uchylony
  | "DU/1962/89" => .uchylony
  | "DU/1962/90" => .uchylony
  | "DU/1963/237" => .uchylony
  | "DU/1963/279" => .uchylony
  | "DU/1966/147" => .uchylony
  | "DU/1966/149" => .uchylony
  | "DU/1966/233" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1968/47" => .uchylony
  | "DU/1970/245" => .uchylony
  | "DU/1970/76" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1971/114"⟩, ⟨3, "DU/1971/114"⟩, ⟨17, "DU/1971/114"⟩, ⟨40, "DU/1971/114"⟩, ⟨63, "DU/1971/114"⟩, ⟨66, "DU/1959/62"⟩, ⟨73, "DU/1971/114"⟩, ⟨75, "DU/1971/114"⟩, ⟨76, "DU/1971/114"⟩, ⟨77, "DU/1971/114"⟩, ⟨81, "DU/1971/114"⟩, ⟨82, "DU/1971/114"⟩, ⟨83, "DU/1971/114"⟩, ⟨84, "DU/1971/114"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1932/572"⟩, ⟨8, "DU/1937/224"⟩, ⟨9, "DU/1956/31"⟩, ⟨10, "DU/1957/171"⟩, ⟨11, "DU/1958/152"⟩, ⟨12, "DU/1966/149"⟩, ⟨16, "DU/1966/233"⟩, ⟨16, "DU/1966/149"⟩, ⟨16, "DU/1951/454"⟩, ⟨20, "DU/1932/417"⟩, ⟨21, "DU/1933/454"⟩, ⟨22, "DU/1933/162"⟩, ⟨23, "DU/1934/850"⟩, ⟨24, "DU/1935/455"⟩, ⟨25, "DU/1955/151"⟩, ⟨26, "DU/1956/52"⟩, ⟨27, "DU/1958/224"⟩, ⟨28, "DU/1959/167"⟩, ⟨29, "DU/1959/434"⟩, ⟨30, "DU/1960/120"⟩, ⟨31, "DU/1960/166"⟩, ⟨32, "DU/1961/48"⟩, ⟨33, "DU/1961/160"⟩, ⟨34, "DU/1961/295"⟩, ⟨35, "DU/1962/89"⟩, ⟨36, "DU/1962/90"⟩, ⟨37, "DU/1962/158"⟩, ⟨38, "DU/1963/279"⟩, ⟨39, "DU/1970/245"⟩, ⟨41, "DU/1933/454"⟩, ⟨42, "DU/1934/850"⟩, ⟨43, "DU/1952/301"⟩, ⟨44, "DU/1963/237"⟩, ⟨44, "DU/1958/136"⟩, ⟨45, "DU/1959/167"⟩, ⟨46, "DU/1970/76"⟩, ⟨46, "DU/1960/311"⟩, ⟨47, "DU/1961/164"⟩, ⟨48, "DU/1963/279"⟩, ⟨50, "DU/1961/113"⟩, ⟨53, "DU/1968/47"⟩, ⟨56, "DU/1966/147"⟩, ⟨65, "DU/1962/227"⟩, ⟨65, "DU/1959/59"⟩, ⟨67, "DU/1960/72"⟩, ⟨68, "DU/1961/46"⟩, ⟨69, "DU/1961/43"⟩, ⟨70, "DU/1961/38"⟩, ⟨71, "DU/1962/153"⟩, ⟨72, "DU/1967/220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1971_115
