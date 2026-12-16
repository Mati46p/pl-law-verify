import PlLaw.Ext

/-! DU/2023/1429: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1429
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2025/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2013/1650"⟩, ⟨10, "DU/2013/1650"⟩, ⟨11, "DU/2013/1650"⟩, ⟨14, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨22, "DU/1997/776"⟩, ⟨25, "DU/1997/776"⟩, ⟨26, "DU/1997/776"⟩, ⟨27, "DU/1997/776"⟩, ⟨28, "DU/1997/776"⟩, ⟨29, "DU/1997/776"⟩, ⟨30, "DU/1997/776"⟩, ⟨39, "DU/1998/887"⟩, ⟨39, "DU/2004/2135"⟩, ⟨50, "DU/2011/1175"⟩, ⟨53, "DU/2013/1650"⟩, ⟨69, "DU/2016/1579"⟩, ⟨88, "DU/2016/195"⟩, ⟨92, "DU/2010/1427"⟩, ⟨108, "DU/2016/195"⟩, ⟨115, "DU/1997/776"⟩, ⟨133, "DU/2011/1175"⟩, ⟨157, "DU/1966/151"⟩, ⟨159, "DU/1998/887"⟩, ⟨162, "DU/1960/168"⟩, ⟨163, "DU/1960/168"⟩, ⟨166, "DU/1964/296"⟩, ⟨166, "DU/1998/887"⟩, ⟨182, "DU/2019/2019"⟩, ⟨183, "DU/2019/2019"⟩, ⟨218, "DU/2019/303"⟩, ⟨283, "DU/2025/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1429
