import PlLaw.Ext

/-! DU/1964/94: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1964_94
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1924/574" => .uchylony
  | "DU/1928/360" => .uchylony
  | "DU/1932/317" => .uchylony
  | "DU/1933/202" => .uchylony
  | "DU/1934/502" => .uchylony
  | "DU/1934/503" => .uchylony
  | "DU/1934/848" => .uchylony
  | "DU/1935/545" => .uchylony
  | "DU/1938/302" => .uchylony
  | "DU/1939/394" => .uchylony
  | "DU/1945/223" => .uchylony
  | "DU/1946/319" => .uchylony
  | "DU/1946/321" => .uchylony
  | "DU/1946/328" => .uchylony
  | "DU/1946/329" => .uchylony
  | "DU/1948/240" => .uchylony
  | "DU/1949/332" => .obowiazujacy
  | "DU/1949/367" => .uchylony
  | "DU/1950/311" => .uchylony
  | "DU/1950/312" => .uchylony
  | "DU/1954/184" => .uchylony
  | "DU/1956/243" => .obowiazujacy
  | "DU/1956/87" => .uchylony
  | "DU/1956/92" => .uchylony
  | "DU/1957/132" => .uchylony
  | "DU/1957/172" => .uchylony
  | "DU/1958/215" => .uchylony
  | "DU/1958/350" => .uchylony
  | "DU/1958/356" => .uchylony
  | "DU/1958/357" => .uchylony
  | "DU/1958/7" => .uchylony
  | "DU/1958/71" => .obowiazujacy
  | "DU/1958/72" => .obowiazujacy
  | "DU/1958/97" => .uchylony
  | "DU/1960/121" => .uchylony
  | "DU/1960/166" => .uchylony
  | "DU/1961/159" => .uchylony
  | "DU/1961/318" => .uchylony
  | "DU/1961/40" => .uchylony
  | "DU/1961/61" => .uchylony
  | "DU/1963/168" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1964/93"⟩, ⟨3, "DU/1964/93"⟩, ⟨10, "DU/1933/598"⟩, ⟨11, "DU/1933/599"⟩, ⟨16, "DU/1963/160"⟩, ⟨25, "DU/1964/93"⟩, ⟨31, "DU/1956/243"⟩, ⟨35, "DU/1964/93"⟩, ⟨36, "DU/1964/93"⟩, ⟨38, "DU/1920/178"⟩, ⟨40, "DU/1949/332"⟩, ⟨43, "DU/1964/93"⟩, ⟨47, "DU/1958/71"⟩, ⟨48, "DU/1958/72"⟩, ⟨58, "DU/1964/93"⟩, ⟨59, "DU/1964/93"⟩, ⟨61, "DU/1964/93"⟩, ⟨64, "DU/1933/598"⟩, ⟨66, "DU/1964/93"⟩, ⟨67, "DU/1964/93"⟩, ⟨68, "DU/1964/93"⟩, ⟨69, "DU/1964/93"⟩, ⟨70, "DU/1964/93"⟩, ⟨96, "DU/1964/93"⟩, ⟨97, "DU/1964/93"⟩, ⟨98, "DU/1964/93"⟩, ⟨100, "DU/1964/93"⟩, ⟨102, "DU/1964/93"⟩, ⟨103, "DU/1964/93"⟩, ⟨107, "DU/1964/93"⟩, ⟨110, "DU/1964/93"⟩, ⟨112, "DU/1964/93"⟩, ⟨113, "DU/1964/93"⟩, ⟨114, "DU/1964/93"⟩, ⟨115, "DU/1964/93"⟩, ⟨117, "DU/1964/93"⟩, ⟨118, "DU/1964/93"⟩, ⟨119, "DU/1964/93"⟩, ⟨120, "DU/1964/93"⟩, ⟨122, "DU/1964/93"⟩, ⟨123, "DU/1964/93"⟩, ⟨124, "DU/1964/93"⟩, ⟨126, "DU/1964/93"⟩, ⟨128, "DU/1964/93"⟩, ⟨129, "DU/1964/93"⟩, ⟨131, "DU/1964/93"⟩, ⟨134, "DU/1964/93"⟩, ⟨135, "DU/1964/93"⟩, ⟨137, "DU/1964/93"⟩, ⟨138, "DU/1964/93"⟩, ⟨139, "DU/1964/93"⟩, ⟨140, "DU/1964/93"⟩, ⟨145, "DU/1964/93"⟩, ⟨146, "DU/1964/93"⟩, ⟨148, "DU/1964/93"⟩, ⟨149, "DU/1964/93"⟩, ⟨152, "DU/1964/93"⟩, ⟨156, "DU/1964/93"⟩, ⟨162, "DU/1964/93"⟩, ⟨164, "DU/1964/93"⟩, ⟨166, "DU/1964/93"⟩, ⟨167, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/1950/311"⟩, ⟨7, "DU/1950/312"⟩, ⟨8, "DU/1946/319"⟩, ⟨9, "DU/1946/321"⟩, ⟨12, "DU/1946/328"⟩, ⟨13, "DU/1946/329"⟩, ⟨15, "DU/1957/172"⟩, ⟨16, "DU/1963/168"⟩, ⟨18, "DU/1934/848"⟩, ⟨19, "DU/1928/360"⟩, ⟨20, "DU/1932/317"⟩, ⟨21, "DU/1938/302"⟩, ⟨22, "DU/1939/394"⟩, ⟨24, "DU/1934/502"⟩, ⟨24, "DU/1934/503"⟩, ⟨28, "DU/1924/574"⟩, ⟨29, "DU/1935/545"⟩, ⟨30, "DU/1956/87"⟩, ⟨32, "DU/1958/357"⟩, ⟨38, "DU/1933/202"⟩, ⟨39, "DU/1948/240"⟩, ⟨41, "DU/1949/367"⟩, ⟨42, "DU/1958/97"⟩, ⟨43, "DU/1954/184"⟩, ⟨44, "DU/1956/92"⟩, ⟨45, "DU/1957/132"⟩, ⟨46, "DU/1958/7"⟩, ⟨49, "DU/1958/215"⟩, ⟨50, "DU/1958/350"⟩, ⟨50, "DU/1960/121"⟩, ⟨50, "DU/1958/356"⟩, ⟨51, "DU/1960/166"⟩, ⟨52, "DU/1961/40"⟩, ⟨53, "DU/1961/61"⟩, ⟨54, "DU/1961/318"⟩, ⟨63, "DU/1950/311"⟩, ⟨72, "DU/1946/319"⟩, ⟨79, "DU/1946/321"⟩, ⟨84, "DU/1961/159"⟩, ⟨111, "DU/1945/223"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1964_94
