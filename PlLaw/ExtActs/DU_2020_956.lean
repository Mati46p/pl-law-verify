import PlLaw.Ext

/-! DU/2020/956: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_956
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2019/1238" => .obowiazujacy
  | "DU/2019/1460" => .uchylony
  | "DU/2019/821" => .uchylony
  | "DU/2020/218" => .uchylony
  | "DU/2020/360" => .uchylony
  | "DU/2020/431" => .uchylony
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/729" => .uchylony
  | "DU/2020/755" => .uchylony
  | "DU/2020/807" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨4, "DU/2019/1238"⟩, ⟨4, "DU/2020/568"⟩, ⟨4, "DU/1971/114"⟩, ⟨5, "DU/1990/179"⟩, ⟨11, "DU/2001/1353"⟩, ⟨16, "DU/2001/1148"⟩, ⟨17, "DU/2020/807"⟩, ⟨17, "DU/2005/1398"⟩, ⟨18, "DU/2005/1493"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1460"⟩, ⟨4, "DU/2019/821"⟩, ⟨5, "DU/2020/360"⟩, ⟨11, "DU/2020/431"⟩, ⟨16, "DU/2020/729"⟩, ⟨17, "DU/2020/755"⟩, ⟨18, "DU/2020/218"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_956
