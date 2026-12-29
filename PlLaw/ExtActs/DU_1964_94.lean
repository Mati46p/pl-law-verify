import PlLaw.Ext

/-! DU/1964/94: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_94
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1932/317" => .uchylony
  | "DU/1938/302" => .uchylony
  | "DU/1939/394" => .uchylony
  | "DU/1948/240" => .uchylony
  | "DU/1950/311" => .uchylony
  | "DU/1950/312" => .uchylony
  | "DU/1956/243" => .obowiazujacy
  | "DU/1957/132" => .uchylony
  | "DU/1957/172" => .uchylony
  | "DU/1958/215" => .uchylony
  | "DU/1958/356" => .uchylony
  | "DU/1958/357" => .uchylony
  | "DU/1958/7" => .uchylony
  | "DU/1958/71" => .obowiazujacy
  | "DU/1958/72" => .obowiazujacy
  | "DU/1960/121" => .uchylony
  | "DU/1960/166" => .uchylony
  | "DU/1961/159" => .uchylony
  | "DU/1961/46" => .uchylony
  | "DU/1961/61" => .uchylony
  | "DU/1963/168" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨2, "DU/1964/93"⟩, ⟨30, "DU/1956/243"⟩, ⟨34, "DU/1964/93"⟩, ⟨35, "DU/1964/93"⟩, ⟨37, "DU/1920/178"⟩, ⟨42, "DU/1964/93"⟩, ⟨46, "DU/1958/71"⟩, ⟨47, "DU/1958/72"⟩, ⟨57, "DU/1964/93"⟩, ⟨58, "DU/1964/93"⟩, ⟨60, "DU/1964/93"⟩, ⟨63, "DU/1964/93"⟩, ⟨64, "DU/1964/93"⟩, ⟨65, "DU/1964/93"⟩, ⟨82, "DU/1964/93"⟩, ⟨85, "DU/1964/93"⟩, ⟨87, "DU/1964/93"⟩, ⟨88, "DU/1964/93"⟩, ⟨92, "DU/1964/93"⟩, ⟨95, "DU/1964/93"⟩, ⟨97, "DU/1964/93"⟩, ⟨98, "DU/1964/93"⟩, ⟨99, "DU/1964/93"⟩, ⟨100, "DU/1964/93"⟩, ⟨102, "DU/1964/93"⟩, ⟨103, "DU/1964/93"⟩, ⟨104, "DU/1964/93"⟩, ⟨105, "DU/1964/93"⟩, ⟨107, "DU/1964/93"⟩, ⟨108, "DU/1964/93"⟩, ⟨109, "DU/1964/93"⟩, ⟨111, "DU/1964/93"⟩, ⟨113, "DU/1964/93"⟩, ⟨114, "DU/1964/93"⟩, ⟨116, "DU/1964/93"⟩, ⟨119, "DU/1964/93"⟩, ⟨120, "DU/1964/93"⟩, ⟨122, "DU/1964/93"⟩, ⟨123, "DU/1964/93"⟩, ⟨124, "DU/1964/93"⟩, ⟨125, "DU/1964/93"⟩, ⟨130, "DU/1964/93"⟩, ⟨131, "DU/1964/93"⟩, ⟨133, "DU/1964/93"⟩, ⟨134, "DU/1964/93"⟩, ⟨137, "DU/1964/93"⟩, ⟨141, "DU/1964/93"⟩, ⟨147, "DU/1964/93"⟩, ⟨149, "DU/1964/93"⟩, ⟨151, "DU/1964/93"⟩, ⟨152, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1950/311"⟩, ⟨6, "DU/1950/312"⟩, ⟨14, "DU/1957/172"⟩, ⟨15, "DU/1963/168"⟩, ⟨19, "DU/1932/317"⟩, ⟨20, "DU/1938/302"⟩, ⟨21, "DU/1939/394"⟩, ⟨31, "DU/1958/357"⟩, ⟨38, "DU/1948/240"⟩, ⟨44, "DU/1957/132"⟩, ⟨45, "DU/1958/7"⟩, ⟨48, "DU/1958/215"⟩, ⟨49, "DU/1958/356"⟩, ⟨49, "DU/1960/121"⟩, ⟨50, "DU/1960/166"⟩, ⟨51, "DU/1961/46"⟩, ⟨52, "DU/1961/61"⟩, ⟨70, "DU/1961/159"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_94
