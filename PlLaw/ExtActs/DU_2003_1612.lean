import PlLaw.Ext

/-! DU/2003/1612: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1612
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/850" => .uchylony
  | "DU/1948/251" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/823" => .uchylony
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2019/506" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2003/1612"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2005/141"⟩, ⟨2, "DU/2018/1669"⟩, ⟨4, "DU/2003/1612"⟩, ⟨5, "DU/2005/141"⟩, ⟨6, "DU/2018/1669"⟩, ⟨52, "DU/2005/141"⟩, ⟨69, "DU/2019/1309"⟩, ⟨69, "DU/1990/95"⟩, ⟨100, "DU/1971/115"⟩, ⟨100, "DU/1990/198"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨52, "DU/2017/823"⟩, ⟨69, "DU/2019/506"⟩, ⟨100, "DU/1934/850"⟩, ⟨100, "DU/1948/251"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1612
