import PlLaw.Ext

/-! DU/1974/142: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1974_142
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/7" => .uchylony
  | "DU/1922/164" => .uchylony
  | "DU/1924/636" => .uchylony
  | "DU/1928/323" => .uchylony
  | "DU/1928/324" => .uchylony
  | "DU/1932/738" => .uchylony
  | "DU/1937/242" => .uchylony
  | "DU/1946/139" => .uchylony
  | "DU/1948/434" => .uchylony
  | "DU/1949/178" => .uchylony
  | "DU/1949/39" => .uchylony
  | "DU/1949/494" => .uchylony
  | "DU/1949/72" => .uchylony
  | "DU/1950/174" => .uchylony
  | "DU/1950/311" => .uchylony
  | "DU/1950/332" => .uchylony
  | "DU/1951/260" => .obowiazujacy
  | "DU/1951/276" => .uchylony
  | "DU/1952/171" => .uchylony
  | "DU/1954/35" => .uchylony
  | "DU/1954/59" => .uchylony
  | "DU/1955/247" => .uchylony
  | "DU/1956/11" => .uchylony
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
  | "DU/1961/113" => .uchylony
  | "DU/1961/42" => .uchylony
  | "DU/1961/48" => .uchylony
  | "DU/1961/60" => .uchylony
  | "DU/1962/54" => .uchylony
  | "DU/1963/106" => .uchylony
  | "DU/1963/279" => .uchylony
  | "DU/1964/40" => .uchylony
  | "DU/1964/48" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1965/129" => .uchylony
  | "DU/1965/91" => .uchylony
  | "DU/1965/92" => .uchylony
  | "DU/1966/319" => .uchylony
  | "DU/1966/86" => .uchylony
  | "DU/1967/108" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1967/55" => .uchylony
  | "DU/1967/56" => .uchylony
  | "DU/1968/164" => .uchylony
  | "DU/1968/47" => .uchylony
  | "DU/1968/6" => .uchylony
  | "DU/1969/85" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1970/35" => .uchylony
  | "DU/1970/76" => .uchylony
  | "DU/1971/118" => .uchylony
  | "DU/1972/114" => .uchylony
  | "DU/1972/190" => .uchylony
  | "DU/1972/191" => .uchylony
  | "DU/1972/272" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1973/137" => .uchylony
  | "DU/1973/160" => .uchylony
  | "DU/1973/191" => .uchylony
  | "DU/1973/277" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1974/141"⟩, ⟨2, "DU/1974/141"⟩, ⟨4, "DU/1974/141"⟩, ⟨8, "DU/1933/734"⟩, ⟨16, "DU/1948/370"⟩, ⟨25, "DU/1964/94"⟩, ⟨25, "DU/1964/93"⟩, ⟨27, "DU/1933/598"⟩, ⟨28, "DU/1933/599"⟩, ⟨34, "DU/1974/141"⟩, ⟨36, "DU/1974/141"⟩, ⟨44, "DU/1974/117"⟩, ⟨45, "DU/1974/141"⟩, ⟨51, "DU/1951/260"⟩, ⟨68, "DU/1974/141"⟩, ⟨96, "DU/1974/141"⟩, ⟨97, "DU/1974/141"⟩, ⟨98, "DU/1974/141"⟩, ⟨101, "DU/1974/141"⟩, ⟨102, "DU/1974/141"⟩, ⟨103, "DU/1974/141"⟩, ⟨105, "DU/1974/141"⟩, ⟨106, "DU/1974/141"⟩, ⟨108, "DU/1974/141"⟩, ⟨109, "DU/1974/141"⟩, ⟨110, "DU/1974/141"⟩, ⟨111, "DU/1974/141"⟩, ⟨112, "DU/1974/141"⟩, ⟨113, "DU/1974/141"⟩, ⟨115, "DU/1974/141"⟩, ⟨118, "DU/1974/141"⟩, ⟨119, "DU/1974/141"⟩, ⟨120, "DU/1974/141"⟩, ⟨121, "DU/1974/141"⟩, ⟨122, "DU/1974/141"⟩, ⟨123, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/1920/7"⟩, ⟨9, "DU/1949/72"⟩, ⟨9, "DU/1922/164"⟩, ⟨10, "DU/1924/636"⟩, ⟨11, "DU/1928/323"⟩, ⟨12, "DU/1928/324"⟩, ⟨13, "DU/1932/738"⟩, ⟨14, "DU/1937/242"⟩, ⟨15, "DU/1946/139"⟩, ⟨17, "DU/1949/39"⟩, ⟨18, "DU/1950/174"⟩, ⟨19, "DU/1954/35"⟩, ⟨20, "DU/1954/59"⟩, ⟨21, "DU/1956/11"⟩, ⟨22, "DU/1956/187"⟩, ⟨23, "DU/1958/226"⟩, ⟨24, "DU/1966/319"⟩, ⟨24, "DU/1959/223"⟩, ⟨26, "DU/1950/311"⟩, ⟨29, "DU/1965/91"⟩, ⟨30, "DU/1968/164"⟩, ⟨31, "DU/1969/85"⟩, ⟨32, "DU/1972/190"⟩, ⟨33, "DU/1973/160"⟩, ⟨34, "DU/1968/47"⟩, ⟨39, "DU/1973/137"⟩, ⟨39, "DU/1959/70"⟩, ⟨40, "DU/1960/309"⟩, ⟨41, "DU/1968/6"⟩, ⟨42, "DU/1971/118"⟩, ⟨43, "DU/1972/341"⟩, ⟨46, "DU/1964/40"⟩, ⟨47, "DU/1948/434"⟩, ⟨48, "DU/1949/178"⟩, ⟨49, "DU/1950/332"⟩, ⟨50, "DU/1963/106"⟩, ⟨50, "DU/1951/276"⟩, ⟨52, "DU/1952/171"⟩, ⟨53, "DU/1961/113"⟩, ⟨54, "DU/1973/277"⟩, ⟨54, "DU/1958/16"⟩, ⟨55, "DU/1973/191"⟩, ⟨56, "DU/1959/170"⟩, ⟨57, "DU/1970/35"⟩, ⟨57, "DU/1960/64"⟩, ⟨58, "DU/1961/42"⟩, ⟨59, "DU/1965/129"⟩, ⟨59, "DU/1961/60"⟩, ⟨60, "DU/1962/54"⟩, ⟨61, "DU/1963/279"⟩, ⟨62, "DU/1964/48"⟩, ⟨63, "DU/1966/86"⟩, ⟨64, "DU/1967/55"⟩, ⟨65, "DU/1972/114"⟩, ⟨66, "DU/1972/191"⟩, ⟨67, "DU/1972/272"⟩, ⟨71, "DU/1949/494"⟩, ⟨72, "DU/1955/247"⟩, ⟨73, "DU/1960/120"⟩, ⟨74, "DU/1960/309"⟩, ⟨75, "DU/1970/76"⟩, ⟨75, "DU/1960/311"⟩, ⟨76, "DU/1961/48"⟩, ⟨77, "DU/1965/92"⟩, ⟨78, "DU/1967/108"⟩, ⟨79, "DU/1971/118"⟩, ⟨81, "DU/1958/397"⟩, ⟨82, "DU/1967/220"⟩, ⟨87, "DU/1970/134"⟩, ⟨88, "DU/1967/56"⟩, ⟨100, "DU/1949/72"⟩, ⟨100, "DU/1922/164"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1974_142
