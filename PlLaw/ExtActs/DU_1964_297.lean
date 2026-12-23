import PlLaw.Ext

/-! DU/1964/297: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_297
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1924/944" => .uchylony
  | "DU/1950/175" => .uchylony
  | "DU/1950/310" => .uchylony
  | "DU/1950/349" => .uchylony
  | "DU/1950/528" => .uchylony
  | "DU/1951/276" => .uchylony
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
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨2, "DU/1964/296"⟩, ⟨5, "DU/1964/296"⟩, ⟨6, "DU/1964/296"⟩, ⟨25, "DU/1964/296"⟩, ⟨42, "DU/1923/718"⟩, ⟨44, "DU/1958/71"⟩, ⟨52, "DU/1964/296"⟩, ⟨53, "DU/1964/296"⟩, ⟨61, "DU/1964/296"⟩, ⟨62, "DU/1964/296"⟩, ⟨64, "DU/1964/296"⟩, ⟨65, "DU/1964/296"⟩, ⟨66, "DU/1964/296"⟩, ⟨68, "DU/1964/296"⟩, ⟨69, "DU/1964/296"⟩, ⟨71, "DU/1964/296"⟩, ⟨72, "DU/1964/296"⟩, ⟨75, "DU/1964/93"⟩, ⟨77, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/1950/349"⟩, ⟨9, "DU/1958/75"⟩, ⟨17, "DU/1950/310"⟩, ⟨20, "DU/1950/175"⟩, ⟨23, "DU/1961/159"⟩, ⟨32, "DU/1950/528"⟩, ⟨35, "DU/1924/944"⟩, ⟨39, "DU/1951/276"⟩, ⟨40, "DU/1959/434"⟩, ⟨45, "DU/1958/156"⟩, ⟨46, "DU/1958/356"⟩, ⟨47, "DU/1958/398"⟩, ⟨48, "DU/1960/121"⟩, ⟨49, "DU/1961/61"⟩, ⟨50, "DU/1962/166"⟩, ⟨57, "DU/1958/11"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_297
