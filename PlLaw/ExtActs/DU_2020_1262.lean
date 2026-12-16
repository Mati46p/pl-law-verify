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
  | "DU/2025/1806" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2017/2361"⟩, ⟨8, "DU/2003/873"⟩, ⟨9, "DU/2017/2361"⟩, ⟨10, "DU/1997/884"⟩, ⟨11, "DU/2017/2361"⟩, ⟨18, "DU/2016/195"⟩, ⟨19, "DU/2011/887"⟩, ⟨23, "DU/2016/195"⟩, ⟨24, "DU/2016/195"⟩, ⟨30, "DU/2016/195"⟩, ⟨31, "DU/2016/195"⟩, ⟨44, "DU/2016/195"⟩, ⟨47, "DU/2017/2361"⟩, ⟨65, "DU/1997/884"⟩, ⟨66, "DU/2017/2361"⟩, ⟨92, "DU/1997/884"⟩, ⟨95, "DU/2017/2361"⟩, ⟨112, "DU/2019/2019"⟩, ⟨120, "DU/2016/195"⟩, ⟨128, "DU/2016/195"⟩, ⟨149, "DU/2016/195"⟩, ⟨189, "DU/2016/1579"⟩, ⟨194, "DU/2019/2019"⟩, ⟨235, "DU/2025/1806"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1262
