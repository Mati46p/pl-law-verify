import PlLaw.Ext

/-! DU/2017/715: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_715
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2016/1037" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/277" => .uchylony
  | "DU/2016/708" => .uchylony
  | "DU/2016/887" => .uchylony
  | "DU/2017/2" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/2036"⟩, ⟨0, "DU/2016/2260"⟩, ⟨0, "DU/2017/2"⟩, ⟨0, "DU/2017/38"⟩, ⟨0, "DU/1998/1118"⟩, ⟨6, "DU/2016/2043"⟩, ⟨6, "DU/2017/2"⟩, ⟨6, "DU/2017/38"⟩, ⟨6, "DU/2017/624"⟩, ⟨6, "DU/1991/24"⟩, ⟨7, "DU/2016/2138"⟩, ⟨7, "DU/1994/36"⟩, ⟨8, "DU/2016/2270"⟩, ⟨8, "DU/2017/38"⟩, ⟨8, "DU/1994/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/887"⟩, ⟨6, "DU/2016/277"⟩, ⟨7, "DU/2016/1037"⟩, ⟨8, "DU/2016/708"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_715
