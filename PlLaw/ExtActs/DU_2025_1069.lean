import PlLaw.Ext

/-! DU/2025/1069: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1069
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/398" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/398"⟩, ⟨2, "DU/1994/398"⟩, ⟨2, "DU/2003/594"⟩, ⟨2, "DU/2005/1538"⟩, ⟨2, "DU/2011/1175"⟩, ⟨2, "DU/2015/1844"⟩, ⟨2, "DU/2017/2486"⟩, ⟨3, "DU/1997/934"⟩, ⟨4, "DU/1997/939"⟩, ⟨8, "DU/2003/594"⟩, ⟨9, "DU/2004/1546"⟩, ⟨18, "DU/2005/1537"⟩, ⟨20, "DU/2005/1538"⟩, ⟨27, "DU/2006/1119"⟩, ⟨38, "DU/2012/855"⟩, ⟨39, "DU/2011/1175"⟩, ⟨50, "DU/2015/238"⟩, ⟨53, "DU/2015/1348"⟩, ⟨54, "DU/2015/1844"⟩, ⟨56, "DU/2016/996"⟩, ⟨62, "DU/2017/2486"⟩, ⟨69, "DU/2018/1560"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1069
