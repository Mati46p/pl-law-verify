import PlLaw.Ext

/-! DU/1964/297: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_297
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1924/944" => .uchylony
  | "DU/1930/651" => .uchylony
  | "DU/1930/652" => .uchylony
  | "DU/1932/803" => .uchylony
  | "DU/1932/804" => .uchylony
  | "DU/1934/834" => .uchylony
  | "DU/1934/836" => .uchylony
  | "DU/1945/164" => .obowiazujacy
  | "DU/1945/169" => .uchylony
  | "DU/1945/225" => .uchylony
  | "DU/1945/226" => .uchylony
  | "DU/1946/298" => .uchylony
  | "DU/1946/320" => .uchylony
  | "DU/1946/345" => .uchylony
  | "DU/1946/346" => .uchylony
  | "DU/1947/20" => .obowiazujacy
  | "DU/1947/41" => .uchylony
  | "DU/1950/175" => .uchylony
  | "DU/1950/310" => .uchylony
  | "DU/1950/349" => .uchylony
  | "DU/1950/394" => .uchylony
  | "DU/1950/445" => .uchylony
  | "DU/1950/528" => .uchylony
  | "DU/1951/276" => .uchylony
  | "DU/1954/83" => .uchylony
  | "DU/1954/93" => .uchylony
  | "DU/1955/151" => .uchylony
  | "DU/1955/56" => .uchylony
  | "DU/1956/13" => .uchylony
  | "DU/1958/11" => .uchylony
  | "DU/1958/156" => .uchylony
  | "DU/1958/356" => .uchylony
  | "DU/1958/398" => .uchylony
  | "DU/1958/71" => .obowiazujacy
  | "DU/1958/75" => .uchylony
  | "DU/1959/434" => .uchylony
  | "DU/1960/121" => .uchylony
  | "DU/1961/159" => .uchylony
  | "DU/1961/61" => .uchylony
  | "DU/1962/166" => .uchylony
  | "DU/1962/226" => .uchylony
  | "DU/1963/106" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1964/296"⟩, ⟨3, "DU/1964/296"⟩, ⟨6, "DU/1964/296"⟩, ⟨7, "DU/1964/296"⟩, ⟨24, "DU/1964/94"⟩, ⟨26, "DU/1964/296"⟩, ⟨37, "DU/1945/164"⟩, ⟨39, "DU/1947/20"⟩, ⟨43, "DU/1923/833"⟩, ⟨43, "DU/1923/718"⟩, ⟨45, "DU/1958/71"⟩, ⟨53, "DU/1964/296"⟩, ⟨54, "DU/1964/296"⟩, ⟨55, "DU/1964/296"⟩, ⟨64, "DU/1964/296"⟩, ⟨65, "DU/1964/296"⟩, ⟨67, "DU/1964/296"⟩, ⟨68, "DU/1964/296"⟩, ⟨69, "DU/1964/296"⟩, ⟨71, "DU/1964/296"⟩, ⟨72, "DU/1964/296"⟩, ⟨74, "DU/1964/296"⟩, ⟨75, "DU/1964/296"⟩, ⟨78, "DU/1964/93"⟩, ⟨80, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1930/651"⟩, ⟨6, "DU/1932/803"⟩, ⟨6, "DU/1950/394"⟩, ⟨7, "DU/1930/652"⟩, ⟨8, "DU/1932/804"⟩, ⟨9, "DU/1950/349"⟩, ⟨9, "DU/1956/13"⟩, ⟨10, "DU/1958/75"⟩, ⟨12, "DU/1945/169"⟩, ⟨13, "DU/1945/226"⟩, ⟨14, "DU/1945/225"⟩, ⟨15, "DU/1946/345"⟩, ⟨16, "DU/1946/346"⟩, ⟨17, "DU/1947/41"⟩, ⟨18, "DU/1950/310"⟩, ⟨19, "DU/1955/151"⟩, ⟨21, "DU/1950/175"⟩, ⟨22, "DU/1954/93"⟩, ⟨23, "DU/1955/56"⟩, ⟨24, "DU/1961/159"⟩, ⟨29, "DU/1934/834"⟩, ⟨30, "DU/1934/836"⟩, ⟨31, "DU/1946/320"⟩, ⟨32, "DU/1950/445"⟩, ⟨33, "DU/1950/528"⟩, ⟨34, "DU/1954/83"⟩, ⟨36, "DU/1924/944"⟩, ⟨38, "DU/1946/298"⟩, ⟨40, "DU/1963/106"⟩, ⟨40, "DU/1951/276"⟩, ⟨41, "DU/1959/434"⟩, ⟨44, "DU/1962/226"⟩, ⟨46, "DU/1958/156"⟩, ⟨46, "DU/1961/159"⟩, ⟨47, "DU/1958/356"⟩, ⟨48, "DU/1958/398"⟩, ⟨48, "DU/1962/166"⟩, ⟨49, "DU/1960/121"⟩, ⟨50, "DU/1961/61"⟩, ⟨51, "DU/1962/166"⟩, ⟨59, "DU/1958/11"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_297
