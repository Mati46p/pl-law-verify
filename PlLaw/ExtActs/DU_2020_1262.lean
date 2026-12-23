import PlLaw.Ext

/-! DU/2020/1262: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1262
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/884" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2017/2361"⟩, ⟨8, "DU/2003/873"⟩, ⟨9, "DU/2017/2361"⟩, ⟨10, "DU/1997/884"⟩, ⟨11, "DU/2017/2361"⟩, ⟨18, "DU/2016/195"⟩, ⟨19, "DU/2011/887"⟩, ⟨23, "DU/2016/195"⟩, ⟨24, "DU/2016/195"⟩, ⟨29, "DU/2016/195"⟩, ⟨30, "DU/2016/195"⟩, ⟨43, "DU/2016/195"⟩, ⟨48, "DU/2017/2361"⟩, ⟨66, "DU/1997/884"⟩, ⟨67, "DU/2017/2361"⟩, ⟨93, "DU/1997/884"⟩, ⟨96, "DU/2017/2361"⟩, ⟨114, "DU/2019/2019"⟩, ⟨122, "DU/2016/195"⟩, ⟨130, "DU/2016/195"⟩, ⟨153, "DU/2016/195"⟩, ⟨193, "DU/2016/1579"⟩, ⟨198, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1262
