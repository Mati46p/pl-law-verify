import PlLaw.Ext

/-! DU/1989/195: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_195
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1949/403" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/86" => .uchylony
  | "DU/1989/195" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2017/1218" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1633" => .obowiazujacy
  | "DU/2018/167" => .uchylony
  | "DU/2018/2212" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2018/650"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1989/195"⟩, ⟨1, "DU/2018/650"⟩, ⟨65, "DU/2004/622"⟩, ⟨70, "DU/2018/646"⟩, ⟨70, "DU/2018/1479"⟩, ⟨70, "DU/2018/1629"⟩, ⟨70, "DU/2018/1633"⟩, ⟨70, "DU/2018/2212"⟩, ⟨70, "DU/2018/649"⟩, ⟨70, "DU/2018/1293"⟩, ⟨79, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2017/1218"⟩, ⟨65, "DU/2018/167"⟩, ⟨86, "DU/1949/403"⟩, ⟨86, "DU/1966/86"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_195
