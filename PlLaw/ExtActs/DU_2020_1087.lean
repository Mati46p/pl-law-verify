import PlLaw.Ext

/-! DU/2020/1087: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1087
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2018/12" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/60"⟩, ⟨1, "DU/1994/627"⟩, ⟨8, "DU/1994/627"⟩, ⟨14, "DU/1985/60"⟩, ⟨17, "DU/1985/60"⟩, ⟨24, "DU/1997/602"⟩, ⟨25, "DU/1997/943"⟩, ⟨28, "DU/2001/1371"⟩, ⟨45, "DU/2016/781"⟩, ⟨48, "DU/2016/1947"⟩, ⟨49, "DU/1985/60"⟩, ⟨50, "DU/1985/60"⟩, ⟨53, "DU/1985/60"⟩, ⟨54, "DU/2018/12"⟩, ⟨91, "DU/1974/141"⟩, ⟨92, "DU/1974/141"⟩, ⟨93, "DU/2008/1505"⟩, ⟨111, "DU/1994/627"⟩, ⟨111, "DU/2001/1371"⟩, ⟨111, "DU/2016/1947"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1087
