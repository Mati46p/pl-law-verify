import PlLaw.Ext

/-! DU/1974/142: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1974_142
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/7" => .uchylony
  | "DU/1922/164" => .uchylony
  | "DU/1924/636" => .uchylony
  | "DU/1937/242" => .uchylony
  | "DU/1948/434" => .uchylony
  | "DU/1949/178" => .uchylony
  | "DU/1949/39" => .uchylony
  | "DU/1949/494" => .uchylony
  | "DU/1950/174" => .uchylony
  | "DU/1950/311" => .uchylony
  | "DU/1950/332" => .uchylony
  | "DU/1951/276" => .uchylony
  | "DU/1952/171" => .uchylony
  | "DU/1956/187" => .uchylony
  | "DU/1958/16" => .uchylony
  | "DU/1958/226" => .uchylony
  | "DU/1958/397" => .uchylony
  | "DU/1959/170" => .uchylony
  | "DU/1959/223" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1960/120" => .uchylony
  | "DU/1960/309" => .uchylony
  | "DU/1960/311" => .uchylony
  | "DU/1960/64" => .uchylony
  | "DU/1961/42" => .uchylony
  | "DU/1961/48" => .uchylony
  | "DU/1961/60" => .uchylony
  | "DU/1962/54" => .uchylony
  | "DU/1963/279" => .uchylony
  | "DU/1964/48" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1965/91" => .uchylony
  | "DU/1965/92" => .uchylony
  | "DU/1966/86" => .uchylony
  | "DU/1967/108" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1967/55" => .uchylony
  | "DU/1967/56" => .uchylony
  | "DU/1968/164" => .uchylony
  | "DU/1968/6" => .uchylony
  | "DU/1969/85" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1972/114" => .uchylony
  | "DU/1972/190" => .uchylony
  | "DU/1972/191" => .uchylony
  | "DU/1972/272" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1974/141"⟩, ⟨1, "DU/1974/141"⟩, ⟨3, "DU/1974/141"⟩, ⟨24, "DU/1964/94"⟩, ⟨24, "DU/1964/93"⟩, ⟨33, "DU/1974/141"⟩, ⟨35, "DU/1974/141"⟩, ⟨43, "DU/1974/117"⟩, ⟨44, "DU/1974/141"⟩, ⟨67, "DU/1974/141"⟩, ⟨91, "DU/1974/141"⟩, ⟨92, "DU/1974/141"⟩, ⟨93, "DU/1974/141"⟩, ⟨96, "DU/1974/141"⟩, ⟨97, "DU/1974/141"⟩, ⟨98, "DU/1974/141"⟩, ⟨100, "DU/1974/141"⟩, ⟨101, "DU/1974/141"⟩, ⟨103, "DU/1974/141"⟩, ⟨104, "DU/1974/141"⟩, ⟨105, "DU/1974/141"⟩, ⟨106, "DU/1974/141"⟩, ⟨107, "DU/1974/141"⟩, ⟨108, "DU/1974/141"⟩, ⟨110, "DU/1974/141"⟩, ⟨113, "DU/1974/141"⟩, ⟨114, "DU/1974/141"⟩, ⟨115, "DU/1974/141"⟩, ⟨116, "DU/1974/141"⟩, ⟨117, "DU/1974/141"⟩, ⟨118, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/1920/7"⟩, ⟨8, "DU/1922/164"⟩, ⟨9, "DU/1924/636"⟩, ⟨13, "DU/1937/242"⟩, ⟨16, "DU/1949/39"⟩, ⟨17, "DU/1950/174"⟩, ⟨21, "DU/1956/187"⟩, ⟨22, "DU/1958/226"⟩, ⟨23, "DU/1959/223"⟩, ⟨25, "DU/1950/311"⟩, ⟨28, "DU/1965/91"⟩, ⟨29, "DU/1968/164"⟩, ⟨30, "DU/1969/85"⟩, ⟨31, "DU/1972/190"⟩, ⟨38, "DU/1959/70"⟩, ⟨39, "DU/1960/309"⟩, ⟨40, "DU/1968/6"⟩, ⟨41, "DU/1971/118"⟩, ⟨42, "DU/1972/341"⟩, ⟨46, "DU/1948/434"⟩, ⟨47, "DU/1949/178"⟩, ⟨48, "DU/1950/332"⟩, ⟨49, "DU/1951/276"⟩, ⟨51, "DU/1952/171"⟩, ⟨53, "DU/1958/16"⟩, ⟨55, "DU/1959/170"⟩, ⟨56, "DU/1960/64"⟩, ⟨57, "DU/1961/42"⟩, ⟨58, "DU/1961/60"⟩, ⟨59, "DU/1962/54"⟩, ⟨60, "DU/1963/279"⟩, ⟨61, "DU/1964/48"⟩, ⟨62, "DU/1966/86"⟩, ⟨63, "DU/1967/55"⟩, ⟨64, "DU/1972/114"⟩, ⟨65, "DU/1972/191"⟩, ⟨66, "DU/1972/272"⟩, ⟨69, "DU/1949/494"⟩, ⟨71, "DU/1960/120"⟩, ⟨72, "DU/1960/309"⟩, ⟨73, "DU/1960/311"⟩, ⟨74, "DU/1961/48"⟩, ⟨75, "DU/1965/92"⟩, ⟨76, "DU/1967/108"⟩, ⟨77, "DU/1971/118"⟩, ⟨79, "DU/1958/397"⟩, ⟨80, "DU/1967/220"⟩, ⟨85, "DU/1970/134"⟩, ⟨86, "DU/1967/56"⟩, ⟨95, "DU/1922/164"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1974_142
