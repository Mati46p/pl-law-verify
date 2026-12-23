import PlLaw.Ext

/-! DU/2017/962: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_962
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2007/589" => .obowiazujacy
  | "DU/2016/1666" => .uchylony
  | "DU/2016/1713" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2016/360" => .uchylony
  | "DU/2016/645" => .uchylony
  | "DU/2016/963" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/658" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2017/786" => .uchylony
  | "DU/2017/962" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/658"⟩, ⟨0, "DU/2003/1608"⟩, ⟨29, "DU/2016/2138"⟩, ⟨29, "DU/2016/2255"⟩, ⟨29, "DU/2017/60"⟩, ⟨29, "DU/1974/141"⟩, ⟨30, "DU/1998/887"⟩, ⟨31, "DU/2016/1948"⟩, ⟨31, "DU/2017/708"⟩, ⟨31, "DU/2001/1148"⟩, ⟨80, "DU/2007/589"⟩, ⟨89, "DU/2016/2138"⟩, ⟨89, "DU/2016/2255"⟩, ⟨89, "DU/2017/60"⟩, ⟨89, "DU/2017/962"⟩, ⟨89, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/360"⟩, ⟨29, "DU/2016/1666"⟩, ⟨30, "DU/2016/963"⟩, ⟨31, "DU/2016/1713"⟩, ⟨34, "DU/2016/645"⟩, ⟨34, "DU/2004/1001"⟩, ⟨80, "DU/2017/786"⟩, ⟨89, "DU/2016/1666"⟩, ⟨109, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_962
